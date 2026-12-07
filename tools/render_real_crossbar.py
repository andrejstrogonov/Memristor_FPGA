#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Рендер РЕАЛЬНОГО кроссбара из сгенерированного Verilog-нетлиста.

Скрипт читает SRC/ реального прогона (или фикстуру) и строит SVG:
  A. массив 1T1R-ячеек реального one-level мультиплексора
     (mux_rram_1level_basis_inputN_memN из sub_module/mux_primitives.v):
     N ветвей PROG_TE + программирующая ветвь PROG_BE, реальные сигналы
     in[i] / wl[i] / blb[i] и общий выход out[0];
  B. реальный switch box (routing/sb_*.v): все инстансы
     mux_rram_1level_sizeN с реальными именами, входами и выходами.

Источники (автоопределение):
  1) --src <каталог SRC или прогона>;
  2) latest/vpr_arch_mem/*/*/DEFAULT/SRC (после flow);
  3) run*/vpr_arch_mem/*/*/DEFAULT/SRC;
  4) tests/fixtures/rram_fabric/SRC (фикстура реального fabric).

Использование:
    python3 tools/render_real_crossbar.py
    python3 tools/render_real_crossbar.py --src latest --out docs/diagrams/11_real_crossbar.svg
    python3 tools/render_real_crossbar.py --print          # дамп разбора
