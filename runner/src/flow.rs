//! Нативный движок flow — порт openfpga_flow/scripts/run_fpga_flow.py
//! (d8714f067) на Rust. Никакого интерпретатора Python: раннер сам
//! готовит run-каталог, рендерит шаблоны yosys/OpenFPGA-shell, запускает
//! бинарники yosys/openfpga и извлекает vpr_stat.result из логов.
//!
//! Поддерживаются fpga_flow = yosys_vpr | vpr_blif | yosys с движком
//! openfpga_shell. Все job'ы выполняются в одном процессе, поэтому flow
//! не меняет cwd процесса: каждый шаг запускается с cwd = run-каталог job'а,
//! все пути — абсолютные. Power-анализ (ACE2) не поддерживается (в
//! runtime-образе нет ace2, см. RUN_GUIDE §9).

use std::io::Write as _;
use std::path::{Path, PathBuf};
use std::process::Command;
use std::time::Instant;

use regex::Regex;

use crate::exec::log;
use crate::ini::Ini;

/// Аргументы run_fpga_flow.py, известные argparse: они не попадают в
/// OpenFPGAArgs и не становятся переменными шаблона.
const KNOWN_VALUE_ARGS: &[&str] = &[
    "top_module", "fpga_flow", "run_dir", "openfpga_shell_template", "openfpga_arch_file",
    "arch_variable_file", "openfpga_sim_setting_file", "yosys_tmpl", "ys_rewrite_tmpl",
    "activity_file", "base_verilog", "power_tech", "min_route_chan_width",
    "max_route_width_retry", "fix_route_chan_width", "vpr_max_router_iteration",
    "vpr_fpga_x2p_signal_density_weight", "vpr_fpga_x2p_sim_window_size",
    "vpr_fpga_spice_sim_mt_num", "vpr_fpga_verilog_dir",
    "vpr_fpga_verilog_report_timing_rpt_path", "vpr_fpga_spice_simulator_path", "K", "ace_d",
    "ace_p", "flow_config", "default_tool_path",
];

const KNOWN_FLAG_ARGS: &[&str] = &[
    "verific", "disp", "debug", "power", "black_box_ace", "vpr_timing_pack_off",
    "vpr_place_clb_pin_remap", "vpr_route_breadthfirst", "vpr_use_tileable_route_chan_width",
    "vpr_fpga_x2p_rename_illegal_port", "vpr_fpga_x2p_compact_routing_hierarchy",
    "vpr_fpga_x2p_duplicate_grid_pin", "vpr_fpga_spice",
    "vpr_fpga_spice_print_component_tb", "vpr_fpga_spice_print_grid_tb",
    "vpr_fpga_spice_print_top_testbench", "vpr_fpga_spice_leakage_only",
    "vpr_fpga_spice_parasitic_net_estimation_off", "vpr_fpga_spice_testbench_load_extraction_off",
    "vpr_fpga_verilog", "vpr_fpga_verilog_include_timing",
    "vpr_fpga_verilog_include_signal_init", "vpr_fpga_verilog_print_autocheck_top_testbench",
    "vpr_fpga_verilog_formal_verification_top_netlist",
    "vpr_fpga_verilog_include_icarus_simulator",
    "vpr_fpga_verilog_print_user_defined_template",
    "vpr_fpga_verilog_print_report_timing_tcl", "vpr_fpga_verilog_print_sdc_pnr",
    "vpr_fpga_verilog_print_sdc_analysis", "vpr_fpga_verilog_print_top_tb",
    "vpr_fpga_verilog_print_input_blif_tb", "vpr_fpga_verilog_print_simulation_ini",
    "vpr_fpga_verilog_explicit_mapping", "vpr_fpga_bitstream_generator", "end_flow_with_test",
];

pub struct FlowArgs {
    pub arch_file: PathBuf,
    pub benchmarks: Vec<PathBuf>,
    pub top: String,
    pub fpga_flow: String,
    pub run_dir: PathBuf,
    pub shell_template: Option<PathBuf>,
    pub openfpga_arch_file: Option<PathBuf>,
    pub sim_setting: Option<PathBuf>,
    pub yosys_tmpl: Option<String>,
    pub ys_rewrite_tmpl: Option<String>,
    pub activity_file: Option<String>,
    pub base_verilog: Option<String>,
    pub power: bool,
    pub end_flow_with_test: bool,
    pub flow_config: Option<PathBuf>,
    pub default_tool_path: Option<PathBuf>,
    /// Известные argparse-флаги (--vpr_fpga_verilog и т.п.).
    pub flags: std::collections::BTreeSet<String>,
    /// Известные value-аргументы с непустым значением (--vpr_fpga_verilog_dir и т.п.).
    pub values: std::collections::BTreeSet<String>,
    /// OpenFPGAArgs: пары (--UNKNOWN_KEY, value) -> (UPPER, value).
    pub extra: Vec<(String, String)>,
}

