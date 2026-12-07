#!/usr/bin/env python3
"""Static BLIF analyzer — уровень L1 пирамиды тестирования.

Ловит нелегальные для VPR конструкции BLIF до запуска VPR:
  - несколько драйверов одной сети (.latch/.names на один выход) — причина
    падения FIR "Inconsistent block data sizes" (netlist.tpp:1554);
  - строки таблицы истинности .names, не совпадающие по ширине с числом входов;
  - некорректные init у .latch (вне 0..3);
  - лишние токены в строках .names.

Коды выхода: 0 — чисто, 1 — найдены нарушения, 2 — файл не прочитан.
"""
import sys
from collections import defaultdict

def analyze(path):
    issues = 0
    names_cnt = latch_cnt = subckt_cnt = zero_in_names = 0
    drivers = defaultdict(list)
    row_bad, latch_bad = [], []
    cur = None  # [lineno, inputs, out]
    with open(path, encoding="utf-8", errors="replace") as f:
        for lineno, raw in enumerate(f, 1):
            line = raw.strip()
            if not line or line.startswith("#"):
                continue
            tok = line.split()
            d = tok[0]
            if d == ".names":
                names_cnt += 1
                if len(tok) == 2:
                    zero_in_names += 1
                cur = [lineno, tok[1:-1], tok[-1]]
            elif d == ".latch":
                cur = None
                latch_cnt += 1
                if len(tok) == 6 and tok[3] in ("re", "fe"):
                    if tok[5] not in ("0", "1", "2", "3"):
                        latch_bad.append((lineno, "init", tok[5])); issues += 1
                elif len(tok) == 5 and tok[3] in ("re", "fe"):
                    if tok[4] not in ("0", "1", "2", "3"):
                        latch_bad.append((lineno, "init", tok[4])); issues += 1
                elif len(tok) not in (4, 5, 6):
                    latch_bad.append((lineno, "tokens", len(tok))); issues += 1
                drivers[tok[2]].append(f".latch@{lineno}")
            elif d == ".subckt":
                cur = None
                subckt_cnt += 1
            elif line.startswith("."):
                cur = None
            else:
                if cur is not None:
                    n_in = len(cur[1])
                    if len(tok) == 1 and n_in != 0:
                        row_bad.append((lineno, n_in, line, "row shorter than inputs")); issues += 1
                    elif len(tok) == 2 and len(tok[0]) != n_in:
                        row_bad.append((lineno, n_in, line, "cube width != #inputs")); issues += 1
                    elif len(tok) > 2:
                        row_bad.append((lineno, n_in, line, "too many tokens")); issues += 1

    dup = {net: b for net, b in drivers.items() if len(b) > 1}
    issues += len(dup)

    print(f"===== {path} =====")
    print(f".names: {names_cnt} (0-input constants: {zero_in_names}), "
          f".latch: {latch_cnt}, .subckt: {subckt_cnt}")
    print(f"bad truth-table rows: {len(row_bad)}")
    for r in row_bad[:10]:
        print(f"   line {r[0]}: n_in={r[1]} '{r[2]}' -> {r[3]}")
    print(f"bad .latch          : {len(latch_bad)}")
    for r in latch_bad[:10]:
        print(f"   line {r[0]}: {r[1]}={r[2]}")
    print(f"duplicate drivers   : {len(dup)}")
    for net, blocks in list(dup.items())[:10]:
        print(f"   {net}: {blocks}")
    print()
    return issues

def main():
    if len(sys.argv) < 2:
        print(__doc__)
        return 2
    total = 0
    for p in sys.argv[1:]:
        try:
            total += analyze(p)
        except OSError as e:
            print(f"cannot read {p}: {e}")
            return 2
    return 1 if total else 0

if __name__ == "__main__":
    sys.exit(main())
