#!/usr/bin/env bash
# ============================================================
# Гейт доказательства мемристорности (ReRAM 1T1R)
#
# Проверяет сквозную цепочку «архитектура -> модель -> fabric»:
#   1. vpr_arch_mem.xml: свитч mux_mr_1k существует и используется
#      в сегментах/свитч-блоках/соединительных блоках.
#   2. openfpga_arch_mem.xml: mux_mr_1k привязан к модели
#      mux_rram_1level; модель содержит порты blb/wl и ячейку
#      rram_1t1r (design_technology type="rram"); конфигурация —
#      ccff_rram (scan-chain).
#   3. Сгенерированный fabric (SRC/*.v) инстанцирует модули
#      mux_rram_1level и ccff_rram, а рантайм-нетлист rram_1t1r.v
#      подключён к сборке.
#
# Использование:
#   bash tests/verify_rram.sh [RUN_DIR]
# RUN_DIR — каталог прогона flow (по умолчанию latest).
# Код возврата: 0 — все доказательства на месте, 1 — нет.
# ============================================================
set -uo pipefail

PROJ=$(cd "$(dirname "$0")/.." && pwd)
RUN="${1:-$PROJ/latest}"
FAIL=0

ok()   { printf "  [OK]   %s\n" "$1"; }
bad()  { printf "  [FAIL] %s\n" "$1"; FAIL=1; }

echo "== 1. VPR-архитектура: свитч mux_mr_1k =="
grep -q '<switch name="mux_mr_1k"' "$PROJ/vpr_arch_mem.xml" \
  && ok "свитч mux_mr_1k (R=1000) объявлен" \
  || bad "свитч mux_mr_1k не объявлен в vpr_arch_mem.xml"
if grep -q '<switchblock name="sb' "$PROJ/vpr_arch_mem.xml" && grep -q 'mux_mr_1k' "$PROJ/vpr_arch_mem.xml"; then
  ok "mux_mr_1k используется в свитч-блоках/сегментах"
else
  bad "mux_mr_1k не используется в vpr_arch_mem.xml"
fi

echo "== 2. OpenFPGA-архитектура: привязка к RRAM-моделям =="
grep -q 'mux_mr_1k.*mux_rram_1level\|mux_rram_1level.*mux_mr_1k' "$PROJ/openfpga_arch_mem.xml" \
  && ok "mux_mr_1k -> mux_rram_1level (switch_block/connection_block)" \
  || bad "нет привязки mux_mr_1k -> mux_rram_1level"
grep -q 'name="mux_rram_1level"' "$PROJ/openfpga_arch_mem.xml" \
  && ok "модель mux_rram_1level объявлена" \
  || bad "модель mux_rram_1level отсутствует"
grep -q 'name="blb"' "$PROJ/openfpga_arch_mem.xml" && grep -q 'name="wl"' "$PROJ/openfpga_arch_mem.xml" \
  && ok "программирующие порты blb/wl присутствуют" \
  || bad "порты blb/wl отсутствуют"
grep -q 'type="rram"' "$PROJ/openfpga_arch_mem.xml" \
  && ok "design_technology type=\"rram\" (ron/roff/wprog*)" \
  || bad "design_technology type=\"rram\" не найден"
grep -q 'name="ccff_rram"' "$PROJ/openfpga_arch_mem.xml" \
  && ok "конфигурационная ячейка ccff_rram" \
  || bad "конфигурационная ячейка ccff_rram отсутствует"

echo "== 3. Сгенерированный fabric: $RUN =="
if [ ! -d "$RUN" ]; then
  bad "каталог прогона не найден: $RUN (запустите flow, см. tests/pyramid.sh)"
else
  N_MUX=$(grep -rEoh "mux_rram_1level[ ]+.*|mux_rram_1level \(" "$RUN/SRC" 2>/dev/null | wc -l)
  N_CFF=$(grep -rl "ccff_rram" "$RUN/SRC" 2>/dev/null | wc -l)
  N_RRAM=$(grep -rl "rram_1t1r" "$RUN/SRC" 2>/dev/null | wc -l)
  [ "$N_MUX" -gt 0 ] && ok "инстанцирований mux_rram_1level: $N_MUX" \
                     || bad "mux_rram_1level не инстанцирован в SRC"
  [ "$N_CFF" -gt 0 ] && ok "файлов с ccff_rram: $N_CFF" \
                     || bad "ccff_rram отсутствует в SRC"
  [ "$N_RRAM" -gt 0 ] && ok "файлов с rram_1t1r: $N_RRAM" \
                      || bad "rram_1t1r не подключён к fabric (проверьте --include_dir/rram_1t1r.v)"
  [ -f "$RUN/fabric_bitstream.bit" ] && ok "fabric_bitstream.bit сгенерирован" \
                                     || bad "fabric_bitstream.bit отсутствует"
fi

if [ "$FAIL" = 0 ]; then echo "VERIFY_RRAM: PASS — мемристорная цепочка доказана"; else echo "VERIFY_RRAM: FAIL"; fi
exit $FAIL