fn parse_flow_args(cmds: &[String]) -> Result<FlowArgs, String> {
    let mut arch: Option<PathBuf> = None;
    let mut benchmarks: Vec<PathBuf> = Vec::new();
    let mut vals: std::collections::BTreeMap<String, String> = std::collections::BTreeMap::new();
    let mut flags: std::collections::BTreeSet<String> = std::collections::BTreeSet::new();
    let mut extra: Vec<(String, String)> = Vec::new();

    let mut it = cmds.iter().peekable();
    while let Some(tok) = it.next() {
        if let Some(key) = tok.strip_prefix("--") {
            let known_value = KNOWN_VALUE_ARGS.contains(&key);
            let known_flag = KNOWN_FLAG_ARGS.contains(&key);
            if known_flag {
                flags.insert(key.to_string());
                continue;
            }
            if known_value {
                // Известный value-arg: значение поглощается безусловно
                // (как в argparse).
                let value = it.next().cloned().unwrap_or_default();
                vals.insert(key.to_string(), value);
                continue;
            }
            // Неизвестный аргумент -> переменная шаблона (OpenFPGAArgs):
            // парный, если следующий токен не опция.
            let pair = match it.peek().map(|s| s.as_str()) {
                Some(v) if !v.starts_with("--") => it.next().cloned(),
                _ => None,
            };
            extra.push((key.to_uppercase(), pair.unwrap_or_default()));
        } else if arch.is_none() {
            arch = Some(PathBuf::from(tok));
        } else {
            benchmarks.push(PathBuf::from(tok));
        }
    }

    let get = |k: &str| vals.get(k).cloned();
    let top = get("top_module").unwrap_or_else(|| "top".into());
    let fpga_flow = get("fpga_flow").unwrap_or_else(|| "yosys_vpr".into());
    let run_dir: PathBuf = get("run_dir").map(PathBuf::from).unwrap_or_default();
    let shell_template = get("openfpga_shell_template").map(PathBuf::from);
    let openfpga_arch_file = get("openfpga_arch_file").map(PathBuf::from);
    let sim_setting = get("openfpga_sim_setting_file").map(PathBuf::from);
    let yosys_tmpl = get("yosys_tmpl").filter(|v| !v.is_empty());
    let ys_rewrite_tmpl = get("ys_rewrite_tmpl").filter(|v| !v.is_empty());
    let flow_config = get("flow_config").map(PathBuf::from);
    let values: std::collections::BTreeSet<String> = vals
        .iter()
        .filter(|(_, v)| !v.is_empty())
        .map(|(k, _)| k.clone())
        .collect();
    Ok(FlowArgs {
        arch_file: arch.ok_or("нет arch файла в аргументах job'а")?,
        benchmarks,
        top,
        fpga_flow,
        run_dir,
        shell_template,
        openfpga_arch_file,
        sim_setting,
        yosys_tmpl,
        ys_rewrite_tmpl,
        activity_file: get("activity_file"),
        base_verilog: get("base_verilog"),
        power: flags.contains("power"),
        end_flow_with_test: flags.contains("end_flow_with_test"),
        flow_config,
        default_tool_path: get("default_tool_path").map(PathBuf::from),
        flags,
        values,
        extra,
    })
}

/// Python string.Template.safe_substitute: $ID/${ID}, $$, неизвестное — как есть.
fn template_subst(tmpl: &str, mapping: &[(String, String)]) -> String {
    let mut out = String::with_capacity(tmpl.len());
    let chars: Vec<char> = tmpl.chars().collect();
    let mut i = 0;
    while i < chars.len() {
        if chars[i] != '$' {
            out.push(chars[i]);
            i += 1;
            continue;
        }
        if i + 1 < chars.len() && chars[i + 1] == '$' {
            out.push('$');
            i += 2;
            continue;
        }
        let (ident, next) = if i + 1 < chars.len() && chars[i + 1] == '{' {
            let end = chars[i + 2..]
                .iter()
                .position(|c| *c == '}')
                .map(|p| p + i + 2);
            match end {
                Some(e) => (chars[i + 2..e].iter().collect::<String>(), Some(e + 1)),
                None => {
                    out.push('$');
                    i += 1;
                    continue;
                }
            }
        } else {
            let mut e = i + 1;
            while e < chars.len() && (chars[e].is_alphanumeric() || chars[e] == '_') {
                e += 1;
            }
            if e == i + 1 {
                out.push('$');
                i += 1;
                continue;
            }
            (chars[i + 1..e].iter().collect::<String>(), Some(e))
        };
        if let Some(next) = next {
            if ident.chars().all(|c| c.is_alphanumeric() || c == '_') {
                if let Some((_, v)) = mapping.iter().find(|(k, _)| *k == ident) {
                    out.push_str(v);
                    i = next;
                    continue;
                }
            }
            out.push('$');
            if !ident.is_empty() {
                out.push('{');
                out.push_str(&ident);
                out.push('}');
            }
            i = next;
        }
    }
    out
}

