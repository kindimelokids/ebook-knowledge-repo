"""p4-measure-quality-check-cost: what the quality checks of feature-04 add to a Course book, per check, offline.

No API call. Throwaway (card Out of scope). Every input is either measured in a committed run (p4-08 `ai-cost`,
the demo physics book) or a token count of a file in this folder; see README §Method.

  python3 model.py                 # writes results.csv, regens.csv, levers.csv, ac35-repeats.csv
  python3 model.py calibrate DIR   # re-derives chars per token from p4-08's results/ (app branch card/p4-08-ai-cost)
"""
import csv, json, math, os, re, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
RS = 93.50  # ₹ per $: ECB 2026-12-28 via api.frankfurter.dev (cost-model I16)
# $ per 1M tokens, peak (https://api-docs.deepseek.com/quick_start/pricing, read 2026-12-31): hit, miss, out
PRICE = {"flash": (0.006, 0.30, 1.20), "pro": (0.044, 1.32, 3.96),
         # another company's cheap model, standard paid tier, no peak hours: https://aistudio.google.com/docs/pricing
         # (read 2026-12-31): gemini-2.5-flash-lite, cached input 0.01, input 0.10, output 0.40
         "lite": (0.01, 0.10, 0.40)}
# seconds = a + b * output tokens, least squares over p4-08's calls.csv, thinking off (flash 1,021 calls; pro 3)
SPEED = {"flash": (1.11, 0.00401), "pro": (0.93, 0.00969), "lite": (1.11, 0.00401)}  # lite: flash's, UNVERIFIED
# characters per token, measured in p4-08 (calibrate): English book JSON (write answers), judge answers (JSON)
CPT = {"en_text": 4.538, "en_json": 3.816}
HI_OVER_EN_JUDGE_OUT = 313 / 163  # p4-08 old judge: mean output tokens, Basic course hi / en (same prompt)
OLD_JUDGE_PROMPT = 215  # tokens: p4-08 JUDGE_SYS (771 chars) + its user header (~200 chars), at en_text
WORKERS = 12  # calls at a time, as p4-08 ran
L_CAP = 400  # AC32's claims-list cap, tokens


def tok(path, kind="en_text"):
    with open(os.path.join(HERE, path), encoding="utf-8") as f:
        return round(len(f.read()) / CPT[kind])


def entries_tokens(path):
    with open(os.path.join(HERE, path), encoding="utf-8") as f:
        d = json.load(f)
    es = d.get("errors") or d.get("contradictions") or []
    each = [len(json.dumps(e, ensure_ascii=False)) / CPT["en_json"] for e in es]
    return sum(each) / len(each)


# ---- fixed parts, token counts of this folder's files -------------------------------------------------------
P = {k: tok(f"prompts/{k}.txt") for k in ("judge", "contents", "contradiction", "promise", "solver")}
CONV = tok("samples/conventions-physics.json", "en_json")
REGION = tok("samples/region-india.json", "en_json")
SYLLABUS = tok("samples/syllabus-stand-in-units-III-IV.json", "en_json")
E = sum(entries_tokens(f"samples/{f}") for f in ("judge-answer-ch1.json", "contents-answer.json",
        "contradiction-answer-ch8.json", "promise-answer-ch8.json")) / 4  # tokens per entry, English
CLEAN = tok("samples/judge-answer-clean.json", "en_json")  # a judge answer with no entry
CLAIMS = tok("samples/claims-ch1.json", "en_json")  # one physics chapter's claims list as AC32 asks for it


def solver_tokens():
    d = json.load(open(os.path.join(HERE, "samples/solver-answer-ch1.json")))
    m = [a for a in d["answers"] if "option" in a]
    n = [a for a in d["answers"] if "expression" in a]
    return (sum(len(json.dumps(a)) for a in m) / len(m) / CPT["en_json"],
            sum(len(json.dumps(a)) for a in n) / len(n) / CPT["en_json"])


