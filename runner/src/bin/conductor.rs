//! Conductor — web-форма для экспериментов с архитектурами Memristor_FPGA.
//!
//! Движок поднят у Кирилла в Docker Desktop (образ взят из Nexus). Форма
//! шлёт запросы на бэк (Jenkins): прогон выбранных бенчмарков с загруженными
//! XML-архитектурами или пересборку движка. Метрики бэка — в Grafana/Prometheus,
//! дистрибутив (движок + форма) — в Nexus.
//!
//! Endpoint'ы:
//!   GET  /             — форма (XML-архитектуры, бенчмарки, запуск)
//!   POST /run          — запуск flow / пересборка движка через Jenkins
//!   GET  /runs         — последний прогон + стадии + Nexus/Grafana-ссылки
//!   GET  /runs/<n>     — статус конкретного прогона
//!   GET  /healthz      — JSON-хелсчек
//!
//! Конфигурация — env (см. .env.example): LISTEN, JENKINS_URL, JENKINS_USER,
//! JENKINS_TOKEN, JENKINS_JOB, NEXUS_URL, NEXUS_RAW_REPO, PROMETHEUS_URL,
//! GRAFANA_URL, TASK_ARCH_DIR, BENCHMARKS, ENGINE_IMAGE.

use std::collections::BTreeMap;
use std::io::{Read, Write};
use std::net::TcpStream;
use std::process;
use std::sync::Arc;

use base64::Engine;
use base64::engine::general_purpose::STANDARD as B64;
use tiny_http::{Header, Response, Server};

fn env_or(key: &str, default: &str) -> String {
    std::env::var(key).ok().filter(|v| !v.is_empty()).unwrap_or_else(|| default.to_string())
}

struct Cfg {
    listen: String,
    jenkins_url: String,
    jenkins_user: String,
    jenkins_token: String,
    jenkins_job: String,
    nexus_url: String,
    nexus_raw_repo: String,
    grafana_url: String,
    task_arch_dir: String,
    benchmarks: Vec<String>,
    engine_image: String,
}

fn cfg() -> Cfg {
    Cfg {
        listen: env_or("LISTEN", "0.0.0.0:8085"),
        jenkins_url: env_or("JENKINS_URL", "http://localhost:8081"),
        jenkins_user: env_or("JENKINS_USER", "admin"),
        jenkins_token: env_or("JENKINS_TOKEN", ""),
        jenkins_job: env_or("JENKINS_JOB", "memristor-fpga"),
        nexus_url: env_or("NEXUS_URL", "http://nexus:8081"),
        nexus_raw_repo: env_or("NEXUS_RAW_REPO", "openfpga-artifacts"),
        grafana_url: env_or("GRAFANA_URL", "http://localhost:3000"),
        task_arch_dir: env_or(
            "TASK_ARCH_DIR",
            "/opt/openfpga/openfpga_flow/tasks/memristor_fir",
        ),
        benchmarks: env_or(
            "BENCHMARKS",
            "counterup16_1clk_posedge_sync_resetp,alu4,s38417,fsm_4state",
        )
        .split(',')
        .map(|s| s.trim().to_string())
        .filter(|s| !s.is_empty())
        .collect(),
        engine_image: env_or("ENGINE_IMAGE", "openfpga-rram:0.4.0-ubi10.2-of-d8714f067"),
    }
}

// ---------------- утилиты ----------------
fn urlencode(s: &str) -> String {
    let mut out = String::new();
    for &b in s.as_bytes() {
        match b {
            b'A'..=b'Z' | b'a'..=b'z' | b'0'..=b'9' | b'-' | b'_' | b'.' | b'~' => out.push(b as char),
            _ => out.push_str(&format!("%{b:02X}")),
        }
    }
    out
}

fn percent_decode(s: &str) -> String {
    let b = s.as_bytes();
    let mut out: Vec<u8> = Vec::with_capacity(b.len());
    let mut i = 0;
    while i < b.len() {
        if b[i] == b'%' && i + 2 < b.len() {
            if let Ok(v) = u8::from_str_radix(&s[i + 1..i + 3], 16) {
                out.push(v);
                i += 3;
                continue;
            }
        }
        out.push(b[i]);
        i += 1;
    }
    String::from_utf8_lossy(&out).into_owned()
}

fn html_escape(s: &str) -> String {
    s.replace('&', "&amp;")
        .replace('<', "&lt;")
        .replace('>', "&gt;")
        .replace('"', "&quot;")
}

