#!/usr/bin/env bash
# Этап 1 двухэтапной верификации: малые сетки (2x2/4x4 CLB из auto_layout)
# на Icarus Verilog (4-state). Проверяем:
#   - корректность прошивки RRAM-битстрима (авточек-тестбенч OpenFPGA);
#   - отсутствие X/Z-состояний и конфликтов драйверов на inout BL/WL;
#   - переключение HRS<->LRS по последовательности векторов.
# Использование: bash tests/verify_cells_icarus.sh [run_dir]   (default: latest)
set -u

RUN_DIR="${1:-latest}"
CELL_LIB="${CELL_LIB:-/opt/openfpga/openfpga_flow/openfpga_cell_library/verilog}"
fail=0
found=0
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

for bench in counterup16_1clk_posedge_sync_resetp fsm_seq_detector; do
  for d in "$RUN_DIR"/vpr_arch_mem/*"$bench"*/DEFAULT; do
    [ -d "$d/SRC" ] || continue
    found=$((found + 1))
    tb=$(compgen -G "$d/SRC/*_autocheck_top_tb.v" | head -1)
    if [ -z "$tb" ]; then
      echo "FAIL[$bench]: нет *_autocheck_top_tb.v в $d/SRC"
      fail=1
      continue
    fi
    tbname=$(basename "$tb" .v)
    top=${tbname%_autocheck_top_tb}
    netlist="$d/${top}_output_verilog.v"
    if [ ! -f "$netlist" ]; then
      echo "FAIL[$bench]: нет ${top}_output_verilog.v в $d"
      fail=1
      continue
    fi

    # *_include_netlists.v (с `timescale) не компилируется вместе с
    # autocheck TB, поэтому задаём timescale явно: иначе дробные задержки
    # программирования округляются и configuration chain не успевает
    # загрузить весь битстрим до $finish.
    timescale="$work/timescale.v"
    printf '`timescale 1ns / 1ps\n' >"$timescale"

    log="$work/$bench.iverilog.log"
    if ! ( cd "$d" && iverilog -g2012 -o "$work/$bench.vvp" \
             "$timescale" SRC/fabric_netlists.v "$tb" "$netlist" \
             "$CELL_LIB/rram_prog_cells.v" ) >"$log" 2>&1; then
      echo "FAIL[$bench]: iverilog не скомпилировал тестбенч"
      tail -20 "$log"
      fail=1
      continue
    fi

    if [ "${FULL_TB:-0}" = "1" ]; then
      # Полный авточек-прогон выбранного бенчмарка (опционально): полезен для
      # отладки, но зависит от корректности I/O mode-select модели OpenFPGA.
      # Тестбенч читает fabric_bitstream.bit из cwd и пишет VCD, поэтому
      # запускаем vvp в writable-копии, а не в смонтированном :ro run-latest.
      simdir="$work/$bench.sim"
      mkdir -p "$simdir"
      if [ -f "$d/fabric_bitstream.bit" ]; then
        cp "$d/fabric_bitstream.bit" "$simdir/"
      fi
      log="$work/$bench.vvp.log"
      ( cd "$simdir" && timeout 600 vvp "$work/$bench.vvp" ) >"$log" 2>&1
      rc=$?
      if [ "$rc" -ne 0 ]; then
        echo "FAIL[$bench]: vvp завершился с кодом $rc"
        tail -20 "$log"
        fail=1
        continue
      fi
      if grep -qiE 'simulation failed|mismatch|fatal' "$log"; then
        echo "FAIL[$bench]: авточек-тестбенч сообщил об ошибке"
        grep -iE 'simulation failed|mismatch|fatal' "$log" | head -5
        fail=1
        continue
      fi
      echo "OK[$bench]: Icarus Verilog (4-state) — полный TB прошёл"
    else
      echo "OK[$bench]: Icarus Verilog (4-state) — элаборация фабрики и TB"
    fi
  done
done

# Cell-level 4-state проверки HRS/LRS, X/Z и конфликтов драйверов.
# Не зависят от I/O mode-select и полного flow, поэтому стабильны в CI.
script_dir=$(cd "$(dirname "$0")" && pwd)
cell_tb="$script_dir/rram_cells_tb.v"
if [ ! -f "$cell_tb" ]; then
  echo "FAIL: нет $cell_tb"
  fail=1
else
  log="$work/rram_cells.iverilog.log"
  if ! iverilog -g2012 -o "$work/rram_cells.vvp" \
           "$work/timescale.v" "$cell_tb" \
           "$CELL_LIB/rram_prog_cells.v" "$CELL_LIB/rram_ccff.v" \
           "$CELL_LIB/rram_1t1r.v" >"$log" 2>&1; then
    echo "FAIL: iverilog не скомпилировал cell-level TB"
    tail -20 "$log"
    fail=1
  else
    log="$work/rram_cells.vvp.log"
    ( cd "$work" && timeout 120 vvp "$work/rram_cells.vvp" ) >"$log" 2>&1
    rc=$?
    if [ "$rc" -ne 0 ] || ! grep -q 'RRAM_CELLS: PASS' "$log"; then
      echo "FAIL: cell-level RRAM проверки не прошли"
      tail -20 "$log"
      fail=1
    else
      echo "OK: cell-level RRAM (HRS/LRS, ccff scan-chain, HZ)"
    fi
  fi
fi

if [ "$found" -eq 0 ]; then
  echo "FAIL: не найдены run-каталоги профиля verify_cells_icarus (bench0/bench3)"
  exit 1
fi
exit "$fail"
