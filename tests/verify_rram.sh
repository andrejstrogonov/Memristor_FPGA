#!/usr/bin/env bash
# ============================================================
# Гейт доказательства мемристорности (ReRAM 1T1R)
#
# Проверяет сквозную цепочку «архитектура -> модель -> fabric»:
#   1. vpr_arch_mem.xml: свитч mux_mr_1k (R=1000) объявлен и
#      используется сегментами (sb/cb-паттерны).
#   2. openfpga_arch_mem.xml: mux_mr_1k/ipin_cblock привязаны к
#      модели mux_rram_1level (design_technology type="rram",
#      порты blb/wl), ячейка rram_1t1r, конфигурация ccff_rram.
#   3. Сгенерированный fabric (SRC) инстанцирует модули
#      mux_rram_1level_* и ccff_rram, несёт шаблон rram_1t1r,
#      программирующие элементы PROG_TE (blb/wl) и fabric_bitstream.bit.
#
# Использование:
#   bash tests/verify_rram.sh [RUN_DIR]
# RUN_DIR — каталог прогона flow (по умолчанию latest); если в нём
# нет SRC, автоматически спускается в .../DEFAULT прогона.
# Код возврата: 0 — все доказательства на месте, 1 — нет.
# ============================================================
set -uo pipefail

PROJ=$(cd "$(dirname "$0")/.." && pwd)
RUN="${1:-$PROJ/latest}"
FAIL=0

ok()   { printf "  [OK]   %s\n" "$1"; }
bad()  { printf "  [FAIL] %s\n" "$1"; FAIL=1; }

echo "== 1. VPR-архитектура: свитч mux_mr_1k =="
grep -Eq '<switch[^>]*name="mux_mr_1k"[^>]*R="1000"' "$PROJ/vpr_arch_mem.xml" \
  && ok "свитч mux_mr_1k (R=1000) объявлен" \
  || bad "свитч mux_mr_1k (R=1000) не объявлен в vpr_arch_mem.xml"
if grep -Eq '<mux name="mux_mr_1k"/>' "$PROJ/vpr_arch_mem.xml" \
   && grep -Eq '<sb type="pattern">' "$PROJ/vpr_arch_mem.xml" \
   && grep -Eq '<cb type="pattern">' "$PROJ/vpr_arch_mem.xml"; then
  ok "mux_mr_1k используется сегментами (sb/cb-паттерны)"
else
  bad "mux_mr_1k не используется сегментами в vpr_arch_mem.xml"
fi

echo "== 2. OpenFPGA-архитектура: привязка к RRAM-моделям =="
grep -Eq 'name="mux_mr_1k"[^>]*circuit_model_name="mux_rram_1level"' "$PROJ/openfpga_arch_mem.xml" \
  && ok "mux_mr_1k -> mux_rram_1level (switch_block)" \
  || bad "нет привязки mux_mr_1k -> mux_rram_1level"
grep -Eq 'name="ipin_cblock"[^>]*circuit_model_name="mux_rram_1level"' "$PROJ/openfpga_arch_mem.xml" \
  && ok "ipin_cblock -> mux_rram_1level (connection_block)" \
  || bad "нет привязки ipin_cblock -> mux_rram_1level"
grep -Eq 'name="mux_rram_1level"[^>]*|<circuit_model[^>]*name="mux_rram_1level"' "$PROJ/openfpga_arch_mem.xml" \
  && grep -Eq '<design_technology type="rram"[^>]*structure="one_level"[^>]*rram_circuit_model_name="rram_1t1r"' "$PROJ/openfpga_arch_mem.xml" \
  && ok "mux_rram_1level: design_technology type=rram, one_level, rram_1t1r" \
  || bad "модель mux_rram_1level (one_level rram_1t1r) отсутствует"
grep -Eq '<port type="blb"[^>]*prefix="blb"' "$PROJ/openfpga_arch_mem.xml" \
  && grep -Eq '<port type="wl"[^>]*prefix="wl"' "$PROJ/openfpga_arch_mem.xml" \
  && ok "программирующие порты blb/wl присутствуют" \
  || bad "порты blb/wl отсутствуют"
grep -Eq '<design_technology type="rram"[^>]*ron=' "$PROJ/openfpga_arch_mem.xml" \
  && ok "design_technology type=\"rram\" (ron/roff/wprog*)" \
  || bad "design_technology type=\"rram\" не найден"
grep -Eq 'name="ccff_rram"' "$PROJ/openfpga_arch_mem.xml" \
  && grep -Eq '<organization type="scan_chain"[^>]*circuit_model_name="ccff_rram"' "$PROJ/openfpga_arch_mem.xml" \
  && ok "конфигурация: scan_chain на ccff_rram" \
  || bad "ccff_rram / scan_chain отсутствует"

echo "== 3. Сгенерированный fabric: $RUN =="
if [ ! -d "$RUN" ]; then
  bad "каталог прогона не найден: $RUN (запустите flow, RUN_FLOW=true в Jenkins)"
else
  if [ ! -d "$RUN/SRC" ]; then
    SUB=$(find "$RUN" -type d -name DEFAULT 2>/dev/null | head -n 1)
    [ -n "$SUB" ] && RUN="$SUB" && echo "  -> прогон найден: $RUN"
  fi
  if [ ! -d "$RUN/SRC" ]; then
    bad "в $RUN нет каталога SRC (fabric не сгенерирован)"
  else
    N_MUX=$(grep -rl "mux_rram_1level" "$RUN/SRC" 2>/dev/null | wc -l)
    N_CFF=$(grep -rlE "ccff_rram [A-Za-z0-9_]+ *\(" "$RUN/SRC" 2>/dev/null | wc -l)
    N_CELL=$(grep -rl "module rram_1t1r" "$RUN/SRC" 2>/dev/null | wc -l)
    N_PROG=$(grep -rlE "PROG_TE [A-Za-z0-9_]+ *\(" "$RUN/SRC" 2>/dev/null | wc -l)
    [ "$N_MUX" -gt 0 ] && ok "файлов с mux_rram_1level: $N_MUX (muxes.v/mux_primitives.v/routing)" \
                       || bad "mux_rram_1level не инстанцирован в SRC"
    [ "$N_CFF" -gt 0 ] && ok "файлов с инстансами ccff_rram: $N_CFF (scan-chain конфигурация)" \
                       || bad "ccff_rram не инстанцирован в SRC"
    [ "$N_CELL" -gt 0 ] && ok "шаблон ячейки rram_1t1r в fabric-нетлисте: $N_CELL файл(ов)" \
                        || bad "rram_1t1r не подключён к fabric"
    [ "$N_PROG" -gt 0 ] && ok "программирующие элементы PROG_TE (blb/wl): $N_PROG файл(ов)" \
                        || bad "PROG_TE (программирование RRAM 1T1R) не найден в SRC"
    [ -f "$RUN/fabric_bitstream.bit" ] && ok "fabric_bitstream.bit сгенерирован" \
                                       || bad "fabric_bitstream.bit отсутствует"
  fi
fi

if [ "$FAIL" = 0 ]; then echo "VERIFY_RRAM: PASS — мемристорная цепочка доказана"; else echo "VERIFY_RRAM: FAIL"; fi
exit $FAIL
