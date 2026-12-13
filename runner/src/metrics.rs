//! Экспорт метрик прогонов в формате Prometheus (textfile collector).
//! Файл <metrics_dir>/ofrunner.prom читается node-exporter'ом и попадает
//! в Grafana (см. monitoring/ в корне репозитория).

use std::io::Write;
use std::path::Path;

use crate::exec::JobOutcome;

pub fn write(dir: &Path, task: &str, outcomes: &[JobOutcome], pending: Option<usize>, running: usize) {
    let total = outcomes.len();
    let failed = outcomes.iter().filter(|o| !o.status).count();
    let cached = outcomes.iter().filter(|o| o.cached).count();

    let mut out = String::new();
    out.push_str("# HELP ofrunner_jobs_total Runner jobs finished so far in the current task run.\n");
    out.push_str("# TYPE ofrunner_jobs_total gauge\n");
    out.push_str(&format!("ofrunner_jobs_total {total}\n"));

    out.push_str("# HELP ofrunner_task_ok 1 if all jobs of the last task run succeeded.\n");
    out.push_str("# TYPE ofrunner_task_ok gauge\n");
    out.push_str(&format!("ofrunner_task_ok {}\n", u8::from(failed == 0)));

    out.push_str("# HELP ofrunner_jobs_failed_total Failed runner jobs in the current task run.\n");
    out.push_str("# TYPE ofrunner_jobs_failed_total gauge\n");
    out.push_str(&format!("ofrunner_jobs_failed_total {failed}\n"));

    out.push_str("# HELP ofrunner_jobs_cached_total Runner jobs served from cache without a full flow run.\n");
    out.push_str("# TYPE ofrunner_jobs_cached_total gauge\n");
    out.push_str(&format!("ofrunner_jobs_cached_total {cached}\n"));

    out.push_str("# HELP ofrunner_jobs_pending Runner jobs not finished yet.\n");
    out.push_str("# TYPE ofrunner_jobs_pending gauge\n");
    out.push_str(&format!(
        "ofrunner_jobs_pending {}\n",
        pending.map(|p| p.to_string()).unwrap_or_else(|| "0".into())
    ));

    out.push_str("# HELP ofrunner_jobs_running Runner jobs currently executing.\n");
    out.push_str("# TYPE ofrunner_jobs_running gauge\n");
    out.push_str(&format!("ofrunner_jobs_running {running}\n"));

    out.push_str("# HELP ofrunner_job_duration_seconds Wall time of each runner job.\n");
    out.push_str("# TYPE ofrunner_job_duration_seconds gauge\n");
    for o in outcomes {
        out.push_str(&format!(
            "ofrunner_job_duration_seconds{{name=\"{}\",cached=\"{}\"}} {}\n",
            escape(o.name.as_str()),
            if o.cached { "1" } else { "0" },
            o.duration_secs
        ));
    }

    out.push_str("# HELP ofrunner_task_duration_seconds Wall time of the whole task so far.\n");
    out.push_str("# TYPE ofrunner_task_duration_seconds gauge\n");
    out.push_str(&format!(
        "ofrunner_task_duration_seconds{{task=\"{}\"}} {}\n",
        escape(task),
        outcomes.iter().map(|o| o.duration_secs).max().unwrap_or(0)
    ));

    let _ = std::fs::create_dir_all(dir);
    let tmp = dir.join("ofrunner.prom.tmp");
    if std::fs::File::create(&tmp)
        .and_then(|mut f| f.write_all(out.as_bytes()))
        .is_ok()
    {
        let _ = std::fs::rename(&tmp, dir.join("ofrunner.prom"));
    }
}

fn escape(v: &str) -> String {
    v.replace('\\', "\\\\").replace('"', "\\\"").replace('\n', "\\n")
}
