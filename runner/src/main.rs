//! ofrunner — Rust-замена запускатора раннеров OpenFPGA
//! (openfpga_flow/scripts/run_fpga_task.py, d8714f067).
//!
//! Отличия от upstream:
//!   * все job'ы запускаются параллельно (--maxthreads N ограничивает пул);
//!   * результат каждого job'а мержится в task_result.csv и metrics-файл
//!     сразу по завершении, а не в конце прогона;
//!   * инкрементальный режим: job'ы с неизменными входами (fingerprint по
//!     командной строке + содержимому arch/benchmark/task.conf) выполняются
//!     без полного прогона — артефакты берутся из кэша прошлых прогонов;
//!   * состояние, кэш, граф и документы — в SQLite (.ofrunner/state.db)
//!     плюс in-memory набор данных для мгновенной отладки (--dump-state);
//!   * --metrics-dir <DIR> пишет ofrunner.prom для node-exporter/Grafana.

mod cache;
mod exec;
mod flow;
mod hash;
mod ini;
mod metrics;
mod results;
mod state;
mod task;

use std::path::{Path, PathBuf};
use std::sync::Arc;

use exec::{log, ExecCtx};
use ini::Ini;
use results::ResultsMerger;
use state::SharedState;
use task::{create_run_dir, generate_jobs, remove_run_dirs, resolve_task_dir, seed_path_section};

const USAGE: &str = "\
ofrunner — запуск раннеров задачи OpenFPGA (порт run_fpga_task.py на Rust)

USAGE:
    ofrunner <task>... [OPTIONS]

ARGS:
    <task>...                Путь к задаче (каталогу с config/task.conf)

