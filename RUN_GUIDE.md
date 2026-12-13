# Руководство по запуску Memristor_FPGA в VMware (Ubuntu 24.04 LTS)

Полный маршрут `RTL → VPR (place & route) → OpenFPGA Shell → fabric +
битстрим` для ПЛИС с мемристорными (1T1R RRAM) коммутационными элементами.

Документ описывает три способа запуска:

| Способ | Когда использовать | Docker | Время первого запуска |
|---|---|---|---|
| **A. Нативный** (основной по ТЗ) | ВМ Ubuntu 24.04 без Docker | не нужен | ~40–60 мин (сборка OpenFPGA) |
| **B. Docker Compose** | Воспроизводимый прогон в ВМ | нужен | ~3–5 мин (кэш) |
| **C. Jenkins CI** | Полный CI-пайплайн + гейт мемристорности | нужен | ~2 мин после прогрева кэша |

Варианты A и B выполняют один и тот же flow и дают одни и те же
артефакты; вариант C дополнительно автоматизирует сборку и проверку.

---

## 1. Создание виртуальной машины в VMware

### 1.1. Требования

| Ресурс | Минимум | Рекомендуется |
|---|---|---|
| CPU | 2 ядра (x86_64) | 4 ядра |
| RAM | 8 ГБ | **16 ГБ** |
| Диск | 40 ГБ | 80 ГБ (thin provisioning) |
| Сеть | NAT | NAT |
| Виртуализация | VT-x/AMD-V включена в BIOS хоста | — |

> Сборка OpenFPGA (Yosys + ABC + VPR + OpenFPGA) требует много RAM на
> параллельную компиляцию. При 8 ГБ используйте `-j2`; при 16 ГБ — `-j4`.

### 1.2. Создание ВМ (VMware Workstation Pro/Player)

1. Скачайте ISO **Ubuntu 24.04.x LTS Desktop** (или Server) с
   https://releases.ubuntu.com/24.04/.
2. `File → New Virtual Machine → Typical`:
   - установщик: ISO-образ Ubuntu 24.04;
   - имя: `Memristor-FPGA-Ubuntu`;
   - диск: 80 ГБ, «Store virtual disk as a single file»;
   - `Customize Hardware`: CPU 4, RAM 16384 МБ, сеть NAT.
3. В настройках ВМ (`VM → Settings`):
   - `Processors`: включите **Virtualize Intel VT-x/EPT or AMD-V/RVI**;
   - `Display`: снимите **Accelerate 3D graphics** (не требуется для CLI);
   - `Options → VMware Tools`: включите синхронизацию времени.
4. Установите Ubuntu (минимальная установка, пользователь `kirill` или
   свой), затем:
   ```bash
   sudo apt update && sudo apt upgrade -y
   sudo apt install -y open-vm-tools open-vm-tools-desktop git curl
   ```
   Перезагрузите ВМ — буфер обмена и общие папки заработают.
5. Сделайте снапшот «Clean Ubuntu» (`VM → Snapshot → Take Snapshot`).

> **Важно:** клонируйте репозиторий **внутри ВМ** (`git clone`), а не
> копируйте каталог zip-архивом из Windows: при копировании symlink
> `latest` превращается в каталог, что ломает `run_fpga_task.py`
> (`IsADirectoryError: 'latest'`). Если это уже произошло — см. § 7.

---

## 2. Способ A — нативный запуск (без Docker)

### 2.1. Системные зависимости (Ubuntu 24.04)

```bash
sudo apt install -y \
  build-essential cmake ninja-build ccache patch git perl pkg-config \
  autoconf automake tcl tcl-dev tk tk-dev flex bison gawk wget curl \
  ca-certificates swig libgtest-dev libcapnp-dev capnproto \
  libboost-all-dev libeigen3-dev libxml2-dev libxml++2.6-dev \
  libtbb-dev libffi-dev zlib1g-dev libreadline-dev libevent-dev \
  libjson-c-dev python3 python3-pip iverilog
```

Python-зависимости flow-скриптов (в Ubuntu 24.04 действует PEP 668):

```bash
pip3 install --break-system-packages envyaml humanize coloredlogs pyverilog
```

