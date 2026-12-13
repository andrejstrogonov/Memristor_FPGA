#!/usr/bin/env bash
# Этап 2 двухэтапной верификации: крупные сетки (20x20+, alu4/s38417/КИХ)
# на Verilator 5. Проверяем:
#   - lint всей сгенерированной фабрики (трассировочные ресурсы, порты, inout);
#   - elaboration + C++-кодогенерацию (--cc -O0 --timing) без исполнения;
#   - при VERILATOR_RUN=1 — сборка бинаря (--binary) и прогон длинной
#     последовательности векторов (тысячи тактов) с таймаутом.
# Использование: bash tests/verify_fabric_verilator.sh [run_dir] (default: latest)
set -u

RUN_DIR="${1:-latest}"
CELL_LIB="${CELL_LIB:-/opt/openfpga/openfpga_flow/openfpga_cell_library/verilog}"
fail=0
found=0
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

for bench in alu4 s38417; do
  for d in "$RUN_DIR"/vpr_arch_mem/*"$bench"*/DEFAULT; do
    [ -d "$d/SRC" ] || continue
    found=$((found + 1))
    # Preconfigured (formal random) TB: без $deposit, совместим с Verilator.
    tb=$(compgen -G "$d/SRC/*_formal_random_top_tb.v" | head -1)
    if [ -z "$tb" ]; then
      echo "FAIL[$bench]: нет *_formal_random_top_tb.v в $d/SRC"
      fail=1
      continue
    fi
    top=$(basename "$tb" .v)
    top=${top%_formal_random_top_tb}
    # Имя файла (<top>_formal_random_top_tb.v) не совпадает с именем модуля
    # (<top>_top_formal_verification_random_tb) — берём его из исходника.
    tbname=$(grep -m1 -E '^[[:space:]]*module[[:space:]]+' "$tb" \
      | sed -E 's/^[[:space:]]*module[[:space:]]+([A-Za-z0-9_]+).*/\1/')
    # Formal random TB instantiates <top>_top_formal_verification (wrapper over
    # fpga_top), not the benchmark netlist; without this file elaboration fails
    # with "Cannot find module <top>_top_formal_verification".
    formal="$d/SRC/${top}_top_formal_verification.v"
    netlist="$d/${top}_output_verilog.v"
    if [ ! -f "$formal" ]; then
      echo "FAIL[$bench]: нет ${top}_top_formal_verification.v в $d/SRC"
      fail=1
      continue
    fi
    if [ ! -f "$netlist" ]; then
      echo "FAIL[$bench]: нет ${top}_output_verilog.v в $d"
      fail=1
      continue
    fi

    log="$work/$bench.lint.log"
    if ! ( cd "$d" && timeout 900 verilator --lint-only --timing -Wno-fatal -ISRC \
             SRC/fabric_netlists.v "$tb" "$formal" "$netlist" "$CELL_LIB/rram_prog_cells.v" \
             --top-module "$tbname" ) >"$log" 2>&1; then
      echo "FAIL[$bench]: verilator --lint-only"
      tail -20 "$log"
      fail=1
      continue
    fi
    echo "OK[$bench]: Verilator lint"

    log="$work/$bench.cc.log"
    if ! ( cd "$d" && timeout 1800 verilator --cc --timing -O0 -Wno-fatal -ISRC \
             SRC/fabric_netlists.v "$tb" "$formal" "$netlist" "$CELL_LIB/rram_prog_cells.v" \
             --top-module "$tbname" --Mdir "$work/$bench.obj" ) >"$log" 2>&1; then
      echo "FAIL[$bench]: verilator --cc (elaboration)"
      tail -20 "$log"
      fail=1
      continue
    fi
    echo "OK[$bench]: Verilator elaboration (--cc -O0 --timing)"

    if [ "${VERILATOR_RUN:-0}" = "1" ]; then
      log="$work/$bench.bin.log"
      if ! ( cd "$d" && timeout 3600 verilator --binary --timing -O0 -Wno-fatal -ISRC \
               SRC/fabric_netlists.v "$tb" "$formal" "$netlist" "$CELL_LIB/rram_prog_cells.v" \
               --top-module "$tbname" -o "$work/$bench.bin" ) >"$log" 2>&1; then
        echo "FAIL[$bench]: verilator --binary"
        tail -20 "$log"
        fail=1
        continue
      fi
      ( cd "$d" && timeout 1200 "$work/$bench.bin" ) >"$log" 2>&1 || {
        echo "FAIL[$bench]: прогон Verilator-би simulation"
        tail -20 "$log"
        fail=1
        continue
      }
      grep -qiE 'simulation failed|mismatch' "$log" && {
        echo "FAIL[$bench]: авточек сообщил об ошибке (Verilator)"
        fail=1
        continue
      }
      echo "OK[$bench]: Verilator длинный прогон векторов"
    fi
  done
done

if [ "$found" -eq 0 ]; then
  echo "FAIL: не найдены run-каталоги профиля verify_fabric_verilator (bench1/bench2)"
  exit 1
fi
exit "$fail"