fn shquote(s: &str) -> String {
    if s.is_empty() {
        "''".into()
    } else if s.chars().all(|c| c.is_alphanumeric() || "_-./,@%+:=".contains(c)) {
        s.to_string()
    } else {
        format!("'{}'", s.replace('\'', "'\\''"))
    }
}

/// Выполнение flow job'а (run_fpga_flow.py main).
pub fn execute(
    job_name: &str,
    cmds: &[String],
    fallback_tool_path: &Path,
    of_path: &Path,
    show_logs: bool,
    state: &crate::state::SharedState,
    run_rel: &str,
) -> Result<Vec<(String, Option<String>, bool)>, String> {
    let started = Instant::now();
    let of_path_str = of_path.to_string_lossy().into_owned();
    let mut args = parse_flow_args(cmds)?;

    // CAD-конф: default_tool_path + опциональный --flow_config.
    let tool_path = args
        .default_tool_path
        .clone()
        .unwrap_or_else(|| fallback_tool_path.to_path_buf());
    let mut cad_raw = std::fs::read_to_string(&tool_path)
        .map_err(|e| format!("нет {tool_path:?}: {e}"))?;
    if let Some(fc) = &args.flow_config {
        if let Ok(extra) = std::fs::read_to_string(fc) {
            cad_raw.push('\n');
            cad_raw.push_str(&extra);
        }
    }
    let mut cad = Ini::new();
    cad.sections.push(("PATH".to_string(), crate::task::seed_path_section(of_path)));
    {
        // TASK_DIR нужен для интерполяции значений секций task.conf.
        let task_dir = args
            .flow_config
            .as_ref()
            .and_then(|p| p.parent())
            .and_then(|p| p.parent())
            .map(|p| p.to_string_lossy().into_owned());
        if let Some(td) = task_dir {
            if let Some(seed) = cad.sections.iter_mut().find(|(n, _)| n == "PATH") {
                seed.1.push(("task_dir".into(), Some(td)));
            }
        }
    }
    let parsed = Ini::parse(&cad_raw);
    cad.sections.extend(parsed.sections);

    let valid = cad.get("FLOW_SCRIPT_CONFIG", "valid_flows").unwrap_or_default();
    if !valid.split(',').any(|f| f.trim() == args.fpga_flow) {
        return Err(format!("{} Flow not supported", args.fpga_flow));
    }

    // CMD_ARGUMENT_DEPENDANCY из flow_config.
    if let Some(opts) = cad.section("CMD_ARGUMENT_DEPENDANCY") {
        for (key, deps) in opts {
            let deps = deps.clone().unwrap_or_default();
            if deps.is_empty() {
                continue;
            }
            if arg_is_set(&args, key) {
                let ok = deps.split(',').any(|group| {
                    group.split('|').any(|d| arg_is_set(&args, d.trim()))
                });
                if !ok {
                    return Err(format!("'{key}' argument depends on ({deps}) arguments"));
                }
            }
        }
    }

    if args.power {
        return Err("power_analysis не поддерживается нативным раннером (ACE2 отсутствует в runtime-образе)".into());
    }

    if args.run_dir.as_os_str().is_empty() {
        args.run_dir = of_path.join("tmp");
    }
    prepare_run_dir(&mut args, &of_path_str)?;
    log(
        "INFO",
        job_name,
        &format!("Run directory : {}", args.run_dir.display()),
    );

    let yosys = cad.get("CAD_TOOLS_PATH", "yosys_path").unwrap_or_else(|| "yosys".into());
    let openfpga = cad
        .get("CAD_TOOLS_PATH", "openfpga_shell_path")
        .unwrap_or_else(|| "openfpga".into());
    let iverilog = cad.get("CAD_TOOLS_PATH", "iverilog_path").unwrap_or_else(|| "iverilog".into());

    let mut steps: Vec<(String, Option<String>, bool)> = Vec::new();

    if args.fpga_flow == "yosys_vpr" {
        log("INFO", job_name, "Running \"yosys_vpr\" Flow");
        let ys_params = ys_params(&args, &of_path_str);
        // Рендер yosys-шаблона (свой ys_tmpl или дефолтный из misc_dir).
        let ys_tmpl_path = args
            .yosys_tmpl
            .clone()
            .unwrap_or_else(|| format!("{}/ys_tmpl_yosys_vpr_flow.ys", cad.get("CAD_TOOLS_PATH", "misc_dir").unwrap_or_default()));
        let ys_text = std::fs::read_to_string(&ys_tmpl_path)
            .map_err(|e| format!("read yosys template {ys_tmpl_path}: {e}"))?;
        let rendered_ys = template_subst(&ys_text, &ys_params);
        state.add_doc(run_rel, "render:yosys", &rendered_ys);
        std::fs::write(args.run_dir.join("yosys.ys"), rendered_ys)
            .map_err(|e| format!("write yosys.ys: {e}"))?;
        run_step(job_name, &mut steps, "Run yosys", "yosys_output.log", &args.run_dir, &yosys, &["yosys.ys"], show_logs, state, run_rel)?;
        // blif/eblif после yosys
        let blif = args.run_dir.join(format!("{}.blif", args.top));
        let yosys_blif = args.run_dir.join(format!("{}_yosys_out.blif", args.top));
        let yosys_eblif = args.run_dir.join(format!("{}_yosys_out.eblif", args.top));
        if yosys_blif.is_file() {
            std::fs::copy(&yosys_blif, &blif).map_err(|e| format!("copy {yosys_blif:?}: {e}"))?;
        } else if yosys_eblif.is_file() {
            std::fs::copy(&yosys_eblif, &blif).map_err(|e| format!("copy {yosys_eblif:?}: {e}"))?;
        } else {
            return Err(format!(
                "Neither '{}' nor '{}' found after Yosys",
                yosys_blif.display(),
                yosys_eblif.display()
            ));
        }
        run_rewrite_verilog(job_name, &args, &ys_params, &yosys, &mut steps, show_logs, state, run_rel)?;
    } else if args.fpga_flow == "vpr_blif" {
        collect_files_for_vpr(&args)?;
    }

    if args.fpga_flow != "yosys" {
        log("INFO", job_name, "Running OpenFPGA Shell Engine ");
        let flow_params: Vec<(String, String)> =
            crate::ini::interpolated_section(&cad, "FLOW_PARAMETERS")
                .into_iter()
                .map(|(k, v)| (k.to_uppercase(), v.unwrap_or_default()))
                .collect();
        run_openfpga_shell(job_name, &args, &openfpga, &flow_params, &of_path_str, &mut steps, show_logs, state, run_rel)?;
        if args.end_flow_with_test {
            run_netlists_verification(job_name, &args, &iverilog, &mut steps, show_logs, state, run_rel)?;
        }
    }

    log(
        "INFO",
        job_name,
        &format!(
            "Openfpga_flow completed, Total Time Taken {} Sec ",
            started.elapsed().as_secs()
        ),
    );
    Ok(steps)
}