# ---- books --------------------------------------------------------------------------------------------------
def physics_book(pages):
    run = json.load(open(os.path.join(HERE, "inputs/physics-demo-run.json")))
    ch = {}
    for c in run["calls"]:  # the last answer per chapter is the one the book kept (demo book.js)
        if c["label"].startswith("chapter"):
            ch[int(c["label"].split()[1].rstrip(","))] = c
    out = [ch[i]["output"] for i in sorted(ch)]
    wr_in = sum(c["input"] for c in run["calls"] if c["label"].startswith("chapter")) / sum(
        1 for c in run["calls"] if c["label"].startswith("chapter"))
    contents = run["calls"][0]["output"]
    nums = [1, 1, 1, 1, 2, 0, 0, 0]  # numericals per chapter, read from the book's answer key (p60-61)
    n = round(len(out) * pages / 60) if pages != 60 else len(out)
    k = n / len(out)
    mean = sum(out) / len(out)
    return {"book": f"physics-{pages}-en", "measured": pages == 60, "lang": "en", "n": n,
            "chapter": [mean] * n if pages != 60 else out, "contents": contents * k, "outline_in": 457,
            "writer_in": wr_in, "writer_out": mean, "mcq": 5, "num": (sum(nums) / 8) if pages != 60 else nums,
            "old_judge_in": mean + OLD_JUDGE_PROMPT, "old_judge_out": 163}


def finance_books():
    rows = list(csv.DictReader(open(os.path.join(HERE, "inputs/course-books-measured.csv"))))
    planned = {"course-workbook-basic-en": 7, "course-workbook-basic-hi": 7, "course-workbook-premium-en": 45,
               "course-workbook-premium-hi": 43}
    phys_contents_per_ch = 2683 / 8
    books = []
    for r in rows:
        b, n, lang = r["book"], planned[r["book"]], r["book"][-2:]
        chapter = float(r["judge_in_mean"]) - OLD_JUDGE_PROMPT
        # contents with AC20's line per section: the physics outline's tokens per chapter, x1.9 for Hindi
        cont = n * phys_contents_per_ch * (HI_OVER_EN_JUDGE_OUT if lang == "hi" else 1)
        books.append({"book": b, "measured": True, "lang": lang, "n": n, "chapter": [chapter] * n,
                      "contents": cont, "outline_in": 150, "writer_in": float(r["write_in_mean"]),
                      "writer_out": float(r["write_out_mean"]), "mcq": 5, "num": 0.75,
                      "old_judge_in": float(r["judge_in_mean"]), "old_judge_out": float(r["judge_out_mean"])})
    return books


# ---- one call ----------------------------------------------------------------------------------------------
def usd(model, tin, tout, hit=0.0):
    h, m, o = PRICE[model]
    return (hit * h + (tin - hit) * m + tout * o) / 1e6


def secs(model, tout):
    a, b = SPEED[model]
    return a + b * tout


# entries per call, planning: the physics review's items each check targets (README §AC2): AC16 7 in 8 chapters
# (I2 x3, I12, I5 x3), AC31 2 (I8), AC32 1 in 8 (I1), AC33 3 in 8 (I6), AC34 0 (I10: every key was right)
ENT = {"J": 7 / 8, "C31": 2, "C32": 1 / 8, "C33": 3 / 8}


TITLES_PER_CH = 57  # the physics contents page's text, 2,101 characters / 4.538 / 8 chapters
NO_OPT = {"titles": False, "register": None, "merge33": False}
# option (a) of cost-model OQ4: AC32 on section titles and one claims register of at most REGISTER tokens (UNVERIFIED
# size), AC33 asked inside AC16's call
REGISTER = 2000
OPT_A = {"titles": True, "register": REGISTER, "merge33": True}


