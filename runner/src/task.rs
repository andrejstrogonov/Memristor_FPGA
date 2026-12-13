//! Генерация списка раннеров (job'ов) из config/task.conf — порт
//! generate_each_task_actions()/create_run_command() из
//! openfpga_flow/scripts/run_fpga_task.py (OpenFPGA d8714f067).

use std::collections::BTreeSet;
use std::path::{Path, PathBuf};

use crate::ini::{interpolated_section, lookup, Ini};

#[derive(Clone)]
pub struct Job {
    /// Метка вида `00_<top_module>_<label>` (имя потока/лога).
    pub name: String,
    /// Абсолютный каталог раннера: <run_dir>/<arch>/<top>/<label>.
    pub run_dir: PathBuf,
    /// Аргументы flow-скрипта (без интерпретатора и пути к нему).
    pub commands: Vec<String>,
}

#[allow(dead_code)]
pub struct TaskPlan {
    pub jobs: Vec<Job>,
    pub arch_count: usize,
    pub bench_count: usize,
    pub script_sections: usize,
}

/// Секция PATH из script_env_vars run_fpga_task.py (значения с ${PATH:...}
/// интерпретируются лениво, поэтому хранятся как есть). Ключи — в нижнем
/// регистре: configparser приводит ключи к нижнему при чтении.
pub fn seed_path_section(of_path: &Path) -> Vec<(String, Option<String>)> {
    let tpl = |v: &str| format!("${{PATH:OPENFPGA_PATH}}/{v}");
    vec![
        (
            "openfpga_flow_path".to_string(),
            Some(of_path.join("openfpga_flow/scripts").to_string_lossy().into_owned()),
        ),
        ("vpr_arch_path".to_string(), Some(tpl("openfpga_flow/vpr_arch"))),
        ("of_arch_path".to_string(), Some(tpl("openfpga_flow/openfpga_arch"))),
        (
            "openfpga_shellscript_path".to_string(),
            Some(tpl("openfpga_flow/OpenFPGAShellScripts")),
        ),
        ("bench_path".to_string(), Some(tpl("openfpga_flow/benchmarks"))),
        ("tech_path".to_string(), Some(tpl("openfpga_flow/tech"))),
        ("spicenetlist_path".to_string(), Some(tpl("SpiceNetlists"))),
        ("verilog_path".to_string(), Some(tpl("VerilogNetlists"))),
        (
            "openfpga_path".to_string(),
            Some(of_path.to_string_lossy().into_owned()),
        ),
    ]
}

/// Разрешение каталога задачи: локальный путь, абсолютный или
/// <task_dir из run_fpga_task.conf> (три варианта upstream).
pub fn resolve_task_dir(parts: &[String], repo_task_dir: &str) -> Result<PathBuf, String> {
    let local: PathBuf = parts.iter().fold(PathBuf::new(), |p, x| p.join(x));
    if local.is_dir() {
        return Ok(local);
    }
    let abs = Path::new("/").join(&local);
    if abs.is_dir() {
        return Ok(abs);
    }
    let repo: PathBuf = parts
        .iter()
        .fold(PathBuf::from(repo_task_dir), |p, x| p.join(x));
    if repo.is_dir() {
        return Ok(repo);
    }
    Err(format!(
        "Task directory not found locally at [{}], absolutely at [{}] or in OpenFPGA task dir [{}]",
        local.display(),
        abs.display(),
        repo.display()
    ))
}

/// Каталоги run* в каталоге задачи: (имя, int(последних 3 символов)).
fn existing_run_dirs(task_dir: &Path) -> Vec<(String, i64)> {
    let mut out = Vec::new();
    if let Ok(rd) = std::fs::read_dir(task_dir) {
        for e in rd.flatten() {
            let name = e.file_name().to_string_lossy().into_owned();
            if name.starts_with("run")
                && name.chars().last().is_some_and(|c| c.is_ascii_digit())
                && name.chars().count() >= 3
            {
                let tail: String = name.chars().rev().take(3).collect::<Vec<_>>().into_iter().rev().collect();
                if let Ok(n) = tail.parse::<i64>() {
                    out.push((name, n));
                }
            }
        }
    }
    out
}

