# ofrunner — нативный Rust-раннер задач OpenFPGA

Полный порт двух Python-скриптов OpenFPGA на Rust без интерпретатора:

| Python (OpenFPGA d8714f067) | Rust |
|---|---|
| `openfpga_flow/scripts/run_fpga_task.py` | `runner/src/task.rs` + `exec.rs` |
| `openfpga_flow/scripts/run_fpga_flow.py` | `runner/src/flow.rs` |

## Возможности

* **Параллелизм** — по умолчанию все job'ы (arch × benchmark × script param)
  исполняются одновременно; `--maxthreads N` ограничивает пул.
* **Merge-on-completion** — результат каждого job'а (валидируется `vpr_stat.result`)
  сразу мержится в `task_result.csv` в run-каталоге и в `ofrunner.prom`
  (Prometheus textfile для node-exporter/Grafana).
* **Инкрементальный прогон** — fingerprint job'а (SHA-256 по argv без путей
  run-каталога + содержимое `task.conf`/arch/benчмарков/шаблонов/конфов CAD)
  сверяется с прошлыми успешными прогонами: инвариантные job'ы **пропускаются
  без полного прогона**, артефакты копируются из прошлого `runNNN`.
* **SQLite-состояние для отладки** — `<task>/.ofrunner/state.db`: кэш, сводки
  run'ов, результаты job'ов, шаги, **граф** `run → job → step` и **документы**
  (rendered yosys/openfpga-shell скрипты, preflight-сводка). `--dump-state`
  печатает всё; `--debug` дампит в конце прогона.
* **Единый бинарник** — собран `cargo build --release`, кладётся в
  `/usr/local/bin/ofrunner` (см. `Dockerfile`, стадия `runner-build`).

## Использование

```bash
# Полный прогон задачи (все параллельно)
ofrunner openfpga_flow/tasks/memristor_fir --show_thread_logs

# С метриками для Grafana (textfile-коллектор node-exporter)
ofrunner ... --metrics-dir /textfile

# Сухой прогон: показать сгенерированные команды
ofrunner ... --test_run

# Удалить прогоны
ofrunner ... --remove_run_dir all
ofrunner ... --remove_run_dir 1-3
```

### Опции

```
--maxthreads <N>          ограничить параллелизм N потоками (0 = все)
--remove_run_dir <SPEC>   all | <int[,int...]> | <min>-<max>
--config <FILE>           использовать FILE вместо config/task.conf
--test_run                показать команды без выполнения
--debug                   отладочный режим + дамп состояния
--continue_on_fail        не бросать остальные job'ы при падении
--show_thread_logs        печатать вывод шагов в консоль
--default_tool_path <F>   путь к fpgaflow_default_tool_path.conf
--metrics-dir <DIR>       писать ofrunner.prom (Prometheus textfile)
--no-cache                не пропускать job'ы по кэшу
--force                   игнорировать кэш и перезаписать его
--dump-state              напечатать отладочное состояние (SQLite+граф)
```

## Поддерживаемые flow

* `fpga_flow = yosys_vpr` (по умолчанию), `run_engine = openfpga_shell`:
  yosys (рендер `yosys.ys`) → rewrite-verilog → OpenFPGA Shell
  (`<top>_run.openfpga` + `openfpga -batch -f`) → извлечение
  `vpr_stat.result` по regex из `fpgaflow_default_tool_path.conf`.
* `vpr_blif` (копирование blif/act/verilog) и `yosys` (только синтез).
* Секция `[FLOW_PARAMETERS]` task.conf транслируется в переменные шаблона
  (например `${VPR_ROUTE_CHAN_WIDTH}`), как в patched-потоке проекта.

## Известные отличия от upstream

* Power-анализ (ACE2) не поддерживается: в runtime-образе нет `ace2`,
  SPICE/power не моделируются (см. RUN_GUIDE §9). При `power_analysis=true`
  раннер завершается с понятной ошибкой.
* `--config` реально переопределяет task.conf (в upstream флаг игнорируется).
* аварийный `os._exit(1)` при падении job'а сохранён (`--continue_on_fail`
  отключает).

## Сборка

```bash
cd runner && cargo build --release
# либо через Docker (стадия runner-build в корневом Dockerfile)
docker build --target runner-build -t ofrunner-build .
```

Бинарники: `runner/target/release/ofrunner` и `runner/target/release/conductor`.

Зависимости: `regex`, `rusqlite` (bundled SQLite, требует gcc), `tiny_http`,
`base64` (conductor).

## conductor — web-форма для экспериментов с архитектурами

Тот же образ, что и движок; Кирилл поднимает форму в Docker Desktop
(см. `docker-compose.desktop.yml`) и шлёт запуски бэку:

```bash
conductor   # env: LISTEN, JENKINS_URL, JENKINS_USER, JENKINS_TOKEN,
            # JENKINS_JOB, NEXUS_URL, NEXUS_RAW_REPO, GRAFANA_URL,
            # TASK_ARCH_DIR, BENCHMARKS, ENGINE_IMAGE
```

Страницы: `/` (форма: XML-архитектуры + бенчмарки + запуск/пересборка),
`/run` (POST → Jenkins `buildWithParameters`: `VPR_ARCH_XML`/`OPENFPGA_ARCH_XML`
base64 + `BENCHMARKS` + `DEPLOY_NEXUS`), `/runs`, `/runs/<n>` (стадии wfapi +
ссылки на Nexus/Grafana), `/healthz`.

Дистрибутив (движок + форма + мониторинг) публикуется в Nexus стадией
`deploy-artifacts` Jenkinsfile'а как `memristor-fpga-dist.tgz`.