fn parse_form(body: &str) -> BTreeMap<String, String> {
    let mut map = BTreeMap::new();
    for pair in body.split('&') {
        if let Some((k, v)) = pair.split_once('=') {
            map.insert(percent_decode(k), percent_decode(v));
        } else if !pair.is_empty() {
            map.insert(percent_decode(pair), String::new());
        }
    }
    map
}

/// Минимальный HTTP-клиент (std): возврат (status, body, set-cookie).
fn http(
    url: &str,
    method: &str,
    user: &str,
    pass: &str,
    headers: &[(String, String)],
    body: Option<&str>,
) -> Result<(u16, String, String), String> {
    let url = url.trim_start_matches("http://").trim_start_matches("https://");
    let (hostport, path) = match url.find('/') {
        Some(i) => (url[..i].to_string(), url[i..].to_string()),
        None => (url.to_string(), "/".to_string()),
    };
    let addr = if hostport.contains(':') {
        hostport.clone()
    } else {
        format!("{hostport}:80")
    };
    let mut stream = TcpStream::connect(&addr).map_err(|e| format!("connect {hostport}: {e}"))?;
    stream
        .set_read_timeout(Some(std::time::Duration::from_secs(10)))
        .map_err(|e| e.to_string())?;

    let auth = if !pass.is_empty() {
        format!("Authorization: Basic {}\r\n", B64.encode(format!("{user}:{pass}")))
    } else {
        String::new()
    };
    let body = body.unwrap_or("");
    let mut req = format!(
        "{method} {path} HTTP/1.1\r\nHost: {hostport}\r\nUser-Agent: ofrunner-conductor/1.0\r\n{auth}Connection: close\r\n"
    );
    if !body.is_empty() {
        req.push_str(&format!(
            "Content-Type: application/x-www-form-urlencoded\r\nContent-Length: {}\r\n",
            body.len()
        ));
    }
    for (k, v) in headers {
        req.push_str(&format!("{k}: {v}\r\n"));
    }
    req.push_str("\r\n");
    req.push_str(body);
    stream.write_all(req.as_bytes()).map_err(|e| format!("write: {e}"))?;

    let mut resp = Vec::new();
    stream.read_to_end(&mut resp).map_err(|e| format!("read: {e}"))?;
    let text = String::from_utf8_lossy(&resp);
    let head_end = text.find("\r\n\r\n").unwrap_or(text.len());
    let head = &text[..head_end];
    let body = &text[head_end + 4..];

    let status_line = head.lines().next().unwrap_or("HTTP/1.1 000");
    let status: u16 = status_line
        .split_whitespace()
        .nth(1)
        .and_then(|s| s.parse().ok())
        .unwrap_or(0);

    let mut cookies = Vec::new();
    for l in head.lines().skip(1) {
        if l.to_ascii_lowercase().starts_with("set-cookie:") {
            if let Some(v) = l.split_once(':').map(|(_, v)| v.trim()) {
                cookies.push(v.split(';').next().unwrap_or("").to_string());
            }
        }
    }
    Ok((status, body.to_string(), cookies.join("; ")))
}

fn read_file(path: &str) -> String {
    std::fs::read_to_string(path).unwrap_or_default()
}

// ---------------- Jenkins ----------------
fn jenkins_trigger(
    c: &Cfg,
    action: &str,
    vpr_xml: &str,
    of_xml: &str,
    benches: &str,
    deploy: bool,
) -> Result<u16, String> {
    // crumb + cookie одной сессией
    let (_st, crumb_body, cookie) = http(
        &format!("{}/crumbIssuer/api/json", c.jenkins_url),
        "GET",
        &c.jenkins_user,
        &c.jenkins_token,
        &[],
        None,
    )?;
    let crumb_field = {
        let f = json_field(&crumb_body, "crumbRequestField");
        if f.is_empty() { "Jenkins-Crumb".to_string() } else { f }
    };
    let crumb_value = json_field(&crumb_body, "crumb");

    let mut q = vec![
        "RUNNER=rust".to_string(),
        if action == "flow" { "RUN_FLOW=true".into() } else { "RUN_FLOW=false".into() },
    ];
    if !vpr_xml.is_empty() {
        q.push(format!("VPR_ARCH_XML={}", urlencode(&B64.encode(vpr_xml.as_bytes()))));
    }
    if !of_xml.is_empty() {
        q.push(format!("OPENFPGA_ARCH_XML={}", urlencode(&B64.encode(of_xml.as_bytes()))));
    }
    if !benches.is_empty() && benches != "all" {
        q.push(format!("BENCHMARKS={}", urlencode(benches)));
    }
    if deploy {
        q.push("DEPLOY_NEXUS=true".to_string());
    }

    let url = format!(
        "{}/job/{}/buildWithParameters?{}",
        c.jenkins_url,
        c.jenkins_job,
        q.join("&")
    );
    let headers = vec![
        ("Cookie".to_string(), cookie),
        (crumb_field, crumb_value),
    ];
    let (status, _body, _) = http(
        &url,
        "POST",
        &c.jenkins_user,
        &c.jenkins_token,
        &headers,
        None,
    )?;
    Ok(status)
}