/// --remove_run_dir all | <int[,int...]> | <min>-<max>
pub fn remove_run_dirs(task_dir: &Path, arg: &str) {
    let runs = existing_run_dirs(task_dir);
    let mut targets: Vec<String> = Vec::new();
    if arg.eq_ignore_ascii_case("all") {
        targets.extend(runs.into_iter().map(|(n, _)| n));
    } else if let Some((a, b)) = arg.split_once('-') {
        if let (Ok(min), Ok(max)) = (a.trim().parse::<i64>(), b.trim().parse::<i64>()) {
            targets.extend(
                runs.into_iter()
                    .filter(|(_, n)| *n >= min && *n <= max)
                    .map(|(name, _)| name),
            );
        }
    } else if arg.contains(',') {
        for part in arg.split(',') {
            if let Ok(n) = part.trim().parse::<i64>() {
                targets.push(format!("run{n:03}"));
            }
        }
    } else {
        eprintln!("ERROR (MainThread) - Unknow argument to --remove_run_dir");
        return;
    }
    let latest = task_dir.join("latest");
    for name in &targets {
        println!("INFO (MainThread) - Removing run_dir {}", name);
        if std::fs::read_link(&latest)
            .map(|t| t.to_string_lossy().ends_with(name.as_str()))
            .unwrap_or(false)
        {
            let _ = std::fs::remove_file(&latest);
        }
        let _ = std::fs::remove_dir_all(task_dir.join(name));
    }
}

/// Создание run%03d и symlink latest (run_fpga_task.py: curr_run_dir).
pub fn create_run_dir(task_dir: &Path) -> Result<PathBuf, String> {
    let next = existing_run_dirs(task_dir)
        .into_iter()
        .map(|(_, n)| n)
        .max()
        .unwrap_or(0)
        + 1;
    let run_dir = task_dir.join(format!("run{next:03}"));
    std::fs::create_dir(&run_dir).map_err(|e| format!("Failed to create {run_dir:?}: {e}"))?;
    let link = task_dir.join("latest");
    if link.symlink_metadata().is_ok() {
        let is_symlink = link
            .symlink_metadata()
            .map(|m| m.file_type().is_symlink())
            .unwrap_or(false);
        if link.is_dir() && !is_symlink {
            return Err("'latest' существует и является каталогом (см. RUN_GUIDE §7)".into());
        }
        let _ = std::fs::remove_file(&link);
    }
    let target = run_dir.file_name().unwrap().to_string_lossy().into_owned();
    if let Err(e) = symlink_relative(&target, &link) {
        eprintln!("WARN (MainThread) - symlink latest не создан: {e}");
    }
    Ok(run_dir)
}

#[cfg(unix)]
fn symlink_relative(target: &str, link: &Path) -> std::io::Result<()> {
    std::os::unix::fs::symlink(target, link)
}

#[cfg(windows)]
fn symlink_relative(target: &str, link: &Path) -> std::io::Result<()> {
    std::os::windows::fs::symlink_dir(target, link)
}

/// Упрощённый glob: поддержка `*`, `?` и `[...]`, как в task.conf.
fn glob_simple(pattern: &str) -> Vec<String> {
    if !pattern.contains(['*', '?', '[']) {
        return if Path::new(pattern).exists() {
            vec![pattern.to_string()]
        } else {
            Vec::new()
        };
    }
    let (dir, pat) = match pattern.rfind(['/', '\\']) {
        Some(pos) => (&pattern[..pos], &pattern[pos + 1..]),
        None => (".", pattern),
    };
    let mut out = Vec::new();
    if let Ok(rd) = std::fs::read_dir(dir) {
        for e in rd.flatten() {
            let name = e.file_name().to_string_lossy().into_owned();
            if fnmatch_lite(&pat.to_lowercase(), &name.to_lowercase()) {
                out.push(e.path().to_string_lossy().into_owned());
            }
        }
    }
    out.sort();
    out
}

