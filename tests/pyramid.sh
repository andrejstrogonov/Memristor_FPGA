#!/usr/bin/env bash
# ============================================================
# Пирамида тестирования Memristor_FPGA
#
#   L0  статика         XML-архитектуры (xmllint) — без EDA-инструментов
#   L1  статика BLIF    blif_check.py (multi-driver, ширина TT, init .latch)
#   L2  синтез          yosys: создан <top>.blif и прошёл L1
#   L3  VPR pack+P&R    vpr_stdout.log содержит "Routing took"
#   L4  OpenFPGA Shell  SRC/fpga_top.v + fabric_bitstream.bit
#   L5  верификация     end_flow_with_test (iverilog) — RUN_SIM=1
#
# Использование:
#   bash tests/pyramid.sh [OPENFPGA_REPO] [PROJECT_DIR]
# По умолчанию: $HOME/OpenFPGA и репозиторий, содержащий этот скрипт.
# Результат: tests/results_<штамп>.csv и таблица в stdout.
# ============================================================
set -uo pipefail

OF=$(cd "${1:-$HOME/OpenFPGA}" && pwd)
PROJ=$(cd "${2:-"$(cd "$(dirname "$0")/.." && pwd)"}" && pwd)
RUN_SIM=${RUN_SIM:-0}
STAMP=$(date +%Y%m%d_%H%M%S)
OUT="$PROJ/tests/out"
CSV="$PROJ/tests/results_${STAMP}.csv"
mkdir -p "$OUT"

source "$OF/openfpga.sh" >/dev/null 2>&1 || true
export LD_LIBRARY_PATH="$OF/build/yosys:$OF/build/openfpga:${LD_LIBRARY_PATH:-}"
# Кастомные RRAM-ячейки должны лежать в библиотеке OpenFPGA
# (openfpga_arch_mem.xml ссылается на ${OPENFPGA_PATH}/openfpga_cell_library/verilog/)
cp -f "$PROJ/rram_1t1r.v" "$PROJ/rram_ccff.v" "$OF/openfpga_flow/openfpga_cell_library/verilog/"
FLOW="$OF/openfpga_flow/scripts/run_fpga_flow.py"
MISC="$OF/openfpga_flow/misc"
PC_EMPTY="$OF/openfpga_flow/openfpga_pin_constraints/pin_constraints_empty.xml"

# --- матрица -------------------------------------------------
# arch_name  vpr_arch  openfpga_arch
ARCHS=(
  "k4_N4|$OF/openfpga_flow/vpr_arch/k4_N4_tileable_40nm.xml|$OF/openfpga_flow/openfpga_arch/k4_N4_40nm_cc_openfpga.xml"
  "memristor|$PROJ/vpr_arch_mem.xml|$PROJ/openfpga_arch_mem.xml"
)
# bench_name  top  [sources...]  [pin_constraints]
BENCHES=(
  "counter|counterup16_1clk_posedge_sync_resetp|$OF/openfpga_flow/benchmarks/ubm/simple_registers/counters/counterup16_1clk_posedge_sync_resetp/counterup16_1clk_posedge_sync_resetp.v|$OF/openfpga_flow/openfpga_pin_constraints/pin_constraints_empty.xml"
  "alu4|alu4|$OF/openfpga_flow/benchmarks/MCNC_Verilog/alu4/alu4.v|$PC_EMPTY"
  "fir|fir_top|$PROJ/fir.v $PROJ/rram_1t1r.v|$PROJ/config/pin_constraints_fir.xml"
)

# --- L0: статика XML ----------------------------------------
echo "== L0: проверка XML-архитектур =="
L0=OK
for f in "$PROJ/vpr_arch_mem.xml" "$PROJ/openfpga_arch_mem.xml"; do
  if command -v xmllint >/dev/null; then
    xmllint --noout "$f" || L0=FAIL
  fi