### 2.2. Сборка OpenFPGA с патчем RRAM-mux

Стоковый OpenFPGA не генерирует memory-субмодули и битстрим для
RRAM-мультиплексоров — для сквозного маршрута обязателен патч
`patches/role1_run031.patch` (6 файлов ядра, см. п. 5.2 статьи).

```bash
# 1) Исходники (закреплённый коммит, из которого собран официальный образ)
cd ~
git clone https://github.com/lnis-uofu/OpenFPGA.git
cd ~/OpenFPGA
git checkout d8714f067
git submodule update --init --recursive
# ВАЖНО: .git сабмодуля abc не удалять — его требует YosysAbcSubmodule.cmake

# 2) Проект (можно клонировать куда угодно; ниже — внутрь ~/OpenFPGA)
cd ~/OpenFPGA
git clone https://github.com/andrejstrogonov/Memristor_FPGA.git

# 3) Патч (проверка + применение)
cd ~/OpenFPGA
git apply --check Memristor_FPGA/patches/role1_run031.patch && \
  git apply Memristor_FPGA/patches/role1_run031.patch

# 4) Сборка (Yosys, ABC, VPR, OpenFPGA)
make all -j"$(nproc)"        # на 4 ядрах ~40–60 мин, повторно — быстрее
```

Проверка, что всё собралось:

```bash
ls build/openfpga/openfpga build/vpr/vpr build/yosys/yosys
```

### 2.3. Модели RRAM-ячеек в библиотеке клеток

Аналог docker-bind-mount (см. `docker-compose.yml`) при нативном запуске
заменяется копированием:

```bash
cp ~/OpenFPGA/Memristor_FPGA/rram_1t1r.v \
   ~/OpenFPGA/Memristor_FPGA/rram_ccff.v \
   ~/OpenFPGA/openfpga_flow/openfpga_cell_library/verilog/
```

### 2.4. Запуск flow

```bash
cd ~/OpenFPGA
source openfpga.sh
export LD_LIBRARY_PATH=$OPENFPGA_PATH/build/yosys:$OPENFPGA_PATH/build/openfpga:$LD_LIBRARY_PATH

# сухой прогон (проверка команд без выполнения)
python3 openfpga_flow/scripts/run_fpga_task.py Memristor_FPGA --test_run

# полный flow: Yosys -> VPR -> OpenFPGA Shell
python3 openfpga_flow/scripts/run_fpga_task.py Memristor_FPGA --show_thread_logs
```

Успешное завершение — строка вида:

```
00_counterup16_1clk_posedge_sync_resetp_DEFAULT Finished with returncode 0
Task execution completed
```

### 2.5. Проверка артефактов и гейт мемристорности

```bash
cd ~/OpenFPGA/Memristor_FPGA
RUN=$(ls -d run[0-9]* | tail -n1)          # или latest (symlink)
ls "$RUN"/vpr_arch_mem/*/*/DEFAULT/SRC/
ls -l "$RUN"/vpr_arch_mem/*/*/DEFAULT/fabric_bitstream.bit

bash tests/verify_rram.sh latest
# ожидаемо: VERIFY_RRAM: PASS — мемристорная цепочка доказана
```

Очистка прогонов:

```bash
python3 openfpga_flow/scripts/run_fpga_task.py Memristor_FPGA --remove_run_dir all
```

---

## 3. Способ B — Docker Compose в ВМ

### 3.1. Установка Docker Engine + Compose plugin

```bash
sudo apt update
sudo apt install -y ca-certificates curl gnupg
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
  sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo $VERSION_CODENAME) stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io \
  docker-buildx-plugin docker-compose-plugin
sudo usermod -aG docker $USER
newgrp docker           # или перелогиниться
docker run --rm hello-world
```

### 3.2. Сборка и прогон

```bash
cd ~/Memristor_FPGA          # клон репозитория внутри ВМ

docker compose build          # multi-stage: toolchain || ofsrc || runner-build -> compile -> runtime
docker compose run --rm openfpga        # только flow (нативный Rust-раннер ofrunner)
docker compose up --wait verify         # flow + гейт мемристорности
```