fn arg_is_set(args: &FlowArgs, key: &str) -> bool {
    if args.flags.contains(key) {
        return true;
    }
    if args.values.contains(key) {
        return true;
    }
    match key {
        "top_module" => !args.top.is_empty(),
        "fpga_flow" => !args.fpga_flow.is_empty(),
        "run_dir" => !args.run_dir.as_os_str().is_empty(),
        "openfpga_shell_template" => args.shell_template.is_some(),
        "openfpga_arch_file" => args.openfpga_arch_file.is_some(),
        "openfpga_sim_setting_file" => args.sim_setting.is_some(),
        "yosys_tmpl" => args.yosys_tmpl.is_some(),
        "ys_rewrite_tmpl" => args.ys_rewrite_tmpl.is_some(),
        "activity_file" => args.activity_file.is_some(),
        "base_verilog" => args.base_verilog.is_some(),
        "power" => args.power,
        "end_flow_with_test" => args.end_flow_with_test,
        _ => args.extra.iter().any(|(k, v)| k == &key.to_uppercase() && !v.is_empty()),
    }
}

/// prepare_run_directory: чистый run-каталог + копии arch/benchmark/шаблона.
/// Бенчмарки в args.benchmarks заменяются на копии в run_dir/benchmark.
fn prepare_run_dir(args: &mut FlowArgs, of_path: &str) -> Result<(), String> {
    let run_dir = args.run_dir.clone();
    if run_dir.is_dir() {
        std::fs::remove_dir_all(&run_dir).map_err(|e| format!("rmtree {run_dir:?}: {e}"))?;
    }
    std::fs::create_dir_all(&run_dir).map_err(|e| format!("mkdir {run_dir:?}: {e}"))?;

    std::fs::create_dir(run_dir.join("arch")).map_err(|e| e.to_string())?;
    copy_subst(&args.arch_file, &run_dir, of_path)?;
    if let Some(of_arch) = &args.openfpga_arch_file {
        copy_subst(of_arch, &run_dir, of_path)?;
    }

    if let Some(tmpl) = &args.shell_template {
        if !tmpl.is_file() {
            return Err(format!(
                "Provided openfpga_shell_template {} file not found",
                tmpl.display()
            ));
        }
        std::fs::copy(tmpl, run_dir.join(format!("{}_template.openfpga", args.top)))
            .map_err(|e| format!("copy shell template: {e}"))?;
    } else {
        return Err("openfpga_shell требует openfpga_shell_template".into());
    }

    std::fs::create_dir(run_dir.join("benchmark")).map_err(|e| e.to_string())?;
    let mut copied = Vec::new();
    for src in &args.benchmarks {
        let dst = run_dir.join("benchmark").join(src.file_name().ok_or("битая метка бенчмарка")?);
        std::fs::copy(src, &dst).map_err(|e| format!("copy benchmark {src:?}: {e}"))?;
        copied.push(dst);
    }
    args.benchmarks = copied;
    Ok(())
}