fn json_field(body: &str, key: &str) -> String {
    body.split(&format!("\"{key}\""))
        .nth(1)
        .and_then(|s| s.split_once(':').map(|(_, v)| v))
        .map(|v| {
            v.trim()
                .trim_start_matches('"')
                .split(['"', ',', '}', ']'])
                .next()
                .unwrap_or("")
                .to_string()
        })
        .unwrap_or_default()
}

fn jenkins_last_build(c: &Cfg) -> Result<(String, String), String> {
    let (st, body, _) = http(
        &format!("{}/job/{}/lastBuild/api/json?tree=number,building,result,duration", c.jenkins_url, c.jenkins_job),
        "GET", &c.jenkins_user, &c.jenkins_token, &[], None,
    )?;
    if st != 200 {
        return Err(format!("HTTP {st}"));
    }
    let result = if json_field(&body, "building") == "true" {
        "BUILDING".to_string()
    } else {
        json_field(&body, "result")
    };
    Ok((json_field(&body, "number"), result))
}

fn jenkins_stages(c: &Cfg, n: &str) -> Vec<(String, String)> {
    let mut out = Vec::new();
    let (st, body, _) = match http(
        &format!("{}/job/{}/{}/wfapi/describe", c.jenkins_url, c.jenkins_job, n),
        "GET", &c.jenkins_user, &c.jenkins_token, &[], None,
    ) {
        Ok(x) => x,
        Err(_) => return out,
    };
    if st != 200 {
        return out;
    }
    for frag in body.split("{\"name\"").skip(1).take(16) {
        let wrapped = format!("{{\"name\"{frag}");
        out.push((json_field(&wrapped, "name"), json_field(&wrapped, "status")));
    }
    out
}

// ---------------- HTML ----------------
fn page(title: &str, body: &str) -> String {
    format!(
        "<!doctype html><html lang=ru><head><meta charset=utf-8>\
         <meta name=viewport content=\"width=device-width,initial-scale=1\">\
         <title>{title}</title>\
         <style>\
         body{{font:14px/1.45 system-ui;background:#0f1216;color:#d8dee9;margin:0}}\
         .wrap{{max-width:980px;margin:0 auto;padding:24px}}\
         h1{{font-size:20px}} h2{{font-size:15px;border-bottom:1px solid #2c3340;padding-bottom:6px}}\
         label{{display:block}} textarea{{font:12px/1.4 monospace;width:100%;background:#131720;color:#cdd6e4;border:1px solid #2c3340;border-radius:6px;padding:8px;box-sizing:border-box}}\
         .row{{display:flex;gap:12px}} .col{{flex:1}}\
         button{{background:#2d5bff;color:#fff;border:0;border-radius:6px;padding:10px 18px;font-size:14px;cursor:pointer;margin-right:8px}}\
         button.ghost{{background:#26303f}}\
         .badge{{display:inline-block;background:#243242;border-radius:20px;padding:2px 10px;font-size:12px;margin:2px}}\
         a{{color:#7aa2ff}} .hint{{color:#6b7686;font-size:12px}}\
         table{{border-collapse:collapse}} td,th{{padding:6px 12px;border-bottom:1px solid #2c3340}}\
         </style></head><body><div class=wrap>{body}</div></body></html>"
    )
}