Задачу запускает нативный Rust-раннер `ofrunner` (порт `run_fpga_task.py` +
`run_fpga_flow.py`: yosys → rewrite → OpenFPGA Shell — без Python).
Job'ы идут параллельно, при неизменных входах повторный прогон пропускается
(артефакты берутся из кэша прошлого `runNNN`), метрики пишутся в
`monitoring/textfile/ofrunner.prom` и попадают в Grafana.

Независимые Docker stages `build-deps`, `ofsrc`, `runner-build` и
`runtime-base` могут собираться BuildKit параллельно. Все остальные stages
используют AlmaLinux 10 Minimal с glibc 2.39 (UBI 10.2 убрал из appstream
пакеты flex/ccache; EPEL даёт ccache и iverilog). Затем отдельные stages
накладывают RRAM-патч, собирают OpenFPGA и переносят в runtime используемые
исполняемыми файлами системные библиотеки.

Результаты появляются в каталоге проекта (bind-mount в
`.../tasks/memristor_fir`): `runNNN/` и symlink `latest/`, внутри —
`vpr_arch_mem/<bench>/DEFAULT/{SRC,fabric_bitstream.bit,...}`.

---

## 4. Способ C — Jenkins CI в ВМ

### 4.1. Запуск Jenkins

```bash
cd ~/Memristor_FPGA
docker volume create jenkins_home     # volume объявлен external в compose
docker compose up -d jenkins
docker logs -f jenkins                # дождаться "Jenkins is fully up and running"
```

Первый вход:

```bash
docker exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

Откройте `http://<IP-ВМ>:8081`, введите пароль, создайте администратора
(или оставьте `admin` + задайте пароль). Плагины `git`,
`workflow-aggregator`, `pipeline-stage-view` уже предустановлены образом
`jenkins/`; при необходимости установите их через `Manage Jenkins →
Plugins`.

Создайте API-токен: `admin → Configure → API Token → Add new Token`.

### 4.2. Создание job (REST, из `jenkins/job-config.xml`)

```bash
export J=http://localhost:8081 U=admin T=<API-TOKEN>
COOKIE=$(mktemp)
CRUMB=$(curl -s -c "$COOKIE" -u "$U:$T" "$J/crumbIssuer/api/json" \
  | python3 -c 'import sys,json;print(json.load(sys.stdin)["crumb"])')

# создать job (если уже существует — обновить config.xml)
curl -fsS -b "$COOKIE" -u "$U:$T" -H "Jenkins-Crumb: $CRUMB" \
  -H "Content-Type: application/xml" --data-binary @jenkins/job-config.xml \
  "$J/createItem?name=memristor-fpga" || \
curl -fsS -b "$COOKIE" -u "$U:$T" -H "Jenkins-Crumb: $CRUMB" \
  -H "Content-Type: application/xml" --data-binary @jenkins/job-config.xml \
  "$J/job/memristor-fpga/config.xml"
```

Либо в UI: `New Item → Pipeline → Pipeline script from SCM`, SCM Git —
`https://github.com/andrejstrogonov/Memristor_FPGA.git`, ветка `*/main`,
script path `Jenkinsfile`.

### 4.3. Полный прогон с гейтом

```bash
curl -s -b "$COOKIE" -u "$U:$T" -H "Jenkins-Crumb: $CRUMB" -X POST \
  "$J/job/memristor-fpga/buildWithParameters?RUN_FLOW=true"

# статус стадий (Workflow API)
curl -s -u "$U:$T" "$J/job/memristor-fpga/lastBuild/wfapi/describe" | python3 -m json.tool

# хвост лога
curl -s -u "$U:$T" "$J/job/memristor-fpga/lastBuild/consoleText" | tail -n 40
```

Или в UI: `memristor-fpga → Build with Parameters → RUN_FLOW=true → Build`.

Стадии: `independent-stages` → `patched-source` → `compile` → `runtime` →
`flow` → `verify` → (`deploy-artifacts` при DEPLOY_NEXUS=true). Артефакты
(`run-latest/**`) архивируются Jenkins'ом, гейт `verify` обязан вывести
`VERIFY_RRAM: PASS`. Flow исполняется по умолчанию нативным Rust-раннером
(параметр `RUNNER=rust`, см. § 4.6).

