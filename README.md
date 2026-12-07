# Memristor FPGA on OpenFPGA

End-to-end flow for designing FPGA with RRAM (1T1R memristor) switching elements using the open-source [OpenFPGA](https://github.com/lnis-uofu/OpenFPGA) framework (VPR 9.0 + Yosys).

## Proof of memristor usage (evidence chain)

Каждый уровень связывает предыдущий; проверить всю цепочку можно командой
`bash tests/verify_rram.sh <run_dir>` (код возврата 0 — все доказательства на месте).

| Уровень | Файл | Что доказывает |
|---|---|---|
| VPR-свитч | `vpr_arch_mem.xml` | Сегменты, свитч-боксы и connection-блоки используют свитч `mux_mr_1k` (R_ON = 1 кОм) вместо CMOS-свитча по умолчанию |
| Circuit model | `openfpga_arch_mem.xml` | `mux_mr_1k` → `mux_rram_1level` (switch_block + connection_block); модель `type="mux"` с `design_technology type="rram"` (ron=1e3, roff=1e5, wprog-параметры) и портами `blb`/`wl` |
| Конфигурация | `openfpga_arch_mem.xml` | `<organization type="scan_chain" circuit_model_name="ccff_rram"/>` — конфигурация на RRAM-ячейках `ccff_rram` |
| Cell library | `rram_1t1r.v`, `rram_ccff.v` | Поведенческие Verilog-модели 1T1R-ячейки и конфигурационного триггера |
| Сгенерированный fabric | `<run>/SRC/*.v` | Инстанциации `mux_rram_1level`, `ccff_rram`, `rram_1t1r` в нетлисте + `fabric_bitstream.bit` |

## Architecture diagrams

Вся архитектура выводится графически: скрипт `tools/arch_diagrams.py`
(только стандартная библиотека Python) генерирует SVG-схемы в
`docs/diagrams/` — маршрут, сетку ПЛИС, RRAM-мультиплексор, scan-chain,
привязку circuit models, иерархию fabric, CI-конвейер, ячейку 1T1R и
кроссбары. Отдельные скрипты строят **реальные** схемы:
`tools/render_real_crossbar.py` — кроссбар, извлечённый из сгенерированного
нетлиста (`SRC/`) или фикстуры реального fabric; `tools/render_real_arch.py` —
схему архитектуры, прочитанную из `vpr_arch_mem.xml` и
`openfpga_arch_mem.xml` (все числа и SHA-256 файлов — в SVG).

```bash
python3 tools/arch_diagrams.py            # схемы 01–10 → docs/diagrams/
python3 tools/render_real_crossbar.py     # реальный кроссбар → 11_real_crossbar.svg
python3 tools/render_real_arch.py         # архитектура из XML → 12_real_architecture.svg
python3 tools/arch_diagrams.py --list     # список схем
```

Галерея и пояснения: [docs/diagrams/README.md](docs/diagrams/README.md).
Схемы встроены в статью (раздел 3 и приложение В) и в `RUN_GUIDE.md`.

## Project Structure

```
Memristor_FPGA/
├── Dockerfile                       # Multi-stage: сборка патченного OpenFPGA + runtime
├── docker-compose.yml               # Docker Compose (build + task mount)
├── patches/
│   └── role1_run031.patch           # Патч генерации RRAM-mux для OpenFPGA
├── config/
│   ├── task.conf                   # OpenFPGA task configuration (memristor arch)
│   ├── pin_constraints_rst.xml     # Pin constraints (reset)
│   └── pin_constraints_fir.xml     # Pin constraints (FIR filter)
├── fir.v                           # 8-tap FIR filter (fixed: single-driver dout)
├── rram_1t1r.v                     # 1T1R RRAM behavioral Verilog model
├── rram_ccff.v                     # Configuration flip-flop for scan chain
├── vpr_arch_mem.xml                # VPR architecture (RRAM switch mux_mr_1k)
├── openfpga_arch_mem.xml           # OpenFPGA architecture (RRAM circuit models)
├── tests/
│   ├── pyramid.sh                  # Test pyramid L0–L5 (arch × benchmark matrix)
│   ├── blif_check.py               # L1: BLIF static checks (multi-driver etc.)
│   ├── verify_rram.sh              # Proof gate: RRAM chain architecture→fabric
│   └── fixtures/rram_fabric/       # Реальный SRC (build #8) для схемы кроссбара
├── tools/
│   ├── arch_diagrams.py            # SVG-генератор схем архитектуры
│   ├── render_real_crossbar.py     # Реальный кроссбар из SRC-нетлиста
│   ├── render_real_arch.py         # Схема архитектуры из XML-файлов
│   └── jenkins.ps1                 # Jenkins REST helper
├── docs/diagrams/                  # Сгенерированные SVG-схемы + галерея
├── RUN_GUIDE.md                    # Run guide (VMware/Ubuntu: native, Compose, Jenkins)
├── HELP.md                         # Quick reference & FAQ
└── MEMRISTOR_FPGA_ARTICLE_v2.md    # Scientific article (Russian, for VGTU)
```

Generated run directories (`run*/`, `latest`) are created by the flow and
excluded from version control.

## Architectures

| Architecture | VPR File | OpenFPGA File | Status |
|-------------|----------|---------------|--------|
| **k4_N4 (CMOS baseline)** | `k4_N4_tileable_40nm.xml` | `k4_N4_40nm_cc_openfpga.xml` | Working (reference) |
| **Memristor (custom)** | `vpr_arch_mem.xml` | `openfpga_arch_mem.xml` | VPR + fabric generation (see patch note below) |

The memristor architecture uses the RRAM switch `mux_mr_1k` (R_ON = 1 kΩ)
mapped to the `mux_rram_1level` circuit model — a one-level multiplexer built
from 1T1R cells with `blb`/`wl` programming ports.

> **Patch note (OpenFPGA 1.3.20).** Stock `master` does not generate RRAM mux
> modules: `build_rram_mux_module` creates only a module shell and the
> downstream `_mem` module assertion fails. The 160-line patch in
> `patches/role1_run031.patch` (six core files: build_memory_modules.cpp,
> build_mux_bitstream.cpp, verilog_mux.cpp, mux_utils.cpp,
> build_device_bitstream.cpp, sdc_mux_utils.cpp) completes RRAM mux generation
> and relaxes three over-strict asserts. Apply it before building OpenFPGA, or
> use an image with the patch preinstalled (`openfpga-rram:patched`).

## Running

### CI: Jenkins (основной путь)

`Jenkinsfile` повторяет стадии multi-stage Dockerfile (`--target toolchain/ofsrc/compile/runtime`);
независимые `toolchain` и `ofsrc` запускаются в `parallel`. После сборки идут
`flow` (Yosys → VPR → OpenFPGA Shell, артефакты архивируются) и `verify`
(гейт `tests/verify_rram.sh`). Статус стадий — Workflow API
(`/job/<job>/<n>/wfapi/describe`), лог стадии — `consoleText`.

```bash
docker compose up -d jenkins      # CI на http://localhost:8081
# job и сборку можно управлять через REST (tools/jenkins.ps1):
$env:JENKINS_URL="http://localhost:8081"; $env:JENKINS_USER="..."; $env:JENKINS_TOKEN="..."
pwsh -File tools/jenkins.ps1 -Action ensure   # создать job из jenkins/job-config.xml
pwsh -File tools/jenkins.ps1 -Action build    # запустить
pwsh -File tools/jenkins.ps1 -Action status   # стадии через wfapi/describe
```

### Docker Compose (локально)

Этапы сборки (`build.target` в Dockerfile): `toolchain` (apt+cmake) и
`ofsrc` (клон OpenFPGA, pinned `d8714f067`) независимы и кэшируются; `compile`
накатывает `patches/role1_run031.patch` (генерация RRAM-mux, неполная в
стоковом master) и собирает openfpga/vpr/yosys с ccache; `runtime` —
официальный образ + патченные бинарники + RRAM-ячейки в библиотеке клеток.

```bash
docker compose build              # образ openfpga-rram:patched (cache-mounts: apt/pip/ccache)
docker compose run --rm openfpga  # только flow
docker compose up --wait verify   # flow + гейт verify_rram.sh
```

### Native (VM Ubuntu)

```bash
cd ~/OpenFPGA/Memristor_FPGA
cp -f rram_1t1r.v rram_ccff.v ~/OpenFPGA/openfpga_flow/openfpga_cell_library/verilog/
python3 ~/OpenFPGA/openfpga_flow/scripts/run_fpga_task.py . --show_thread_logs
```

Results: `SRC/fpga_top.v` (fabric netlist), `fabric_bitstream.bit`,
`vpr_stdout.log`, `report_timing.setup.rpt`.

### Test pyramid

```bash
bash tests/pyramid.sh "$HOME/OpenFPGA" "$(pwd)"   # L0–L5 matrix, CSV result
bash tests/verify_rram.sh latest                  # RRAM proof gate
```

Matrix: architectures `{k4_N4 (CMOS reference), memristor}` × benchmarks
`{counter, alu4, fir}`. Details: `tests/README.md`.

## Benchmarks

| Benchmark | Top Module | Source |
|-----------|------------|--------|
| 16-bit up counter (sync reset) | `counterup16_1clk_posedge_sync_resetp` | VTR `ubm/simple_registers/counters/` |
| alu4 | `alu4` | VTR `MCNC_Verilog/alu4` |
| 8-tap FIR filter | `fir_top` | Custom (`fir.v` + `rram_1t1r.v`) |

## Documentation

- **[RUN_GUIDE.md](RUN_GUIDE.md)** — Setup & run guide for VMware + Ubuntu 24.04 (native, Docker Compose, Jenkins CI)
- **[HELP.md](HELP.md)** — Quick reference: commands cheat sheet, FAQ, troubleshooting
- **[docs/diagrams/README.md](docs/diagrams/README.md)** — Architecture diagrams gallery (SVG generated by `tools/arch_diagrams.py`)
- **[MEMRISTOR_FPGA_ARTICLE_v2.md](MEMRISTOR_FPGA_ARTICLE_v2.md)** — Scientific article with references (Russian, for VGTU)
- **[tests/README.md](tests/README.md)** — Test pyramid and the FIR bug post-mortem

## Requirements

- Docker 24+ / Docker Compose v2.20+ (or native OpenFPGA build)
- 8+ GB RAM (16 GB recommended)
- 10+ GB disk space
- x86_64 with AVX2 (for Yosys/ABC performance)

## References

- OpenFPGA: https://github.com/lnis-uofu/OpenFPGA
- VPR 9.0: https://github.com/verilog-to-routing/vtr-verilog-to-routing
- Yosys: https://github.com/YosysHQ/yosys
- Docker image: `ghcr.io/lnis-uofu/openfpga-master:latest`

## License

Apache 2.0 (following OpenFPGA). Custom additions (RRAM models, architectures, FIR benchmark) — MIT.
