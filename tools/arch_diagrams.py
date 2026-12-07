#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Генератор SVG-схем архитектуры проекта Memristor_FPGA.

Только стандартная библиотека Python (без graphviz/mermaid): скрипт
создаёт готовые SVG-файлы, которые открываются в браузере, VS Code и
встраиваются в Markdown-документацию.

Схемы:
  01_design_flow.svg    — сквозной маршрут RTL → Yosys → VPR → OpenFPGA
  02_vpr_tile.svg       — сетка ПЛИС (CLB/IO/каналы/SB/CB) с RRAM-свитчем
  03_rram_mux.svg       — структура one-level RRAM-мультиплексора
  04_scan_chain.svg     — цепочка конфигурации ccff_rram (scan-chain)
  05_arch_binding.svg   — привязка VPR-архитектуры к circuit models
  06_fabric_hierarchy.svg — иерархия сгенерированного fabric (SRC)
  07_ci_pipeline.svg    — стадии Jenkins CI и гейт мемристорности
  08_rram_cell.svg      — схема ячейки 1T1R RRAM
  09_rram_crossbar.svg  — кроссбар 1T1R: мемристор в каждом узле
  10_sb_crossbar.svg    — switch box как кроссбар RRAM-мультиплексоров

Реальный кроссбар из сгенерированного нетлиста рендерит отдельный скрипт
tools/render_real_crossbar.py → docs/diagrams/11_real_crossbar.svg.

Использование:
    python3 tools/arch_diagrams.py                  # все схемы → docs/diagrams/
    python3 tools/arch_diagrams.py --out DIR        # другой каталог
    python3 tools/arch_diagrams.py --only flow,tile # выборочно
    python3 tools/arch_diagrams.py --list           # список схем
