"""Turns a cutbench report on the matrix scenes into a surface-by-colour table.

  python3 QA/matrix_report.py QA_OUT/report.md [SCENES_DIR] > QA_OUT/matrix.md

M_ scenes form the fixed surface-by-colour grid; X_ scenes are random setups (any surface, colour
and light), summarised as shares and listed by their descriptions from SCENES_DIR/*/meta.json.
The safety net: of the weak results, how many the app flagged, so the customer was told.

Each cell is the overlap (IoU) of the app's cutout with the true one. Under 0.95 is bold (a
customer would notice), under 0.85 is marked "unusable". "check" means the app flagged the photo
for a look, which softens a weak score: the customer is told. A scene with no cutout scores 0.
"""
import json, os, re, sys

GOOD, BAD = 0.95, 0.85


def rows(path):
    out, on, failed = {}, False, []
    for line in open(path, encoding="utf-8"):
        if line.startswith("## Shipping method by scene"):
            on = True; continue
        if on and line.startswith("## "):
            on = False
        if on and (line.startswith("| M_") or line.startswith("| X_")):
            c = [x.strip() for x in line.strip().strip("|").split("|")]
            out[c[0]] = {"iou": float(c[1]), "missed": c[4], "kept": c[5], "check": c[11].lower().startswith("check")}
        m = re.search(r"\*\*No cutout produced\*\*.*?: (.*?)\. Not included", line)
        if m:
            failed += [n.strip() for n in m.group(1).split(",")]
    for n in failed:
        if n.startswith(("M_", "X_")):
            out[n] = {"iou": 0.0, "missed": "100%", "kept": "", "check": True}
    return out


def parse(name):
    surface, rest = name[2:].split("__")
    item, colour, size = rest.split("_")
    return surface, item, colour, size


def cell(r):
    if r is None:
        return ""
    v = f"{r['iou']:.3f}"
    if r["iou"] < BAD:
        v = f"**{v} unusable**"
    elif r["iou"] < GOOD:
        v = f"**{v}**"
    return v + (" check" if r["check"] else "")


def main(path, scenes=None):
    every = rows(path)
    what = {}
    if scenes:
        for n in every:
            try: what[n] = json.load(open(os.path.join(scenes, n, "meta.json")))["what"]
            except OSError: pass
    res = {n: r for n, r in every.items() if n.startswith("M_")}
    rnd = {n: r for n, r in every.items() if n.startswith("X_")}
    surfaces, colours = [], []
    for n in sorted(res):
        s, _, c, _ = parse(n)
        if s not in surfaces: surfaces.append(s)
        if c not in colours: colours.append(c)
    order = ["black", "white", "grey", "navy", "red", "pink", "beige", "yellow", "patterned"]
    colours = [c for c in order if c in colours] + [c for c in colours if c not in order]
    by = {parse(n)[0:1] + parse(n)[2:]: (n, r) for n, r in res.items()}

    print("# Surface and colour matrix\n")
    allv = list(every.values())
    weak_all = [r for r in allv if r["iou"] < GOOD]
    good_all = [r for r in allv if r["iou"] >= GOOD]
    if allv:
        print(f"**All {len(allv)} scenes:** {len(good_all) / len(allv):.0%} good (overlap {GOOD} or more), "
              f"{sum(1 for r in allv if r['iou'] < BAD) / len(allv):.0%} unusable (under {BAD}).\n")
        print(f"**Safety net:** of the {len(weak_all)} weak results, the app flagged "
              f"{sum(r['check'] for r in weak_all)} for a look"
              + (f" ({sum(r['check'] for r in weak_all) / len(weak_all):.0%})" if weak_all else "")
              + f". It also flagged {sum(r['check'] for r in good_all)} of {len(good_all)} good results (false alarms).\n")
    if rnd:
        rv = sorted((r["iou"], n) for n, r in rnd.items())
        print(f"## Random setups ({len(rnd)})\n")
        print(f"Any surface, any colour, uneven light. Mean overlap {sum(v for v, _ in rv) / len(rv):.3f}; "
              f"{sum(v >= GOOD for v, _ in rv)} good, {sum(BAD <= v < GOOD for v, _ in rv)} weak, {sum(v < BAD for v, _ in rv)} unusable.\n")
        bad = [(v, n) for v, n in rv if v < GOOD]
        if bad:
            print("| Scene | Setup | Overlap | Missed | Kept background | Flagged | Picture |")
            print("|---|---|---|---|---|---|---|")
            for v, n in bad[:40]:
                r = rnd[n]
                print(f"| {n} | {what.get(n, '')} | {v:.3f} | {r['missed']} | {r['kept']} | {'yes' if r['check'] else 'no'} | [sheet](sheet_{n}.jpg) |")
            print()
        print("## Fixed grid\n")
    vals = [r["iou"] for r in res.values()]
    weak = sorted((r["iou"], n) for n, r in res.items() if r["iou"] < GOOD)
    print(f"{len(res)} scenes. Mean overlap {sum(vals) / max(1, len(vals)):.3f}. "
          f"{len(weak)} under {GOOD}, {sum(1 for v in vals if v < BAD)} under {BAD} (unusable).\n")
    print(f"Overlap of the app's cutout with the true cutout, 1 is perfect. Bold: under {GOOD}. "
          "\"check\": the app flagged the photo for a look.\n")
    print("## Items of every colour, normal size\n")
    print("| Surface | " + " | ".join(colours) + " |")
    print("|---|" + "---|" * len(colours))
    for s in surfaces:
        print(f"| {s.replace('_', ' ')} | " + " | ".join(cell(by.get((s, c, 'normal'), (None, None))[1]) for c in colours) + " |")
    print("\n## Small items and close-ups\n")
    print("| Surface | Small bag, colour nearest the surface | Close-up jacket, colour nearest the surface | Close-up tee, most different colour |")
    print("|---|---|---|---|")
    for s in surfaces:
        def find(item, size):
            for (ss, c, sz), (n, r) in by.items():
                if ss == s and sz == size and n.split("__")[1].startswith(item):
                    return f"{c}: {cell(r)}"
            return ""
        print(f"| {s.replace('_', ' ')} | {find('bag', 'small')} | {find('jacket', 'closeup')} | {find('tee', 'closeup')} |")
    if weak:
        print("\n## Weakest scenes\n")
        print("| Scene | Overlap | Missed item | Kept background | Picture |")
        print("|---|---|---|---|---|")
        for v, n in weak[:30]:
            r = res[n]
            print(f"| {n} | {v:.3f} | {r['missed']} | {r['kept']} | [sheet](sheet_{n}.jpg) |")


def why_none(path):
    """The cutbench's table of why no cutout was produced, passed through as it is."""
    out, on = [], False
    for line in open(path, encoding="utf-8"):
        if line.startswith("## Why no cutout"):
            on = True
        elif on and line.startswith("## "):
            break
        if on:
            out.append(line.rstrip("\n"))
    if out:
        print("\n" + "\n".join(out))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2] if len(sys.argv) > 2 else None)
    why_none(sys.argv[1])