/// Копия с python-Template подстановкой ${PATH:...} значений (safe).
fn copy_subst(src: &Path, run_dir: &Path, of_path: &str) -> Result<(), String> {
    let text = std::fs::read_to_string(src).map_err(|e| format!("read {src:?}: {e}"))?;
    let mapping = vec![("OPENFPGA_PATH".to_string(), of_path.to_string())];
    let out = template_subst(&text, &mapping);
    let name = src.file_name().ok_or("битое имя arch")?;
    std::fs::write(run_dir.join("arch").join(name), out).map_err(|e| format!("write {name:?}: {e}"))
}

/// Переменные шаблонов yosys (create_yosys_params).
fn ys_params(args: &FlowArgs, of_path: &str) -> Vec<(String, String)> {
    let lut_size = extract_lut_size(&args.arch_file);
    match lut_size {
        Some(n) => log("INFO", "", &format!("Extracted lut_size size from arch XML = {n}")),
        None => log("WARNING", "", "Failed to extract lut_size from XML file"),
    }

    let mut params: Vec<(String, String)> = vec![("OPENFPGA_PATH".into(), of_path.to_string())];
    for (k, v) in &args.extra {
        if let Some(slot) = params.iter_mut().find(|(pk, _)| pk == k) {
            slot.1 = v.clone();
        } else {
            params.push((k.clone(), v.clone()));
        }
    }
    let quoted: Vec<String> = args
        .benchmarks
        .iter()
        .map(|p| shquote(&p.to_string_lossy()))
        .collect();
    set_or_default(&mut params, "VERILOG_FILES", &quoted.join(" "));
    set_or_default(&mut params, "READ_VERILOG_OPTIONS", "");
    set_or_default(&mut params, "TOP_MODULE", &args.top);
    set_or_default(&mut params, "LUT_SIZE", &lut_size.unwrap_or(4).to_string());
    set_or_default(&mut params, "OUTPUT_BLIF", &format!("{}_yosys_out.blif", args.top));
    set_or_default(&mut params, "OUTPUT_EBLIF", &format!("{}_yosys_out.eblif", args.top));
    set_or_default(&mut params, "OUTPUT_VERILOG", &format!("{}_output_verilog.v", args.top));
    params
}

fn set_or_default(vars: &mut Vec<(String, String)>, key: &str, default: &str) {
    if !vars.iter().any(|(k, _)| k == key) {
        vars.push((key.to_string(), default.to_string()));
    }
}

