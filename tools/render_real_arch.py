#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Схема архитектуры, построенная ИЗ РЕАЛЬНЫХ XML-файлов проекта.

Скрипт читает vpr_arch_mem.xml и openfpga_arch_mem.xml и строит SVG,
в котором все числа и привязки взяты из файлов во время генерации:
  • VPR: свитчи (R, Tdel, Cin, Cout, buf_size), сегмент L4 и его
    sb/cb-паттерны, connection_block;
  • OpenFPGA: switch_block / connection_block (bindings), протокол
    конфигурации, circuit models mux_rram_1level / rram_1t1r / ccff_rram /
    TGATE (design_technology, ron/roff, порты);
  • нижняя панель — кроссбар 1T1R с R_ON/R_OFF, прочитанными из XML.

Если значение в XML изменится, изменится и схема — это проверяемое
соответствие «файл архитектуры ↔ графика».

Использование:
    python3 tools/render_real_arch.py
    python3 tools/render_real_arch.py --vpr vpr_arch_mem.xml \
        --openfpga openfpga_arch_mem.xml --out docs/diagrams/12_real_architecture.svg
    python3 tools/render_real_arch.py --print
"""

import argparse
import hashlib
import os
import sys
import xml.etree.ElementTree as ET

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
DEFAULT_OUT = os.path.join(ROOT, "docs", "diagrams", "12_real_architecture.svg")


# ---------------------------------------------------------------------------
# Форматирование значений
# ---------------------------------------------------------------------------
def fnum(v):
    try:
        x = float(v)
    except (TypeError, ValueError):
        return str(v)
    return f"{x:g}"


def fmt_r(v):
    try:
        x = float(v)
    except (TypeError, ValueError):
        return str(v)
    if x >= 1e6:
        return f"{fnum(x / 1e6)} МОм"
    if x >= 1e3:
        return f"{fnum(x / 1e3)} кОм"
    return f"{fnum(x)} Ом"


def fmt_t(v):
    try:
        x = float(v)
    except (TypeError, ValueError):
        return str(v)
    if x >= 1e-9:
        return f"{fnum(x * 1e9)} нс"
    if x >= 1e-12:
        return f"{fnum(x * 1e12)} пс"
    return f"{fnum(x * 1e15)} фс"


def fmt_c(v):
    try:
        x = float(v)
    except (TypeError, ValueError):
        return str(v)
    if x >= 1e-12:
        return f"{fnum(x * 1e12)} пФ"
    return f"{fnum(x * 1e15)} фФ"


def sha12(path):
    with open(path, "rb") as fh:
        return hashlib.sha256(fh.read()).hexdigest()[:12]


# ---------------------------------------------------------------------------
# Разбор XML
# ---------------------------------------------------------------------------
def parse_vpr(path):
    root = ET.parse(path).getroot()
    switches = {}
    for sw in root.iter("switch"):
        name = sw.get("name")
        if name:
            switches[name] = dict(sw.attrib)
    segments = []
    for seg in root.iter("segment"):
        info = dict(seg.attrib)
        mux = seg.find("mux")
        sb = seg.find("sb")
        cb = seg.find("cb")
        info["mux"] = mux.get("name") if mux is not None else "—"
        info["sb"] = (sb.text or "").strip() if sb is not None else "—"
        info["cb"] = (cb.text or "").strip() if cb is not None else "—"
        segments.append(info)
    input_switch = "—"
    for cb in root.iter("connection_block"):
        if cb.get("input_switch_name"):
            input_switch = cb.get("input_switch_name")
            break
    sb_type = sb_fs = "—"
    for sb in root.iter("switch_block"):
        sb_type = sb.get("type", "—")
        sb_fs = sb.get("fs", "—")
        break
    return {"switches": switches, "segments": segments,
            "input_switch": input_switch, "sb_type": sb_type, "sb_fs": sb_fs}


def parse_openfpga(path):
    root = ET.parse(path).getroot()
    models = {}
    for cm in root.iter("circuit_model"):
        name = cm.get("name")
        if not name:
            continue
        tech = cm.find("design_technology")
        ports = [dict(p.attrib) for p in cm.findall("port")]
        children = {ch.tag: dict(ch.attrib) for ch in cm
                    if ch.tag not in ("design_technology", "port")}
        models[name] = {
            "attrs": dict(cm.attrib),
            "tech": dict(tech.attrib) if tech is not None else {},
            "ports": ports,
            "children": children,
        }
    cb = root.find("connection_block")
    sb = root.find("switch_block")
    bind_cb = [dict(s.attrib) for s in (cb.findall("switch") if cb is not None else [])]
    bind_sb = [dict(s.attrib) for s in (sb.findall("switch") if sb is not None else [])]
    org = root.find("configuration_protocol/organization")
    return {"models": models, "bind_cb": bind_cb, "bind_sb": bind_sb,
            "organization": dict(org.attrib) if org is not None else {}}


# ---------------------------------------------------------------------------
# Подготовка текстов карточек
# ---------------------------------------------------------------------------
def switch_lines(sw):
    out = []
    if "R" in sw:
        out.append(f"R = {fnum(sw['R'])} Ом ({fmt_r(sw['R'])})")
    if "Tdel" in sw:
        out.append(f"Tdel = {fmt_t(sw['Tdel'])} ({sw['Tdel']} с)")
    caps = []
    if "Cin" in sw:
        caps.append(f"Cin = {fmt_c(sw['Cin'])}")
    if "Cout" in sw:
        caps.append(f"Cout = {fmt_c(sw['Cout'])}")
    if caps:
        out.append(", ".join(caps))
    if "buf_size" in sw:
        out.append(f"buf_size = {sw['buf_size']}")
    if "mux_trans_size" in sw:
        out.append(f"mux_trans_size = {sw['mux_trans_size']}")
    return out


def model_lines(m):
    a, tech = m["attrs"], m["tech"]
    out = [f"type = {a.get('type', '—')}"]
    if tech:
        keys = [k for k in ("type", "structure", "rram_circuit_model_name",
                            "ron", "roff", "topology", "nmos_size", "pmos_size")
                if k in tech]
        parts = []
        for k in keys:
            v = tech[k]
            if k in ("ron", "roff"):
                v = f"{fnum(v)} ({fmt_r(v)})"
            parts.append(f"{k}={v}")
        for i in range(0, len(parts), 2):
            out.append(", ".join(parts[i:i + 2]))
    return out


def ports_line(ports, maxlen=44):
    parts = []
    for p in ports:
        pfx = p.get("prefix", p.get("type", "?"))
        star = "*" if p.get("is_global") == "true" else ""
        size = p.get("size", "1")
        name = pfx if size == "1" else f"{pfx}[{size}]"
        parts.append(name + star)
    lines, cur = [], ""
    for part in parts:
        cand = (cur + ", " + part) if cur else part
        if len(cand) > maxlen and cur:
            lines.append(cur + ",")
            cur = part
        else:
            cur = cand
    if cur:
        lines.append(cur)
    return [f"порты: {lines[0]}"] + [f"      {ln}" for ln in lines[1:]]


# ---------------------------------------------------------------------------
# SVG
# ---------------------------------------------------------------------------
def render(vpr, of, vpr_path, of_path, out_path):
    W, H = 1500, 1120
    sw = vpr["switches"]
    mux_sw = sw.get("mux_mr_1k", {})
    ipin_sw = sw.get("ipin_cblock", {})
    seg = next((s for s in vpr["segments"] if s.get("name") == "L4"),
               vpr["segments"][0] if vpr["segments"] else {})
    models = of["models"]
    mux_model = models.get("mux_rram_1level", {})
    cell_model = models.get("rram_1t1r", {})
    ccff_model = models.get("ccff_rram", {})
    tgate = models.get("TGATE", {})

    cell_tech = cell_model.get("tech", {})
    ron = cell_tech.get("ron", "?")
    roff = cell_tech.get("roff", "?")
    sw_r = mux_sw.get("R", "?")
    sw_tdel = mux_sw.get("Tdel", "?")

    sub = (f"vpr_arch_mem.xml [sha256 {sha12(vpr_path)}]  +  "
           f"openfpga_arch_mem.xml [sha256 {sha12(of_path)}]")
    b = [title_block(
        W,
        "Реальная архитектура RRAM-ПЛИС, прочитанная из XML",
        sub,
    )]

    # заголовки колонок
    b.append(text(40, 128, "VPR:  vpr_arch_mem.xml", 15, "700", BLUE[1], "start"))
    b.append(text(420, 128, "OpenFPGA:  openfpga_arch_mem.xml", 15, "700",
                  TEAL[1], "start"))

    # ---------------- колонка 1: VPR ----------------
    b.append(box(40, 148, 340, 175, "switch mux_mr_1k", switch_lines(mux_sw),
                 BLUE[0], BLUE[1], title_size=14, line_size=11.5))
    b.append(box(40, 340, 340, 155, "switch ipin_cblock", switch_lines(ipin_sw),
                 BLUE[0], BLUE[1], title_size=14, line_size=11.5))
    seg_lines = [
        f"length = {seg.get('length', '—')}, type = {seg.get('type', '—')}",
        f"Rmetal = {seg.get('Rmetal', '—')} Ом/длина, "
        f"Cmetal = {fmt_c(seg.get('Cmetal', '0'))}",
        f"mux = {seg.get('mux', '—')}",
        f"sb pattern = \"{seg.get('sb', '—')}\"",
        f"cb pattern = \"{seg.get('cb', '—')}\"",
    ]
    b.append(box(40, 512, 340, 180, "segment L4 (routing)", seg_lines,
                 BLUE[0], BLUE[1], title_size=14, line_size=11.5))
    b.append(box(40, 710, 340, 90, "connection_block / switch_block",
                 [f"input_switch_name = {vpr['input_switch']}",
                  f"switch_block: type = {vpr['sb_type']}, fs = {vpr['sb_fs']}"],
                 BLUE[0], BLUE[1], title_size=13, line_size=10.5))

    # ---------------- колонка 2: привязки и модель ----------------
    sb_lines = [f"switch name = {s.get('name', '—')}"
                for s in of["bind_sb"]]
    sb_lines += [f"circuit_model_name = {s.get('circuit_model_name', '—')}"
                 for s in of["bind_sb"]]
    b.append(box(420, 148, 340, 115, "switch_block", sb_lines,
                 PURPLE[0], PURPLE[1], title_size=14, line_size=11.5))
    cb_lines = [f"switch name = {s.get('name', '—')}"
                for s in of["bind_cb"]]
    cb_lines += [f"circuit_model_name = {s.get('circuit_model_name', '—')}"
                 for s in of["bind_cb"]]
    b.append(box(420, 280, 340, 115, "connection_block", cb_lines,
                 PURPLE[0], PURPLE[1], title_size=14, line_size=11.5))
    org = of["organization"]
    b.append(box(420, 412, 340, 90, "configuration_protocol",
                 [f"organization = {org.get('type', '—')}",
                  f"circuit_model_name = {org.get('circuit_model_name', '—')}"],
                 PURPLE[0], PURPLE[1], title_size=14, line_size=11.5))

    mux_lines = model_lines(mux_model)
    ch = mux_model.get("children", {})
    if ch.get("pass_gate_logic"):
        mux_lines.append("pass_gate = "
                         + ch["pass_gate_logic"].get("circuit_model_name", "—"))
    for tag, prefix in (("input_buffer", "in_buf"),
                        ("output_buffer", "out_buf")):
        c = ch.get(tag, {})
        if c.get("exist") == "true":
            mux_lines.append(f"{prefix} = "
                             f"{c.get('circuit_model_name', '—')}")
    mux_lines += ports_line(mux_model.get("ports", []))
    b.append(box(420, 520, 340, 260, "circuit model mux_rram_1level",
                 mux_lines, TEAL[0], TEAL[1], title_size=13.5,
                 line_size=11))

    # ---------------- колонка 3: ячейки ----------------
    cell_lines = model_lines(cell_model)
    cell_lines += ports_line(cell_model.get("ports", []))
    b.append(box(800, 148, 300, 225, "circuit model rram_1t1r",
                 cell_lines, AMBER[0], AMBER[1], title_size=13.5,
                 line_size=11))
    tg_lines = model_lines(tgate)
    tg_lines += ports_line(tgate.get("ports", []))
    b.append(box(800, 390, 300, 165, "pass_gate TGATE", tg_lines,
                 BLUE[0], BLUE[1], title_size=13.5, line_size=11))
    cc_lines = model_lines(ccff_model) + ["* — глобальный порт"]
    cc_lines += ports_line(ccff_model.get("ports", []), maxlen=38)
    b.append(box(800, 575, 300, 205, "circuit model ccff_rram", cc_lines,
                 AMBER[0], AMBER[1], title_size=13.5, line_size=11))

    # ---------------- колонка 4: сводка ----------------
    summary = [
        f"R_ON  = {fnum(ron)} Ом = {fmt_r(ron)}",
        f"R_OFF = {fnum(roff)} Ом = {fmt_r(roff)}",
        f"switch R = {fnum(sw_r)} Ом, Tdel = {fmt_t(sw_tdel)}",
        f"mux model: {mux_model.get('tech', {}).get('structure', '—')} "
        f"({mux_model.get('tech', {}).get('type', '—')})",
        f"конфигурация: {org.get('type', '—')} → "
        f"{org.get('circuit_model_name', '—')}",
        "источник: XML-файлы проекта",
    ]
    b.append(box(1140, 148, 320, 225, "Сводка (из XML)", summary,
                 GREEN[0], GREEN[1], title_size=13.5, line_size=11.5))

    # ---------------- стрелки привязок ----------------
    b.append(arrow(384, 225, 416, 205))
    b.append(label(400, 196, "switch_block", 10))
    b.append(arrow(384, 415, 416, 330))
    b.append(label(400, 362, "connection", 10))
    # общая шина привязок слева от колонки OpenFPGA
    b.append(poly([(590, 267), (405, 267), (405, 600), (416, 600)]))
    b.append(poly([(590, 397), (405, 397)], head=False))
    b.append(label(412, 500, "circuit_model_name", 10.5, "start"))
    b.append(poly([(760, 640), (780, 640), (780, 300), (796, 300)],
                  head=True))
    b.append(label(800, 450, "rram_circuit_model_name", 10.5, TEAL[1],
                   "start"))
    b.append(poly([(760, 455), (785, 455), (785, 660), (796, 660)],
                  head=True))
    b.append(label(785, 720, "scan_chain", 10.5, PURPLE[1], "end"))
    b.append(arrow(1104, 260, 1136, 260))
    b.append(label(1120, 250, "1T1R", 10))

    # ---------------- кроссбар из значений XML ----------------
    b.append(text(40, 820,
                  f"Кроссбар 1T1R по значениям XML: R_ON = {fmt_r(ron)}, "
                  f"R_OFF = {fmt_r(roff)}; коммутация mux_mr_1k "
                  f"(R = {fmt_r(sw_r)}, Tdel = {fmt_t(sw_tdel)})",
                  14, "700", AMBER[1], "start"))
    ncol, nrow = 8, 3
    x0, y0, dx, dy = 300, 880, 140, 80
    b.append(box(50, 850, 220, 200, "WL-драйверы",
                 ["строки 0…2", "set / reset"], GRAY[0], GRAY[1],
                 title_size=12.5, line_size=10.5))
    for r in range(nrow):
        y = y0 + r * dy
        b.append(f'<line x1="270" y1="{y}" x2="{x0 + (ncol - 1) * dx + 40}" '
                 f'y2="{y}" stroke="{INK}" stroke-width="1.8"/>')
        b.append(text(278, y - 6, f"WL{r}", 9.5, "600", MUTED, "start"))
    for c in range(ncol):
        x = x0 + c * dx
        b.append(f'<line x1="{x}" y1="{y0 - 25}" x2="{x}" y2="{y0 + (nrow - 1) * dy + 30}" '
                 f'stroke="{INK}" stroke-width="1.8"/>')
        b.append(text(x + 5, y0 - 31, f"BL{c}", 9.5, "600", MUTED, "start"))
    for r in range(nrow):
        for c in range(ncol):
            x = x0 + c * dx
            y = y0 + r * dy
            b.append(f'<rect x="{x - 17}" y="{y - 11}" width="34" height="22" '
                     f'rx="4" fill="{AMBER[0]}" stroke="{AMBER[1]}" '
                     f'stroke-width="1.4"/>')
            b.append(text(x, y + 4, "1T1R", 8.5, "700", AMBER[1]))
    b.append(box(50, 1060, 1400, 30, "",
                 [f"Значения прочитаны из файлов при генерации схемы · "
                  f"vpr_arch_mem.xml sha256 {sha12(vpr_path)} · "
                  f"openfpga_arch_mem.xml sha256 {sha12(of_path)}"],
                 GRAY[0], GRAY[1], title_size=10, line_size=10))

    doc = svg_doc(W, H, "".join(b), "Реальная архитектура из XML")
    os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
    with open(out_path, "w", encoding="utf-8", newline="\n") as fh:
        fh.write(doc)
    return out_path


# ---------------------------------------------------------------------------
def main(argv=None):
    ap = argparse.ArgumentParser(
        description="Схема архитектуры из реальных XML-файлов")
    ap.add_argument("--vpr", default=os.path.join(ROOT, "vpr_arch_mem.xml"))
    ap.add_argument("--openfpga",
                    default=os.path.join(ROOT, "openfpga_arch_mem.xml"))
    ap.add_argument("--out", default=DEFAULT_OUT)
    ap.add_argument("--print", dest="dump", action="store_true",
                    help="напечатать прочитанные значения")
    args = ap.parse_args(argv)

    for p in (args.vpr, args.openfpga):
        if not os.path.isfile(p):
            print(f"Нет файла: {p}", file=sys.stderr)
            return 2

    vpr = parse_vpr(args.vpr)
    of = parse_openfpga(args.openfpga)

    if args.dump:
        print("VPR switches:")
        for name, attrs in vpr["switches"].items():
            print(f"  {name}: R={attrs.get('R')} Tdel={attrs.get('Tdel')}")
        print("VPR segments:")
        for s in vpr["segments"]:
            print(f"  {s.get('name')}: mux={s['mux']} sb='{s['sb']}' cb='{s['cb']}'")
        print(f"connection_block: {vpr['input_switch']}")
        print("OpenFPGA bindings:")
        print(f"  switch_block: {of['bind_sb']}")
        print(f"  connection_block: {of['bind_cb']}")
        print(f"  configuration: {of['organization']}")
        for name in ("mux_rram_1level", "rram_1t1r", "ccff_rram", "TGATE"):
            m = of["models"].get(name)
            if m:
                print(f"  model {name}: tech={m['tech']} "
                      f"ports={[p.get('prefix') for p in m['ports']]}")

    path = render(vpr, of, args.vpr, args.openfpga, args.out)
    print(f"  {path}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
