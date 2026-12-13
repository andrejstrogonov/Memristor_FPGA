//! Параллельный запуск раннеров — порт run_actions()/run_single_script()
//! из run_fpga_task.py с отличиями:
//!   * по умолчанию все job'ы идут параллельно (maxthreads = 0 = все);
//!   * результат каждого job'а мержится в task_result.csv и metrics-файл
//!     сразу по его завершении (merge-on-completion);
//!   * flow исполняется нативно (flow.rs), без запуска python-скриптов;
//!   * весь прогресс пишется в SQLite-состояние (state.rs) для отладки.

use std::path::PathBuf;
use std::sync::atomic::{AtomicUsize, Ordering};
use std::sync::{Arc, Mutex};
use std::time::Instant;

use crate::cache::{copy_dir_recursive, fingerprint};
use crate::results::ResultsMerger;
use crate::state::SharedState;
use crate::task::Job;

pub fn log(level: &str, thread: &str, msg: &str) {
    println!("{level:>5} ({thread:>15}) - {msg}");
}

pub struct ExecCtx {
    /// 0 = все job'ы параллельно (поведение по умолчанию).
    pub maxthreads: usize,
    pub show_thread_logs: bool,
    pub continue_on_fail: bool,
    pub metrics_dir: Option<PathBuf>,
    pub task_label: String,
    pub of_path: PathBuf,
    pub default_tool_path: PathBuf,
    pub state: SharedState,
    /// Имя текущего прогона (runNNN) для меток в state.
    pub run_rel: String,
    /// Абсолютный путь текущего run-каталога (для job_rel в кэше).
    pub run_dir: PathBuf,
    /// Разрешить брать job'ы из кэша без полного прогона.
    pub lookup_cache: bool,
    /// Регистрировать успешные прогоны в кэше.
    pub record_cache: bool,
}

#[derive(Clone)]
#[allow(dead_code)]
pub struct JobOutcome {
    pub name: String,
    pub run_dir: PathBuf,
    pub status: bool,
    pub cached: bool,
    pub returncode: i32,
    pub duration_secs: u64,
    pub fingerprint: String,
}

pub fn run_actions(jobs: &[Job], ctx: &ExecCtx, merger: Arc<ResultsMerger>) -> Vec<JobOutcome> {
    let total = jobs.len();
    let next = AtomicUsize::new(0);
    let finished = AtomicUsize::new(0);
    let running = AtomicUsize::new(0);
    let outcomes: Mutex<Vec<JobOutcome>> = Mutex::new(Vec::new());

    let nthreads = if ctx.maxthreads == 0 {
        total.max(1)
    } else {
        ctx.maxthreads.min(total).max(1)
    };
    log(
        "INFO",
        "MainThread",
        &format!("Set up to run {nthreads} parallel threads for {total} jobs"),
    );

    std::thread::scope(|scope| {
        for _ in 0..nthreads {
            scope.spawn(|| loop {
                let idx = next.fetch_add(1, Ordering::SeqCst);
                if idx >= total {
                    return;
                }
                let job = &jobs[idx];
                running.fetch_add(1, Ordering::SeqCst);
                let out = run_single(job, ctx);
                running.fetch_sub(1, Ordering::SeqCst);
                let done = finished.fetch_add(1, Ordering::SeqCst) + 1;
                let failed = !out.status;

                // Мерж завершённого job'а: CSV + метрики обновляются сразу.
                merger.add(&out);
                outcomes.lock().unwrap().push(out.clone());
                merger.write();
                if let Some(dir) = &ctx.metrics_dir {
                    crate::metrics::write(
                        dir,
                        &ctx.task_label,
                        &outcomes.lock().unwrap(),
                        Some(total - done),
                        running.load(Ordering::SeqCst),
                    );
                }

                let pending = total - done;
                log("INFO", &job.name, &format!("***** {pending} runs pending *****"));

                if failed && !ctx.continue_on_fail {
                    log("ERROR", "MainThread", "Failed to execute openfpga flow");
                    std::process::exit(1);
                }
            });
        }
    });

    outcomes.into_inner().unwrap()
}