/// lut_size = max(num_pins) у <pb_type class="lut">.
fn extract_lut_size(arch: &Path) -> Option<i64> {
    let text = std::fs::read_to_string(arch).ok()?;
    let re_pb = Regex::new(r#"<pb_type\b[^>]*\bclass="lut"[^>]*>"#).ok()?;
    let re_pin = Regex::new(r#"<input\b[^>]*num_pins="(\d+)""#).ok()?;
    let re_close = Regex::new(r"</pb_type>").ok()?;
    let mut best: Option<i64> = None;
    for m in re_pb.find_iter(&text) {
        let rest = &text[m.end()..];
        let block_end = re_close.find(rest).map(|m| m.start()).unwrap_or(rest.len());
        if let Some(pin) = re_pin.captures(&rest[..block_end]) {
            let n: i64 = pin[1].parse().unwrap_or(0);
            best = Some(best.map_or(n, |b| b.max(n)));
        }
    }
    best
}

fn run_rewrite_verilog(
    job_name: &str,
    args: &FlowArgs,
    ys_params: &[(String, String)],
    yosys: &str,
    steps: &mut Vec<(String, Option<String>, bool)>,
    show_logs: bool,
    state: &crate::state::SharedState,
    run_rel: &str,
) -> Result<(), String> {
    match &args.ys_rewrite_tmpl {
        None => {
            let script = format!(
                "read_blif {}.blif; write_verilog {}_output_verilog.v",
                args.top, args.top
            );
            run_step(
                job_name,
                steps,
                "Yosys",
                "yosys_rewrite.log",
                &args.run_dir,
                yosys,
                &["-p", &script],
                show_logs,
                state,
                run_rel,
            )?;
        }
        Some(tmpls) => {
            for (idx, t) in tmpls.split(';').enumerate() {
                let text = std::fs::read_to_string(t.trim())
                    .map_err(|e| format!("read rewrite template {t}: {e}"))?;
                let rendered = template_subst(&text, ys_params);
                let ys_file = format!("yosys_rewrite_{idx}.ys");
                std::fs::write(args.run_dir.join(&ys_file), rendered).map_err(|e| e.to_string())?;
                let logname = format!("yosys_rewrite_output_{idx}.log");
                run_step(job_name, steps, "Run yosys", &logname, &args.run_dir, yosys, &[&ys_file], show_logs, state, run_rel)?;
            }
        }
    }
    Ok(())
}

/// run_openfpga_shell: рендер <top>_run.openfpga + запуск openfpga -batch -f.
fn run_openfpga_shell(
    job_name: &str,
    args: &FlowArgs,
    openfpga: &str,
    flow_params: &[(String, String)],
    of_path: &str,
    steps: &mut Vec<(String, Option<String>, bool)>,
    show_logs: bool,
    state: &crate::state::SharedState,
    run_rel: &str,
) -> Result<(), String> {
    let mut vars: Vec<(String, String)> = vec![
        ("OPENFPGA_PATH".into(), of_path.to_string()),
        ("TOP_MODULE".into(), args.top.clone()),
        (
            "VPR_ARCH_FILE".into(),
            arch_copy(&args.run_dir, &args.arch_file),
        ),
        (
            "OPENFPGA_ARCH_FILE".into(),
            arch_copy(&args.run_dir, args.openfpga_arch_file.as_deref().unwrap_or(&args.arch_file)),
        ),
    ];
    if let Some(sim) = &args.sim_setting {
        vars.push(("OPENFPGA_SIM_SETTING_FILE".into(), sim.to_string_lossy().into_owned()));
    }
    vars.push(("VPR_TESTBENCH_BLIF".into(), args.run_dir.join(format!("{}.blif", args.top)).to_string_lossy().into_owned()));
    vars.push(("ACTIVITY_FILE".into(), args.run_dir.join(format!("{}_ace_out.act", args.top)).to_string_lossy().into_owned()));
    vars.push((
        "REFERENCE_VERILOG_TESTBENCH".into(),
        args.run_dir.join(format!("{}_output_verilog.v", args.top)).to_string_lossy().into_owned(),
    ));
    for (k, v) in &args.extra {
        if let Some(slot) = vars.iter_mut().find(|(vk, _)| vk == k) {
            slot.1 = v.clone();
        } else {
            vars.push((k.clone(), v.clone()));
        }
    }
    // [FLOW_PARAMETERS] из task.conf -> переменные шаблона (VPR_ROUTE_CHAN_WIDTH и т.п.)
    for (k, v) in flow_params {
        if !vars.iter().any(|(vk, _)| vk == k) {
            vars.push((k.clone(), v.clone()));
        }
    }
    // eblif-режим (--circuit_format eblif)
    let eblif_mode = vars
        .iter()
        .find(|(k, _)| k == "OPENFPGA_VPR_CIRCUIT_FORMAT")
        .map(|(_, v)| v == "eblif")
        .unwrap_or(false);
    if eblif_mode {
        let eblif = args.run_dir.join(format!("{}_yosys_out.eblif", args.top));
        if eblif.is_file() {
            if let Some(slot) = vars.iter_mut().find(|(k, _)| k == "VPR_TESTBENCH_BLIF") {
                slot.1 = eblif.to_string_lossy().into_owned();
            }
        }
    }
    if !vars.iter().any(|(k, _)| k == "OPENFPGA_WRITE_MIF_FILE") {
        vars.push(("OPENFPGA_WRITE_MIF_FILE".into(), "ram_mif.mem".into()));
    }

    let tmpl_name = format!("{}_template.openfpga", args.top);
    let text = std::fs::read_to_string(args.run_dir.join(&tmpl_name))
        .map_err(|e| format!("read {tmpl_name}: {e}"))?;
    let script_name = format!("{}_run.openfpga", args.top);
    let rendered = template_subst(&text, &vars);
    state.add_doc(run_rel, "render:openfpga-shell", &rendered);
    std::fs::write(args.run_dir.join(&script_name), rendered)
        .map_err(|e| format!("write {script_name}: {e}"))?;

    run_step(
        job_name,
        steps,
        "OpenFPGA Shell Run",
        "openfpgashell.log",
        &args.run_dir,
        openfpga,
        &["-batch", "-f", &script_name],
        show_logs,
        state,
        run_rel,
    )?;
    extract_vpr_stats(job_name, &args.run_dir, "openfpgashell.log", "vpr_stat", "DEFAULT_PARSE_RESULT_VPR", of_path)?;
    Ok(())
}

fn arch_copy(run_dir: &Path, src: &Path) -> String {
    let name = src
        .file_name()
        .map(|n| n.to_string_lossy().into_owned())
        .unwrap_or_default();
    run_dir.join("arch").join(name).to_string_lossy().into_owned()
}

/// extract_vpr_stats: regex'ы из DEFAULT_PARSE_RESULT_* -> vpr_stat.result.
fn extract_vpr_stats(
    job_name: &str,
    run_dir: &Path,
    logfile: &str,
    out_prefix: &str,
    section: &str,
    of_path: &str,
) -> Result<(), String> {
    let conf_path = PathBuf::from(of_path).join("openfpga_flow/misc/fpgaflow_default_tool_path.conf");
    let conf_text = std::fs::read_to_string(&conf_path)
        .map_err(|e| format!("read {conf_path:?}: {e}"))?;
    let conf = Ini::parse(&conf_text);
    let log_text = std::fs::read_to_string(run_dir.join(logfile)).unwrap_or_default();

    let mut results: Vec<(String, String)> = Vec::new();
    if let Some(opts) = conf.section(section) {
        for (name, spec) in opts {
            let spec = spec.clone().unwrap_or_default();
            let Some((regex_s, func)) = spec.split_once(',') else {
                continue;
            };
            let re = match Regex::new(regex_s.trim().trim_matches('"')) {
                Ok(r) => r,
                Err(e) => {
                    log("WARNING", job_name, &format!("bad regex for {name}: {e}"));
                    continue;
                }
            };
            let Some(cap) = re.captures_iter(&log_text).last() else {
                continue;
            };
            let value = match func.trim() {
                "int" | "float" | "str" => cap.get(1).map(|m| m.as_str().to_string()).unwrap_or_default(),
                "scientific" => {
                    let num = cap.get(1).map(|m| m.as_str()).unwrap_or("0");
                    let unit = cap.get(2).map(|m| m.as_str()).unwrap_or("");
                    let mult = match unit {
                        "m" => 1e-3,
                        "u" => 1e-6,
                        "n" => 1e-9,
                        "K" => 1e3,
                        "M" => 1e6,
                        "G" => 1e9,
                        _ => 1.0,
                    };
                    num.parse::<f64>()
                        .map(|v| format!("{}", v * mult))
                        .unwrap_or_else(|_| num.to_string())
                }
                other => {
                    log("WARNING", job_name, &format!("filter {other:?} не поддержан — raw строка"));
                    cap.get(1).map(|m| m.as_str().to_string()).unwrap_or_default()
                }
            };
            results.push((name.clone(), value));
        }
    }

    let mut out = String::from("[RESULTS]\n");
    for (k, v) in &results {
        out.push_str(&format!("{k} = {v}\n"));
    }
    let out_name = format!("{out_prefix}.result");
    std::fs::write(run_dir.join(&out_name), out).map_err(|e| format!("write {out_name}: {e}"))?;
    log(
        "INFO",
        job_name,
        &format!("vpr result extracted in file {out_name}"),
    );
    Ok(())
}

fn collect_files_for_vpr(args: &FlowArgs) -> Result<(), String> {
    if args.benchmarks.len() > 1 {
        return Err("Expecting Single Benchmark Blif file.".into());
    }
    let blif = args.benchmarks.first().ok_or("Provided Blif file not found")?;
    std::fs::copy(blif, args.run_dir.join(format!("{}.blif", args.top))).map_err(|e| e.to_string())?;
    if let Some(act) = &args.activity_file {
        if Path::new(act).is_file() {
            std::fs::copy(act, args.run_dir.join(format!("{}_ace_out.act", args.top)))
                .map_err(|e| e.to_string())?;
        }
    }
    let base = args.base_verilog.as_ref().ok_or("Provided Base Verilog File not found")?;
    std::fs::copy(base, args.run_dir.join(format!("{}_output_verilog.v", args.top)))
        .map_err(|e| e.to_string())?;
    Ok(())
}

fn run_netlists_verification(
    job_name: &str,
    args: &FlowArgs,
    iverilog: &str,
    steps: &mut Vec<(String, Option<String>, bool)>,
    show_logs: bool,
    state: &crate::state::SharedState,
    run_rel: &str,
) -> Result<(), String> {
    let compiled = format!("compiled_{}", args.top);
    let include = format!("./SRC/{}_include_netlists.v", args.top);
    let tb = if args
        .extra
        .iter()
        .any(|(k, _)| k == "VPR_FPGA_VERILOG_FORMAL_VERIFICATION_TOP_NETLIST")
    {
        format!("{}_top_formal_verification_random_tb", args.top)
    } else {
        format!("{}_autocheck_top_tb", args.top)
    };
    run_step(
        job_name,
        steps,
        "iverilog_verification",
        "iverilog_output.txt",
        &args.run_dir,
        iverilog,
        &["-o", &compiled, &include, "-s", &tb, "-I", "./SRC"],
        show_logs,
        state,
        run_rel,
    )?;
    let vvp_out = "vvp_sim_output.txt";
    run_step(job_name, steps, "vvp_verification", vvp_out, &args.run_dir, "vvp", &[&compiled], show_logs, state, run_rel)?;
    let output = std::fs::read_to_string(args.run_dir.join(vvp_out)).unwrap_or_default();
    if !output.contains("Succeed") {
        return Err("Failed to run VVP verification".into());
    }
    log("INFO", job_name, "VVP Simulation Successful");
    Ok(())
}

/// run_command: запуск шага с cwd = run-каталог job'а и записью лога.
#[allow(clippy::too_many_arguments)]
fn run_step(
    job_name: &str,
    steps: &mut Vec<(String, Option<String>, bool)>,
    task: &str,
    logfile: &str,
    run_dir: &Path,
    program: &str,
    cmd_args: &[&str],
    show_logs: bool,
    state: &crate::state::SharedState,
    run_rel: &str,
) -> Result<(), String> {
    log("INFO", job_name, &format!("Launching {task} "));
    let mut cmd = Command::new(program);
    cmd.args(cmd_args).current_dir(run_dir);
    let output = cmd.output().map_err(|e| format!("Failed to run {task} task: {e}"))?;

    let mut text = format!("{} {}\n", program, cmd_args.join(" "));
    text.push_str(&String::from_utf8_lossy(&output.stdout));
    text.push_str(&String::from_utf8_lossy(&output.stderr));
    text.push_str(&output.status.code().unwrap_or(-1).to_string());
    text.push('\n');
    if show_logs {
        print!("{text}");
        let _ = std::io::stdout().flush();
    }
    if let Err(e) = std::fs::write(run_dir.join(logfile), &text) {
        return Err(format!("write {logfile}: {e}"));
    }

    let ok = output.status.success();
    state.add_edge(run_rel, job_name, task, "step");
    steps.push((task.to_string(), Some(logfile.to_string()), ok));
    if !ok {
        for line in text.lines() {
            let low = line.to_lowercase();
            if low.contains("error") || low.contains("what()") {
                log("ERROR", job_name, &format!("-->>{line}"));
            }
        }
        return Err(format!("Failed to run {task} task"));
    }
    log("INFO", job_name, &format!("{task} is written in file {logfile}"));
    Ok(())
}