> Jenkins-контейнер использует проброшенный `/var/run/docker.sock`, поэтому
> сборка образов идёт на хосте ВМ и делит BuildKit-кэш с локальными
> сборками (повторные стадии — секунды).

### 4.4. Мониторинг: Prometheus + Grafana (стек уже поднят)

Prometheus и Grafana работают во внешнем стеке — compose их не дублирует.
На ВМ достаточно поднять `node-exporter` (отдаёт метрики хоста и
`ofrunner.prom` через textfile-коллектор, порт 9100 без публикации):

```bash
docker compose up -d node-exporter
```

Что мониторится (источники метрик):

| Источник метрик | Механизм |
|---|---|
| Хост ВМ (CPU/RAM/диск) | `node-exporter` (pid: host, rootfs) на `<ВМ>:9100` |
| Jenkins | прометей-плагин, endpoint `/prometheus/` (scrape-джоб `jenkins` — в `monitoring/prometheus/prometheus.yml`) |
| Прогоны OpenFPGA | `ofrunner` пишет `monitoring/textfile/ofrunner.prom`, node-exporter отдаёт через textfile-коллектор |

Импорт датасорса и дашборда в уже запущенную Grafana (одной командой):

```bash
export GRAFANA_ADMIN_PASSWORD=... PROMETHEUS_URL="http://<prom>/" GRAFANA_URL="http://<grafana>:3000/"
bash tools/grafana_import.sh     # Prometheus datasource (uid: prometheus) + дашборд Memristor_FPGA
```

Файл `monitoring/grafana/dashboards/memristor-fpga.json` можно открыть как
новый дашборд и вручную. Scrape-конфиг для уже работающего Prometheus:
достаточно добавить из `monitoring/prometheus/prometheus.yml` джобы
`node-exporter` и `jenkins` (см. `up{job="..."}`).

Логи и трейсы CI: `loki`, `tempo` и `alloy` поднимаются тем же compose:

```bash
docker compose up -d loki tempo alloy
docker compose ps loki tempo alloy
docker compose logs --tail 50 alloy     # отправка docker-логов в Loki
```

Alloy собирает stdout/stderr контейнеров (Jenkins, одноразовых flow-контейнеров)
и OTLP-трейсы; Grafana видит их через datasource-ы `loki`/`tempo` из
`monitoring/grafana/provisioning/datasources/observability.yml`. Имя внешней
сети Grafana при необходимости задаётся `GRAFANA_NETWORK` (см. `.env.example`).

### 4.5. Nexus + Komodo — хранение артефактов

Обе системы уже запущены. Один раз провизорить репозитории:

```bash
export NEXUS_PASS=... KOMODO_PASS=...          # см. .env.example
bash tools/registry_provision.sh
```

Скрипт идемпотентно создаёт: **Nexus** — docker hosted `openfpga`
(connector :8082) + raw `openfpga-artifacts`; **Komodo** —
docker `openfpga-docker` + generic `openfpga-artifacts`.

Деплой из Jenkins (`DEPLOY_NEXUS=true`, креды — credentials `nexus` и `komodo`):

* образ `openfpga-rram:<tag>` → Nexus `$NEXUS_HOST/$NEXUS_DOCKER_REPO/openfpga-rram:<tag>` и
  Komodo `$KOMODO_HOST/$KOMODO_DOCKER_REPO/openfpga-rram:<tag>`;
* артефакты flow → `$NEXUS_URL/repository/$NEXUS_RAW_REPO/<build>/run-latest.tgz`
  и `$KOMODO_URL/$KOMODO_RAW_REPO/<build>/run-latest.tgz`.

Все endpoint'ы и имена репозиториев — параметры job (по умолчанию из
`.env.example`).

### 4.6. Rust-раннер задач (ofrunner)

Стадии `flow` по умолчанию используют нативный Rust-раннер (`RUNNER=rust`) —
полный порт `run_fpga_task.py` + `run_fpga_flow.py` без Python:

```bash
ofrunner openfpga_flow/tasks/memristor_fir --show_thread_logs --metrics-dir /textfile
# выборка бенчмарков (форма Conductor шлёт такой вызов):
ofrunner openfpga_flow/tasks/memristor_fir --benchmarks bench0,bench2
```