fn run_single(job: &Job, ctx: &ExecCtx) -> JobOutcome {
    let fp = fingerprint(job);
    let outcome = JobOutcome {
        name: job.name.clone(),
        run_dir: job.run_dir.clone(),
        status: false,
        cached: false,
        returncode: -1,
        duration_secs: 0,
        fingerprint: fp.clone(),
    };

    // Граф: run -> job.
    ctx.state.add_edge(&ctx.run_rel, &ctx.run_rel, &job.name, "runs");

    // Быстрый путь: такой job уже проходил успешно — полный прогон не нужен.
    let job_rel = job
        .run_dir
        .strip_prefix(&ctx.run_dir)
        .map(|p| p.to_string_lossy().into_owned())
        .unwrap_or_default();
    if ctx.lookup_cache {
        if let Some((prev_run, prev_job_rel)) = ctx.state.lookup_cache(&fp) {
            let src = job
                .run_dir
                .ancestors()
                .nth(3)
                .and_then(|run_root| run_root.parent().map(|p| p.join(&prev_run)))
                .map(|prev| prev.join(&prev_job_rel));
            if let Some(src) = src {
                if src.is_dir() && copy_dir_recursive(&src, &job.run_dir).is_ok() {
                    log(
                        "INFO",
                        &job.name,
                        &format!(
                            "cache hit {prev_run} — артефакты скопированы, полный прогон не требуется"
                        ),
                    );
                    let out = JobOutcome { status: true, cached: true, returncode: 0, ..outcome };
                    ctx.state.add_outcome(
                        &ctx.run_rel,
                        &job.name,
                        true,
                        true,
                        0,
                        0,
                        &job.run_dir.to_string_lossy(),
                    );
                    ctx.state.add_edge(&ctx.run_rel, &job.name, &job_rel, "cached_from");
                    ctx.state.add_edge(&ctx.run_rel, &job.name, &format!("{job_rel}/SRC"), "produces");
                    return out;
                }
                log("WARN", &job.name, "кэш невалиден (артефакты отсутствуют) — полный прогон");
            }
        }
    }

    let start = Instant::now();
    let result = crate::flow::execute(
        &job.name,
        &job.commands,
        &ctx.default_tool_path,
        &ctx.of_path,
        ctx.show_thread_logs,
        &ctx.state,
        &ctx.run_rel,
    );
    let duration_ms = start.elapsed().as_millis() as u64;
    let job_dir_str = job.run_dir.to_string_lossy().into_owned();

    let report = match &result {
        Ok(steps) => format!(
            "{}\nRunDirectory : {}\nnative Rust flow: job {}\nstatus: 0\nsteps: {}\n",
            "* ".repeat(20),
            job_dir_str,
            job.name,
            steps
                .iter()
                .map(|(t, l, _)| format!("{t} ({})", l.as_deref().unwrap_or("")))
                .collect::<Vec<_>>()
                .join(" -> ")
        ),
        Err(e) => format!(
            "{}\nRunDirectory : {}\nnative Rust flow: job {}\nstatus: 1 ({e})\n",
            "* ".repeat(20),
            job_dir_str,
            job.name
        ),
    };
    let _ = std::fs::write(job.run_dir.join(format!("{}_out.log", job.name)), report);

    match result {
        Ok(steps) => {
            ctx.state.add_edge(&ctx.run_rel, &job.name, &job_rel, "artifact");
            for (task, logfile, ok) in &steps {
                ctx.state.add_step(
                    &ctx.run_rel,
                    &job.name,
                    task,
                    logfile.as_deref().unwrap_or(""),
                    *ok,
                );
            }
            if ctx.record_cache {
                ctx.state.record_cache(&fp, &ctx.run_rel, &job_rel);
            }
            ctx.state.add_outcome(&ctx.run_rel, &job.name, true, false, 0, duration_ms, &job_dir_str);
            log(
                "INFO",
                &job.name,
                &format!("Finished with returncode 0, Time Taken {}", fmt_hms(duration_ms / 1000)),
            );
            JobOutcome { status: true, returncode: 0, duration_secs: duration_ms / 1000, ..outcome }
        }
        Err(e) => {
            ctx.state.add_outcome(&ctx.run_rel, &job.name, false, false, 1, duration_ms, &job_dir_str);
            log(
                "ERROR",
                &job.name,
                &format!("Failed to execute openfpga flow - {}: {e}", job.name),
            );
            log(
                "INFO",
                &job.name,
                &format!("Finished with returncode 1, Time Taken {}", fmt_hms(duration_ms / 1000)),
            );
            JobOutcome { returncode: 1, duration_secs: duration_ms / 1000, ..outcome }
        }
    }
}

fn fmt_hms(secs: u64) -> String {
    format!("{}:{:02}:{:02}", secs / 3600, (secs % 3600) / 60, secs % 60)
}
