# HELP — краткая справка по Memristor_FPGA

Проект реализует сквозной открытый маршрут проектирования ПЛИС с
мемристорными (RRAM 1T1R) коммутационными элементами на платформе
OpenFPGA (Yosys → VPR → OpenFPGA Shell) и доказывает, что сгенерированный
fabric действительно содержит RRAM-структуры, вплоть до конфигурационного
битстрима.

- Подробная статья: [`MEMRISTOR_FPGA_ARTICLE_v2.md`](MEMRISTOR_FPGA_ARTICLE_v2.md)
- Полное руководство по запуску (VMware/Ubuntu, native/Docker/Jenkins):
  [`RUN_GUIDE.md`](RUN_GUIDE.md)
- Обзор репозитория и доказательная цепочка: [`README.md`](README.md)
- Тестовая пирамида: [`tests/README.md`](tests/README.md)

---

## 1. Быстрый старт (VMware + Ubuntu 24.04)

### Вариант «Docker» (быстрее всего)

```bash
git clone https://github.com/andrejstrogonov/Memristor_FPGA.git
cd Memristor_FPGA
docker compose build
docker compose up --wait verify        # flow + автоматический гейт
```

Ожидаемый финал:

```
VERIFY_RRAM: PASS — мемристорная цепочка доказана
```

### Вариант «нативный» (без Docker, по ТЗ)

```bash
# OpenFPGA собран из d8714f067 + patches/role1_run031.patch (см. RUN_GUIDE.md §2)
cd ~/OpenFPGA
source openfpga.sh
export LD_LIBRARY_PATH=$OPENFPGA_PATH/build/yosys:$OPENFPGA_PATH/build/openfpga:$LD_LIBRARY_PATH
python3 openfpga_flow/scripts/run_fpga_task.py Memristor_FPGA --show_thread_logs
bash Memristor_FPGA/tests/verify_rram.sh Memristor_FPGA/latest
```

Артефакты: `runNNN/vpr_arch_mem/<bench>/DEFAULT/` (и symlink `latest/`).

---

## 2. Что считается результатом

| Артефакт | Где | Что подтверждает |
|---|---|---|
| `fabric_bitstream.bit` | `.../DEFAULT/` | конфигурация сгенерирована |
| `SRC/muxes.v`, `SRC/mux_primitives.v` | `.../DEFAULT/SRC/` | RRAM-мультиплексоры `mux_rram_1level_*`, элементы `PROG_TE` (`blb`/`wl`) |
| `SRC/memories.v` | `.../DEFAULT/SRC/` | scan-chain из `ccff_rram` |
| `SRC/user_defined_templates.v` | `.../DEFAULT/SRC/` | шаблон ячейки `rram_1t1r` |
| `vpr_stat.result`, `report_timing.*.rpt` | `.../DEFAULT/` | метрики площади/задержек |
| `VERIFY_RRAM: PASS` | вывод гейта | вся цепочка «архитектура → модель → fabric → битстрим» |

---

## 3. Карта файлов