def checks(bk, model, ent=ENT, opt=NO_OPT):
    """First pass, no failure. Returns {check: dict}."""
    n, ch, hi = bk["n"], bk["chapter"], bk["lang"] == "hi"
    L = min(L_CAP, CLAIMS * (HI_OVER_EN_JUDGE_OUT if hi else 1))
    contents32 = (n * TITLES_PER_CH * (HI_OVER_EN_JUDGE_OUT if hi else 1)) if opt["titles"] else bk["contents"]
    lists = (lambda k: min(k * L, opt["register"])) if opt["register"] else (lambda k: k * L)
    ef = E * (HI_OVER_EN_JUDGE_OUT if hi else 1)
    nums = bk["num"] if isinstance(bk["num"], list) else [bk["num"]] * n
    sm, sn = solver_tokens()
    fixed_j = P["judge"] + REGION + CONV + SYLLABUS / 2 + 60  # chapter's topics + unit topic names ~ half the list
    res = {}
    places = n * 14 * 6  # per chapter ~14 numbered places (5 sections, 5 MCQs, 3 QnA, worksheet) x ~6 tokens
    m33 = (P["promise"] + places) if opt["merge33"] else 0
    j_in = [fixed_j + m33 + c for c in ch]
    j_out = [CLEAN + (ent["J"] + (ent["C33"] if opt["merge33"] else 0)) * ef] * n
    res["AC16 judge (new)"] = (j_in, j_out, "parallel", P["judge"] + REGION + CONV)
    res["AC31 contents"] = ([P["contents"] + CONV + SYLLABUS + REGION + bk["contents"]], [CLEAN + ent["C31"] * ef], "one", 0)
    c_in = [P["contradiction"] + CONV + contents32 + lists(k) + ch[k] for k in range(n)]
    res["AC32 contradiction"] = (c_in, [L + 20 + ent["C32"] * ef] * n, "sequential",
                                 P["contradiction"] + CONV + contents32)
    if not opt["merge33"]:
        res["AC33 promise"] = ([P["promise"] + places + c for c in ch], [CLEAN + ent["C33"] * ef] * n, "parallel",
                           P["promise"] + places)
    s_in = [P["solver"] + CONV + c * 0.9 + 40 for c in ch]  # chapter without its key (~10%), items by id
    s_out = [20 + bk["mcq"] * sm + nums[i] * sn for i in range(n)]
    res["AC34 solver"] = (s_in, s_out, "parallel", P["solver"] + CONV)
    out = {}
    # UNVERIFIED lever: the prefix every call of a check shares (prompt, conventions, ...), a cache hit after call 1
    if opt["merge33"]:
        res["AC33 promise"] = ([], [], "parallel", 0)
    for k, (tin, tout, how, pre) in res.items():
        if not tin:
            out[k] = {"calls": 0, "in": 0, "out": 0, "usd": 0.0, "usd_cached": 0.0, "sec": 0.0, "per_call_in": 0,
                      "per_call_out": 0}
            continue
        t = [secs(model, o) for o in tout]
        wall = sum(t) if how == "sequential" else (t[0] if how == "one" else math.ceil(len(t) / WORKERS) * max(t))
        out[k] = {"calls": len(tin), "in": sum(tin), "out": sum(tout), "usd": sum(usd(model, a, b) for a, b in zip(tin, tout)),
                  "usd_cached": sum(usd(model, a, b, pre if i else 0) for i, (a, b) in enumerate(zip(tin, tout))),
                  "sec": wall, "per_call_in": sum(tin) / len(tin), "per_call_out": sum(tout) / len(tout)}
    # what the old judge cost (it is replaced): measured in p4-08 for the finance books, modelled for physics
    oi, oo = bk["old_judge_in"], bk["old_judge_out"]
    out["old judge (removed)"] = {"calls": n, "in": -n * oi, "out": -n * oo, "usd": -n * usd("flash", oi, oo),
                                  "usd_cached": -n * usd("flash", oi, oo), "sec": -secs("flash", oo), "per_call_in": oi, "per_call_out": oo}
    out["AC35 and AC39 (free)"] = {"calls": 0, "in": 0, "out": 0, "usd": 0.0, "usd_cached": 0.0, "sec": 0.0,
                                   "per_call_in": 0, "per_call_out": 0}
    return out


def regen_cost(bk, model, c, regens, opt=NO_OPT):
    """regens: {"J": k, "C32": k, "C33": k, "C34": k, "contents": k}. Writer on flash; re-checks per AC38/D18."""
    n = bk["n"]
    w = usd("flash", bk["writer_in"] + 3 * E, bk["writer_out"])
    ws = secs("flash", bk["writer_out"])
    per = {k: c[k]["usd"] / max(c[k]["calls"], 1) for k in c}
    sec = {k: secs(model, c[k]["per_call_out"]) if c[k]["calls"] else 0 for k in c}
    J, C32, C33, C34 = "AC16 judge (new)", "AC32 contradiction", "AC33 promise", "AC34 solver"
    # a chapter re-checked by AC32 after the check ran is compared with every other chapter's list (AC32)
    hi = HI_OVER_EN_JUDGE_OUT if bk["lang"] == "hi" else 1
    cont = n * TITLES_PER_CH * hi if opt["titles"] else bk["contents"]
    others = (n - 1) * min(L_CAP, CLAIMS)  # English list size, Hindi too: understates Hindi rewrites by <= 1.4%
    c32_full = usd(model, P["contradiction"] + CONV + cont + (min(others, opt["register"]) if opt["register"] else others) +
                   sum(bk["chapter"]) / n, c[C32]["per_call_out"])
    cost = {"J": w + per[J], "C32": w + per[J] + c32_full, "C33": w + per[J] + c32_full + per[C33],
            "C34": usd("flash", bk["writer_in"] / 4, bk["writer_out"] / 4) + per[J] + per[C34],
            "contents": usd("flash", bk["outline_in"], bk["contents"]) + c["AC31 contents"]["usd"]}
    time_ = {"J": ws + sec[J], "C32": ws + sec[J] + sec[C32], "C33": ws + sec[J] + sec[C32] + sec[C33],
             "C34": ws / 4 + sec[J] + sec[C34], "contents": secs("flash", bk["contents"]) + sec["AC31 contents"]}
    usd_ = sum(regens[k] * cost[k] for k in regens)
    # parallel stages lose one round per wave of WORKERS; AC32's are in its chain
    wall = sum(time_[k] * (regens[k] if k in ("C32", "contents") else math.ceil(regens[k] / WORKERS))
               for k in regens if regens[k])
    return usd_, wall, cost