OPTIONS:
    --maxthreads <N>         Ограничить параллелизм N потоками (по умолчанию — все job'ы параллельно)
    --remove_run_dir <SPEC>  Удалить прогоны: all | <int[,int...]> | <min>-<max>
    --config <FILE>          Использовать FILE вместо config/task.conf
    --test_run               Не выполнять flow: показать сгенерированные команды
    --debug                  Отладочный режим (в т.ч. дамп графа в конце)
    --continue_on_fail       Не прерывать остальные job'ы при падении
    --show_thread_logs       Печатать вывод раннеров в консоль
    --default_tool_path <F>  Путь к fpgaflow_default_tool_path.conf
    --metrics-dir <DIR>      Каталог для ofrunner.prom (Prometheus textfile)
    --no-cache               Не пропускать job'ы по кэшу прошлых прогонов
    --force                  Игнорировать кэш и перезаписать его заново
    --benchmarks <list>      Выборка бенчмарков: bench0,bench1 (или имена top-модулей)
    --profile <name>         Профиль верификации из [PROFILES] task.conf
                             (verify_cells_icarus | verify_fabric_verilator)
    --dump-state             Напечатать отладочное состояние (SQLite+граф)
    -h, --help               Эта справка";

struct Args {
    tasks: Vec<String>,
    maxthreads: usize,
    remove_run_dir: Option<String>,
    config: Option<PathBuf>,
    test_run: bool,
    debug: bool,
    continue_on_fail: bool,
    show_thread_logs: bool,
    default_tool_path: Option<PathBuf>,
    metrics_dir: Option<PathBuf>,
    no_cache: bool,
    force: bool,
    dump_state: bool,
    benchmarks: Vec<String>,
    profile: Option<String>,
}

fn parse_args() -> Result<Args, String> {
    let mut args = Args {
        tasks: Vec::new(),
        maxthreads: 0,
        remove_run_dir: None,
        config: None,
        test_run: false,
        debug: false,
        continue_on_fail: false,
        show_thread_logs: false,
        default_tool_path: None,
        metrics_dir: None,
        no_cache: false,
        force: false,
        dump_state: false,
        benchmarks: Vec::new(),
        profile: None,
    };
    let mut it = std::env::args().skip(1);
    while let Some(a) = it.next() {
        match a.as_str() {
            "--maxthreads" => {
                let v = it.next().ok_or("--maxthreads требует значение")?;
                args.maxthreads = v.parse().map_err(|_| "некорректный --maxthreads")?;
            }
            "--remove_run_dir" => {
                args.remove_run_dir = Some(it.next().ok_or("--remove_run_dir требует значение")?)
            }
            "--config" => args.config = Some(PathBuf::from(it.next().ok_or("--config требует значение")?)),
            "--test_run" => args.test_run = true,
            "--debug" => args.debug = true,
            "--continue_on_fail" => args.continue_on_fail = true,
            "--show_thread_logs" => args.show_thread_logs = true,
            "--dump-state" => args.dump_state = true,
            "--benchmarks" => {
                let v = it.next().ok_or("--benchmarks требует значение")?;
                args.benchmarks = v.split(',').map(str::trim).map(str::to_string).filter(|s| !s.is_empty()).collect();
            }
            "--profile" => {
                args.profile = Some(it.next().ok_or("--profile требует значение")?)
            }
            "--default_tool_path" => {
                args.default_tool_path = Some(PathBuf::from(it.next().ok_or("--default_tool_path требует значение")?))
            }
            "--metrics-dir" => args.metrics_dir = Some(PathBuf::from(it.next().ok_or("--metrics-dir требует значение")?)),
            "--no-cache" => args.no_cache = true,
            "--force" => {
                args.force = true;
                args.no_cache = false;
            }
            "-h" | "--help" => return Err(USAGE.into()),
            s if s.starts_with('-') => return Err(format!("неизвестный аргумент {s}\n\n{USAGE}")),
            s => args.tasks.push(s.to_string()),
        }
    }
    if args.tasks.is_empty() {
        return Err(format!("не указана задача\n\n{USAGE}"));
    }
    Ok(args)
}

/// Поиск установки OpenFPGA: OPENFPGA_PATH или текущий каталог.
fn find_openfpga_path() -> Result<PathBuf, String> {
    let mut cands: Vec<PathBuf> = Vec::new();
    if let Ok(env) = std::env::var("OPENFPGA_PATH") {
        cands.push(PathBuf::from(env));
    }
    if let Ok(cwd) = std::env::current_dir() {
        cands.push(cwd);
    }
    for c in cands {
        if c.join("openfpga_flow/scripts/run_fpga_task.conf").is_file() {
            return Ok(c);
        }
    }
    Err("Не найден OpenFPGA (openfpga_flow/scripts/run_fpga_task.conf); задайте OPENFPGA_PATH".into())
}

fn read_script_conf(of_path: &Path) -> Result<Ini, String> {
    let raw = std::fs::read_to_string(of_path.join("openfpga_flow/scripts/run_fpga_task.conf"))
        .map_err(|e| format!("нет run_fpga_task.conf: {e}"))?;
    let mut conf = Ini::new();
    conf.sections.push(("PATH".to_string(), seed_path_section(of_path)));
    let parsed = Ini::parse(&raw);
    conf.sections.extend(parsed.sections);
    Ok(conf)
}

fn main() {
    let args = match parse_args() {
        Ok(a) => a,
        Err(msg) => {
            eprintln!("{msg}");
            std::process::exit(if msg == USAGE { 0 } else { 2 });
        }
    };

    let of_path = match find_openfpga_path() {
        Ok(p) => p,
        Err(e) => {
            eprintln!("ERROR (MainThread) - {e}");
            std::process::exit(1);
        }
    };
    let script_conf = read_script_conf(&of_path).expect("run_fpga_task.conf");

    let task_dir_repo = script_conf
        .get("GENERAL CONFIGURATION", "task_dir")
        .unwrap_or_else(|| of_path.join("openfpga_flow/tasks").to_string_lossy().into_owned());

    for task in &args.tasks {
        log("INFO", "MainThread", &format!("Currently running task {task}"));
        let parts: Vec<String> = task
            .replace('\\', "/")
            .split('/')
            .map(str::to_string)
            .collect();
        let task_dir = match resolve_task_dir(&parts, &task_dir_repo) {
            Ok(d) => d,
            Err(e) => {
                eprintln!("ERROR (MainThread) - {e}");
                std::process::exit(1);
            }
        };
        let task_dir = std::fs::canonicalize(&task_dir).unwrap_or(task_dir);
        if std::env::set_current_dir(&task_dir).is_err() {
            eprintln!("ERROR (MainThread) - не удалось перейти в {task_dir:?}");
            std::process::exit(1);
        }

        if let Some(spec) = &args.remove_run_dir {
            remove_run_dirs(&task_dir, spec);
            continue;
        }

        let task_name = parts.join("/");
        let conf_file = args
            .config
            .clone()
            .unwrap_or_else(|| task_dir.join("config").join("task.conf"));

        let run_dir = match create_run_dir(&task_dir) {
            Ok(d) => d,
            Err(e) => {
                eprintln!("ERROR (MainThread) - {e}");
                std::process::exit(1);
            }
        };
        let run_dir = std::fs::canonicalize(&run_dir).unwrap_or(run_dir);
        log(
            "INFO",
            "MainThread",
            &format!("Created \"{}\" directory for current task run", run_dir.display()),
        );
        if std::env::set_current_dir(&run_dir).is_err() {
            eprintln!("ERROR (MainThread) - не удалось перейти в {run_dir:?}");
            std::process::exit(1);
        }

        let default_tool_path = args.default_tool_path.clone().unwrap_or_else(|| {
            of_path.join("openfpga_flow/misc/fpgaflow_default_tool_path.conf")
        });

        let plan = match generate_jobs(
            &task_dir,
            &run_dir,
            &task_name,
            &conf_file,
            &of_path,
            &default_tool_path,
            args.debug,
            &args.benchmarks,
            args.profile.as_deref(),
        ) {
            Ok(p) => p,
            Err(e) => {
                eprintln!("ERROR (MainThread) - {e}");
                std::process::exit(1);
            }
        };

        if args.test_run {
            for job in &plan.jobs {
                println!("--- job {} ---", job.name);
                println!("  run_dir : {}", job.run_dir.display());
                println!("  flow    : ofrunner native (Rust): {}", job.commands.join(" "));
            }
            continue;
        }

        // Preflight: сколько job'ов выполняется сразу без полного прогона.
        let state: SharedState = state::open(&task_dir);
        let run_rel = run_dir
            .file_name()
            .map(|n| n.to_string_lossy().into_owned())
            .unwrap_or_default();
        state.begin_run(&run_rel);
        let use_cache = !args.no_cache && !args.force;
        if use_cache {
            let hits = plan
                .jobs
                .iter()
                .filter(|j| state.lookup_cache(&cache::fingerprint(j)).is_some())
                .count();
            log(
                "INFO",
                "MainThread",
                &format!(
                    "PREFLIGHT: {} jobs -> {} из кэша (без полного прогона), {} полных прогонов",
                    plan.jobs.len(),
                    hits,
                    plan.jobs.len() - hits
                ),
            );
        }

        let ctx = ExecCtx {
            maxthreads: args.maxthreads,
            show_thread_logs: args.show_thread_logs,
            continue_on_fail: args.continue_on_fail,
            metrics_dir: args.metrics_dir.clone(),
            task_label: task.clone(),
            of_path: of_path.clone(),
            default_tool_path: default_tool_path.clone(),
            state: Arc::clone(&state),
            run_rel: run_rel.clone(),
            run_dir: run_dir.clone(),
            lookup_cache: use_cache,
            record_cache: use_cache || args.force,
        };
        let merger = Arc::new(ResultsMerger::new(&run_dir));

        let started = std::time::Instant::now();
        let outcomes = exec::run_actions(&plan.jobs, &ctx, Arc::clone(&merger));
        let secs = started.elapsed().as_secs();

        let ok = outcomes.iter().filter(|o| o.status && !o.cached).count();
        let cached = outcomes.iter().filter(|o| o.cached).count();
        let failed = outcomes.iter().filter(|o| !o.status).count();
        state.finish_run(
            &run_rel,
            if failed > 0 { "FAIL" } else { "SUCCESS" },
            outcomes.len(),
            ok,
            failed,
            cached,
        );
        state.add_doc(&run_rel, "summary", &format!(
            "{{{} jobs, ok={}, cached={}, failed={}, duration_s={}}}",
            outcomes.len(),
            ok,
            cached,
            failed,
            secs
        ));

        merger.write();
        if let Some(dir) = &args.metrics_dir {
            metrics::write(dir, task, &outcomes, Some(0), 0);
        }

        if args.dump_state || args.debug {
            println!("{}", state.dump());
        }

        log(
            "INFO",
            "MainThread",
            &format!("Task finished in {secs}s"),
        );
    }

    log("INFO", "MainThread", "Task execution completed");
}
