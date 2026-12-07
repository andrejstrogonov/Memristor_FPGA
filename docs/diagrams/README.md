# Графическая демонстрация архитектуры Memristor_FPGA

Схемы 01–10 генерирует [`tools/arch_diagrams.py`](../../tools/arch_diagrams.py),
схему 11 — [`tools/render_real_crossbar.py`](../../tools/render_real_crossbar.py)
из реального SRC, схему 12 — [`tools/render_real_arch.py`](../../tools/render_real_arch.py)
из XML-файлов архитектуры. Все — SVG на стандартной библиотеке Python;
встраиваются в статью, руководство и README.

## Регенерация

```bash
python3 tools/arch_diagrams.py                     # все схемы → docs/diagrams/
python3 tools/arch_diagrams.py --list              # список схем
python3 tools/arch_diagrams.py --only flow,tile    # выборочно
python3 tools/arch_diagrams.py --out /tmp/diagrams # в другой каталог
```

На Windows: `python tools\arch_diagrams.py`.

---

## 1. Сквозной маршрут проектирования

![Сквозной маршрут](01_design_flow.svg)

RTL (счётчик/fir.v + модели RRAM) → Yosys + ABC → VPR 9.0 (pack/place/route)
→ OpenFPGA Shell (link arch, build fabric, build bitstream, write Verilog)
→ артефакты `SRC/` и `fabric_bitstream.bit`. Внизу — конфигурация задачи,
архитектуры, модели RRAM и автоматический гейт мемристорности.

## 2. Сетка ПЛИС и RRAM-свитчи

![Сетка ПЛИС](02_vpr_tile.svg)

Сетка 5×5 (3×3 CLB + IO-кольцо). Каналы трассировки CHANX/CHANY, switch
boxes (SB) и connection blocks (CB) используют свитч `mux_mr_1k`
(R = 1 кОм), привязанный к модели `mux_rram_1level` (RRAM 1T1R).

## 3. Привязка архитектуры к circuit models

![Привязка архитектуры](05_arch_binding.svg)

VPR-свитчи (`mux_mr_1k`, `ipin_cblock`) → привязки OpenFPGA
(`switch_block`, `connection_block`) → circuit models (`mux_rram_1level`,
`rram_1t1r`, `ccff_rram`) → Verilog-модели клеток. Внизу — роль патча
`role1_run031.patch`.

## 4. Структура one-level RRAM-мультиплексора

![Структура RRAM-мультиплексора](03_rram_mux.svg)

N ветвей `PROG_TE` (pass-гейт TGATE + ячейка 1T1R), общая выходная шина с
буфером `INVTX1`, программирующие линии `blb`/`wl` и конфигурация
pass-гейтов от scan-chain.

## 5. Цепочка конфигурации ccff_rram

![Цепочка конфигурации](04_scan_chain.svg)

Scan-chain: `ccff_head` → `ccff_rram_0` → `ccff_rram_1` → … →
`ccff_tail`; глобальные `p_reset`/`p_set`/`prog_clk`; каждый элемент
выдаёт `mem_out` на управление pass-гейтами мультиплексоров.

## 6. Иерархия сгенерированного fabric

![Иерархия fabric](06_fabric_hierarchy.svg)

Уровни `SRC/`: `fpga_top` → `grid_clb`/`grid_io_*` → `cbx_*`/`cby_*`/`sb_*`
→ `mux_rram_1level_sizeN` → `mux_rram_1level_basis_inputN_memN` →
`PROG_TE` → `rram_1t1r`; слева — `memories.v` (scan-chain) и
`fabric_bitstream.bit`.

## 7. CI-конвейер Jenkins

![CI-конвейер](07_ci_pipeline.svg)

Стадии `source-stages` (параллельные `toolchain`/`ofsrc`) → `compile` →
`runtime` → `flow` (по `RUN_FLOW=true`) → `verify` (гейт
`verify_rram.sh`); общий BuildKit-кэш через проброшенный `docker.sock`.

## 8. Ячейка 1T1R RRAM

![Ячейка 1T1R](08_rram_cell.svg)

Один транзистор доступа + резистивный элемент: программирование по
`bl`/`wl`, чтение по `out`/`outb` (поведенческая модель `rram_1t1r.v`).

## 9. Кроссбар 1T1R RRAM

![Кроссбар 1T1R](09_rram_crossbar.svg)

Матрица 1T1R: горизонтальные WL × вертикальные BL, мемристор в каждом
узле; WL-драйверы, BL-драйверы/sense amplifiers, паразитный путь
(sneak path). Физическая основа RRAM-коммутации в ПЛИС.

## 10. Switch box как кроссбар RRAM-мультиплексоров

![Кроссбар SB](10_sb_crossbar.svg)

N входящих × N исходящих треков; в каждом узле — `mux_rram_1level`
(ветви `PROG_TE` с 1T1R), конфигурация по scan-chain, программирование
по `blb`/`wl`. Итого N² мемристорных узлов на switch box.

## 11. Реальный кроссбар из сгенерированного fabric

![Реальный кроссбар](11_real_crossbar.svg)

Автоматически извлечён из реального SRC (CI-сборка #8): A — массив
1T1R модуля `mux_rram_1level_basis_input9_mem9` (9 × `PROG_TE` +
`PROG_BE`, реальные сигналы `in[i]`/`wl[i]`/`blb[i]`/`out[0]`);
B — switch box `sb_0__0_` (18 × `mux_rram_1level_size2`, 36
мемристорных ветвей). Генерируется отдельным скриптом:

```bash
python3 tools/render_real_crossbar.py           # SRC прогона или фикстура
python3 tools/render_real_crossbar.py --src latest
python3 tools/render_real_crossbar.py --print   # дамп разобранной структуры
```

Без запуска flow используется фикстура реального fabric:
`tests/fixtures/rram_fabric/SRC` (артефакт сборки #8).

## 12. Реальная архитектура из XML-файлов

![Архитектура из XML](12_real_architecture.svg)

Схема построена **из самих файлов архитектуры** `vpr_arch_mem.xml` и
`openfpga_arch_mem.xml`: свитчи (`R = 1000 Ом`, `Tdel = 58 пс`,
`ipin_cblock`), сегмент L4 с sb/cb-паттернами, привязки
`switch_block`/`connection_block` → `mux_rram_1level`, модель
`mux_rram_1level` (`one_level`, `rram_1t1r`, порты `in/out/sram/blb/wl`),
ячейка `rram_1t1r` (`R_ON = 1 кОм`, `R_OFF = 100 кОм`), `ccff_rram` и
`TGATE`; нижняя панель — кроссбар 1T1R с параметрами из XML. В
подзаголовке — SHA-256 обоих файлов (провенанс). При изменении значений
в XML схема изменится при регенерации.

```bash
python3 tools/render_real_arch.py            # → 12_real_architecture.svg
python3 tools/render_real_arch.py --print    # прочитанные значения
python3 tools/render_real_arch.py --vpr vpr_arch_mem.xml \
    --openfpga openfpga_arch_mem.xml --out /tmp/arch.svg
```

---

См. также: [`MEMRISTOR_FPGA_ARTICLE_v2.md`](../../MEMRISTOR_FPGA_ARTICLE_v2.md)
(раздел 3 и приложение В), [`RUN_GUIDE.md`](../../RUN_GUIDE.md),
[`HELP.md`](../../HELP.md).