fn index_html(c: &Cfg) -> String {
    let vpr = read_file(&format!("{}/vpr_arch_mem.xml", c.task_arch_dir));
    let of = read_file(&format!("{}/openfpga_arch_mem.xml", c.task_arch_dir));
    let benches = c
        .benchmarks
        .iter()
        .map(|b| {
            format!(
                "<label><input type=checkbox name=bench value=\"{}\" checked> <code>{}</code></label>",
                html_escape(b),
                html_escape(b)
            )
        })
        .collect::<Vec<_>>()
        .join("<br>");
    let (last_n, last_s) = jenkins_last_build(c).unwrap_or_else(|_| ("-".into(), "n/a".into()));

    page(
        "Memristor_FPGA — Conductor",
        &format!(
            r#"<h1>Memristor_FPGA — Conductor <span class=hint>эксперименты с архитектурами через XML</span></h1>
<div>
  <a class=badge href="{graf}">Grafana</a>
  <a class=badge href="{nx}/browse/search=raw">Nexus</a>
  <a class=badge href="{jn}/job/{job}">Jenkins</a>
  <a class=badge href="/runs">Прогоны</a>
  <span class=badge>движок: {img}</span>
  <span class=badge>последний прогон: #{last_n} {last_s}</span>
</div>
<form method=post action="/run">
<h2>1. Архитектуры (XML)</h2>
<div class=row>
  <div class=col><label>VPR-архитектура (vpr_arch_mem.xml)
    <textarea name=vpr_xml rows=10 spellcheck=false>{vpr}</textarea></label></div>
  <div class=col><label>OpenFPGA-архитектура (openfpga_arch_mem.xml)
    <textarea name=openfpga_xml rows=10 spellcheck=false>{of}</textarea></label></div>
</div>
<div class=hint>Править прямо в полях или загрузить файл:
  <input type=file onchange="fill(this,'vpr_xml')">
  <input type=file onchange="fill(this,'openfpga_xml')"></div>
<h2>2. Бенчмарки <span class=hint>(по умолчанию — все)</span></h2>
<div class=row>
  <div class=col>{benches}</div>
  <div class=col>
    <label>Действие
      <select name=action>
        <option value=flow>Запустить бенчмарки (flow)</option>
        <option value=rebuild>Только пересборка движка</option>
      </select></label>
    <label><input type=checkbox name=deploy> Deploy в Nexus (образ + артефакты)</label>
  </div>
</div>
<h2>3. Запуск на бэке</h2>
<button>▶ Отправить в Jenkins</button>
</form>
<script>
function fill(inp,ta){{var f=inp.files[0];if(!f)return;var r=new FileReader();
 r.onload=function(e){{document.getElementsByName(ta)[0].value=e.target.result}};r.readAsText(f)}}
var frm=document.querySelector('form');
frm.addEventListener('submit',function(e){{
 var ch=[...frm.querySelectorAll('input[name=bench]:checked')].map(x=>x.value).join(',');
 var h=document.createElement('input');h.type='hidden';h.name='benches';h.value=ch||'all';
 frm.appendChild(h);}});
</script>
</div>"""#,
            graf = html_escape(&c.grafana_url),
            nx = html_escape(&c.nexus_url),
            jn = html_escape(&c.jenkins_url),
            job = html_escape(&c.jenkins_job),
            img = html_escape(&c.engine_image),
            last_n = html_escape(&last_n),
            last_s = html_escape(&last_s),
            vpr = html_escape(&vpr),
            of = html_escape(&of),
            benches = benches,
        ),
    )
}

fn runs_html(c: &Cfg) -> String {
    let mut rows = String::new();
    for n in 0..8 {
        let url = if n == 0 {
            format!("{}/job/{}/lastBuild/api/json?tree=number,building,result", c.jenkins_url, c.jenkins_job)
        } else {
            format!("{}/job/{}/builds?tree=builds[number,result][:1]&buildNumber={}", c.jenkins_url, c.jenkins_job, n)
        };
        let _ = url; // история: показываем только последний + wfapi
        if n == 0 {
            if let Ok((num, res)) = jenkins_last_build(c) {
                let stages = jenkins_stages(c, &num)
                    .into_iter()
                    .map(|(name, st)| format!("<li><b>{}</b>: {}</li>", html_escape(&name), html_escape(&st)))
                    .collect::<String>();
                rows.push_str(&format!(
                    "<tr><td>#{num}</td><td>{res}</td>\
                     <td><a href=\"{jn}/job/{job}/{num}\">консоль</a></td>\
                     <td><a href=\"{nx}/repository/{repo}/{num}/run-latest.tgz\">Nexus (артефакты)</a></td>\
                     <td><ul>{stages}</ul></td></tr>",
                    jn = c.jenkins_url, job = c.jenkins_job, num = num, nx = c.nexus_url, repo = c.nexus_raw_repo
                ));
            }
        }
    }
    page(
        "Прогоны",
        &format!(
            "<h2>Прогоны (Jenkins {jn}/job/{job})</h2><table>{rows}</table>\
             <p><a href=\"/\">← форма</a> · <a href=\"{grf}/d/memristor-fpga\">Grafana: Memristor_FPGA</a></p>",
            jn = c.jenkins_url, job = c.jenkins_job, grf = c.grafana_url
        ),
    )
}

fn run_html(c: &Cfg, n: &str) -> String {
    let mut st = format!("Прогон #{n}");
    if let Ok((num, res)) = jenkins_last_build(c) {
        if num == n {
            st = format!("Прогон #{num}: <b>{res}</b>");
        }
    }
    let stages = jenkins_stages(c, n)
        .into_iter()
        .map(|(name, s)| format!("<li><b>{}</b>: {}</li>", html_escape(&name), html_escape(&s)))
        .collect::<String>();
    page(
        &format!("Прогон #{n}"),
        &format!(
            "<h2>{st}</h2><ul>{stages}</ul>\
             <p><a href=\"{jn}/job/{job}/{n}\">консоль Jenkins</a> · \
             <a href=\"{nx}/repository/{repo}/{n}/run-latest.tgz\">артефакты в Nexus</a> · \
             <a href=\"{grf}/d/memristor-fpga\">Grafana</a></p>\
             <p><a href=\"/runs\">← прогоны</a> · <a href=\"/\">форма</a></p>",
            jn = c.jenkins_url, job = c.jenkins_job, nx = c.nexus_url, repo = c.nexus_raw_repo, grf = c.grafana_url
        ),
    )
}

fn main() {
    let c = Arc::new(cfg());
    let server = match Server::http(&c.listen) {
        Ok(s) => s,
        Err(e) => {
            eprintln!("ERROR: не удалось поднять сервер на {}: {e}", c.listen);
            process::exit(1);
        }
    };
    println!("Conductor listening on http://{}", c.listen);
    println!(
        "  Jenkins: {}  job={}  Grafana: {}  Nexus: {}",
        c.jenkins_url, c.jenkins_job, c.grafana_url, c.nexus_url
    );

    for mut request in server.incoming_requests() {
        let c = Arc::clone(&c);
        let mut body = String::new();
        request
            .as_reader()
            .read_to_string(&mut body)
            .ok();

        let url = request.url().to_string();
        let resp: Response<std::io::Cursor<Vec<u8>>> = match route(&c, &url, &body) {
            Route::Html(code, html) => Response::from_string(html)
                .with_status_code(code)
                .with_header(Header::from_bytes("Content-Type", "text/html; charset=utf-8").unwrap()),
            Route::Redirect(url) => Response::from_data(Vec::new())
                .with_status_code(302)
                .with_header(Header::from_bytes("Location", url.as_str()).unwrap()),
            Route::Json(code, json) => Response::from_string(json)
                .with_status_code(code)
                .with_header(Header::from_bytes("Content-Type", "application/json").unwrap()),
        };
        let _ = request.respond(resp);
    }
}

enum Route {
    Html(u16, String),
    Redirect(String),
    Json(u16, String),
}

fn route(c: &Cfg, url: &str, body: &str) -> Route {
    if url == "/" {
        return Route::Html(200, index_html(c));
    }
    if url == "/healthz" {
        return Route::Json(200, format!("{{\"ok\":true,\"jenkins\":\"{}\"}}", c.jenkins_url));
    }
    if url.starts_with("/runs/") {
        let n = url.trim_start_matches("/runs/").split(['/', '?']).next().unwrap_or("");
        return Route::Html(200, run_html(c, n));
    }
    if url == "/runs" {
        return Route::Html(200, runs_html(c));
    }
    if url == "/run" {
        let form = parse_form(body);
        let action = form.get("action").map(String::as_str).unwrap_or("flow");
        return match jenkins_trigger(
            c,
            action,
            form.get("vpr_xml").map(String::as_str).unwrap_or(""),
            form.get("openfpga_xml").map(String::as_str).unwrap_or(""),
            form.get("benches").map(String::as_str).unwrap_or("all"),
            form.get("deploy") == Some(&"on".to_string()),
        ) {
            Ok(201) | Ok(200) => Route::Redirect("/runs".into()),
            Ok(s) => Route::Html(500, format!("<pre>Jenkins ответил HTTP {s}</pre><p><a href=\"/\">← форма</a></p>")),
            Err(e) => Route::Html(500, format!("<pre>{}</pre><p><a href=\"/\">← форма</a></p>", html_escape(&e))),
        };
    }
    if url.starts_with("/rebuild") {
        return match jenkins_trigger(c, "rebuild", "", "", "all", false) {
            Ok(201) | Ok(200) => Route::Redirect("/runs".into()),
            Ok(s) => Route::Html(500, format!("<pre>Jenkins HTTP {s}</pre>")),
            Err(e) => Route::Html(500, format!("<pre>{}</pre>", html_escape(&e))),
        };
    }
    Route::Html(404, "<h2>Not found</h2><p><a href=\"/\">← форма</a></p>".into())
}