Особенности (детали — `runner/README.md`):
* все job'ы выполняются параллельно; результат каждого сразу мержится в
  `task_result.csv` и метрики (merge-on-completion);
* инкрементальность: при неизменных входах (архитектура/бенчмарки/task.conf)
  job'ы пропускаются без полного прогона — артефакты берутся из прошлого `runNNN`;
* `--benchmarks <список>` — выборка бенчмарков (по имени секции `benchN` или
  top-модулю);
* для отладки: SQLite `<task>/.ofrunner/state.db` (кэш + граф `run→job→step` +
  rendered-документы), `ofrunner ... --dump-state`.

Бинарник собирается в Dockerfile (стадия `runner-build`, `cargo build --release`).

### 4.7. Поток «Кирилл»: Conductor → Jenkins → Nexus → Grafana

Кирилл имеет **только движок в Docker Desktop** (образ из Nexus) и web-форму
`conductor` (в том же образе); администратор мониторит весь бэк через
Grafana/Prometheus, а пересборка и деплой идут через Jenkins.

```bash
# На стороне Кирилла (см. docker-compose.desktop.yml):
#   docker login $NEXUS_HOST && docker pull $NEXUS_HOST/${NEXUS_DOCKER_REPO:-openfpga}/openfpga-rram:<tag>
docker compose -f docker-compose.desktop.yml --env-file .env up -d conductor
# форма: http://localhost:8085
```

Форма (`conductor`, Rust-бинарник, страницы `/`, `/run`, `/runs`, `/runs/<n>`):
1. **Архитектуры XML** — редактируются прямо в форме или загружаются файлом
   (`vpr_arch_mem.xml`, `openfpga_arch_mem.xml`) → эксперименты с любыми
   архитектурами;
2. **Бенчмарки** — чекбоксы, по умолчанию все четыре
   (`counterup16_1clk_posedge_sync_resetp,alu4,s38417,fsm_4state`);
3. Запуск → Jenkins (`buildWithParameters` с crumb): `VPR_ARCH_XML`/
   `OPENFPGA_ARCH_XML` (base64), `BENCHMARKS`, `DEPLOY_NEXUS`;
4. Статус — стадии Jenkins (wfapi) + ссылки на артефакты в Nexus и дашборд Grafana.

Jenkins (стадия `flow`) декодирует XML, `ofrunner` гоняет выбранные бенчмарки,
метрики идут в Prometheus/Grafana; стадия `deploy-artifacts` кладёт в Nexus:
* docker-образ `openfpga-rram:<tag>` (движок + форма для Kirill);
* `run-latest.tgz` (артефакты прогона);
* `memristor-fpga-dist.tgz` (дистрибутив: Dockerfile, compose, runner, форма,
  мониторинг, docs, `.env.example`).

---

## 5. Что считается успехом

| Проверка | Ожидаемый результат |
|---|---|
| Код возврата flow | `0` (`Finished with returncode 0`) |
| `fabric_bitstream.bit` | существует, размер ~6 КБ |
| `SRC/muxes.v` | модули `mux_rram_1level_sizeN` |
| `SRC/mux_primitives.v` | структурные RRAM-MUX + элементы `PROG_TE` (`blb`/`wl`) |
| `SRC/memories.v` | цепочка `ccff_rram_0_ → ccff_rram_1_ → …` |
| `SRC/user_defined_templates.v` | шаблон `rram_1t1r` |
| Гейт `tests/verify_rram.sh` | `VERIFY_RRAM: PASS`, exit code 0 |

Просмотр ключевых метрик:

```bash
D=$(ls -d latest/vpr_arch_mem/*/*/DEFAULT 2>/dev/null | head -n1)
cat "$D/vpr_stat.result"
grep -A5 'Critical Path' "$D/report_timing.setup.rpt"
```

---

## 6. Переключение классов R_ON

Класс сопротивления задаётся свитчем `mux_mr_1k` в `vpr_arch_mem.xml`:

```xml
<switch type="mux" name="mux_mr_1k" R="1000" Tdel="58e-12" .../>
```