fn fnmatch_lite(pattern: &str, name: &str) -> bool {
    fn inner(p: &[u8], n: &[u8]) -> bool {
        if p.is_empty() {
            return n.is_empty();
        }
        match p[0] {
            b'*' => (0..=n.len()).any(|i| inner(&p[1..], &n[i..])),
            b'?' => !n.is_empty() && inner(&p[1..], &n[1..]),
            b'[' => {
                if n.is_empty() {
                    return false;
                }
                let close = match p[1..].iter().position(|&c| c == b']') {
                    Some(i) => i + 1,
                    None => return p[0] == n[0] && inner(&p[1..], &n[1..]),
                };
                let set = &p[1..close - 1];
                set.contains(&n[0]) && inner(&p[close..], &n[1..])
            }
            c => !n.is_empty() && n[0] == c && inner(&p[1..], &n[1..]),
        }
    }
    inner(pattern.as_bytes(), name.as_bytes())
}

const YOSYS_PARAMS: &[&str] = &[
    "read_verilog_options",
    "yosys_args",
    "yosys_adder_map_verilog",
    "yosys_bram_map_rules",
    "yosys_bram_map_verilog",
    "yosys_cell_sim_verilog",
    "yosys_cell_sim_systemverilog",
    "yosys_cell_sim_vhdl",
    "yosys_blackbox_modules",
    "yosys_dff_map_verilog",
    "yosys_dsp_map_parameters",
    "yosys_dsp_map_verilog",
    "verific_verilog_standard",
    "verific_systemverilog_standard",
    "verific_vhdl_standard",
    "verific_include_dir",
    "verific_library_dir",
    "verific_search_lib",
];

struct Bench {
    files: Vec<String>,
    top_module: String,
    ys_script: Option<String>,
    ys_rewrite_script: Option<String>,
    bench_variable: Vec<String>,
}

