# Фикстура реального RRAM-fabric

Дословные фрагменты Verilog-нетлиста, сгенерированного OpenFPGA Shell
в реальном прогоне:

- **Источник:** Jenkins job `memristor-fpga`, сборка **#8**
  (`RUN_FLOW=true`), артефакт `run-latest/`
- **Бенчмарк/архитектура:** `counterup16_1clk_posedge_sync_resetp` /
  `vpr_arch_mem.xml` + `openfpga_arch_mem.xml`
- **Версия инструментов:** OpenFPGA 1.3.0-dev (`d8714f067`) + патч
  `patches/role1_run031.patch`, VPR 9.0.0-dev, Yosys 0.68+
- **Дата генерации:** 2026-12-07 20:18:40 (по заголовку в
  `mux_primitives.v`)

## Состав

```
SRC/
├── sub_module/
│   ├── mux_primitives.v   # basis-модули RRAM-MUX: PROG_TE / PROG_BE
│   ├── muxes.v            # mux_rram_1level_sizeN (сборка из basis)
│   └── memories.v         # цепочка ccff_rram (scan-chain)
└── routing/
    ├── sb_0__0_.v         # реальный switch box: 18 × mux_rram_1level_size2
    └── cbx_1__0_.v        # connection box
```

Файлы не редактировались — это выход инструмента.

## Назначение

Фикстура позволяет строить схему **реального** кроссбара
(`docs/diagrams/11_real_crossbar.svg`) без запуска flow:

```bash
python3 tools/render_real_crossbar.py            # автоопределение: latest → фикстура
python3 tools/render_real_crossbar.py --src tests/fixtures/rram_fabric/SRC
python3 tools/render_real_crossbar.py --print    # что именно извлечено
```

Скрипт разбирает:

- `mux_primitives.v` → модуль `mux_rram_1level_basis_input9_mem9`
  (9 × `PROG_TE` + 1 × `PROG_BE`, сигналы `in[i]`, `wl[i]`, `blb[i]`,
  `out[0]`);
- `sb_0__0_.v` → 18 инстансов `mux_rram_1level_size2` с реальными
  входами/выходами (36 мемристорных ветвей в одном switch box).

После реального прогона (`latest/` или `runNNN/`) скрипт автоматически
предпочитает свежие артефакты фикстуре.
