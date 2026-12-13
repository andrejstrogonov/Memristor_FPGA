//! Кэш раннеров: fingerprint job'а (SHA-256 по argv + содержимому входных
//! файлов) и копирование артефактов прошлого успешного прогона.
//! Персистентность кэша — в SQLite (state.rs, таблица cache); здесь остались
//! только чистая функция fingerprint и copy_dir_recursive.

use std::fs;
use std::path::{Path, PathBuf};

use crate::hash::sha256_hex;
use crate::task::Job;

/// Fingerprint job'а: нормализованная командная строка (значения --run_dir и
/// --vpr_fpga_verilog_dir заменяются на <RUN_DIR>) + содержимое всех файлов,
/// пути которых встречаются в аргументах (task.conf, arch, бенчмарки,
/// шаблоны, fpgaflow_default_tool_path.conf).
pub fn fingerprint(job: &Job) -> String {
    let run_dir_str = job.run_dir.to_string_lossy().into_owned();
    let mut buf: Vec<u8> = Vec::new();
    for arg in &job.commands {
        let norm = if arg.as_str() == run_dir_str { "<RUN_DIR>".to_string() } else { arg.clone() };
        buf.extend_from_slice(norm.as_bytes());
        buf.push(0);
        if let Ok(meta) = fs::metadata(arg) {
            if meta.is_file() {
                if let Ok(bytes) = fs::read(arg) {
                    buf.extend_from_slice(&bytes);
                }
                buf.push(1);
            } else {
                buf.push(2);
            }
        }
    }
    sha256_hex(&buf)
}

/// Рекурсивное копирование артефактов прошлого прогона в новый run-каталог.
pub fn copy_dir_recursive(src: &Path, dst: &Path) -> std::io::Result<()> {
    fs::create_dir_all(dst)?;
    for e in fs::read_dir(src)? {
        let e = e?;
        let to = dst.join(e.file_name());
        if e.file_type()?.is_dir() {
            copy_dir_recursive(&e.path(), &to)?;
        } else {
            let _ = fs::copy(e.path(), to);
        }
    }
    Ok(())
}

/// Путь к прошлому успешному job-каталогу по записи кэша.
#[allow(dead_code)]
pub fn prev_job_dir(run_root: &Path, prev_run: &str, job_rel: &str) -> Option<PathBuf> {
    run_root.parent().map(|p| p.join(prev_run).join(job_rel))
}
