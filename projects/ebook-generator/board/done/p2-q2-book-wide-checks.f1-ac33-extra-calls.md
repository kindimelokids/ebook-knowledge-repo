---
id: p2-q2-book-wide-checks.f1-ac33-extra-calls
title: "Fix surviving finding — ac33-extra-calls: AC38 counts, per check, the regenerations of every part that check can fail"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: [projects/ebook-generator/specs/features/feature-04-validator.md, projects/ebook-generator/specs/features/feature-03-generation.md, projects/ebook-generator/specs/features/known-issues-f04.md, projects/ebook-generator/specs/features/known-issues-f03.md, projects/ebook-generator/specs/features/feature-04-validator-book-wide.md, projects/ebook-generator/specs/features/known-issues-f04-part2.md, projects/ebook-generator/specs/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p2-q2-book-wide-checks
depth: 1
source: review of p2-q2-book-wide-checks round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-30T23:18:20+0530
branch: 
review_round: 1
review_lines: 1
---

# p2-q2-book-wide-checks.f1-ac33-extra-calls — fix surviving finding: ac33-extra-calls

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [The fix, checked](#the-fix-checked) — AC2's counts, AC3's cases, AC5's regression
5. [Files to load](#files-to-load)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## The finding, verbatim

From `p2-q2-book-wide-checks`'s round-2 verdict (2026-12-30, a fresh `reviewer-spec`, FAIL), unedited:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | specs/features/feature-04-validator-book-wide.md:74-81 (AC33: fails "the part holding the promise", "AI calls: as AC32"), :72-73, :113-114 (AC38: g = "the chapter regenerations made after that check first ran") | Round 1's High 1 is only partly fixed. AC33 can fail an extra, because it checks "the chapter and its extras" and fails "the part holding the promise". feature-04:33 makes each extra (MCQs, QnA, tips, worksheet, checklist) a *part* separate from the chapter. AC18 re-runs the checks after the extra is regenerated, so AC33 makes another call. But AC33's calls ("as AC32") and AC38's g count only chapter regenerations. The counting is therefore still inconsistent across AC31-AC34: AC34's h counts part regenerations, while AC33's g leaves out the parts AC33 itself can fail. | A 10-chapter book, none previewed. AC33 fails chapter 4's worksheet ("Practice problems" heading with none). The worksheet is regenerated once and passes. AC33 has made 10 + 1 = 11 calls, but its cap is n + g = 10 + 0 = 10, so a test written to AC38 fails this correct run. If instead the builder keeps to the cap, it skips the re-check and delivers a worksheet AC33 never passed, which breaks AC37. `p4-measure-quality-check-cost` would budget against a bound that is too low. The same happens when AC34 fails a QnA part and AC33 re-checks the new QnA. |

## Reproduction

A spec card: the reproduction is a reading of the spec against the finding's case.

```text
1. Open projects/ebook-generator/specs/features/feature-04-validator-book-wide.md.
2. Take a 10-chapter book, none previewed. AC33 fails chapter 4's worksheet (a "Practice problems" heading with
   no problem); the worksheet is regenerated once (feature-04 AC18) and passes.
3. Count AC33's calls: 10 (one per chapter) + 1 (the re-check of the regenerated worksheet) = 11.
4. Read AC38's cap for AC33: n + g, g = "the chapter regenerations made after that check first ran" = 0. Cap = 10.
```

Observed 2026-12-30: 11 calls against a cap of 10, so a test written to AC38 fails a correct run, or a builder kept to
the cap skips the re-check and breaks AC37. The same when AC34 fails a QnA part and AC33 re-checks the new QnA.

## Acceptance criteria

Direction owner-delegated 2026-12-30: recommended option (the coordinator); record it as a decision row of the
book-wide file (D18) with the options weighed.

- [x] AC1 — Given the reproduction's book, when AC38's caps are read, then AC33's cap is 10 + 1 = 11: AC38 counts,
  per check, the regenerations of every part that check can fail or re-checks (for AC33 the chapter and each of its
  extras), each counted as often as it was regenerated (at most 2 under feature-04 AC18).
- [x] AC2 — The class: every count across AC31 to AC34 (AC31's r, AC32's and AC33's g, AC34's h, the paid check with
  AI) uses that one counting rule, stated once in AC38; each check's "AI calls" line agrees with it. The card lists
  each count it checked and what it found.
- [x] AC3 — The run order AC31 → AC32 → AC33 → AC34 is stated, and AC38's worked case is recomputed under it (the
  round 1 case, chapter 7 regenerated twice by AC32, and the reproduction's worksheet case), each with its numbers.
- [x] AC4 — Fold, if they fit the 300-line limit, round 2's Mediums 2, 3 and 4 (in
  `known-issues-f04-part2.md` §p2-q2 round 2): the order (AC3 here); whether a chapter's regeneration re-solves its
  unchanged MCQs and numericals (recommended: no, AC34 re-runs only when its MCQ or QnA part is regenerated); a
  regenerated previewed part is no longer previewed and is checked like any part (feature-04 AC7, X9). A folded
  Medium is marked so in that list; one not folded stays there with a line why on this card.
- [x] AC5 — A regression check: the reproduction, re-read against the edited file, gives a cap at or above the calls
  a correct run makes; and a run that skips the worksheet's re-check is named as breaking AC37.
- [x] AC6 — Every file stays within 300 lines with its INDEX; `specs/INDEX.md` counts are corrected.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## The fix, checked

All in `specs/features/feature-04-validator-book-wide.md` (2026-12-30), decided as D18. One rule, stated once in AC38:
a check's cap is u + R, u its units, R every regeneration, whatever check caused it, of a part it watches, made after
the check first ran on that part's unit, counted as often as made (at most 2 per part, feature-04 AC18).

AC2, each count checked:

| Count | Before | Now |
|---|---|---|
| AC31's r | the contents page's regenerations; agreed with the rule | R of the contents page; cap at most 1 + 2 = 3; AC31's calls line says "after it" |
| AC32's g | chapter regenerations after the check first ran; agreed | R of the chapter; calls line adds "on it" |
| AC33's g | chapter regenerations only, while AC33 fails and re-checks extras: **the defect** | R of the chapter and each extra, whichever check failed it; calls line written out, no longer "as AC32" |
| AC34's h | MCQ and QnA regenerations; silent on a chapter regeneration (M3) and on one call per item (L9) | R of the MCQ and QnA parts; a chapter regeneration re-solves nothing; one call per chapter, all its items |
| Paid check | "one call per check per changed part": 1 or 2 AC33 calls for a chapter and its worksheet (L10) | R = 0, one call per check per unit holding a changed part: 1 AC33 call |
| u in an order's version | "not a previewed chapter 1"; silent on a regenerated previewed part (M4) | a unit counts unless all its watched parts are previewed and none regenerated |

AC3, the cases recomputed under AC31 → AC32 → AC33 → AC34 (AC38 (i) to (iv); 10 chapters, each with MCQs):
(i) round 1's chapter 7, regenerated twice by AC32: AC31 1, AC32 12, AC33 10 (was 12: AC33 now first runs after AC32
ends), AC34 10. (ii) the reproduction: AC33 11 (cap 10 + 1), AC32 10, AC34 10. (iii) AC34 fails chapter 5's QnA once:
AC34 11, AC33 11, AC32 10. (iv) contents and chapter 1 previewed, chapter 1's MCQs regenerated by a free check: AC31 0,
AC32 9, AC33 10, AC34 10.

AC4: Mediums 2, 3 and 4 folded (the rules' run-order bullet, AC34's calls line, the rules' previewed bullet, D18); Lows
9 and 10 fixed by AC2's rule. Each marked in `known-issues-f04-part2.md` §p2-q2 round 2; Mediums 5-7 and Low 8 stay.

AC5, regression: the reproduction re-read against the edited AC38 gives AC33 a cap of n + R = 10 + 1 = 11, equal to
the 11 calls a correct run makes (10 first runs and the worksheet's re-check). A run that skips the re-check makes 10
calls and delivers a worksheet AC33 never passed: AC38 case (ii) names it as breaking AC37.

AC6: feature-04-validator-book-wide.md 197 lines (199 after round 1's folds), known-issues-f04-part2.md 49, each with its INDEX; `specs/INDEX.md`
rows 04b corrected (175 → 197, 43 → 49). feature-04-validator.md, feature-03-generation.md, known-issues-f04.md and
known-issues-f03.md are unchanged.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role (the author is a general-purpose agent working as spec-writer) |
| `projects/ebook-generator/specs/features/feature-04-validator-book-wide.md` AC31 to AC38, D16, D17 | the defect |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §A (AC7), §D (AC18) | parts, regeneration, X9 |
| `projects/ebook-generator/specs/features/known-issues-f04-part2.md` §p2-q2 round 2 | Mediums 2-4 to fold |
| `projects/ebook-generator/board/done/p2-q2-book-wide-checks.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Round 2's Mediums 5-7 and Lows 8-10 → `known-issues-f04-part2.md`; SPEC and GLOSSARY terms (round 1 M8) → there too.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-30, 2 items fixed: AC31's cap read
  1 + R even where a previewed contents page makes u = 0 (now "at most 1 + 2 = 3"); D18 did not say it narrows D17.

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: a general-purpose agent with the `spec-writer` role, Opus 5.5 at `high`.
- Round 1: PASS, 2026-12-30 (`reviewer-spec`, Opus 5.5 `high`, not a grader of `p2-q2-book-wide-checks`), verbatim:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | specs/features/feature-04-validator-book-wide.md:127-129 (AC38, paid check), :184 (D18 "one call per unit with a changed part") vs :58-59, :98-99 | The paid check's u is "the units holding a part changed". Everywhere else the one rule uses the parts a check *watches*: for previewed units, for R, and for "a regeneration of the chapter alone re-solves nothing". AC34's unit is "each chapter with MCQs or numericals", and AC33's "each chapter with its extras" uses "with" to mean the unit includes the chapter. Read that way, an edit to the chapter text alone puts that chapter's unit into AC34's u. So the paid check does not quite use the single rule that AC2 of this card claims. | A user edits only chapter 3's text, then pays for a check with AI. Build A reads "holding" and makes 1 solver call, and may report a key finding. Build B reads "watched", following D18's re-solve rule, and makes 0 calls. A test that computes AC34's cap as 0 fails build A. This is the same kind of split as round 2's Low 10, now for AC34 instead of AC33. |
| 2 | Low | specs/features/feature-04-validator-book-wide.md:129 vs :135-137 | The worked cases are introduced as "10 chapters, none previewed", but case (iv) has the contents and chapter 1 previewed. | A tester who sets up the header's book once for all four cases gets AC31 1 and AC32 10 for case (iv), not 0 and 9. |
| 3 | Low | specs/features/feature-04-validator-book-wide.md:136 (case (iv): "regenerated by a free check (feature-04 AC10, X9)") | Chapter 1's MCQs already passed AC10 in the preview (feature-04 AC6) and have not changed. AC10 is deterministic, so it cannot fail them in the order's version. | Nobody can reach case (iv) through AC10 in a real run. A test has to inject the regeneration, or a reader may conclude the case cannot happen. AC15 (a character that will not show) on the MCQ page would be a trigger that can actually fire. |
| 4 | Low | specs/features/feature-04-validator.md:22 (INDEX) | That INDEX entry still says the book-wide file holds "D14 to D17". It now holds D18 as well (book-wide file :17, :24). The card counts feature-04-validator.md as unchanged. | A planner who goes by feature-04's INDEX does not learn that D18 exists or that it narrows D17. |

Notes:
- Single rule u + R consistent across AC31-AC34 and AC38; the paid check is the one exception (#1). Run order stated and matches D18.
- Cases recomputed: (i) 1/12/10/10; (ii) AC33 11; (iii) AC34 11, AC33 11; (iv) 0/9/10/10. All agree.
- Reproduction cap 11 against 11 calls. Mediums 2-4 folded and marked in known-issues-f04-part2.
- 197 and 49 lines, INDEX present, no TBD; specs/INDEX.md counts right.
````

  Folded, all four, as a coordinator exception to rule 6 (2026-12-30: recommended option, owner-delegated), in
  `feature-04-validator-book-wide.md` unless named: M1, the paid check's u counts units with a part the check *watches*
  changed (AC38, D18; chapter 3 and its worksheet: one AC32, one AC33, no AC34 call); L2, the worked cases' header
  covers (i) to (iii) and case (iv) states its own setup; L3, case (iv)'s trigger is AC15, a character chapter 1's MCQ
  page cannot show; L4, `feature-04-validator.md`'s INDEX says "D14 to D18" (still 300 lines). None is listed in
  `known-issues-f04-part2.md`; its Status line's paid-check wording now says "a changed part it watches".
- Round 2: not needed.
- Closure: Passed (round 1 `VERDICT: PASS`, its Medium and three Lows folded by the author on the coordinator's word),
  2026-12-30. Lines: feature-04-validator-book-wide.md 199, feature-04-validator.md 300, known-issues-f04-part2.md 49.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: created by split.sh from p2-q2-book-wide-checks round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2026-12-30 spec-writer (s-Prashants-MacBook-Pro-ab3cb2d4): D18 recorded (owner-delegated, recommended option); AC38's
  one counting rule (u + R per check, watched parts), the run order AC31 → AC32 → AC33 → AC34, cases (i)-(iv); Mediums
  2-4 folded, Lows 9-10 fixed; AC1-AC6 met (§The fix, checked). Released for round 1.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). D18: one counting rule (u + R), run order, cases (i)-(iv); Mediums 2-4 folded; ready for round 1
- 2026-12-30 spec-writer (s-Prashants-MacBook-Pro-ab3cb2d4): round 1 PASS recorded verbatim; M1, L2-L4 folded; closure line.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: released to done/. round 1 PASS; folds
