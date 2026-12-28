"""Per unit: did the chapter that was kept pass the code checks (schema, length, script)? Writes results/units-codeok.csv
and prints per-tier rubric rates with every planned unit in the denominator. No API call.

Premium stages: read from raw/ (the last check of the kept answer). Basic stage (no raw/): inferred from units.csv --
a series of writes ends in a pass iff it used fewer than 3 failed calls; without a rewrite, passed iff code_fails <
write_calls; with a rewrite, the second series decides."""
import csv
from collections import defaultdict
from pathlib import Path

R = Path(__file__).parent / "results"
units = list(csv.DictReader((R / "units.csv").open()))


def from_raw(book, unit):
    d = R / "raw" / book
    checks = sorted(d.glob(f"{unit}-check-*.txt"), key=lambda f: int(f.stem.rsplit("-", 1)[1]))
    if not checks:
        return None
    return checks[-1].read_text().strip() == "ok"


def inferred(u):
    calls, fails = int(u["write_calls"] or 0), int(u["code_fails"] or 0)
    if u["judge1_pass"] != "False":
        return fails < calls
    # rewrite happened: first series is (f1 + 1 calls, f1 < 3) or (3 calls, 3 fails); try both splits
    answers = set()
    for c1, f1 in [(k + 1, k) for k in range(3)] + [(3, 3)]:
        c2, f2 = calls - c1, fails - f1
        if 1 <= c2 <= 3 and 0 <= f2 <= c2 and (f2 == c2 - 1 or (c2 == 3 and f2 == 3)):
            answers.add(f2 < c2)
    return answers.pop() if len(answers) == 1 else None  # None: the counts allow both


rows, tiers = [], defaultdict(lambda: defaultdict(int))
for u in units:
    missing = u["issues"].startswith("no valid JSON") or not int(u["words"] or 0)
    ok = False if missing else (from_raw(u["book"], u["unit"]) if (R / "raw" / u["book"]).exists() else inferred(u))
    if not missing and (R / "raw" / u["book"]).exists():
        assert inferred(u) == ok or inferred(u) is None, (u["book"], u["unit"], inferred(u), ok)
    rows.append({**u, "missing": missing, "code_ok": ok})
    t = tiers[("basic" if "-basic-" in u["book"] else "premium") + "-" + u["book"].rsplit("-", 1)[1]]
    t["planned"] += 1
    t["missing"] += missing
    t["code_failed_kept"] += (not missing) and ok is False
    t["code_ok"] += bool(ok)
    t["code_unknown"] += ok is None
    t["judge1_pass_all"] += u["judge1_pass"] == "True"
    t["final_pass_all"] += u["final_pass"] == "True"
    t["full_pass_first"] += bool(ok) and u["judge1_pass"] == "True"
    t["full_pass_final"] += bool(ok) and u["final_pass"] == "True"
with (R / "units-codeok.csv").open("w", newline="") as f:
    w = csv.DictWriter(f, list(rows[0].keys()))
    w.writeheader()
    w.writerows(rows)
for k in sorted(tiers):
    print(k, dict(tiers[k]))
per_book = defaultdict(lambda: [0, 0, 0])
for r in rows:
    per_book[r["book"]][0] += 1
    per_book[r["book"]][1] += r["missing"]
    per_book[r["book"]][2] += (not r["missing"]) and r["code_ok"] is False
for b, (p, m, c) in sorted(per_book.items()):
    print(f"{b:34} planned {p:3} missing {m:3} kept-failing {c:3}")