"""

import argparse
import glob
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from arch_diagrams import (  # noqa: E402
    AMBER, BLUE, GREEN, GRAY, INK, MUTED, PURPLE, TEAL,
    arrow, box, dot, label, poly, svg_doc, text, title_block,
)

try:
    sys.stdout.reconfigure(encoding="utf-8")
except Exception:
    pass

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.normpath(os.path.join(HERE, ".."))
DEFAULT_OUT = os.path.join(ROOT, "docs", "diagrams", "11_real_crossbar.svg")


# ---------------------------------------------------------------------------
# Поиск SRC
# ---------------------------------------------------------------------------
def find_src(explicit=None):
    cands = []
    if explicit:
        p = os.path.abspath(explicit)
        cands += [p, os.path.join(p, "SRC")]
        cands += glob.glob(os.path.join(p, "vpr_arch_mem", "*", "DEFAULT", "SRC"))
    cands += glob.glob(os.path.join(ROOT, "latest", "vpr_arch_mem", "*",
                                    "DEFAULT", "SRC"))
    cands += glob.glob(os.path.join(ROOT, "run*", "vpr_arch_mem", "*",
                                    "DEFAULT", "SRC"))
    cands.append(os.path.join(ROOT, "tests", "fixtures", "rram_fabric", "SRC"))
    for c in cands:
        if c and os.path.isdir(os.path.join(c, "sub_module")):
            return c
    return None


# ---------------------------------------------------------------------------
# Разбор Verilog
# ---------------------------------------------------------------------------
def strip_comments(s):
    s = re.sub(r"/\*.*?\*/", " ", s, flags=re.S)
    s = re.sub(r"//[^\n]*", "", s)
    return s


def split_conns(body):
    # соединения в нетлисте простые (сигналы/индексы), без вложенных скобок
    raw = [c.strip() for c in body.replace("\n", " ").split(",") if c.strip()]
    # OpenFPGA дублирует группы портов (in,wl,blb,out)xK — сворачиваем
    uniq, seen = [], set()
    for c in raw:
        if c not in seen:
            seen.add(c)
            uniq.append(c)
    return uniq


def parse_basis(path):
    text_src = strip_comments(open(path, encoding="utf-8", errors="replace").read())
    mods = []
    for m in re.finditer(
            r"module\s+(mux_rram_1level_basis_input(\d+)_mem\d+)\s*\(", text_src):
        name, n = m.group(1), int(m.group(2))
        end = text_src.find("endmodule", m.end())
        body = text_src[m.end():end]
        cells = []
        for im in re.finditer(r"\b(PROG_TE|PROG_BE)\s+(\w+)\s*\((.*?)\)\s*;",
                              body, re.S):
            cells.append({
                "type": im.group(1),
                "inst": im.group(2),
                "conns": split_conns(im.group(3)),
            })
        mods.append({"name": name, "n": n, "cells": cells})
    return mods


def parse_sb(path):
    text_src = strip_comments(open(path, encoding="utf-8", errors="replace").read())
    muxes = []
    for im in re.finditer(
            r"\b(mux_rram_1level_size(\d+))\s+(\w+)\s*\((.*?)\)\s*;",
            text_src, re.S):
        kind, size, inst, body = im.group(1), int(im.group(2)), im.group(3), im.group(4)
        mi = (re.search(r"\.in\s*\(\s*\{(.*?)\}\s*\)", body, re.S)
              or re.search(r"\.in\s*\(([^)]*)\)", body))
        mo = re.search(r"\.out\s*\(([^)]*)\)", body)
        ins = split_conns(mi.group(1)) if mi else []
        out = mo.group(1).strip() if mo else ""
        muxes.append({"kind": kind, "size": size, "inst": inst,
                      "inputs": ins, "out": out})
    return muxes


def module_name_of(path):
    txt = strip_comments(open(path, encoding="utf-8", errors="replace").read())
    m = re.search(r"module\s+(\w+)\s*\(", txt)
    return m.group(1) if m else os.path.basename(path)


# ---------------------------------------------------------------------------
# SVG
# ---------------------------------------------------------------------------
def short(s, n=46):
    return s if len(s) <= n else s[: n - 1] + "…"


def render(basis, sb_file, sb_muxes, label_txt, src_path, out_path):
    n_cells = len(basis["cells"])
    per_row = 9
    rows = max(1, (len(sb_muxes) + per_row - 1) // per_row)
    y0, step = 180, 56
    last_y = y0 + (n_cells - 1) * step
    panel_b_y = max(605, last_y + 70)
    grid_top = panel_b_y + 45
    row_step = 95
    grid_bottom = grid_top + (rows - 1) * row_step + 64 + 20
    W = 1440
    H = max(950, grid_bottom + 150)

    b = [title_block(
        W,
        "Реальный кроссбар из сгенерированного fabric",
        f"{os.path.relpath(src_path, ROOT)}  ·  "
        f"mux_primitives.v + routing/{os.path.basename(sb_file)}",
    )]

    # ---------- Панель A: реальный массив 1T1R ----------
    b.append(text(60, 122,
                  f"A. Массив 1T1R: {basis['name']}", 16, "700", AMBER[1],
                  "start"))
    b.append(text(60, 144,
                  f"{n_cells} ячеек из реального нетлиста "
                  f"(sub_module/mux_primitives.v)", 12, "400", MUTED, "start"))

    rail_x = 580
    ys = []
    for i, c in enumerate(basis["cells"]):
        y = y0 + i * step
        ys.append(y)
        conns = c["conns"]
        if c["type"] == "PROG_TE":
            in_sig, wl_sig, blb_sig, out_sig = (conns + ["", "", "", ""])[:4]
            b.append(text(300, y + 4, in_sig, 11, "600", INK, "end"))
            b.append(f'<line x1="308" y1="{y}" x2="340" y2="{y}" '
                     f'stroke="{INK}" stroke-width="1.8"/>')
        else:
            wl_sig, blb_sig = (conns[1:3] + ["", ""])[:2]
            out_sig = conns[0] if conns else ""
        b.append(box(340, y - 21, 190, 42, c["inst"],
                     [f"wl={wl_sig}, blb={blb_sig}"], AMBER[0], AMBER[1],
                     title_size=11, line_size=9.5))
        b.append(f'<line x1="530" y1="{y}" x2="{rail_x}" y2="{y}" '
                 f'stroke="{INK}" stroke-width="1.4"/>')
        b.append(dot(rail_x, y, 3.5))

    b.append(f'<line x1="{rail_x}" y1="{ys[0]}" x2="{rail_x}" '
             f'y2="{ys[-1]}" stroke="{INK}" stroke-width="2.4"/>')
    mid = (ys[0] + ys[-1]) / 2
    b.append(arrow(rail_x, mid, rail_x + 50, mid))
    b.append(text(rail_x + 58, mid + 4, "out[0]", 12.5, "700", INK, "start"))
    b.append(label(rail_x - 40, ys[0] - 18, "общий выход", 10.5))

    # пояснение
    b.append(box(800, 170, 590, 150, "Что извлечено из нетлиста",
                 [f"• {n_cells - 1} × PROG_TE + 1 × PROG_BE "
                  "(ветви one-level MUX)",
                  "• у каждой ветви индивидуальные wl / blb (1T1R-ячейка)",
                  "• все ветви замкнуты на общий выход out[0]",
                  "• имена сигналов — реальные, из сгенерированного Verilog"],
                 GRAY[0], GRAY[1], title_size=13.5, line_size=11.5))

    # врезка узла
    b.append(box(800, 350, 590, 190, "Узел кроссбара (одна ветвь PROG_TE)",
                 [], AMBER[0], AMBER[1], title_size=13.5))
    b.append(text(825, 402, "in[i]", 11.5, "600", INK, "start"))
    b.append(box(900, 382, 130, 42, "TGATE", ["pass gate"], BLUE[0], BLUE[1],
                 title_size=11.5, line_size=10))
    b.append(box(1090, 376, 150, 54, "1T1R", ["rram_1t1r"], AMBER[0],
                 AMBER[1], title_size=11.5, line_size=10))
    b.append(arrow(870, 403, 896, 403))
    b.append(arrow(1034, 403, 1086, 403))
    b.append(dot(1060, 403, 3.5))
    b.append(arrow(1060, 403, 1060, 470))
    b.append(text(1070, 445, "blb / wl", 10.5, "600", AMBER[1], "start"))
    b.append(arrow(1165, 433, 1165, 470))
    b.append(text(1175, 455, "out", 10.5, "600", INK, "start"))
    b.append(poly([(1165, 470), (1060, 470)], head=False))
    b.append(label(1200, 493, "1T1R в каждой ветви = мемристор кроссбара",
                   10.5))

    # ---------- Панель B: реальный switch box ----------
    b.append(text(60, panel_b_y,
                  f"B. Реальный switch box: {module_name_of(sb_file)} "
                  f"({len(sb_muxes)} × mux_rram_1level_sizeN)",
                  16, "700", PURPLE[1], "start"))
    total_branches = sum(m["size"] for m in sb_muxes)
    b.append(text(60, panel_b_y + 22,
                  f"{len(sb_muxes)} выходов, {total_branches} ветвей 1T1R "
                  f"в одном SB (routing/{os.path.basename(sb_file)})",
                  12, "400", MUTED, "start"))

    cw, ch, cg, x0 = 118, 64, 16, 90
    for i, mux in enumerate(sb_muxes):
        r, c = divmod(i, per_row)
        x = x0 + c * (cw + cg)
        y = grid_top + r * row_step
        b.append(box(x, y, cw, ch, mux["inst"].replace("mux_", ""),
                     [f"size{mux['size']}"], PURPLE[0], PURPLE[1],
                     title_size=10.5, line_size=9.5))
        b.append(text(x + cw / 2, y + ch + 14, short(mux["out"], 24), 9,
                      "400", MUTED))

    ex = sb_muxes[0] if sb_muxes else None
    if ex:
        b.append(text(60, grid_bottom + 40,
                      f"пример: {ex['inst']}: in = {{"
                      f"{short(', '.join(ex['inputs']), 80)}"
                      f"}} → {ex['out']}", 11, "400", MUTED, "start"))
    if len(sb_muxes) > 1:
        ex2 = sb_muxes[-1]
        b.append(text(60, grid_bottom + 62,
                      f"пример: {ex2['inst']}: in = {{"
                      f"{short(', '.join(ex2['inputs']), 80)}"
                      f"}} → {ex2['out']}", 11, "400", MUTED, "start"))

    b.append(text(W / 2, H - 46,
                  f"Источник: {label_txt}", 12, "400", MUTED))
    b.append(text(W / 2, H - 24,
                  "Скрипт: tools/render_real_crossbar.py — "
                  "читает SRC/ реального прогона, без ручной разметки",
                  12, "400", MUTED))

    doc = svg_doc(W, H, "".join(b), "Реальный кроссбар RRAM")
    os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
    with open(out_path, "w", encoding="utf-8", newline="\n") as fh:
        fh.write(doc)
    return out_path


# ---------------------------------------------------------------------------
def main(argv=None):
    ap = argparse.ArgumentParser(
        description="Рендер реального RRAM-кроссбара из SRC-нетлиста")
    ap.add_argument("--src", default=None,
                    help="каталог SRC или прогона (по умолчанию latest/фикстура)")
    ap.add_argument("--basis", default=None,
                    help="имя модуля mux_rram_1level_basis_* (по умолчанию max N)")
    ap.add_argument("--sb", default=None,
                    help="файл switch box (по умолчанию routing/sb_*.v)")
    ap.add_argument("--out", default=DEFAULT_OUT, help="выходной SVG")
    ap.add_argument("--label", default=None,
                    help="подпись источника (по умолчанию — авто)")
    ap.add_argument("--print", dest="dump", action="store_true",
                    help="напечатать разобранную структуру")
    args = ap.parse_args(argv)

    src = find_src(args.src)
    if not src:
        print("Не найден каталог SRC. Запустите flow или укажите --src.",
              file=sys.stderr)
        return 2
    prim = os.path.join(src, "sub_module", "mux_primitives.v")
    if not os.path.isfile(prim):
        print(f"Нет {prim}", file=sys.stderr)
        return 2
    mods = parse_basis(prim)
    if not mods:
        print("В mux_primitives.v не найдены basis-модули RRAM-MUX",
              file=sys.stderr)
        return 2
    if args.basis:
        sel = next((m for m in mods if m["name"] == args.basis), None)
        if not sel:
            print(f"Модуль {args.basis} не найден", file=sys.stderr)
            return 2
    else:
        sel = max(mods, key=lambda m: m["n"])

    if args.sb:
        sb_file = args.sb if os.path.isabs(args.sb) else os.path.join(src, args.sb)
    else:
        cand = sorted(glob.glob(os.path.join(src, "routing", "sb_*.v")))
        sb_file = cand[0] if cand else os.path.join(src, "routing", "sb_0__0_.v")
    if not os.path.isfile(sb_file):
        print(f"Нет {sb_file}", file=sys.stderr)
        return 2
    muxes = parse_sb(sb_file)

    if args.dump:
        print(f"SRC: {src}")
        print(f"basis: {sel['name']} ({len(sel['cells'])} ячеек)")
        for c in sel["cells"]:
            print(f"  {c['type']:8s} {c['inst']:16s} {c['conns']}")
        print(f"SB: {sb_file} ({len(muxes)} mux)")
        for m in muxes:
            print(f"  {m['kind']} {m['inst']}: "
                  f"in={m['inputs']} -> {m['out']}")

    label = args.label
    if not label:
        if os.path.normcase("fixtures") in os.path.normcase(src):
            label = ("Jenkins build #8, OpenFPGA 1.3.0-dev + "
                     "патч role1_run031")
        else:
            label = "реальный прогон flow (сгенерированный SRC/)"

    path = render(sel, sb_file, muxes, label, src, args.out)
    print(f"  {path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