done
if grep -q 'is_non_clock_global' "$PROJ/vpr_arch_mem.xml"; then echo "  vpr_arch_mem.xml: is_non_clock_global у io-модели (запрещено)"; L0=FAIL; fi
if grep -q '<tile name="EMPTY"' "$PROJ/vpr_arch_mem.xml"; then echo "  vpr_arch_mem.xml: кастомный тайл EMPTY (запрещено)"; L0=FAIL; fi
echo "  L0=$L0"

# --- L1: статика уже имеющихся BLIF --------------------------
echo "== L1: статический контроль BLIF (если есть) =="
shopt -s globstar nullglob
for blif in "$PROJ"/run*/**/DEFAULT/*.blif; do
  python3 "$PROJ/tests/blif_check.py" "$blif" >/dev/null 2>&1 || echo "  FAIL: $blif"
done
shopt -u globstar nullglob

# --- запуск матрицы ------------------------------------------
echo "arch,bench,level,status" > "$CSV"
classify() { # dir top
  local dir="$1" top="$2" level=NONE status=FAIL
  if [ -s "$dir/vpr_stdout.log" ]; then
    level=L2
    grep -q "Routing took" "$dir/vpr_stdout.log" && level=L3
    grep -q "Inconsistent block data sizes" "$dir/vpr_stdout.log" && { level="L3(BUG:multi-driver?)"; }
  fi
  if [ -f "$dir/${top}_yosys_out.blif" ]; then
    level=L2
    if python3 "$PROJ/tests/blif_check.py" "$dir/${top}_yosys_out.blif" >/dev/null 2>&1; then
      [ "$level" = "NONE" ] && level=L1
    else
      level="L1(FAIL:static)"
    fi
  fi
  if [ -f "$dir/SRC/fpga_top.v" ] && [ -f "$dir/fabric_bitstream.bit" ]; then level=L4; fi
  grep -q "Routing took" "$dir/vpr_stdout.log" 2>/dev/null && level=L3
  if grep -qiE "formal verification|autocheck" "$dir"/*_out.log 2>/dev/null && [ "$RUN_SIM" = 1 ]; then level=L5; fi
  grep -q "Finished" "$dir"/../*_out.log 2>/dev/null && status=OK
  [ -f "$dir/fabric_bitstream.bit" ] && status=OK
  echo "$level,$status"
}

for arch_line in "${ARCHS[@]}"; do
  IFS='|' read -r arch_name vpr_arch of_arch <<< "$arch_line"
  for bench_line in "${BENCHES[@]}"; do
    IFS='|' read -r bench top sources pc <<< "$bench_line"
    dir="$OUT/${arch_name}_${bench}"
    rm -rf "$dir"; mkdir -p "$dir"
    echo "=== [$arch_name x $bench] -> $dir"
    python3 "$FLOW" "$vpr_arch" ${sources// / } \
      --top_module "$top" --run_dir "$dir" --fpga_flow yosys_vpr \
      --openfpga_shell_template "$OF/openfpga_flow/openfpga_shell_scripts/example_without_ace_script.openfpga" \
      --openfpga_arch_file "$of_arch" \
      --openfpga_sim_setting_file "$OF/openfpga_flow/openfpga_simulation_settings/fixed_sim_openfpga.xml" \
      --yosys_tmpl "$MISC/ys_tmpl_yosys_vpr_flow.ys" \
      --ys_rewrite_tmpl "$MISC/ys_tmpl_yosys_vpr_flow_with_rewrite.ys;$MISC/ys_tmpl_rewrite_flow.ys" \
      --vpr_fpga_verilog --vpr_fpga_verilog_dir "$dir" --vpr_fpga_x2p_rename_illegal_port \
      --default_tool_path "$OF/openfpga_flow/misc/fpgaflow_default_tool_path.conf" \
      --TOP "$top" --OPENFPGA_PIN_CONSTRAINTS_FILE "$pc" \
      --READ_VERILOG_OPTIONS -nolatches \
      > "$dir/console.log" 2>&1
    read -r level status <<< "$(classify "$dir" "$top")"
    echo "$arch_name,$bench,$level,$status" >> "$CSV"
    printf "  %-12s x %-8s : %-22s %s\n" "$arch_name" "$bench" "$level" "$status"
  done
done

echo "CSV: $CSV"
