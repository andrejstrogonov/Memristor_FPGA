//! Минимальная модель INI, совместимая с подмножеством семантики
//! Python configparser, на которой работают flow-скрипты OpenFPGA:
//!   * имена секций сохраняют регистр, ключи приводятся к нижнему;
//!   * опции без значений разрешены (allow_no_value);
//!   * ExtendedInterpolation: ${section:key}, ${key} (та же секция), $$.
//!
//! Секция PATH, заполненная скриптом-оркестратором, кладётся в INI перед
//! разбором task.conf (см. run_fpga_task.py: script_env_vars + read_dict).

pub struct Ini {
    pub(crate) sections: Vec<(String, Vec<(String, Option<String>)>)>,
}

impl Ini {
    pub fn new() -> Self {
        Ini {
            sections: Vec::new(),
        }
    }

    pub fn parse(text: &str) -> Self {
        let mut ini = Ini::new();
        let mut cur: Option<usize> = None;
        for raw in text.lines() {
            let line = raw.trim();
            if line.is_empty() || line.starts_with('#') || line.starts_with(';') {
                continue;
            }
            if line.starts_with('[') && line.ends_with(']') {
                let name = line[1..line.len() - 1].trim().to_string();
                if ini.section_index(&name).is_none() {
                    ini.sections.push((name, Vec::new()));
                }
                cur = Some(ini.sections.len() - 1);
                continue;
            }
            let Some(idx) = cur else { continue };
            let (key, value) = match line.find('=') {
                Some(pos) => (
                    line[..pos].trim().to_lowercase(),
                    Some(line[pos + 1..].trim().to_string()),
                ),
                None => (line.to_lowercase(), None),
            };
            let opts = &mut ini.sections[idx].1;
            if let Some(existing) = opts.iter_mut().find(|(k, _)| *k == key) {
                existing.1 = value;
            } else {
                opts.push((key, value));
            }
        }
        ini
    }

    fn section_index(&self, name: &str) -> Option<usize> {
        self.sections.iter().position(|(n, _)| n == name)
    }

    pub fn section(&self, name: &str) -> Option<&[(String, Option<String>)]> {
        self.sections
            .iter()
            .find(|(n, _)| n == name)
            .map(|(_, v)| v.as_slice())
    }

    pub fn has_section(&self, name: &str) -> bool {
        self.section_index(name).is_some()
    }

    /// None снаружи — ключа нет; Some(None) — ключ без значения.
    fn raw_get(&self, section: &str, key: &str) -> Option<Option<String>> {
        self.section(section)
            .and_then(|opts| opts.iter().find(|(k, _)| k == key).map(|(_, v)| v.clone()))
    }

    /// Интерполированное значение опции либо None, если её нет.
    pub fn get(&self, section: &str, key: &str) -> Option<String> {
        let raw = self.raw_get(section, key)?;
        match raw {
            Some(v) => Some(self.interpolate(section, &v, 0).unwrap_or(v)),
            None => Some(String::new()),
        }
    }

    /// Семантика configparser.getboolean: true/yes/on/1; отсутствие опции — false.
    pub fn get_bool(&self, section: &str, key: &str) -> bool {
        self.get(section, key)
            .map(|v| matches!(v.to_lowercase().as_str(), "true" | "yes" | "on" | "1"))
            .unwrap_or(false)
    }

    /// Интерполяция значений: ${section:key} / ${key} / $$.
    pub fn interpolate(
        &self,
        cur_section: &str,
        value: &str,
        depth: usize,
    ) -> Result<String, String> {
        if depth > 16 {
            return Err("interpolation: глубина превышена (циклическая ссылка)".into());
        }
        let mut out = String::new();
        let mut chars = value.chars().peekable();
        while let Some(ch) = chars.next() {
            if ch != '$' {
                out.push(ch);
                continue;
            }
            match chars.peek().copied() {
                Some('$') => {
                    chars.next();
                    out.push('$');
                }
                Some('{') => {
                    chars.next();
                    let mut varname = String::new();
                    let mut closed = false;
                    for c in chars.by_ref() {
                        if c == '}' {
                            closed = true;
                            break;
                        }
                        varname.push(c);
                    }
                    if !closed {
                        return Err(format!("interpolation: незакрытая '${{' в '{value}'"));
                    }
                    let (sec, key) = match varname.split_once(':') {
                        Some((s, k)) => (s.to_string(), k.to_lowercase()),
                        None => (cur_section.to_string(), varname.to_lowercase()),
                    };
                    let raw = self
                        .raw_get(&sec, &key)
                        .flatten()
                        .ok_or_else(|| format!("interpolation: нет опции '{key}' в секции '{sec}'"))?;
                    out.push_str(&self.interpolate(&sec, &raw, depth + 1)?);
                }
                _ => return Err(format!("interpolation: некорректный '$' в '{value}'")),
            }
        }
        Ok(out)
    }
}

/// Значение из списка опций секции (key, value).
pub fn lookup(opts: &[(String, Option<String>)], key: &str) -> Option<String> {
    opts.iter().find(|(k, _)| k == key).and_then(|(_, v)| v.clone())
}

/// Список опций секции с проинтерполированными значениями.
pub fn interpolated_section(ini: &Ini, name: &str) -> Vec<(String, Option<String>)> {
    ini.section(name)
        .map(|opts| {
            opts.iter()
                .map(|(k, v)| {
                    let v = v
                        .as_ref()
                        .map(|raw| ini.interpolate(name, raw, 0).unwrap_or_else(|_| raw.clone()));
                    (k.clone(), v)
                })
                .collect()
        })
        .unwrap_or_default()
}
