//! Сбор результатов (порт collect_results из run_fpga_task.py), но с
//! инкрементальным мержем: каждый завершённый job сразу попадает в
//! task_result.csv в run-каталоге.

use std::collections::BTreeMap;
use std::io::Write;
use std::path::{Path, PathBuf};
use std::sync::Mutex;

use crate::exec::log;
use crate::exec::JobOutcome;
use crate::ini::Ini;

struct Row {
    name: String,
    duration: u64,
    cached: bool,
    metrics: BTreeMap<String, String>,
}

pub struct ResultsMerger {
    csv_path: PathBuf,
    rows: Mutex<Vec<Row>>,
}

impl ResultsMerger {
    pub fn new(run_dir: &Path) -> ResultsMerger {
        ResultsMerger {
            csv_path: run_dir.join("task_result.csv"),
            rows: Mutex::new(Vec::new()),
        }
    }

    /// Добавить результат завершённого job'а (failed и job'ы без
    /// vpr_stat.result пропускаются, как в upstream).
    pub fn add(&self, out: &JobOutcome) {
        if !out.status {
            log("WARNING", &out.name, &format!("Skipping {} run", out.name));
            return;
        }
        let has_result = std::fs::read_dir(&out.run_dir)
            .map(|rd| rd.flatten().any(|e| {
                e.path().extension().map(|x| x == "result").unwrap_or(false)
            }))
            .unwrap_or(false);
        if !has_result {
            log("INFO", &out.name, &format!("No result files found for {}", out.name));
            return;
        }
        let mut metrics = BTreeMap::new();
        if let Ok(text) = std::fs::read_to_string(out.run_dir.join("vpr_stat.result")) {
            let ini = Ini::parse(&text);
            if let Some(opts) = ini.section("RESULTS") {
                for (k, v) in opts {
                    metrics.insert(k.clone(), v.clone().unwrap_or_default());
                }
            }
        }
        self.rows.lock().unwrap().push(Row {
            name: out.name.clone(),
            duration: out.duration_secs,
            cached: out.cached,
            metrics,
        });
    }

    /// Переписать task_result.csv текущим состоянием (мерж всех завершённых).
    pub fn write(&self) {
        let rows = self.rows.lock().unwrap();
        let mut colnames: Vec<String> = Vec::new();
        for r in rows.iter() {
            for k in r.metrics.keys() {
                if !colnames.contains(k) {
                    colnames.push(k.clone());
                }
            }
        }
        colnames.sort();

        let mut out = String::new();
        out.push_str("name,TotalRunTime,cached,");
        out.push_str(&colnames.join(","));
        out.push('\n');
        for r in rows.iter() {
            out.push_str(&csv_field(&r.name));
            out.push(',');
            out.push_str(&r.duration.to_string());
            out.push(',');
            out.push_str(if r.cached { "1" } else { "0" });
            for c in &colnames {
                out.push(',');
                out.push_str(&csv_field(r.metrics.get(c).map(String::as_str).unwrap_or("")));
            }
            out.push('\n');
        }
        let tmp = self.csv_path.with_extension("csv.tmp");
        if std::fs::File::create(&tmp)
            .and_then(|mut f| f.write_all(out.as_bytes()))
            .is_ok()
        {
            let _ = std::fs::rename(&tmp, &self.csv_path);
        }
    }
}

fn csv_field(v: &str) -> String {
    if v.contains([',', '"', '\n']) {
        format!("\"{}\"", v.replace('"', "\"\""))
    } else {
        v.to_string()
    }
}
