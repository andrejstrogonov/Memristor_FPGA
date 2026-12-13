# Мониторинг стека Memristor_FPGA

Prometheus, Grafana, Jenkins, Nexus и Komodo уже подняты — этот каталог
содержит код-как-конфиг для их интеграции (по максимуму, без дублей).

| Что | Файл | Куда |
|---|---|---|
| Scrape-джобы Prometheus | `prometheus/prometheus.yml` | добавить в рабочий конфиг Prometheus |
| Datasource + дашборд Grafana | `grafana/provisioning/`, `grafana/dashboards/memristor-fpga.json` | импорт: `bash tools/grafana_import.sh` |
| Логи (Loki) | `loki/config.yml`, `alloy/config.alloy` | сервисы `loki`/`alloy` в `docker-compose.yml` |
| Трейсы (Tempo/OTLP) | `tempo/config.yml`, `alloy/config.alloy` | сервисы `tempo`/`alloy` в `docker-compose.yml` |
| Datasources Loki/Tempo | `grafana/provisioning/datasources/observability.yml` | provisioning Grafana или `bash tools/grafana_import.sh` |
| textfile-коллектор метрик ofrunner | `textfile/` | монтируется в `node-exporter:/textfile` и `openfpga:/textfile` |

## Логи и трейсы

`alloy` читает stdout/stderr контейнеров через Docker socket и отправляет их
в Loki (`http://loki:3100`). OTLP gRPC/HTTP (4317/4318) прокидывается в Tempo;
порты Alloy на хосте — 4319/4320, UI — http://localhost:12346. Grafana
подключается к `loki:3100` и `tempo:3200`; datasource-ы заводятся
`observability.yml` (uid `loki`/`tempo`). Все три сервиса должны находиться в
одной docker-сети с Grafana — её имя задаёт `GRAFANA_NETWORK`
(по умолчанию `memristor-fpga_default`).

## Панели дашборда `Memristor_FPGA` (uid: `memristor-fpga`)

* **Стек (up)** — живость `jenkins`, `node-exporter`, `prometheus`.
* **Хост ВМ** — CPU/RAM/диск (node-exporter).
* **CI (Jenkins)** — online, очередь (`jenkins_queue_size_value`).
* **Flow OpenFPGA** — метрики раннера `ofrunner` через textfile-коллектор:
  `ofrunner_jobs_total`, `ofrunner_jobs_cached_total` (сколько job'ов прошло
  без полного прогона), `ofrunner_jobs_failed_total`,
  `ofrunner_job_duration_seconds{name,cached}`, `ofrunner_jobs_pending/running`,
  `ofrunner_task_duration_seconds`.

## Путь метрик прогонов

```
ofrunner --metrics-dir <dir>  ->  dir/ofrunner.prom   (в compose: monitoring/textfile)
node-exporter --collector.textfile.directory=<dir>    ->  /metrics  (job: node-exporter)
Prometheus scrape node-exporter:9100                  ->  Grafana (datasource uid: prometheus)
```

В Jenkins (стадия `flow`) `ofrunner` пишет метрики в
`/usr/local/share/ofrunner`, после прогона они копируются в
`monitoring/textfile/` (см. `Jenkinsfile`).