/// Полная генерация job'ов: чтение task.conf + комбинации arch × bench × label.
#[allow(clippy::too_many_arguments)]
pub fn generate_jobs(
    task_dir: &Path,
    run_dir: &Path,
    task_name: &str,
    conf_file: &Path,
    of_path: &Path,
    default_tool_path: &Path,
    debug: bool,
    bench_filter: &[String],
    profile: Option<&str>,
) -> Result<TaskPlan, String> {
    let raw = std::fs::read_to_string(conf_file)
        .map_err(|e| format!("Missing configuration file {conf_file:?}: {e}"))?;

    let mut ini = Ini::new();
    ini.sections.push(("PATH".to_string(), seed_path_section(of_path)));
    {
        let seed = ini
            .sections
            .iter_mut()
            .find(|(n, _)| n == "PATH")
            .expect("PATH seed");
        seed.1.push(("task_name".into(), Some(task_name.to_string())));
        seed.1.push((
            "task_dir".into(),
            Some(task_dir.to_string_lossy().into_owned()),
        ));
    }
    let parsed = Ini::parse(&raw);
    ini.sections.extend(parsed.sections);

    for req in ["GENERAL", "BENCHMARKS", "ARCHITECTURES"] {
        if !ini.has_section(req) {
            return Err(format!("Missing sections {req} in task configuration"));
        }
    }

    let archfile_list: Vec<String> =
        crate::ini::interpolated_section(&ini, "ARCHITECTURES")
            .into_iter()
            .map(|(_, v)| v.unwrap_or_default())
            .collect();
    for arch in &archfile_list {
        if !Path::new(arch).is_file() {
            return Err(format!("Architecture file not found: {arch}"));
        }
    }
    if archfile_list.len() != archfile_list.iter().collect::<BTreeSet<_>>().len() {
        return Err("Found duplicate architectures in config file".into());
    }

    println!(
        "INFO (MainThread) - Running \"{}\" flow",
        lookup(&interpolated_section(&ini, "GENERAL"), "fpga_flow").unwrap_or_else(|| "yosys_vpr".into())
    );

    // ---- benchmarks ----
    let synth = interpolated_section(&ini, "SYNTHESIS_PARAM");
    let general = interpolated_section(&ini, "GENERAL");
    let mut benchmarks: Vec<Bench> = Vec::new();
    let bench_section: Vec<(String, Option<String>)> =
        crate::ini::interpolated_section(&ini, "BENCHMARKS");

    // Профиль верификации: [PROFILES] <name> = bench0,bench3
    // (например, verify_cells_icarus — малые сетки, verify_fabric_verilator — крупные).
    let mut profile_filter: Vec<String> = bench_filter.to_vec();
    let mut profile_template: Option<String> = None;
    if let Some(p) = profile {
        let profiles = crate::ini::interpolated_section(&ini, "PROFILES");
        let list = lookup(&profiles, p)
            .filter(|v| !v.trim().is_empty())
            .ok_or_else(|| format!("профиль '{p}' не найден в [PROFILES]"))?;
        profile_filter = list
            .split(',')
            .map(str::trim)
            .map(str::to_string)
            .filter(|s| !s.is_empty())
            .collect();
        let shell_section = crate::ini::interpolated_section(&ini, "OpenFPGA_SHELL");
        profile_template =
            lookup(&shell_section, &format!("openfpga_shell_template_{p}"));
    }
    let bench_filter: &[String] = &profile_filter;

    for (bench_name, bench_value) in &bench_section {
        // --benchmarks bench0,bench2 | counterup16 | all
        if !bench_filter.is_empty() {
            let top = match lookup(&synth, &format!("{bench_name}_top")) {
                Some(t) => t,
                None => bench_name.clone(),
            };
            let keep = bench_filter
                .iter()
                .any(|f| f.eq_ignore_ascii_case(bench_name) || f.eq_ignore_ascii_case(&top));
            if !keep {
                continue;
            }
        }
        let mut files = Vec::new();
        for eachpath in bench_value.clone().unwrap_or_default().split(',') {
            let found = glob_simple(eachpath.trim());
            if found.is_empty() {
                return Err(format!("No files added benchmark {bench_name} with path {eachpath}"));
            }
            files.extend(found);
        }

        let ys_for_task_common = lookup(&synth, "bench_yosys_common");
        let ys_rewrite_common = lookup(&synth, "bench_yosys_rewrite_common");

        let mut bench_variable = Vec::new();
        let prefix = format!("{bench_name}_");
        for (k, v) in &synth {
            if k.contains(bench_name.as_str()) {
                let key = k.replace(&prefix, "").to_uppercase();
                bench_variable.push(format!("--{key}"));
                if let Some(v) = v {
                    bench_variable.push(v.clone());
                }
            }
        }
        for param in YOSYS_PARAMS {
            if let Some(v) = lookup(&synth, &format!("bench_{param}_common")) {
                if !v.is_empty() && !bench_variable.iter().any(|s| s == param) {
                    bench_variable.push(format!("--{}", param.to_uppercase()));
                    bench_variable.push(v);
                }
            }
        }

        benchmarks.push(Bench {
            top_module: lookup(&synth, &format!("{bench_name}_top")).unwrap_or_else(|| "top".into()),
            ys_script: lookup(&synth, &format!("{bench_name}_yosys")).or(ys_for_task_common),
            ys_rewrite_script: lookup(&synth, &format!("{bench_name}_yosys_rewrite"))
                .or(ys_rewrite_common),
            files,
            bench_variable,
        });
    }

    // ---- script params (секции *SCRIPT_PARAM*) ----
    let script_sections: Vec<(String, Vec<(String, Option<String>)>)> = ini
        .sections
        .iter()
        .filter(|(n, _)| n.contains("SCRIPT_PARAM"))
        .map(|(n, opts)| {
            (
                n.clone(),
                opts.iter()
                    .map(|(k, v)| {
                        let v = v
                            .as_ref()
                            .map(|raw| ini.interpolate(n, raw, 0).unwrap_or_else(|_| raw.clone()));
                        (k.clone(), v)
                    })
                    .collect(),
            )
        })
        .collect();
    let mut script_para_list: Vec<(String, Vec<String>)> = Vec::new();
    for (name, opts) in &script_sections {
        let mut command = Vec::new();
        for (k, v) in opts {
            match v {
                Some(val) if !val.is_empty() => {
                    command.push(format!("--{k}"));
                    command.push(val.clone());
                }
                _ => command.push(format!("--{k}")),
            }
        }
        let label = name.replace("SCRIPT_PARAM", "");
        let label = if label.is_empty() {
            "Common".to_string()
        } else {
            label[1..].to_string()
        };
        script_para_list.push((label, command));
    }

    println!(
        "INFO (MainThread) - Found {} Architectures {} Benchmarks & {} Script Parameters",
        archfile_list.len(),
        benchmarks.len(),
        script_sections.len()
    );

    // ---- комбинации arch × bench × label ----
    let dup_tops = benchmarks.iter().any(|b| {
        benchmarks
            .iter()
            .filter(|x| x.top_module == b.top_module)
            .count()
            > 1
    });

    let run_engine_openfpga_shell =
        lookup(&general, "run_engine").as_deref() == Some("openfpga_shell");
    let mut shell_opts: Vec<(String, Option<String>)> =
        crate::ini::interpolated_section(&ini, "OpenFPGA_SHELL");
    if let Some(t) = profile_template {
        for (k, v) in shell_opts.iter_mut() {
            if k == "openfpga_shell_template" {
                *v = Some(t.clone());
            }
        }
    }
    let fpga_flow = lookup(&general, "fpga_flow").unwrap_or_default();
    let power_analysis = ini.get_bool("GENERAL", "power_analysis");
    let spice_output = ini.get_bool("GENERAL", "spice_output");
    let verilog_output = ini.get_bool("GENERAL", "verilog_output");
    let power_tech = lookup(&general, "power_tech_file").unwrap_or_default();

    let mut jobs = Vec::new();
    for (bi, bench) in benchmarks.iter().enumerate() {
        for arch in &archfile_list {
            for (label, param) in &script_para_list {
                let dir_top = if dup_tops {
                    format!("bench{bi}_{}", bench.top_module)
                } else {
                    bench.top_module.clone()
                };
                let arch_stem = Path::new(arch)
                    .file_name()
                    .map(|f| f.to_string_lossy().replace(".xml", ""))
                    .unwrap_or_default();
                let job_dir = run_dir.join(&arch_stem).join(&dir_top).join(label);
                std::fs::create_dir_all(&job_dir)
                    .map_err(|e| format!("Failed to create {job_dir:?}: {e}"))?;

                let mut command = vec![arch.clone()];
                command.extend(bench.files.iter().cloned());
                command.extend(["--top_module".into(), bench.top_module.clone()]);
                command.extend(["--run_dir".into(), job_dir.to_string_lossy().into_owned()]);
                if !fpga_flow.is_empty() {
                    command.extend(["--fpga_flow".into(), fpga_flow.clone()]);
                }
                if run_engine_openfpga_shell {
                    for (k, v) in &shell_opts {
                        command.push(format!("--{k}"));
                        command.push(v.clone().unwrap_or_default());
                    }
                }
                if let Some(ys) = &bench.ys_script {
                    command.extend(["--yosys_tmpl".into(), ys.clone()]);
                }
                if let Some(ys) = &bench.ys_rewrite_script {
                    command.extend(["--ys_rewrite_tmpl".into(), ys.clone()]);
                }
                if power_analysis {
                    command.push("--power".into());
                    command.extend(["--power_tech".into(), power_tech.clone()]);
                }
                if spice_output {
                    command.push("--vpr_fpga_spice".into());
                }
                if verilog_output {
                    command.push("--vpr_fpga_verilog".into());
                    command.extend([
                        "--vpr_fpga_verilog_dir".into(),
                        job_dir.to_string_lossy().into_owned(),
                    ]);
                    command.push("--vpr_fpga_x2p_rename_illegal_port".into());
                }
                command.extend(param.iter().cloned());
                if debug {
                    command.push("--debug".into());
                }
                command.extend(["--flow_config".into(), conf_file.to_string_lossy().into_owned()]);
                command.extend([
                    "--default_tool_path".into(),
                    default_tool_path.to_string_lossy().into_owned(),
                ]);
                command.extend(bench.bench_variable.iter().cloned());

                jobs.push(Job {
                    name: format!("{:02}_{}_{}", bi, bench.top_module, label),
                    run_dir: job_dir,
                    commands: command,
                });
            }
        }
    }
    println!("INFO (MainThread) - Created total {} jobs", jobs.len());

    Ok(TaskPlan {
        jobs,
        arch_count: archfile_list.len(),
        bench_count: benchmarks.len(),
        script_sections: script_sections.len(),
    })
}