| Файл/каталог | Назначение |
|---|---|
| `vpr_arch_mem.xml` | VPR-архитектура: свитч `mux_mr_1k` (R_ON = 1 кОм) в сегменте L4, sb/cb-паттерны |
| `openfpga_arch_mem.xml` | OpenFPGA-архитектура: `mux_mr_1k`/`ipin_cblock` → `mux_rram_1level`; `rram_1t1r`; scan-chain `ccff_rram` |
| `rram_1t1r.v`, `rram_ccff.v` | поведенческие Verilog-модели 1T1R-ячейки и конфигурационного триггера |
| `config/task.conf` | конфигурация flow: архитектура, бенчмарк, параметры трассировки |
| `config/pin_constraints_*.xml` | ограничения на выводы (reset/FIR) |
| `fir.v` | 8-отводный КИХ-фильтр с RRAM-хранением коэффициентов (исследовательский бенчмарк) |
| `patches/role1_run031.patch` | 6-файловый патч OpenFPGA: завершает генерацию RRAM-mux и их битстрима |
| `Dockerfile`, `docker-compose.yml` | multi-stage сборка и сервисы `jenkins`/`openfpga`/`verify` |
| `Jenkinsfile`, `jenkins/`, `tools/jenkins.ps1` | CI-пайплайн и REST-управление job'ом |
| `tests/verify_rram.sh` | гейт мемристорности (exit code 0 = PASS) |
| `tests/pyramid.sh`, `tests/blif_check.py` | тестовая пирамида L0–L5 и статическая проверка BLIF |
| `tools/arch_diagrams.py` | генератор SVG-схем всей архитектуры |
| `tools/render_real_crossbar.py` | рендер **реального** кроссбара из SRC-нетлиста |
| `tools/render_real_arch.py` | схема архитектуры из **реальных XML-файлов** (значения + SHA-256) |
| `tests/fixtures/rram_fabric/` | фикстура реального fabric (артефакт CI-сборки #8) |
| `docs/diagrams/` | готовые схемы (маршрут, сетка, кроссбары, scan-chain, CI) |
| `RUN_GUIDE.md`, `HELP.md`, `README.md` | документация |

---

## 4. Шпаргалка команд

| Задача | Команда |
|---|---|
| Собрать образ | `docker compose build` |
| Прогнать flow | `docker compose run --rm openfpga` |
| Flow + гейт | `docker compose up --wait verify` |
| Запустить Jenkins | `docker compose up -d jenkins` (UI: `:8081`) |
| Полный CI-прогон | `RUN_FLOW=true` (Build with Parameters) или `pwsh tools/jenkins.ps1 -Action build -Flow` |
| Статус стадий CI | `/job/memristor-fpga/lastBuild/wfapi/describe` |
| Лог CI | `/job/memristor-fpga/lastBuild/consoleText` |
| Гейт вручную | `bash tests/verify_rram.sh latest` |
| Схемы архитектуры | `python3 tools/arch_diagrams.py` → `docs/diagrams/*.svg` |
| Реальный кроссбар | `python3 tools/render_real_crossbar.py` (SRC прогона или фикстура) |
| Архитектура из XML | `python3 tools/render_real_arch.py` (значения из `vpr_arch_mem.xml` + `openfpga_arch_mem.xml`) |
| Нативный flow | `python3 openfpga_flow/scripts/run_fpga_task.py Memristor_FPGA --show_thread_logs` |
| Сухой прогон | `... run_fpga_task.py Memristor_FPGA --test_run` |
| Очистить прогоны | `... run_fpga_task.py Memristor_FPGA --remove_run_dir all` |
| Метрики | `cat latest/vpr_arch_mem/*/*/DEFAULT/vpr_stat.result` |

---

## 5. FAQ

**Зачем нужен патч `role1_run031.patch`?**
Стоковый OpenFPGA не генерирует memory-субмодули и битстрим для
RRAM-мультиплексоров (ветки RRAM содержат `TODO`), из-за чего flow
падает на assert'ах. Патч дополняет генерацию и ослабляет три слишком
строгих проверки. Без него RRAM-fabric не собирается.

**Почему бенчмарк по умолчанию — счётчик, а не FIR?**
VPR 9.0 чувствителен к BLIF со сложными массивами (известное ограничение
инструмента). Счётчик — эталон работоспособности маршрута; `alu4` также
проходит. FIR оставлен как исследовательский пример.

**Как проверить, что «мемристорность» реальна, а не декларативна?**
Запустите `bash tests/verify_rram.sh` — гейт проверяет и XML-архитектуры,
и сгенерированный Verilog: модули `mux_rram_1level_*`, `PROG_TE` с
портами `blb`/`wl`, цепочку `ccff_rram`, шаблон `rram_1t1r` и наличие
`fabric_bitstream.bit`.

**Как показать архитектуру графически?**
`python3 tools/arch_diagrams.py` — 10 SVG-схем в `docs/diagrams/`
(маршрут, сетка ПЛИС, RRAM-мультиплексор, scan-chain, привязка circuit
models, иерархия fabric, CI, ячейка 1T1R, кроссбар 1T1R и SB-кроссбар).
`python3 tools/render_real_crossbar.py` строит 11-ю схему — **реальный**
кроссбар из сгенерированного `SRC/` (или из фикстуры
`tests/fixtures/rram_fabric`). `python3 tools/render_real_arch.py` строит
12-ю — схему архитектуры непосредственно из `vpr_arch_mem.xml` и
`openfpga_arch_mem.xml` (все числа читаются из файлов, в схему попадает
SHA-256). Галерея — `docs/diagrams/README.md`; схемы встроены в статью и
RUN_GUIDE.

**Как доказать, что схема — из реального файла архитектуры?**
Запустите `python3 tools/render_real_arch.py` (или с `--print`): скрипт
парсит `vpr_arch_mem.xml` и `openfpga_arch_mem.xml`, а в SVG попадают
прочитанные значения (`R = 1000 Ом`, `Tdel = 58 пс`, `R_ON`/`R_OFF`,
порты `blb`/`wl`, привязки моделей) и SHA-256 обоих файлов. Изменение
значения в XML изменит схему при регенерации.

**Где лежит битстрим?**
`<run>/vpr_arch_mem/<benchmark>/DEFAULT/fabric_bitstream.bit`.
Гейт сам находит каталог `DEFAULT`, поэтому путь можно указывать как
`latest` или корень прогона.

**Как поменять R_ON (1 → 4 → 20 кОм)?**
В `vpr_arch_mem.xml` измените `R` и `Tdel` у свитча `mux_mr_1k` и
перезапустите flow. Гейт перепроверит архитектуру и fabric.

**Почему повторная сборка в CI занимает секунды?**
Стадии кэшируются BuildKit (слои) и cache-mount'ами apt/pip/ccache; в
Jenkins контейнер проброшен `docker.sock`, поэтому кэш общий с локальными
сборками.

**Можно ли запустить без Docker?**
Да — это основной путь по ТЗ (VMware Ubuntu 24.04). См. `RUN_GUIDE.md` §2:
сборка OpenFPGA из `d8714f067` + патч, копирование моделей ячеек,
`source openfpga.sh`, запуск `run_fpga_task.py`.

**Почему `verify` не может «пройти на старых данных»?**
В CI каталог `run-latest` очищается перед экспортом результатов из
контейнера; гейт проверяет только свежие артефакты текущей сборки.

**Что делать при `IsADirectoryError: 'latest'`?**
Symlink `latest` стал каталогом (обычно после копирования zip из
Windows). Удалите `latest` и клонируйте/копируйте проект средствами
Linux/git.

---

## 6. Быстрая диагностика

| Симптом | Первое действие |
|---|---|
| `libyosys.so: cannot open shared object file` | `source openfpga.sh`; задать `LD_LIBRARY_PATH` на `build/yosys` и `build/openfpga` |
| `patch` не применяется | `git checkout d8714f067`; `git apply --check <patch>` |
| `permission denied` на Docker | `sudo usermod -aG docker $USER && newgrp docker` |
| `external volume "jenkins_home" not found` | `docker volume create jenkins_home` |
| Порт 8081 занят | изменить маппинг в `docker-compose.yml` |
| Скрипты падают с `\r` | `sed -i 's/\r$//' tests/*.sh` |
| VPR: `Inconsistent block data sizes` | использовать счётчик (FIR-ограничение VPR 9.0) |
| Гейт `FAIL` на fabric | посмотреть `openfpgashell.log` и `SRC/`; прогнать `verify_rram.sh` с явным путём `.../DEFAULT` |

Полная таблица — `RUN_GUIDE.md` §7.

---

## 7. Куда смотреть дальше

1. **Понять архитектуру** — статья, разделы 3.3–3.4 и 5.1–5.3.
2. **Воспроизвести** — `RUN_GUIDE.md` (путь A/B/C).
3. **Расширить** — новый бенчмарк добавляется в `config/task.conf`
   (`[BENCHMARKS]`, `bench0_top`); новый класс R_ON — правкой `mux_mr_1k`.
4. **Проверить изменения** — `bash tests/verify_rram.sh latest` и
   (опционально) `tests/pyramid.sh`.

---

## 8. Контакты и поддержка

- Issues: https://github.com/andrejstrogonov/Memristor_FPGA/issues
- Ответственный: кафедра «Микроэлектроника и твердотельная электроника»,
  ВГТУ (см. титул статьи)