"""

import argparse
import os
import sys

try:  # стабильный UTF-8 вывод в консоли Windows
    sys.stdout.reconfigure(encoding="utf-8")
    sys.stderr.reconfigure(encoding="utf-8")
except Exception:
    pass

# ---------------------------------------------------------------------------
# Стиль
# ---------------------------------------------------------------------------
FONT = "Segoe UI, DejaVu Sans, Arial, sans-serif"
INK = "#1f2937"
MUTED = "#4b5563"
BG = "#ffffff"
ARROW = "#374151"

BLUE = ("#dbeafe", "#1d4ed8")
GREEN = ("#dcfce7", "#15803d")
AMBER = ("#fef3c7", "#b45309")
GRAY = ("#f3f4f6", "#6b7280")
RED = ("#fee2e2", "#b91c1c")
PURPLE = ("#ede9fe", "#6d28d9")
TEAL = ("#ccfbf1", "#0f766e")
CHAN = "#eef2f7"

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT_OUT = os.path.normpath(os.path.join(HERE, "..", "docs", "diagrams"))


# ---------------------------------------------------------------------------
# SVG-примитивы
# ---------------------------------------------------------------------------
def esc(s):
    return (str(s).replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;"))


def text(x, y, s, size=13, weight="400", fill=INK, anchor="middle", italic=False):
    style = ' font-style="italic"' if italic else ""
    return (
        f'<text x="{x}" y="{y}" font-family="{FONT}" font-size="{size}" '
        f'font-weight="{weight}" fill="{fill}" text-anchor="{anchor}"{style}>'
        f"{esc(s)}</text>"
    )


def box(x, y, w, h, title="", lines=(), fill=BLUE[0], stroke=BLUE[1],
        title_size=15, line_size=12.5, dashed=False, rx=10, sw=1.6):
    dash = ' stroke-dasharray="7 5"' if dashed else ""
    out = [
        f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" '
        f'fill="{fill}" stroke="{stroke}" stroke-width="{sw}"{dash}/>'
    ]
    n = len(lines)
    if title and n:
        total = title_size + 8 + n * 17
        ty = y + (h - total) / 2 + title_size
        out.append(text(x + w / 2, ty, title, title_size, "600", INK))
        ly = ty + 22
    elif title:
        out.append(text(x + w / 2, y + h / 2 + title_size / 3, title,
                        title_size, "600", INK))
        return "".join(out)
    else:
        ly = y + (h - (n - 1) * 17) / 2 + 4
    for i, ln in enumerate(lines):
        out.append(text(x + w / 2, ly + i * 17, ln, line_size, "400", MUTED))
    return "".join(out)


def arrow(x1, y1, x2, y2, color=ARROW, dashed=False, width=1.8):
    dash = ' stroke-dasharray="6 5"' if dashed else ""
    return (
        f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="{color}" '
        f'stroke-width="{width}"{dash} marker-end="url(#ah)"/>'
    )


def poly(points, color=ARROW, dashed=False, head=True, width=1.8):
    pts = " ".join(f"{x},{y}" for x, y in points)
    dash = ' stroke-dasharray="6 5"' if dashed else ""
    m = ' marker-end="url(#ah)"' if head else ""
    return (
        f'<polyline points="{pts}" fill="none" stroke="{color}" '
        f'stroke-width="{width}"{dash}{m}/>'
    )


def label(x, y, s, size=11.5, fill=MUTED, anchor="middle"):
    return text(x, y, s, size, "400", fill, anchor, italic=True)


def dot(x, y, r=4, fill=ARROW):
    return f'<circle cx="{x}" cy="{y}" r="{r}" fill="{fill}"/>'


def title_block(w, main, sub=None):
    out = [text(w / 2, 44, main, 21, "700", INK)]
    if sub:
        out.append(text(w / 2, 70, sub, 13.5, "400", MUTED))
    out.append(f'<line x1="40" y1="90" x2="{w - 40}" y2="90" '
               f'stroke="#e5e7eb" stroke-width="1.5"/>')
    return "".join(out)


def svg_doc(w, h, body, name):
    return (
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" '
        f'viewBox="0 0 {w} {h}" role="img" aria-label="{esc(name)}">\n'
        f'<defs><marker id="ah" markerWidth="10" markerHeight="8" refX="9" '
        f'refY="4" orient="auto"><path d="M0,0 L10,4 L0,8 z" fill="{ARROW}"/>'
        f"</marker></defs>\n"
        f'<rect width="100%" height="100%" fill="{BG}"/>\n{body}\n</svg>\n'
    )


# ---------------------------------------------------------------------------
# 01. Сквозной маршрут
# ---------------------------------------------------------------------------
def diagram_flow():
    W, H = 1400, 680
    b = [title_block(
        W,
        "Сквозной маршрут проектирования мемристорной ПЛИС",
        "RTL → Yosys + ABC → VPR 9.0 → OpenFPGA Shell → fabric и битстрим "
        "(OpenFPGA 1.3.0-dev + патч role1_run031)",
    )]
    bx, by, bw, bh = 45, 150, 215, 190
    gap = 60
    xs = [bx + i * (bw + gap) for i in range(5)]
    boxes = [
        ("RTL", ["counterup16 (эталон)", "fir.v + rram_1t1r.v",
                 "поведенческие модели"], BLUE),
        ("Yosys + ABC", ["read_verilog -nolatches", "hierarchy / techmap",
                         "abc -lut 4", "write_blif"], GRAY),
        ("VPR 9.0", ["pack (T-VPack)", "place (analytical)",
                     "route (timing-driven)", "vpr_arch_mem.xml"], PURPLE),
        ("OpenFPGA Shell", ["read / link architecture", "build_fabric",
                            "build bitstream", "write_fabric_verilog",
                            "openfpga_arch_mem.xml"], TEAL),
        ("Артефакты", ["SRC/*.v — Verilog ткани", "fabric_bitstream.bit",
                       "SDC + timing reports", "openfpgashell.log"], GREEN),
    ]
    for (t, ls, col), x in zip(boxes, xs):
        b.append(box(x, by, bw, bh, t, ls, col[0], col[1], title_size=16))
    labels = ["RTL Verilog", "BLIF", "net / place / route", "SRC + bitstream"]
    for i, lab in enumerate(labels):
        x1 = xs[i] + bw
        x2 = xs[i + 1]
        b.append(arrow(x1 + 4, by + bh / 2, x2 - 4, by + bh / 2))
        b.append(label((x1 + x2) / 2, by + bh / 2 - 10, lab))

    # входные конфигурации
    iy = 420
    b.append(box(45, iy, 250, 115, "Конфигурация задачи",
                 ["config/task.conf", "task: memristor_fir",
                  "bench: counterup16"], GRAY[0], GRAY[1]))
    b.append(arrow(170, iy - 4, 427, by + bh + 4, dashed=True))
    b.append(box(430, iy, 270, 115, "Архитектура VPR",
                 ["vpr_arch_mem.xml", "switch mux_mr_1k", "R = 1000 Ом"],
                 PURPLE[0], PURPLE[1]))
    b.append(arrow(565, iy - 4, 702, by + bh + 4, dashed=True))
    b.append(box(830, iy, 280, 115, "Модели и архитектура OpenFPGA",
                 ["openfpga_arch_mem.xml", "rram_1t1r.v / rram_ccff.v",
                  "cell library"], TEAL[0], TEAL[1]))
    b.append(arrow(970, iy - 4, 977, by + bh + 4, dashed=True))
    b.append(box(1120, iy, 235, 115, "Гейт мемристорности",
                 ["tests/verify_rram.sh", "цепочка доказана", "exit 0 → PASS"],
                 GREEN[0], GREEN[1]))
    b.append(arrow(1237, iy - 4, 1252, by + bh + 4, dashed=True))
    b.append(text(W / 2, 590,
                  "Все стадии выполняются в контейнере openfpga-rram:patched; "
                  "результаты — runNNN/vpr_arch_mem/<bench>/DEFAULT/",
                  13, "400", MUTED))
    b.append(text(W / 2, 616, "Повторяемость: Docker (multi-stage, кэш) и "
                              "Jenkins CI (RUN_FLOW=true)", 13, "400", MUTED))
    return W, H, "".join(b)


# ---------------------------------------------------------------------------
# 02. Сетка ПЛИС (tile layout)
# ---------------------------------------------------------------------------
def diagram_tile():
    W, H = 1220, 900
    b = [title_block(
        W,
        "Архитектура ПЛИС: сетка, каналы трассировки, switch/connection blocks",
        "vpr_arch_mem.xml: свитч mux_mr_1k (R = 1 кОм) в SB и CB → "
        "модель mux_rram_1level",
    )]
    gx, gy, tile, chan = 60, 130, 104, 26
    n = 5
    grid_w = n * tile + (n - 1) * chan
    grid_h = grid_w

    # каналы (под тайлами)
    for k in range(n - 1):
        x = gx + (k + 1) * tile + k * chan
        b.append(f'<rect x="{x}" y="{gy}" width="{chan}" height="{grid_h}" '
                 f'fill="{CHAN}"/>')
        y = gy + (k + 1) * tile + k * chan
        b.append(f'<rect x="{gx}" y="{y}" width="{grid_w}" height="{chan}" '
                 f'fill="{CHAN}"/>')

    for r in range(n):
        for c in range(n):
            x = gx + c * (tile + chan)
            y = gy + r * (tile + chan)
            border = r in (0, n - 1) or c in (0, n - 1)
            if border:
                b.append(box(x, y, tile, tile, "IO", fill=GREEN[0],
                             stroke=GREEN[1], title_size=15))
            else:
                b.append(box(x, y, tile, tile, "CLB", fill=BLUE[0],
                             stroke=BLUE[1], title_size=15))

    # switch boxes на пересечениях
    hl = None
    for k in range(n - 1):
        for j in range(n - 1):
            x = gx + (k + 1) * tile + k * chan
            y = gy + (j + 1) * tile + j * chan
            sw = 3.2 if (k, j) == (1, 1) else 1.4
            b.append(f'<rect x="{x + 3}" y="{y + 3}" width="{chan - 6}" '
                     f'height="{chan - 6}" rx="4" fill="{AMBER[0]}" '
                     f'stroke="{AMBER[1]}" stroke-width="{sw}"/>')
            if (k, j) == (1, 1):
                hl = (x + chan / 2, y + chan / 2)

    # connection block marker на правой грани CLB (1,1)
    cx = gx + 1 * (tile + chan) + tile - 9
    cy = gy + 1 * (tile + chan) + tile / 2
    b.append(f'<rect x="{cx}" y="{cy - 9}" width="18" height="18" rx="3" '
             f'fill="#bfdbfe" stroke="{BLUE[1]}" stroke-width="1.4"/>')
    b.append(label(cx + 9, cy - 14, "CB"))

    # выноска SB
    px, py, pw, ph = 730, 150, 430, 160
    b.append(box(px, py, pw, ph, "Switch Box (SB)",
                 ["switch mux_mr_1k", "R = 1000 Ом, Tdel = 58 пс",
                  "→ mux_rram_1level (RRAM 1T1R)"], AMBER[0], AMBER[1]))
    b.append(poly([(hl[0] + 10, hl[1]), (715, hl[1]), (715, py + 80),
                   (px - 4, py + 80)], dashed=True, head=False))
    b.append(label(500, hl[1] - 8, "switch_box", 11))

    # легенда
    lx, ly = 730, 350
    b.append(box(lx, ly, 430, 300, "Легенда", [], GRAY[0], GRAY[1]))
    items = [
        (BLUE, "CLB — логический блок (4-LUT + FF)"),
        (GREEN, "IO — блоки ввода/вывода"),
        (AMBER, "SB — switch box: mux_mr_1k → RRAM"),
        (("#bfdbfe", BLUE[1]), "CB — connection block: ipin_cblock → RRAM"),
        ((CHAN, "#9ca3af"), "каналы трассировки CHANX / CHANY"),
    ]
    for i, (col, txt_) in enumerate(items):
        y = ly + 62 + i * 44
        b.append(f'<rect x="{lx + 30}" y="{y - 14}" width="22" height="22" '
                 f'rx="4" fill="{col[0]}" stroke="{col[1]}" stroke-width="1.4"/>')
        b.append(text(lx + 66, y + 3, txt_, 12.5, "400", MUTED, "start"))
    b.append(text(W / 2, H - 48,
                  "Сетка 5×5 (3×3 CLB + IO-кольцо): каждая точка пересечения "
                  "каналов — SB с RRAM-мультиплексорами;",
                  13, "400", MUTED))
    b.append(text(W / 2, H - 24,
                  "каждый CB связывает выводы CLB с каналом через "
                  "ipin_cblock → mux_rram_1level", 13, "400", MUTED))
    return W, H, "".join(b)


# ---------------------------------------------------------------------------
# 03. Структура RRAM-мультиплексора
# ---------------------------------------------------------------------------
def diagram_rram_mux():
    W, H = 1320, 800
    b = [title_block(
        W,
        "One-level RRAM-мультиплексор mux_rram_1level",
        "N ветвей, по одному конфигурационному биту на вход; "
        "программирование через blb/wl, данные через PROG_TE",
    )]
    rows = [180, 285, 390, 495]
    bus_x = 520
    for i, yc in enumerate(rows):
        b.append(text(95, yc + 5, f"in[{i}]", 13, "600", INK, "end"))
        b.append(f'<line x1="100" y1="{yc}" x2="210" y2="{yc}" '
                 f'stroke="{ARROW}" stroke-width="1.8"/>')
        b.append(box(210, yc - 28, 200, 56, f"PROG_TE[{i}]", [], AMBER[0],
                     AMBER[1], title_size=13))
        b.append(f'<line x1="410" y1="{yc}" x2="{bus_x}" y2="{yc}" '
                 f'stroke="{ARROW}" stroke-width="2"/>')
        b.append(dot(bus_x, yc))

    b.append(f'<line x1="{bus_x}" y1="{rows[0]}" x2="{bus_x}" '
             f'y2="{rows[-1]}" stroke="{ARROW}" stroke-width="2.4"/>')
    midy = (rows[0] + rows[-1]) / 2
    b.append(f'<line x1="{bus_x}" y1="{midy}" x2="560" y2="{midy}" '
             f'stroke="{ARROW}" stroke-width="2"/>')
    b.append(box(560, midy - 30, 160, 60, "INVTX1", ["output buffer"],
                 BLUE[0], BLUE[1], title_size=13))
    b.append(arrow(720, midy, 800, midy))
    b.append(text(812, midy + 5, "out", 14, "600", INK, "start"))

    # программирующая шина (слева от врезки, под ветвями)
    b.append(box(760, 140, 250, 118, "Программирование",
                 ["wl[i], blb[i]", "set/reset 1T1R", "scan-chain / драйверы"],
                 AMBER[0], AMBER[1], title_size=14))
    rail_y = 585
    b.append(poly([(770, 258), (740, 258), (740, rail_y), (440, rail_y)],
                  dashed=True, head=False, color=AMBER[1]))
    for yc in rows:
        b.append(poly([(440, rail_y), (440, yc - 14), (416, yc - 14)],
                      dashed=True, color=AMBER[1]))
    b.append(label(480, rail_y - 10, "wl / blb", 10.5, AMBER[1]))

    # sram конфигурация
    b.append(box(210, 640, 200, 60, "sram (mem_out)",
                 ["от scan-chain"], GRAY[0], GRAY[1], title_size=13))
    b.append(arrow(310, 636, 310, rows[-1] + 34, dashed=True))
    b.append(label(400, 625, "конфигурация pass-гейтов", 10.5, MUTED, "start"))

    # врезка «внутри PROG_TE»
    fx, fy, fw, fh = 760, 300, 480, 260
    b.append(f'<rect x="{fx}" y="{fy}" width="{fw}" height="{fh}" rx="12" '
             f'fill="#fffbeb" stroke="{AMBER[1]}" stroke-width="1.6" '
             f'stroke-dasharray="8 6"/>')
    b.append(text(fx + fw / 2, fy + 30, "Внутри PROG_TE (структурный нетлист)",
                  14, "600", AMBER[1]))
    b.append(box(fx + 35, fy + 70, 150, 60, "TGATE", ["pass gate"],
                 BLUE[0], BLUE[1], title_size=13))
    b.append(box(fx + 285, fy + 62, 150, 76, "1T1R", ["rram_1t1r", "bl / wl"],
                 AMBER[0], AMBER[1], title_size=13))
    b.append(f'<text x="{fx + 8}" y="{fy + 105}" font-family="{FONT}" '
             f'font-size="12" fill="{MUTED}" text-anchor="start">in[i]</text>')
    b.append(f'<line x1="{fx + 10}" y1="{fy + 100}" x2="{fx + 35}" '
             f'y2="{fy + 100}" stroke="{ARROW}" stroke-width="1.8"/>')
    b.append(f'<line x1="{fx + 185}" y1="{fy + 100}" x2="{fx + 285}" '
             f'y2="{fy + 100}" stroke="{ARROW}" stroke-width="1.8"/>')
    b.append(dot(fx + 235, fy + 100))
    b.append(f'<line x1="{fx + 235}" y1="{fy + 100}" x2="{fx + 235}" '
             f'y2="{fy + 70}" stroke="{ARROW}" stroke-width="1.4"/>')
    b.append(f'<line x1="{fx + 235}" y1="{fy + 70}" x2="{fx + 285}" '
             f'y2="{fy + 70}" stroke="{ARROW}" stroke-width="1.4"/>')
    b.append(arrow(fx + 235, fy + 100, fx + 235, fy + 170, color=ARROW))
    b.append(text(fx + 245, fy + 150, "out", 12.5, "700", INK, "start"))
    b.append(poly([(fx + 400, fy + 138), (fx + 400, fy + 160),
                   (fx + 235, fy + 160)], dashed=True, head=False))
    b.append(label(fx + 345, fy + 176, "mem_out (sram)", 10.5, MUTED))
    b.append(label(fx + fw / 2, fy + fh - 16,
                   "1 бит конфигурации на вход (one_level)", 11.5, MUTED))

    b.append(text(W / 2, H - 32,
                  "Модуль mux_rram_1level_sizeN инстанцирует N ветвей "
                  "mux_rram_1level_basis_inputN_memN; порты: in, out, sram, blb, wl",
                  12.5, "400", MUTED))
    return W, H, "".join(b)


# ---------------------------------------------------------------------------
# 04. Цепочка конфигурации
# ---------------------------------------------------------------------------
def diagram_scan_chain():
    W, H = 1260, 540
    b = [title_block(
        W,
        "Цепочка конфигурации ccff_rram (scan-chain)",
        'openfpga_arch_mem.xml: <organization type="scan_chain" '
        'circuit_model_name="ccff_rram"/>',
    )]
    # глобальные сигналы
    gx = 150
    names = ["p_reset", "p_set", "prog_clk"]
    for i, nm in enumerate(names):
        b.append(box(gx + i * 150, 105, 130, 42, nm, [], GRAY[0], GRAY[1],
                     title_size=12.5))
    rail_y = 190
    b.append(f'<line x1="{gx + 65}" y1="149" x2="{gx + 65}" '
             f'y2="{rail_y}" stroke="{ARROW}" stroke-width="1.4" '
             f'stroke-dasharray="6 5"/>')
    b.append(f'<line x1="{gx + 65}" y1="{rail_y}" x2="1050" '
             f'y2="{rail_y}" stroke="{ARROW}" stroke-width="1.4" '
             f'stroke-dasharray="6 5"/>')
    b.append(label(560, rail_y - 8, "глобальные сигналы (is_global)", 10.5))

    # цепочка
    cy, ch = 225, 120
    cells = [
        ("ccff_rram_0", 70),
        ("ccff_rram_1", 290),
        ("ccff_rram_2", 510),
    ]
    for name, x in cells:
        b.append(box(x, cy, 170, ch, name,
                     ["p_reset / p_set", "prog_clk", "mem_out"], TEAL[0],
                     TEAL[1], title_size=12.5))
        b.append(f'<line x1="{x + 85}" y1="{rail_y}" x2="{x + 85}" '
                 f'y2="{cy}" stroke="{ARROW}" stroke-width="1.4" '
                 f'stroke-dasharray="6 5"/>')
    b.append(text(740, cy + ch / 2 + 8, "…", 30, "600", MUTED))
    b.append(box(820, cy, 190, ch, "ccff_rram_{K-1}",
                 ["p_reset / p_set", "prog_clk", "mem_out"], TEAL[0], TEAL[1],
                 title_size=12.5))
    b.append(f'<line x1="{820 + 95}" y1="{rail_y}" x2="{820 + 95}" '
             f'y2="{cy}" stroke="{ARROW}" stroke-width="1.4" '
             f'stroke-dasharray="6 5"/>')

    b.append(label(40, cy + ch / 2, "ccff_head", 11, INK, "start"))
    b.append(arrow(35, cy + ch / 2 + 14, 70, cy + ch / 2 + 14))
    for x1, x2 in [(240, 290), (460, 510), (680, 820), (1010, 1080)]:
        b.append(arrow(x1 + 4, cy + ch / 2, x2 - 4, cy + ch / 2))
    b.append(text(1090, cy + ch / 2 + 5, "ccff_tail", 11.5, "600", INK, "start"))

    # mem_out → SRAM
    sy = 420
    b.append(box(70, sy, 1030, 66,
                 "Конфигурационные биты (mem_out) → sram-порты mux_rram_1level",
                 ["управление pass-гейтами TGATE в ветвях мультиплексоров"],
                 GREEN[0], GREEN[1], title_size=13.5))
    for _, x in cells:
        b.append(arrow(x + 60, cy + ch + 4, x + 60, sy - 4, dashed=True))
    b.append(arrow(915, cy + ch + 4, 915, sy - 4, dashed=True))
    b.append(text(W / 2, H - 20,
                  "Последовательная загрузка: ccff_head → цепочка → "
                  "ccff_tail; каждый ccff_rram выдаёт mem_out на fabric",
                  12.5, "400", MUTED))
    return W, H, "".join(b)


# ---------------------------------------------------------------------------
# 05. Привязка архитектуры к моделям
# ---------------------------------------------------------------------------
def diagram_binding():
    W, H = 1500, 820
    b = [title_block(
        W,
        "Привязка VPR-архитектуры к circuit models OpenFPGA",
        "mux_mr_1k → mux_rram_1level → rram_1t1r / ccff_rram "
        "(vpr_arch_mem.xml + openfpga_arch_mem.xml)",
    )]
    headers = [("Объявления в архитектурах", 45), ("Привязки OpenFPGA", 395),
               ("Circuit models", 775), ("Verilog-модели клеток", 1155)]
    cols = [BLUE[1], PURPLE[1], TEAL[1], GREEN[1]]
    for (h, x), c in zip(headers, cols):
        b.append(text(x + 150, 120, h, 16, "700", c))

    # столбец 1
    b.append(box(45, 145, 300, 120, "switch mux_mr_1k",
                 ["R = 1000 Ом, Tdel = 58 пс",
                  "segment L4: <mux name=\"mux_mr_1k\"/"], BLUE[0], BLUE[1],
                 title_size=14, line_size=11.5))
    b.append(box(45, 295, 300, 110, "ipin_cblock",
                 ["connection block", "R = 2231.5 Ом"], BLUE[0], BLUE[1],
                 title_size=14))
    b.append(box(45, 435, 300, 100, "scan_chain",
                 ["organization type=\"scan_chain\"", "протокол конфигурации"],
                 BLUE[0], BLUE[1], title_size=14, line_size=11.5))

    # столбец 2
    b.append(box(395, 145, 330, 120, "switch_block",
                 ["switch name=\"mux_mr_1k\"",
                  "circuit_model_name=\"mux_rram_1level\""], PURPLE[0],
                 PURPLE[1], title_size=14))
    b.append(box(395, 295, 330, 110, "connection_block",
                 ["switch name=\"ipin_cblock\"",
                  "circuit_model_name=\"mux_rram_1level\""], PURPLE[0],
                 PURPLE[1], title_size=13.5, line_size=11.5))
    b.append(box(395, 435, 330, 100, "configuration_protocol",
                 ["organization type=\"scan_chain\"",
                  "circuit_model_name=\"ccff_rram\""], PURPLE[0], PURPLE[1],
                 title_size=13.5))

    # столбец 3
    b.append(box(775, 145, 330, 160, "mux_rram_1level",
                 ["type=\"mux\", design_technology",
                  "type=\"rram\", structure=\"one_level\"",
                  "rram_circuit_model_name=\"rram_1t1r\"",
                  "TGATE + INVTX1",
                  "ports: in, out, sram, blb, wl"], TEAL[0], TEAL[1],
                 title_size=14, line_size=11.5))
    b.append(box(775, 335, 330, 130, "rram_1t1r",
                 ["type=\"sram\"", "design_technology type=\"rram\"",
                  "ron = 1e3, roff = 1e5", "ports: bl, wl, out, outb"],
                 TEAL[0], TEAL[1], title_size=14, line_size=11.5))
    b.append(box(775, 495, 330, 100, "ccff_rram",
                 ["type=\"ccff\"", "p_reset / p_set / prog_clk",
                  "ccff_head → ccff_tail"], TEAL[0], TEAL[1], title_size=14,
                 line_size=11.5))

    # столбец 4
    b.append(box(1155, 145, 300, 150, "openfpga_cell_library",
                 ["rram_1t1r.v", "rram_ccff.v", "копируются при сборке",
                  "образ/нативный flow"], GREEN[0], GREEN[1], title_size=13.5))

    # стрелки
    for y in (205, 350, 485):
        b.append(arrow(349, y, 391, y))
        b.append(label(370, y - 8, "bind", 10.5))
    b.append(poly([(729, 205), (760, 205), (760, 225), (771, 225)]))
    b.append(label(760, 192, "ref", 10.5))
    b.append(poly([(729, 350), (760, 350), (760, 300), (771, 300)]))
    b.append(poly([(729, 485), (760, 485), (760, 545), (771, 545)]))
    b.append(poly([(1109, 400), (1135, 400), (1135, 230), (1151, 230)]))
    b.append(label(1145, 615, "verilog_netlist", 10.5))
    b.append(poly([(1109, 545), (1135, 545), (1135, 260), (1151, 260)]))

    # патч
    b.append(box(45, 630, 1410, 135, "Патч role1_run031.patch (6 файлов C++)",
                 ["включает RRAM в генерацию memory-модулей и битстрима; "
                  "идемпотентная генерация модуля",
                  "корректный подсчёт конфиг-бит (scan_chain/standalone); "
                  "ослабление 3 избыточных assert'ов",
                  "без патча: TODO в ветках RRAM → падение генерации fabric"],
                 AMBER[0], AMBER[1], title_size=14, line_size=12))
    return W, H, "".join(b)


# ---------------------------------------------------------------------------
# 06. Иерархия сгенерированного fabric
# ---------------------------------------------------------------------------
def diagram_fabric():
    W, H = 1320, 900
    b = [title_block(
        W,
        "Иерархия сгенерированного fabric (SRC/)",
        "RRAM-структуры присутствуют на всех уровнях: "
        "от fpga_top до ячейки 1T1R",
    )]
    cx, bw2 = 660, 460
    x0 = cx - bw2 / 2
    layers = [
        ("fpga_top", "SRC/fpga_top.v", GREEN),
        ("grid_clb / grid_io_top|left|right|bottom", "уровень тайлов", BLUE),
        ("cbx_1__0_ / cby_0__1_ / sb_0__0_", "блоки маршрутизации", PURPLE),
        ("mux_rram_1level_sizeN", "SRC/sub_module/muxes.v", AMBER),
        ("mux_rram_1level_basis_inputN_memN",
         "SRC/sub_module/mux_primitives.v", AMBER),
        ("PROG_TE", "программирующий элемент (in, wl, blb, out)", AMBER),
        ("rram_1t1r", "ячейка 1T1R (bl, wl, out, outb)", GREEN),
    ]
    y0, bh2, gap2 = 125, 64, 36
    ys = [y0 + i * (bh2 + gap2) for i in range(len(layers))]
    annotations = [
        "1 топ-модуль",
        "×N CLB / IO",
        "17 файлов SRC содержат RRAM-MUX",
        "×размер MUX",
        "×N ветвей",
        "×1 на ветвь",
        "×N ячеек",
    ]
    for i, ((t, sub, col), y) in enumerate(zip(layers, ys)):
        b.append(box(x0, y, bw2, bh2, t, [sub] if sub else [], col[0], col[1],
                     title_size=14, line_size=11.5))
        if i:
            b.append(arrow(cx, ys[i - 1] + bh2 + 2, cx, y - 2))
        b.append(text(x0 + bw2 + 22, y + bh2 / 2 + 4, annotations[i], 12,
                      "400", MUTED, "start"))

    # memories.v (scan-chain)
    b.append(box(45, 430, 230, 120, "memories.v",
                 ["scan-chain:", "ccff_rram_0_ →", "ccff_rram_1_ → …"],
                 TEAL[0], TEAL[1], title_size=13, line_size=11.5))
    b.append(poly([(275, 490), (x0 - 20, 490), (x0 - 20, ys[3] + 32),
                   (x0 - 4, ys[3] + 32)], dashed=True))

    # битстрим
    b.append(box(45, 130, 230, 100, "fabric_bitstream.bit",
                 ["~6.6 КБ", "конфигурация ткани"], GREEN[0], GREEN[1],
                 title_size=13))
    b.append(poly([(275, 180), (x0 - 30, 180), (x0 - 30, ys[0] + 32),
                   (x0 - 4, ys[0] + 32)], dashed=True))
    b.append(label(300, 172, "конфигурирует", 10.5))

    b.append(text(W / 2, H - 24,
                  "Все модули генерируются OpenFPGA Shell в SRC/; "
                  "гейт verify_rram.sh проверяет 3 нижних уровня и битстрим",
                  12.5, "400", MUTED))
    return W, H, "".join(b)


# ---------------------------------------------------------------------------
# 07. Jenkins CI
# ---------------------------------------------------------------------------
def diagram_ci():
    W, H = 1460, 700
    b = [title_block(
        W,
        "CI-конвейер Jenkins: сборка образа, flow и гейт мемристорности",
        "многостадийный Dockerfile (параллельные toolchain/ofsrc), "
        "docker.sock → общий BuildKit-кэш",
    )]
    bw3, bh3 = 225, 150
    y = 145
    xs = [40 + i * (bw3 + 35) for i in range(5)]
    stages = [
        ("source-stages", ["parallel:", "toolchain", "ofsrc"], GRAY),
        ("compile", ["patch -p1", "cmake + ccache"], PURPLE),
        ("runtime", ["openfpga-rram:patched", "бинарники + cell library"],
         BLUE),
        ("flow", ["RUN_FLOW=true", "docker create / cp / start"], TEAL),
        ("verify", ["tests/verify_rram.sh", "exit 0 → PASS"], GREEN),
    ]
    for (t, ls, col), x in zip(stages, xs):
        b.append(box(x, y, bw3, bh3, t, ls, col[0], col[1], title_size=15))
    for i in range(4):
        b.append(arrow(xs[i] + bw3 + 3, y + bh3 / 2, xs[i + 1] - 3,
                       y + bh3 / 2))
    labels = ["Dockerfile targets", "build", "образ", "run-latest"]
    for i, lab in enumerate(labels):
        b.append(label(xs[i] + bw3 + 17, y + bh3 / 2 - 10, lab, 10.5))

    b.append(box(700, 345, 450, 120, "Экспорт результатов (flow)",
                 ["rm -rf run-latest &&",
                  "docker cp latest/. run-latest",
                  "archiveArtifacts: run-latest/**"], TEAL[0], TEAL[1],
                 title_size=13.5, line_size=11.5))
    b.append(box(1170, 345, 280, 230, "Гейт verify (проверки)",
                 ["1) vpr_arch_mem.xml:",
                  "   mux_mr_1k",
                  "2) openfpga_arch_mem.xml:",
                  "   mux_rram_1level, blb/wl,",
                  "   scan_chain → ccff_rram",
                  "3) SRC: mux_rram_1level,",
                  "   ccff_rram, rram_1t1r,",
                  "   PROG_TE, bitstream"],
                 GREEN[0], GREEN[1], title_size=13.5, line_size=11))
    b.append(poly([(1160, y + bh3 + 3), (1160, 330), (925, 330), (925, 341)],
                  dashed=True))
    b.append(arrow(1192, y + bh3 + 3, 1192, 341, dashed=True))

    notes = [
        "• docker.sock → общий BuildKit-кэш с локальными сборками: "
        "при неизменных слоях стадии занимают секунды",
        "• cache-mount'ы apt / pip / ccache; cold build ≈ 2 мин, "
        "cached build ≈ 8 с (build #8)",
        "• статусы стадий — /job/<job>/<n>/wfapi/describe; "
        "лог — consoleText; job создаётся из jenkins/job-config.xml",
    ]
    for i, n in enumerate(notes):
        b.append(text(55, 590 + i * 26, n, 12.5, "400", MUTED, "start"))
    b.append(text(W / 2, H - 16,
                  "Пайплайн детерминирован: проверка выполняется только по "
                  "свежему run-latest текущей сборки", 12.5, "400", MUTED))
    return W, H, "".join(b)


# ---------------------------------------------------------------------------
# 08. Ячейка 1T1R
# ---------------------------------------------------------------------------
def diagram_cell():
    W, H = 700, 470
    b = [title_block(
        W,
        "Ячейка 1T1R RRAM (rram_1t1r.v)",
        "один транзистор доступа + резистивный элемент; "
        "программирование bl/wl, чтение out/outb",
    )]
    # bl → RRAM → drain
    b.append(f'<line x1="330" y1="120" x2="330" y2="160" '
             f'stroke="{ARROW}" stroke-width="2"/>')
    b.append(text(345, 125, "bl", 13, "600", INK, "start"))
    b.append(f'<rect x="310" y="160" width="40" height="62" rx="4" '
             f'fill="{AMBER[0]}" stroke="{AMBER[1]}" stroke-width="1.8"/>')
    # зигзаг RRAM
    b.append(f'<polyline points="318,214 322,206 326,214 330,206 334,214 '
             f'338,206 342,214" fill="none" stroke="{AMBER[1]}" '
             f'stroke-width="1.8"/>')
    b.append(text(362, 196, "RRAM", 12, "600", AMBER[1], "start"))

    # drain wire → transistor channel
    b.append(f'<line x1="330" y1="222" x2="330" y2="250" '
             f'stroke="{ARROW}" stroke-width="2"/>')
    b.append(f'<line x1="330" y1="250" x2="270" y2="250" '
             f'stroke="{ARROW}" stroke-width="2"/>')

    # транзистор (упрощённо): канал + затвор
    b.append(f'<line x1="270" y1="225" x2="270" y2="300" '
             f'stroke="{ARROW}" stroke-width="3"/>')
    b.append(f'<line x1="250" y1="240" x2="250" y2="285" '
             f'stroke="{ARROW}" stroke-width="3"/>')
    b.append(f'<line x1="250" y1="262" x2="150" y2="262" '
             f'stroke="{ARROW}" stroke-width="2"/>')
    b.append(text(135, 267, "wl", 13, "600", INK, "end"))
    b.append(text(240, 320, "1T (NMOS)", 12, "600", MUTED, "start"))

    # source → out
    b.append(f'<line x1="270" y1="300" x2="270" y2="330" '
             f'stroke="{ARROW}" stroke-width="2"/>')
    b.append(f'<line x1="270" y1="330" x2="430" y2="330" '
             f'stroke="{ARROW}" stroke-width="2"/>')
    b.append(dot(400, 330))
    b.append(arrow(400, 330, 470, 330))
    b.append(text(482, 335, "out", 13, "600", INK, "start"))

    # инвертор outb
    b.append(f'<polyline points="400,310 440,330 400,350 400,310" '
             f'fill="{GRAY[0]}" stroke="{GRAY[1]}" stroke-width="1.6"/>')
    b.append(f'<line x1="440" y1="330" x2="480" y2="330" '
             f'stroke="{ARROW}" stroke-width="1.8"/>')
    b.append(text(492, 323, "outb", 12, "600", INK, "start"))

    b.append(box(45, 380, 610, 70, "Поведенческая модель (фрагмент)",
                 ["always @(posedge wl) cfg <= bl;",
                  "assign out = cfg;  assign outb = ~cfg;"], GRAY[0],
                 GRAY[1], title_size=13))
    return W, H, "".join(b)


# ---------------------------------------------------------------------------
# 09. Кроссбар 1T1R
# ---------------------------------------------------------------------------
def diagram_crossbar():
    W, H = 1320, 840
    b = [title_block(
        W,
        "Кроссбар 1T1R RRAM: мемристор в каждом узле",
        "горизонтальные WL × вертикальные BL; на каждом пересечении — "
        "ячейка 1T1R (запись/чтение)",
    )]
    n = 4
    x0, y0, dx, dy = 300, 200, 170, 110
    cells = [(x0 + c * dx, y0 + r * dy) for r in range(n) for c in range(n)]
    x_last = x0 + (n - 1) * dx
    y_last = y0 + (n - 1) * dy

    # драйверы WL (слева)
    b.append(box(70, 160, 180, 440, "WL-драйверы",
                 ["декодер строк", "set / reset", "выбор WL"], GRAY[0],
                 GRAY[1], title_size=14))
    # драйверы/SA BL (снизу)
    b.append(box(x0 - 40, 640, (n - 1) * dx + 120, 100,
                 "BL-драйверы / sense amplifiers",
                 ["запись: V(BL)", "чтение: I(BL)"], GRAY[0], GRAY[1],
                 title_size=13.5, line_size=11.5))

    # линии WL / BL
    for r in range(n):
        y = y0 + r * dy
        b.append(f'<line x1="250" y1="{y}" x2="{x_last + 60}" y2="{y}" '
                 f'stroke="{INK}" stroke-width="2"/>')
        b.append(text(258, y - 7, f"WL{r}", 10.5, "600", MUTED, "start"))
    for c in range(n):
        x = x0 + c * dx
        b.append(f'<line x1="{x}" y1="{y0 - 40}" x2="{x}" y2="640" '
                 f'stroke="{INK}" stroke-width="2"/>')
        b.append(text(x + 6, y0 - 46, f"BL{c}", 10.5, "600", MUTED, "start"))

    # ячейки 1T1R
    for (x, y) in cells:
        b.append(f'<rect x="{x - 25}" y="{y - 15}" width="50" height="30" '
                 f'rx="5" fill="{AMBER[0]}" stroke="{AMBER[1]}" '
                 f'stroke-width="1.8"/>')
        b.append(text(x, y + 4, "1T1R", 10, "700", AMBER[1]))

    # sneak path (между узлами, не поверх ячеек)
    b.append(poly([(x0, y0 + 55), (x0 + dx, y0 + 55), (x0 + dx, y0 + dy + 55),
                   (x0 + 2 * dx, y0 + dy + 55),
                   (x0 + 2 * dx, y0 + 2 * dy + 55)],
                  color=RED[1], dashed=True, head=False, width=1.6))
    b.append(label(x0 + 2 * dx + 10, y0 + 2 * dy + 72,
                   "паразитный путь (sneak path)", 10.5, RED[1], "start"))

    # пояснение
    b.append(box(900, 150, 380, 230, "Кроссбар в FPGA",
                 ["в каждом узле — 1T1R:",
                  "ron = 1 кОм, roff = 100 кОм",
                  "запись: импульс WL × BL",
                  "чтение: ток выбранного BL",
                  "",
                  "в архитектуре кроссбар реализует",
                  "one-level RRAM-MUX (SB/CB)"],
                 AMBER[0], AMBER[1], title_size=14, line_size=11.5))

    # врезка узла
    b.append(box(900, 410, 380, 250, "Узел кроссбара (1T1R)",
                 [], BLUE[0], BLUE[1], title_size=14))
    b.append(f'<line x1="1000" y1="455" x2="1000" y2="490" '
             f'stroke="{INK}" stroke-width="2"/>')
    b.append(text(1010, 462, "BL", 11, "600", INK, "start"))
    b.append(f'<rect x="984" y="490" width="32" height="44" rx="4" '
             f'fill="{AMBER[0]}" stroke="{AMBER[1]}" stroke-width="1.6"/>')
    b.append(f'<polyline points="991,526 997,516 1003,526 1009,516" '
             f'fill="none" stroke="{AMBER[1]}" stroke-width="1.6"/>')
    b.append(text(1025, 516, "RRAM", 10.5, "600", AMBER[1], "start"))
    b.append(f'<line x1="1000" y1="534" x2="1000" y2="560" '
             f'stroke="{INK}" stroke-width="2"/>')
    b.append(f'<line x1="1000" y1="560" x2="955" y2="560" '
             f'stroke="{INK}" stroke-width="2"/>')
    b.append(f'<line x1="955" y1="545" x2="955" y2="590" '
             f'stroke="{INK}" stroke-width="2.4"/>')
    b.append(f'<line x1="940" y1="552" x2="940" y2="583" '
             f'stroke="{INK}" stroke-width="2.4"/>')
    b.append(f'<line x1="940" y1="567" x2="905" y2="567" '
             f'stroke="{INK}" stroke-width="2"/>')
    b.append(text(900, 571, "WL", 11, "600", INK, "end"))
    b.append(text(1080, 570, "out", 11, "600", INK, "start"))
    b.append(f'<line x1="1000" y1="560" x2="1075" y2="560" '
             f'stroke="{INK}" stroke-width="1.6"/>')
    b.append(dot(1040, 560, 3.5))
    b.append(label(1090, 640, "WL — затвор, BL — мемристор", 10.5))

    b.append(text(W / 2, H - 48,
                  "Кроссбар — физическая основа RRAM-коммутации: массив "
                  "1T1R-ячеек, адресуемых по WL/BL;",
                  12.5, "400", MUTED))
    b.append(text(W / 2, H - 22,
                  "в FPGA один кроссбар реализует one-level RRAM-мультиплексор "
                  "(switch box / connection block)",
                  12.5, "400", MUTED))
    return W, H, "".join(b)


# ---------------------------------------------------------------------------
# 10. Switch box как кроссбар мультиплексоров
# ---------------------------------------------------------------------------
def diagram_sb_crossbar():
    W, H = 1260, 760
    b = [title_block(
        W,
        "Switch box как кроссбар RRAM-мультиплексоров",
        "N входящих треков × N исходящих треков; в каждом узле — "
        "mux_rram_1level (1T1R-ветви)",
    )]
    n = 5
    x0, y0, dx, dy = 360, 210, 150, 92
    # подписи треков
    for j in range(n):
        b.append(text(x0 + j * dx, y0 - 28, f"out[{j}]", 11.5, "600", INK))
    for i in range(n):
        b.append(text(x0 - 40, y0 + i * dy + 4, f"in[{i}]", 11.5, "600", INK,
                      "end"))

    # линии
    for i in range(n):
        y = y0 + i * dy
        b.append(f'<line x1="{x0 - 130}" y1="{y}" x2="{x0 + (n - 1) * dx + 40}" '
                 f'y2="{y}" stroke="#9ca3af" stroke-width="1.6"/>')
    for j in range(n):
        x = x0 + j * dx
        b.append(f'<line x1="{x}" y1="{y0 - 20}" x2="{x}" '
                 f'y2="{y0 + (n - 1) * dy + 40}" stroke="#9ca3af" '
                 f'stroke-width="1.6"/>')

    # узлы-мультиплексоры
    for i in range(n):
        for j in range(n):
            x = x0 + j * dx
            y = y0 + i * dy
            hl = (i == 2 and j == 2)
            sw = 2.8 if hl else 1.3
            b.append(f'<rect x="{x - 17}" y="{y - 15}" width="34" height="30" '
                     f'rx="5" fill="{AMBER[0]}" stroke="{AMBER[1]}" '
                     f'stroke-width="{sw}"/>')
            b.append(text(x, y + 4, "M", 11, "700", AMBER[1]))

    # конфигурация scan-chain (штриховые линии вдоль строк)
    for i in range(n):
        y = y0 + i * dy + 22
        b.append(f'<line x1="{x0 - 90}" y1="{y}" x2="{x0 + (n - 1) * dx + 20}" '
                 f'y2="{y}" stroke="{GREEN[1]}" stroke-width="1.2" '
                 f'stroke-dasharray="5 5"/>')

    # выноска
    hx, hy = x0 + 2 * dx, y0 + 2 * dy
    b.append(poly([(hx + 18, hy), (960, hy), (960, 210)], dashed=True,
                  head=False))
    b.append(box(960, 170, 280, 250, "Узел = mux_rram_1level",
                 ["N входов → N × PROG_TE",
                  "1T1R + TGATE в каждой ветви",
                  "blb / wl — программирование",
                  "sram ← scan-chain ccff_rram",
                  "",
                  "кроссбар SB = N² таких",
                  "мемристорных узлов"],
                 AMBER[0], AMBER[1], title_size=13.5, line_size=11.5))

    b.append(box(360, 660, 380, 60, "Конфигурация",
                 ["scan-chain ccff_rram → sram (штриховые линии)"],
                 GREEN[0], GREEN[1], title_size=12.5, line_size=10.5))
    b.append(box(800, 660, 380, 60, "Программирование",
                 ["blb / wl — адресация 1T1R-ячеек"], AMBER[0], AMBER[1],
                 title_size=12.5, line_size=10.5))
    b.append(text(W / 2, H - 24,
                  "Каждый выход свитч-бокса — мультиплексор по всем входам; "
                  "в сумме N² мемристорных узлов на SB",
                  12.5, "400", MUTED))
    return W, H, "".join(b)


# ---------------------------------------------------------------------------
# Реестр и CLI
# ---------------------------------------------------------------------------
DIAGRAMS = {
    "flow": ("01_design_flow.svg", diagram_flow,
             "Сквозной маршрут RTL → Yosys → VPR → OpenFPGA"),
    "tile": ("02_vpr_tile.svg", diagram_tile,
             "Сетка ПЛИС: CLB/IO, каналы, SB/CB с RRAM-свитчем"),
    "rram_mux": ("03_rram_mux.svg", diagram_rram_mux,
                 "Структура one-level RRAM-мультиплексора"),
    "scan_chain": ("04_scan_chain.svg", diagram_scan_chain,
                   "Цепочка конфигурации ccff_rram (scan-chain)"),
    "binding": ("05_arch_binding.svg", diagram_binding,
                "Привязка VPR-архитектуры к circuit models"),
    "fabric": ("06_fabric_hierarchy.svg", diagram_fabric,
               "Иерархия сгенерированного fabric (SRC)"),
    "ci": ("07_ci_pipeline.svg", diagram_ci,
           "Стадии Jenkins CI и гейт мемристорности"),
    "cell": ("08_rram_cell.svg", diagram_cell,
             "Схема ячейки 1T1R RRAM"),
    "crossbar": ("09_rram_crossbar.svg", diagram_crossbar,
                 "Кроссбар 1T1R: мемристор в каждом узле"),
    "sb_xbar": ("10_sb_crossbar.svg", diagram_sb_crossbar,
                "Switch box как кроссбар RRAM-мультиплексоров"),
}


def main(argv=None):
    ap = argparse.ArgumentParser(
        description="Генерация SVG-схем архитектуры Memristor_FPGA")
    ap.add_argument("--out", default=DEFAULT_OUT,
                    help="каталог для SVG (по умолчанию docs/diagrams)")
    ap.add_argument("--only", default="",
                    help="список схем через запятую: flow,tile,rram_mux,...")
    ap.add_argument("--list", action="store_true", help="показать схемы")
    args = ap.parse_args(argv)

    if args.list:
        for key, (fname, _, desc) in DIAGRAMS.items():
            print(f"{key:12s} {fname:28s} {desc}")
        return 0

    keys = [k.strip() for k in args.only.split(",") if k.strip()]
    unknown = [k for k in keys if k not in DIAGRAMS]
    if unknown:
        print(f"Неизвестные схемы: {', '.join(unknown)}", file=sys.stderr)
        print("Доступно: " + ", ".join(DIAGRAMS), file=sys.stderr)
        return 2
    if not keys:
        keys = list(DIAGRAMS)

    os.makedirs(args.out, exist_ok=True)
    for key in keys:
        fname, fn, desc = DIAGRAMS[key]
        w, h, body = fn()
        doc = svg_doc(w, h, body, desc)
        path = os.path.join(args.out, fname)
        with open(path, "w", encoding="utf-8", newline="\n") as fh:
            fh.write(doc)
        print(f"  {path}  ({len(doc)} байт)")
    print(f"Готово: {len(keys)} схем(ы) в {os.path.abspath(args.out)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