Для свипа замените `R`/`Tdel` (например, `R="4000" Tdel="40e-12"` для
4 кОм, `R="20000" Tdel="10e-12"` для 20 кОм) и повторите прогон. Остальные
файлы менять не нужно; гейт проверяет архитектуру и fabric заново.

---

## 7. Troubleshooting

| Симптом | Причина | Решение |
|---|---|---|
| `IsADirectoryError: [Errno 21] 'latest'` | symlink `latest` стал каталогом (перенос zip из Windows) | `rm -rf latest` и повторить; впредь клонировать через git внутри ВМ |
| `libyosys.so: cannot open shared object file` | не задан `LD_LIBRARY_PATH` | `source openfpga.sh` + `export LD_LIBRARY_PATH=$OPENFPGA_PATH/build/yosys:$OPENFPGA_PATH/build/openfpga:$LD_LIBRARY_PATH` |
| `patch` не применяется | не тот коммит/уже применён | `git checkout d8714f067`, `git apply --check <patch>`; при «already applied» — `git checkout -- openfpga/src` и повторить |
| Ошибка `cmake >= 3.28` | старый cmake | `pip3 install --break-system-packages "cmake==3.31.6"` (или apt-версия ≥3.28) |
| `Inconsistent block data sizes` (VPR) | VPR 9.0 и BLIF со сложными массивами (FIR) | используйте эталонный счётчик; это известное ограничение инструмента, не архитектуры |
| `permission denied` на `/var/run/docker.sock` | пользователь не в группе docker | `sudo usermod -aG docker $USER && newgrp docker`; для Jenkins-контейнера образ работает от root |
| `external volume "jenkins_home" not found` | compose объявляет volume внешним | `docker volume create jenkins_home` |
| Порт 8081 занят | конфликт портов | измените маппинг в `docker-compose.yml` (`"18081:8080"`) |
| Jenkins отвечает 403 на POST | отсутствует/просрочен crumb | используйте одну cookie-сессию для crumb и запроса (см. § 4.2) |
| Скрипт падает на `\r` | CRLF-переводы строк (файл из Windows) | `sed -i 's/\r$//' tests/*.sh` или `dos2unix` |
| Не хватает памяти при сборке | мало RAM/параллелизма | уменьшите `-j`, увеличьте RAM ВМ до 16 ГБ |
| Мало места на диске | образы Docker + сборка | `docker system prune -a`, увеличьте диск ВМ |
| Медленный первый прогон | холодный кэш | ожидаемо; повторные прогоны — секунды |

---

## 8. Полезные команды

```bash
# Docker: состояние и очистка
docker compose ps
docker compose logs -f jenkins
docker compose down                 # остановить сервисы (volume сохраняется)
docker system df                    # занятое место
docker system prune -a              # очистка неиспользуемых образов/кэша

# Jenkins: перезапуск и лог
docker compose restart jenkins
docker logs --tail 100 jenkins

# Нативный flow: очистка прогонов
python3 openfpga_flow/scripts/run_fpga_task.py Memristor_FPGA --remove_run_dir all

# Гейт мемристорности вручную
bash tests/verify_rram.sh latest
```

---

## 9. Ограничения и известные вопросы

- **`PROG_TE`**: в сгенерированном `SRC/` есть инстанциации
  программирующих элементов `PROG_TE` (`blb`/`wl`), но их определение
  поставляется библиотекой шаблонов OpenFPGA и в `SRC/` не дампится. Для
  standalone-симуляции fabric нужно дополнительно подключить файл шаблона.
- **FIR-бенчмарк**: multi-driver дефект `fir.v` исправлен, но VPR 9.0
  остаётся чувствительным к BLIF со сложными массивами. Эталон
  работоспособности маршрута — `counterup16_1clk_posedge_sync_resetp`
  (и `alu4`).
- **SPICE-точность задержек** и **endurance** пока не моделируются —
  см. раздел 6 статьи (планы работ).

---

## 10. Графическая демонстрация архитектуры

Вся архитектура выводится графически скриптами (SVG, только стандартная
библиотека Python, без graphviz). Схемы 01–10 строит
`tools/arch_diagrams.py`, реальный кроссбар 11 — `tools/render_real_crossbar.py`,
схему архитектуры из XML 12 — `tools/render_real_arch.py`:

