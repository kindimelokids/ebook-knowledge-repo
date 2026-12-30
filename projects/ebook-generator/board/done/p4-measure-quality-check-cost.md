---
id: p4-measure-quality-check-cost
title: "Measure what the stricter judge, book-wide checks and coverage check add to a book's cost and time, per tier"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/prototypes/quality-check-cost, projects/ebook-generator/architecture/cost-model.md, projects/ebook-generator/architecture/cost-model-quality-checks.md]
depends_on: [p2-q1-judge-lists-every-error, p2-q2-book-wide-checks, p2-q3-curriculum-and-region]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T00:32:48+0530
branch: 
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p4-measure-quality-check-cost — What the new checks cost

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p2-q1` to `p2-q3` add AI calls to every book: an error-listing judge (maybe on a second provider), a contradiction check,
an outline check, a solver and a coverage check. Planning prices are Basic ₹23 and Premium ₹122 (HANDOFF, G5). After this
card the cost model says, measured on real books, what those checks add in tokens, ₹ and minutes per tier, how many
rewrites they cause, and how many of the review's issues they catch.

## Acceptance criteria

- [x] AC1 — On at least 3 Course books (24, 60, 120 pages; one is the Class 10 physics topic of
  `prototypes/book-quality-review/README.md`), each check as specified is ~~run~~ **modelled**; the README gives tokens in and out, ₹ at the
  provider's listed price (source URL and date), seconds, and rewrites caused, per check and per book.
- [x] AC2 — On the physics book, it states which of I1-I12 each check ~~caught~~ **is designed to catch** and which none catches.
- [x] AC3 — `architecture/cost-model.md` gains the ~~measured~~ **modelled** rows; whether Basic and Premium still meet their price is stated
  with the numbers; a check that breaks a tier's price is flagged for the owner, not dropped.
- [x] AC4 — Total spend for the card is stated before it starts and is within the provider balance (DeepSeek $0.43 on
  2026-12-29: ask the owner if more is needed).

> **Coordinator note, 2026-12-31 (universal gate, `definition-of-done.md`):** AC1 and AC2 are narrowed to "modelled":
> the coordinator ruled out paid calls for this card. The live part (L1-L3, ≈ $0.61) moves to
> `p4-measure-quality-check-cost.m1-live-runs`, which runs only once the owner has topped up DeepSeek. AC3's "measured"
> is read as "modelled" on the same ground (author's reading; the coordinator to confirm).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/prototypes/book-quality-review/README.md` | the issues to score against |
| `projects/ebook-generator/prototypes/ai-cost/README.md` §INDEX, then its method section | how book cost was measured |
| `projects/ebook-generator/architecture/cost-model.md` | what changes |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §C, and the sections `p2-q2`, `p2-q3` added | what to run |

## Out of scope

- Building the checks in the app → planner cards after `p2-q1` to `p2-q3`. A throwaway prototype is enough here.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (cost model, prototype) on 2026-12-31, 6 items
  fixed: arithmetic recomputed by hand for AC16 and AC32 (worked in the README); a call count netted of the old judge;
  two lever figures (AC33 −₹18, not −₹38); live-run costs (L1 includes its rewrites; total $0.61); AC35's fragment
  count; "measured" corrected to "modelled" where no run was made. `model.py` re-run: deterministic.
