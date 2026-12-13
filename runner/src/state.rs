//! Состояние и отладка прогонов: SQLite (персистентный кэш + результаты) +
//! in-memory граф и документы для быстрой диагностики.
//!
//! База: <task_dir>/.ofrunner/state.db (WAL). Таблицы:
//!   * cache      — fingerprint -> прошлый успешный (run_rel, job_rel);
//!   * runs       — сводка каждого runNNN;
//!   * outcomes   — документы результатов job'ов (CSV-источник);
//!   * steps      — шаги каждого job'а (yosys/openfpga shell/...);
//!   * edges      — граф зависимостей: run->job->step, run->job->artifact;
//!   * docs       — документы для отладки (rendered scripts, preflight итд).
//!
//! Все записи идут через один Mutex, поэтому безопасно звать из параллельных
//! потоков раннеров. `--dump-state` и `--debug` печатают содержимое.

use std::path::{Path, PathBuf};
use std::sync::{Arc, Mutex};

use rusqlite::{params, Connection};

pub struct State {
    conn: Mutex<Connection>,
    pub db_path: PathBuf,
}

pub type SharedState = Arc<State>;

#[allow(clippy::too_many_arguments)]
pub fn open(task_dir: &Path) -> SharedState {
    let dir = task_dir.join(".ofrunner");
    let _ = std::fs::create_dir_all(&dir);
    let db_path = dir.join("state.db");
    let conn = Connection::open(&db_path).expect("state.db");
    let _ = conn.execute_batch(
        "PRAGMA journal_mode=WAL;
         PRAGMA synchronous=NORMAL;
         CREATE TABLE IF NOT EXISTS cache (
             fingerprint TEXT PRIMARY KEY,
             run_rel TEXT NOT NULL,
             job_rel TEXT NOT NULL,
             ts INTEGER NOT NULL
         );
         CREATE TABLE IF NOT EXISTS runs (
             id INTEGER PRIMARY KEY AUTOINCREMENT,
             run_rel TEXT NOT NULL,
             started_ts INTEGER NOT NULL,
             finished_ts INTEGER,
             status TEXT,
             jobs_total INTEGER,
             jobs_ok INTEGER,
             jobs_failed INTEGER,
             jobs_cached INTEGER
         );
         CREATE TABLE IF NOT EXISTS outcomes (
             id INTEGER PRIMARY KEY AUTOINCREMENT,
             run_rel TEXT NOT NULL,
             name TEXT NOT NULL,
             status INTEGER NOT NULL,
             cached INTEGER NOT NULL,
             rc INTEGER NOT NULL,
             duration_ms INTEGER NOT NULL,
             job_dir TEXT
         );
         CREATE TABLE IF NOT EXISTS steps (
             id INTEGER PRIMARY KEY AUTOINCREMENT,
             run_rel TEXT NOT NULL,
             name TEXT NOT NULL,
             task TEXT NOT NULL,
             logfile TEXT,
             ok INTEGER NOT NULL
         );
         CREATE TABLE IF NOT EXISTS edges (
             id INTEGER PRIMARY KEY AUTOINCREMENT,
             run_rel TEXT NOT NULL,
             src TEXT NOT NULL,
             dst TEXT NOT NULL,
             kind TEXT NOT NULL
         );
         CREATE TABLE IF NOT EXISTS docs (
             id INTEGER PRIMARY KEY AUTOINCREMENT,
             run_rel TEXT NOT NULL,
             kind TEXT NOT NULL,
             body TEXT NOT NULL
         );",
    );
    Arc::new(State {
        conn: Mutex::new(conn),
        db_path,
    })
}

impl State {
    // ---- кэш ----
    pub fn lookup_cache(&self, fingerprint: &str) -> Option<(String, String)> {
        let conn = self.conn.lock().unwrap();
        let mut stmt = conn
            .prepare("SELECT run_rel, job_rel FROM cache WHERE fingerprint=?1 ORDER BY ts DESC LIMIT 1")
            .unwrap();
        let mut rows = stmt
            .query_map(params![fingerprint], |r| {
                Ok((r.get::<_, String>(0)?, r.get::<_, String>(1)?))
            })
            .unwrap();
        rows.next().and_then(|r| r.ok())
    }

    pub fn record_cache(&self, fingerprint: &str, run_rel: &str, job_rel: &str) {
        let conn = self.conn.lock().unwrap();
        let _ = conn.execute(
            "INSERT INTO cache(fingerprint, run_rel, job_rel, ts) VALUES(?1,?2,?3,strftime('%s','now'))
             ON CONFLICT(fingerprint) DO UPDATE SET run_rel=excluded.run_rel, job_rel=excluded.job_rel, ts=excluded.ts",
            params![fingerprint, run_rel, job_rel],
        );
    }

    // ---- run ----
    pub fn begin_run(&self, run_rel: &str) -> u64 {
        let conn = self.conn.lock().unwrap();
        conn.execute(
            "INSERT INTO runs(run_rel, started_ts) VALUES(?1, strftime('%s','now'))",
            params![run_rel],
        )
        .unwrap_or(0) as u64
    }

