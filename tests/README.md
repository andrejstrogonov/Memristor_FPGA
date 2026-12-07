# Пирамида тестирования Memristor_FPGA

Пирамида локализует падения flow (Yosys → VPR → OpenFPGA Shell) по уровням:
чем ниже уровень упал, тем раньше стадия и тем локальнее причина.

## Уровни

| Уровень | Что проверяется | Инструмент | Критерий прохождения |
|---|---|---|---|
| **L0** | Статика XML-архитектур | `xmllint`, grep-гейты | XML well-formed; нет `is_non_clock_global` на io-модели; нет кастомного тайла `EMPTY` |
| **L1** | Статика BLIF | `tests/blif_check.py` | Нет multi-driver сетей, ширина строк `.names` consistent, init `.latch` ∈ 0..3 |
| **L2** | Синтез (yosys) | `run_fpga_flow.py` | Создан `<top>_yosys_out.blif`, проходит L1 |
| **L3** | VPR pack + P&R | `vpr_stdout.log` | Есть `Routing took` |
| **L4** | OpenFPGA Shell | генерация | `SRC/fpga_top.v` + `fabric_bitstream.bit` |
| **L5** | Верификация (iverilog) | end_flow_with_test | Тестбенч прошёл (включается `RUN_SIM=1`) |
| **RRAM** | Доказательство мемристорности | `tests/verify_rram.sh` | Цепочка `mux_mr_1k → mux_rram_1level → rram_1t1r/ccff_rram` подтверждена и в XML, и в сгенерированном fabric |

## Запуск (в VM Ubuntu)

```bash
cd /home/kirill/OpenFPGA
source openfpga.sh
export LD_LIBRARY_PATH=$OPENFPGA_PATH/build/yosys:$OPENFPGA_PATH/build/openfpga:$LD_LIBRARY_PATH
bash tests/pyramid.sh "$HOME/OpenFPGA" "$(pwd)/Memristor_FPGA"
```

Результат: таблица `arch × bench` с достигнутым уровнем и CSV
`tests/results_<штамп>.csv`. Полные логи — `tests/out/<arch>_<bench>/`.

Матрица: архитектуры `{k4_N4 (CMOS-референс), memristor (vpr_arch_mem + openfpga_arch_mem)}`
× бенчмарки `{counter, alu4, fir_top}`.

## Гейт verify_rram.sh

```bash
bash tests/verify_rram.sh latest   # или каталог конкретного прогона
```

Проверяет сквозную цепочку:

1. `vpr_arch_mem.xml` — свитч `mux_mr_1k` объявлен и используется.
2. `openfpga_arch_mem.xml` — `mux_mr_1k → mux_rram_1level` (switch_block +
   connection_block), модель содержит `design_technology type="rram"` и порты
   `blb`/`wl`, конфигурация — scan-chain на `ccff_rram`.
3. Сгенерированный fabric (`SRC/`) — инстанциации `mux_rram_1level`,
   `ccff_rram`, `rram_1t1r`, наличие `fabric_bitstream.bit`.

Код возврата 0 — все доказательства на месте; гейт можно ставить в CI.

## Известные результаты (прогоны run026–run036)

| Бенчмарк | k4_N4 | vpr_arch_mem |
|---|---|---|
| counter  | OK (run034) | OK (run035: 4 CLB, 10 IO, крит. путь 1.797 нс) |
| alu4     | — | OK (run036) |
| fir_top  | FAIL (run033, run026) | FAIL (ожидаемо) |

## Вердикт по падению FIR

Ошибка VPR `Inconsistent block data sizes` (`netlist.tpp:1554`,
VTR `0b912334fd`, `validate_block_sizes()`) **не** дефект XML и **не**
алгоритмов OpenFPGA/VPR:

- воспроизводится на трёх разных архитектурах (k4_N4, vpr_arch_test, vpr_arch_mem);
- `counter` и `alu4` на той же мемристорной архитектуре проходят;
- `tests/blif_check.py` нашёл в `fir_top.blif` 16 multi-driver сетей
  `dout[0..15]` — каждая driven двумя `.latch` (дефект уже в
  pre-rewrite `fir_top_yosys_out.blif`);
- yosys выдаёт warning `multiple conflicting drivers for fir_top.\u_fir.dout [15..0]`.

**Причина — дефект RTL `fir.v`: сигнал `dout` назначается в двух always-блоках**
(строка 38 `dout <= 0;` и строки 59–64). Фикс: убрать `dout <= 0;` из
первого always-блока. Рекомендации для основной ветки:

1. Убрать `dout <= 0;` из первого always-блока `fir.v`.
2. Включить `tests/` в flow как обязательный гейт (L1 ловит баг до VPR).
3. Апстрим-предложение VPR: понятная ошибка «net has multiple drivers»
   вместо «Inconsistent block data sizes».