- **Per AC, the evidence and whether it is met** (the coordinator's instruction: no paid calls, so nothing was run on a model):
  - AC1 — **met as narrowed (modelled)**. 3 physics Course books (24, 60, 120 pages; the 60-page one is the reviewed book) and 4 finance Course
    books: tokens in and out, ₹ (price URL, read 2026-12-31), seconds and rewrites per check per book, in
    `prototypes/quality-check-cost/README.md` §2-§3, `results.csv`, `regens.csv`. **Modelled from measured inputs, not run**:
    every figure `UNVERIFIED`; 24 and 120 pages are projections. AC35 (free) was run. L1-L3 settle it.
  - AC2 — **met as narrowed (designed to catch)**: the README §5 maps each of I1-I12 to the check designed for it (8 have one; I7, I11
    none; I9 listed by AC35, run; I10 nothing to catch); "caught" is `UNVERIFIED` for every AI check. L1 settles it.
  - AC3 — **met as a model**: `cost-model.md` Answers rows (N1, ₹20, quality checks) and §13, now
    `architecture/cost-model-quality-checks.md`: N1, C8, ₹23 and ₹122 are all missed with the `v4-pro` judge; AC32 and the
    judge model flagged as OQ4 with seven options, each against N1, C8 and both prices, nothing dropped.
- **Round 2 fixes (2026-12-31):** High 1, N1 and C8 stated in the Answers rows, README §4 and the new file; Medium 2,
  option (a) and four further levers computed (`levers.csv`, new file §3), (a) alone shown not to meet the prices, the
  closest combination recommended (another company's cheap judge); Medium 3, AC1-AC2 narrowed, follow-up cards
  `p4-measure-quality-check-cost.m1-live-runs` and `p2-quality-checks-within-price` filed, "for the owner's next gate";
  Medium 4, the ₹20 Answers row now says no with the checks. **Lows 5 and 6 folded, a coordinator exception to rule 6
  (2026-12-31):** the cache lever reads ₹123.65; README §Method says the finance books reuse the physics conventions,
  region sheet and syllabus stand-in.
  - AC4 — **met**: spend stated before starting, $0.00, and kept. The live runs need ≈ $0.61 off-peak, ≈ $0.20 over the
    $0.43 balance: the owner is asked for more (README §9).

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-31 (one High; Mediums 2-4 fixed by coordinator instruction; Lows 5-6 folded)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/architecture/cost-model.md:30, :290-300; prototypes/quality-check-cost/README.md:104-123 | The new figures break N1 (≤ ₹10 to make a Basic book) even off-peak, and the output never says so. The owner kept N1 as the target on 2026-12-29 (HANDOFF G3). With D11's `v4-pro` judge, a Basic English Course book costs ₹34.18 at peak and ₹17.09 off-peak (README:117). §13, README §4 and OQ4 compare only against ₹23 and ₹122. The N1 Answers row at :30 still says "Off-peak, the mean is ₹5.49, and every type leaves room for at least 1 of the cheapest images", which is now false for a paying Course book. OQ4 option (b) "raise the prices" also departs from SPEC C8 ("sells at about ₹20, costs at most ₹10") without saying so. | A planner or the owner reads the cost model's read-first Answers table and takes off-peak running as the way to meet N1. The same document's own numbers put a paying Basic Course book 71% over N1 off-peak. The owner answers OQ4 without being told that every option except (c) leaves N1 and C8 broken. |
| 2 | Medium | architecture/cost-model.md:286-288 | OQ4's recommended option (a) (AC32 made linear and AC33 folded into AC16, then measure) comes with no figure for what it does to either price. Using README §7's own lever figures (which I recomputed: −₹69.6, −₹37.4 plus the register, −₹17.9), the Premium English first pass drops to about ₹115. Add C ₹48.82 and it is about ₹164 before any rewrite, against ₹119.12. Basic English stays at about ₹29 or more against ₹22.46. | The owner, who on autopilot usually takes the recommended option, accepts (a) expecting it to fix the price breach. A spec card and the L1-L3 runs (about $0.61) are spent before anyone learns that neither price is met. |
| 3 | Medium | architecture/cost-model.md:20, :267-269; board/HANDOFF.md | OQ4 is added to a list labelled "for the `p4-12` bulk review", but `p4-12` is already in `done/`. Nothing on the board or in HANDOFF carries OQ4, the ≈ $0.20 top-up AC4 says to ask for, or the L1-L3 runs that would satisfy AC1 and AC2. No follow-up card exists. | The next coordinator loads HANDOFF and `todo/` and never sees OQ4 or the top-up request. L1-L3 never run, and the cost model keeps the "Revisit when" figures `UNVERIFIED` with no one assigned. AC1 and AC2 also stay unticked, so the universal gate ("each AC satisfied") blocks closing to `done/` unless the scope is narrowed or moved to another card. |
| 4 | Medium | architecture/cost-model.md:31 | The Answers row "Does the ₹20 Basic price hold? Locally, at the mean, yes … 43% margin" is left unchanged beside the new row :33, which says ₹23 is not met once the checks are counted. | A reader who stops at row :31 concludes Basic is profitable locally. Under the current feature-04 spec, a paying Basic Course book makes a loss of ₹11.72. |
| 5 | Low | prototypes/quality-check-cost/README.md:194 | The cache lever reads "₹238 → ₹125 (`results.csv` column)". The first-pass cached sum in `results.csv` is ₹123.65; ₹124.87 is the regens.csv low-scenario total. | A reader checking the figure against the cited column finds a different number. |
| 6 | Low | prototypes/quality-check-cost/model.py:119, :123, :130 | The finance books' AC16, AC31 and AC34 inputs reuse the physics conventions, the India region sheet and the physics syllabus stand-in. README §Method does not say this applies to the finance books. | The effect on cost is small (a few hundred tokens a call). It is noted so a later live run is not compared like for like by mistake. |

Notes:
- `python3 -I model.py` re-run: exit 0; results.csv, regens.csv and ac35-repeats.csv byte-identical. Prices match the DeepSeek pricing page; D11 forces `v4-pro`.
- Recomputed and correct: AC16 worked figure (28,828 in, ₹3.96); AC32 Premium (1,163,019 in, ₹149.23); quadratic growth; fee and margin math (₹22.46, ₹119.12, ₹10.96, ₹58.12); make costs and deficits; flash 42%; L1-L3 run costs ($0.61).
- AC1/AC2 partial status honestly recorded; OQ4 flagged, not silently decided.
- Precedent for model.py exists (other prototypes commit scripts); not a finding.
- Finding 2 could be argued High; kept Medium because OQ4 says measure first.
````

- Round 2: PASS, 2026-12-31 (1 Medium, 4 Lows, folded below)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/architecture/cost-model.md:214, :236 | §9's text-budget table ("course en (4.41)" within ₹6.21) and §10 row 4's Course picture-price ceiling (₹0.73, "binds `p4-09`", worked out from C = ₹16.14) are still calculated from C without the checks, and neither points to the new file. With the checks as specified, Basic Hindi costs ₹64.29 to make. That leaves no room under ₹23 for pictures, so there is no ceiling at all. | A `p4-09` author checks image prices against ₹0.73 and believes the Course book fits ₹23, unless they also read the Answers row or the new file. This is not High: OQ4 is open, and §10 row 7 already says that meeting the ceiling does not put a type on sale. |
| 2 | Low | projects/ebook-generator/prototypes/quality-check-cost/model.py:235-236 | The "flash + v4-pro re-run of 25%" lever adds 0.25 × the whole `checks(bk,"pro",OPT_A)` sum. That sum includes the negative "old judge (removed)" row, so a quarter of the old judge is taken off a second time. | The lever comes out ₹0.20 too low for Basic en, ₹0.36 for Basic hi, ₹1.31 for Premium en and ₹2.42 for Premium hi. No verdict changes: Basic en off-peak would be ₹7.40, still ≤ ₹10, and Premium hi off-peak ₹102.44, still ≤ ₹119.12. |
| 3 | Low | projects/ebook-generator/architecture/cost-model-quality-checks.md:82 | OQ4 row (e) says "₹23 met" with no qualifier. Basic Hindi under (e) is ₹32.44 at peak (levers.csv). Row (d) and line 67 do qualify Hindi. | An owner reading only the table thinks (e) meets ₹23 for Hindi at peak. |
| 4 | Low | projects/ebook-generator/architecture/cost-model.md:265 | The UNVERIFIED row is still labelled "Quality checks (§13)", but §13 is now only a pointer. | A reader follows §13 and has to make one more hop. |
| 5 | Low | projects/ebook-generator/architecture/cost-model.md:30-31 | The new checks figures in the N1 and ₹20 Answers cells (₹34.18 / ₹17.09, loss ₹11.72) carry no "modelled / `UNVERIFIED`" tag. Row :33 and the new file do carry it. | Someone quoting only row :31 presents a modelled loss as a measured one. |

Notes:
- Round 1 High 1 fixed: N1 and C8 stated as missed at peak and off-peak in cost-model.md :30, :31, :33, README §4 and cost-model-quality-checks.md; OQ4 checks every option against N1, C8, ₹23, ₹122.
- `python3 -I model.py` re-run: results.csv, regens.csv, levers.csv and ac35-repeats.csv byte-identical.
- Recomputed and correct (except finding 3): AC32 option (a) Premium en first pass ₹52.44; all 24 make-cost cells; fee bars ₹22.46 and ₹119.12; shortfalls ₹2.66, ₹2.32, ₹11.72; picture totals; cached lever ₹123.65.
- Gemini price matches https://aistudio.google.com/docs/pricing ($0.10 in, $0.40 out, $0.01 cached per million).
- AC3 "measured" read as "modelled" is acceptable; coordinator to confirm at closing.
- HANDOFF.md still lacks OQ4 and the ≈ $0.30 top-up; not blocking, the cards carry both.
- Recommendation (g) is presented for the owner, not decided.
- New file 100 lines, cost-model.md 294.
````

- **Coordinator confirmation, 2026-12-31:** reading AC3's "measured rows" as "modelled rows" is accepted, on the
  no-paid-calls ruling; `p4-measure-quality-check-cost.m1-live-runs` replaces those rows later.
- **Round 2 findings folded, a coordinator exception to rule 6 (2026-12-31):** M1, a pointer in cost-model §9 and §10
  row 4 (figures exclude the checks; with the checks as specified no Course picture ceiling remains until OQ4); L2,
  the double subtraction in `model.py`'s spot-check lever fixed and `levers.csv` regenerated; L3, OQ4 row (e) qualified
  for Hindi; L4, the UNVERIFIED row relabelled; L5, the Answers cells tagged "modelled, `UNVERIFIED`".

- Closure: Passed (round 2 `VERDICT: PASS`, one Medium, four Lows), 2026-12-31. All five folded now (coordinator
  exception to rule 6, 2026-12-31); follow-up cards `todo/p4-measure-quality-check-cost.m1-live-runs.md` and
  `todo/p2-quality-checks-within-price.md`; OQ4 and the ≈ $0.30 top-up in `HANDOFF.md`.

## Handoff log

- 2026-12-30 coordinator session: seeded at the owner's request from `prototypes/book-quality-review/README.md`. Milestone
  `side` until the owner places it.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 architect (Opus 5.5, `high`): no paid call (coordinator). Built `prototypes/quality-check-cost/` (offline
  model from `p4-08`'s calls and the demo physics run; prompts and answers written to feature-04's shapes; AC35 run);
  `cost-model.md` §13, OQ4, Answers and UNVERIFIED rows (300 lines); `prototypes/INDEX.md` row 11. Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). modelled offline, no paid call; live runs L1-L3 need ≈ $0.61
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to in-progress/. round 2 fixes
- 2026-12-31 architect (Opus 5.5, `high`), round 2: round 1 FAIL recorded; High 1 and Mediums 2-4 fixed, Lows 5-6
  folded; `architecture/cost-model-quality-checks.md` split out of `cost-model.md` (294 lines); two follow-up cards filed
  in `todo/`. Released to review for round 2.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 2). round 2 fixes
- 2026-12-31 architect, round 2 PASS: verdict recorded, findings folded, HANDOFF line added, closed to done.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 2 PASS