    pub fn finish_run(&self, run_rel: &str, status: &str, total: usize, ok: usize, failed: usize, cached: usize) {
        let conn = self.conn.lock().unwrap();
        let _ = conn.execute(
            "UPDATE runs SET finished_ts=strftime('%s','now'), status=?2, jobs_total=?3, jobs_ok=?4, jobs_failed=?5, jobs_cached=?6
             WHERE id=(SELECT max(id) FROM runs WHERE run_rel=?1)",
            params![run_rel, status, total as i64, ok as i64, failed as i64, cached as i64],
        );
    }

    // ---- документы результатов / шагов / графа ----
    pub fn add_outcome(&self, run_rel: &str, name: &str, status: bool, cached: bool, rc: i32, duration_ms: u64, job_dir: &str) {
        let conn = self.conn.lock().unwrap();
        let _ = conn.execute(
            "INSERT INTO outcomes(run_rel, name, status, cached, rc, duration_ms, job_dir) VALUES(?1,?2,?3,?4,?5,?6,?7)",
            params![run_rel, name, status as i64, cached as i64, rc as i64, duration_ms as i64, job_dir],
        );
    }

    pub fn add_step(&self, run_rel: &str, name: &str, task: &str, logfile: &str, ok: bool) {
        let conn = self.conn.lock().unwrap();
        let _ = conn.execute(
            "INSERT INTO steps(run_rel, name, task, logfile, ok) VALUES(?1,?2,?3,?4,?5)",
            params![run_rel, name, task, logfile, ok as i64],
        );
    }

    pub fn add_edge(&self, run_rel: &str, src: &str, dst: &str, kind: &str) {
        let conn = self.conn.lock().unwrap();
        let _ = conn.execute(
            "INSERT INTO edges(run_rel, src, dst, kind) VALUES(?1,?2,?3,?4)",
            params![run_rel, src, dst, kind],
        );
    }

    pub fn add_doc(&self, run_rel: &str, kind: &str, body: &str) {
        let conn = self.conn.lock().unwrap();
        let _ = conn.execute(
            "INSERT INTO docs(run_rel, kind, body) VALUES(?1,?2,?3)",
            params![run_rel, kind, body],
        );
    }

    #[allow(dead_code)]
    pub fn last_run(&self) -> Option<(String, String)> {
        let conn = self.conn.lock().unwrap();
        let mut stmt = conn
            .prepare("SELECT run_rel, COALESCE(status,'?') FROM runs ORDER BY started_ts DESC LIMIT 1")
            .unwrap();
        let mut rows = stmt.query_map([], |r| Ok((r.get(0)?, r.get(1)?))).unwrap();
        rows.next().and_then(|r| r.ok())
    }

    /// Печать отладочной сводки: граф run-а + документы (--dump-state/--debug).
    pub fn dump(&self) -> String {
        let conn = self.conn.lock().unwrap();
        let mut out = String::new();

        out.push_str(&format!("\n== STATE (debug) ==\n    db: {}\n", self.db_path.display()));
        let all: Vec<(String, String, String, String)> = {
            let mut stmt = conn
                .prepare("SELECT src, dst, kind, run_rel FROM edges ORDER BY id")
                .unwrap();
            let rows = stmt.query_map([], |r| {
                Ok((
                    r.get::<_, String>(0)?,
                    r.get::<_, String>(1)?,
                    r.get::<_, String>(2)?,
                    r.get::<_, String>(3)?,
                ))
            });
            rows.unwrap().filter_map(|r| r.ok()).collect()
        };
        let runs: Vec<(String, String)> = {
            let mut stmt = conn
                .prepare("SELECT run_rel, COALESCE(status,'?') FROM runs")
                .unwrap();
            let rows = stmt.query_map([], |r| Ok((r.get(0)?, r.get(1)?))).unwrap();
            rows.filter_map(|r| r.ok()).collect()
        };
        for (run, status) in runs {
            out.push_str(&format!("run {run}: {status}\n"));
            for (src, dst, kind, erun) in &all {
                if erun == &run {
                    out.push_str(&format!("   {src} -[{kind}]-> {dst}\n"));
                }
            }
        }

        out.push_str("-- outcomes --\n");
        let oc: Vec<(String, String, i64, i64, i64)> = {
            let mut stmt = conn
                .prepare("SELECT run_rel, name, status, cached, duration_ms FROM outcomes")
                .unwrap();
            let rows = stmt
                .query_map([], |r| Ok((r.get(0)?, r.get(1)?, r.get(2)?, r.get(3)?, r.get(4)?)))
                .unwrap();
            rows.filter_map(|r| r.ok()).collect()
        };
        for (run, name, status, cached, ms) in oc {
            out.push_str(&format!(
                "   {run}/{name}: status={status} cached={cached} {ms}ms\n"
            ));
        }

        out.push_str("-- docs (последние 10) --\n");
        let docs: Vec<(String, String)> = {
            let mut stmt = conn
                .prepare("SELECT kind, body FROM docs ORDER BY id DESC LIMIT 10")
                .unwrap();
            let rows = stmt.query_map([], |r| Ok((r.get(0)?, r.get(1)?))).unwrap();
            rows.filter_map(|r| r.ok()).collect()
        };
        for (kind, body) in docs {
            out.push_str(&format!("   [{kind}] {body}\n"));
        }
        out
    }
}