```bash
python3 tools/arch_diagrams.py               # все схемы → docs/diagrams/
python3 tools/arch_diagrams.py --list        # список схем
python3 tools/arch_diagrams.py --only flow,tile,rram_mux
python3 tools/arch_diagrams.py --out ~/diagrams

python3 tools/render_real_crossbar.py        # реальный кроссбар из SRC/фикстуры
python3 tools/render_real_crossbar.py --src latest   # по свежему прогону
python3 tools/render_real_crossbar.py --print        # дамп разобранных структур

python3 tools/render_real_arch.py            # архитектура из vpr/openfpga XML
python3 tools/render_real_arch.py --print    # прочитанные значения + SHA-256
```

| Схема | Файл | Что показывает |
|---|---|---|
| Сквозной маршрут | `docs/diagrams/01_design_flow.svg` | RTL → Yosys → VPR → OpenFPGA Shell → артефакты |
| Сетка ПЛИС | `02_vpr_tile.svg` | CLB/IO, каналы, SB/CB с RRAM-свитчем |
| RRAM-мультиплексор | `03_rram_mux.svg` | ветви `PROG_TE`, `blb`/`wl`, конфигурация |
| Scan-chain | `04_scan_chain.svg` | цепочка `ccff_rram` и `mem_out` |
| Привязка моделей | `05_arch_binding.svg` | VPR-свитчи → circuit models → клетки |
| Иерархия fabric | `06_fabric_hierarchy.svg` | уровни `SRC/` вплоть до 1T1R |
| CI Jenkins | `07_ci_pipeline.svg` | стадии сборки, flow и гейт |
| Ячейка 1T1R | `08_rram_cell.svg` | транзистор + резистивный элемент |
| **Кроссбар 1T1R** | `09_rram_crossbar.svg` | WL × BL, мемристор в каждом узле, sneak path |
| **SB-кроссбар** | `10_sb_crossbar.svg` | switch box = N² RRAM-мультиплексоров |
| **Реальный кроссбар** | `11_real_crossbar.svg` | массив 1T1R и SB, извлечённые из реального нетлиста |
| **Архитектура из XML** | `12_real_architecture.svg` | значения свитчей/моделей, прочитанные из `vpr_arch_mem.xml` + `openfpga_arch_mem.xml` (SHA-256 в схеме) |

> Реальный кроссбар (11) строится из `SRC/` прогона; если прогона ещё нет,
> скрипт автоматически использует приложенную фикстуру реального fabric
> `tests/fixtures/rram_fabric/SRC` (артефакт CI-сборки #8). Схема 12
> строится из XML-файлов проекта — все числа (`R = 1000 Ом`, `Tdel = 58 пс`,
> `R_ON`/`R_OFF`, порты `blb`/`wl`) берутся из файлов при генерации.

![Архитектура из реальных XML](docs/diagrams/12_real_architecture.svg)

*Схема архитектуры, прочитанная из `vpr_arch_mem.xml` и
`openfpga_arch_mem.xml` (Рис. 10 статьи).*

![Сквозной маршрут](docs/diagrams/01_design_flow.svg)

*Сквозной маршрут (Рис. 1 статьи). Полная галерея с пояснениями —
[`docs/diagrams/README.md`](docs/diagrams/README.md).*

Открыть схемы можно в браузере или VS Code (`File → Open`), а также
вставить в презентацию как SVG (масштабируются без потери качества).

---

## 11. Ссылки

- Репозиторий проекта: https://github.com/andrejstrogonov/Memristor_FPGA
- OpenFPGA: https://github.com/lnis-uofu/OpenFPGA
- Документация OpenFPGA: https://openfpga.readthedocs.io/
- VTR/VPR: https://github.com/verilog-to-routing/vtr-verilog-to-routing
- Yosys: https://github.com/YosysHQ/yosys
- Базовый образ: https://ghcr.io/lnis-uofu/openfpga-master
- Статья: `MEMRISTOR_FPGA_ARTICLE_v2.md`
- Краткая справка и FAQ: `HELP.md`