def scenarios(bk):
    n = bk["n"]
    r = n / 8
    return {
        # p4-08's lenient judge: 8 of 305 chapters failed the first call
        "low": {"J": n * 8 / 305, "C32": 0, "C33": 0, "C34": 0, "contents": 0},
        # the physics review's known issues: J fails ch 1, 5, 6, 7; AC32 ch 8; AC33 ch 1, 8; contents once (I8, I3)
        "planning": {"J": 4 * r, "C32": 1 * r, "C33": 2 * r, "C34": 0, "contents": 1},
        # AC18's cap: every chapter regenerated twice and the contents twice, the dearest way (after AC33)
        "cap": {"J": 0, "C32": 0, "C33": 2 * n, "C34": 0, "contents": 2},
    }


# ---- OQ4: option (a) and the further levers, planning scenario ---------------------------------------------------
C_TEXT = {"course-workbook-basic-en": 4.41, "course-workbook-basic-hi": 16.14, "course-workbook-premium-en": 48.82,
          "course-workbook-premium-hi": 75.70}  # cost-model §3, C at peak


def added(bk, model, opt, sample=1.0):
    """₹ added at peak, planning: first pass + rewrites; AC32 and AC34 (and their rewrites) on a share `sample`."""
    c = checks(bk, model, opt=opt)
    rg = dict(scenarios(bk)["planning"])
    if opt["merge33"]:  # AC33's failures surface in AC16's call: a rewrite there costs as one after AC16
        rg["J"] += rg["C33"]; rg["C33"] = 0
    rg["C32"] *= sample
    u, _, _ = regen_cost(bk, model, c, rg, opt)
    first = sum(v["usd"] * (sample if k in ("AC32 contradiction", "AC34 solver") else 1) for k, v in c.items())
    return (first + u) * RS


def levers():
    rows = []
    for bk in finance_books() + [physics_book(60)]:
        v = [("spec as written, v4-pro", added(bk, "pro", NO_OPT)),
             ("(a), v4-pro", added(bk, "pro", OPT_A)),
             ("(a), v4-pro, AC32 and AC34 on half the chapters", added(bk, "pro", OPT_A, 0.5)),
             ("(a), flash (the writer's model)", added(bk, "flash", OPT_A)),
             ("(a), flash + v4-pro re-run of 25% of the calls", added(bk, "flash", OPT_A) +
              0.25 * sum(x["usd"] for k, x in checks(bk, "pro", opt=OPT_A).items() if x["usd"] > 0) * RS),  # re-run calls only
             ("(a), gemini-2.5-flash-lite (another company)", added(bk, "lite", OPT_A))]
        for name, rs in v:
            off = rs if "lite" in name else rs / 2  # lite has no off-peak price; overstated slightly (its rewrites)
            ct = C_TEXT.get(bk["book"])
            rows.append({"book": bk["book"], "variant": name, "rs_added_peak": round(rs, 2), "rs_added_offpeak": round(off, 2),
                         "make_text_peak": round(ct + rs, 2) if ct else "", "make_text_offpeak": round(ct / 2 + off, 2) if ct else ""})
    with open(os.path.join(HERE, "levers.csv"), "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
    return rows


# ---- AC35, the free check, run for real on the demo physics book ------------------------------------------------
CH_PAGES = [(7, 12), (13, 19), (20, 26), (27, 33), (34, 39), (40, 45), (46, 52), (53, 59)]


def ac35():
    t0 = time.perf_counter()
    pages = re.split(r"^=== PAGE (\d+)$", open(os.path.join(HERE, "inputs/physics-demo-book.txt"), encoding="utf-8").read(),
                     flags=re.M)
    text = {int(pages[i]): pages[i + 1] for i in range(1, len(pages), 2)}
    seen = {}
    for c, (a, b) in enumerate(CH_PAGES, 1):
        body = " ".join(text[p] for p in range(a, b + 1)).replace("\n", " ")
        for s in re.split(r"(?<=[.!?])\s+", body):
            norm = re.sub(r"[^a-z0-9 ]", "", re.sub(r"\s+", " ", s.lower())).strip()
            if len(norm.split()) >= 6:
                seen.setdefault(norm, set()).add(c)
    rep = sorted(((s, sorted(cs)) for s, cs in seen.items() if len(cs) >= 2), key=lambda x: (-len(x[1]), x[0]))
    return rep, time.perf_counter() - t0


def main():
    books = [physics_book(24), physics_book(60), physics_book(120)] + finance_books()
    rows, regrows = [], []
    for bk in books:
        for model in ("flash", "pro"):
            c = checks(bk, model)
            for k, v in c.items():
                rows.append({"book": bk["book"], "measured": bk["measured"], "judge_model": model, "check": k,
                             "calls": v["calls"], "tokens_in": round(v["in"]), "tokens_out": round(v["out"]),
                             "rs_peak": round(v["usd"] * RS, 2),
                             "rs_peak_prefix_cached": round(v["usd_cached"] * RS, 2), "seconds_wall": round(v["sec"], 1)})
            for name, rg in scenarios(bk).items():
                u, wall, cost = regen_cost(bk, model, c, rg)
                first = sum(v["usd"] for v in c.values())
                regrows.append({"book": bk["book"], "judge_model": model, "scenario": name,
                                "chapter_regens": round(sum(v for k, v in rg.items() if k != "contents"), 2),
                                "contents_regens": rg["contents"], "rs_regens": round(u * RS, 2),
                                "rs_added_total": round((first + u) * RS, 2),
                                "rs_added_total_prefix_cached": round((sum(v["usd_cached"] for v in c.values()) + u) * RS, 2),
                                "minutes_added": round((sum(v["sec"] for v in c.values()) + wall) / 60, 1),
                                "rs_per_regen_J": round(cost["J"] * RS, 3), "rs_per_regen_C33": round(cost["C33"] * RS, 3)})
    for name, rs in (("results.csv", rows), ("regens.csv", regrows)):
        with open(os.path.join(HERE, name), "w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=list(rs[0]))
            w.writeheader(); w.writerows(rs)
    levers()
    rep, dt = ac35()
    with open(os.path.join(HERE, "ac35-repeats.csv"), "w", newline="") as f:
        w = csv.writer(f); w.writerow(["sentence_normalised", "chapters"])
        for s, cs in rep:
            w.writerow([s, " ".join(map(str, cs))])
    print("fixed parts (tokens):", {**P, "conventions": CONV, "region": REGION, "syllabus": SYLLABUS,
                                    "entry": round(E), "clean_answer": CLEAN, "claims_list": CLAIMS,
                                    "solver_mcq_num": tuple(round(x) for x in solver_tokens())})
    print(f"AC35 on the physics book: {len(rep)} repeated sentences, {dt * 1000:.0f} ms")
    for r in regrows:
        print(r)


def calibrate(d):
    rows = list(csv.DictReader(open(os.path.join(d, "calls.csv"))))
    acc = {}
    for r in rows:
        p = os.path.join(d, "raw", r["book"], f"{r['unit']}-{r['step']}-{r['attempt']}.txt")
        if os.path.exists(p) and int(r["output"] or 0) > 0:
            k = ("hi" if r["book"].endswith("-hi") else "en", r["step"])
            a = acc.setdefault(k, [0, 0])
            a[0] += len(open(p, encoding="utf-8").read()); a[1] += int(r["output"])
    for k, (c, t) in sorted(acc.items()):
        print(k, f"{c / t:.3f} chars per token over {t} tokens")


if __name__ == "__main__":
    calibrate(sys.argv[2]) if len(sys.argv) > 2 and sys.argv[1] == "calibrate" else main()
