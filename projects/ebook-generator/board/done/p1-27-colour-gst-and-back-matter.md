---
id: p1-27-colour-gst-and-back-matter
title: Interior colour rules, GST in the 0% offer, and back matter in the brief
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-19-correct-book-design, p1-23-correct-payments]
repo: knowledge-repo
severity: Medium
source: review of p1-19-correct-book-design and p1-23-correct-payments round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T05:10:43+0530
branch: 
created: 2026-12-21
review_round: 1
review_lines: 1
---

# p1-27-colour-gst-and-back-matter — Interior colour rules, GST in the 0% offer, and back matter in the brief

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Three Medium findings of the reviews of `p1-19` and `p1-23`. Do this **before `p1-08`**, which copies
verdicts and the answers in brief.

## Acceptance criteria

- [x] AC1 — `book-design` C6.5 names every colour rule that IngramSpark's page gives for interiors: 100% black
      for text of 24 pt or below, greyscale images in a black-and-white book, no "registration" black, spot
      colours converted to CMYK. It no longer says "only".
- [x] AC2 — `payments-india` C2.2 says that GST is worked out on the standard 2% fee during the 0% offer.
- [x] AC3 — The answer to question 3 in `book-design.md` agrees with C5.2 and C5.4: contributors and
      illustration credits are in the back matter, and the author bio is said to be KDP's, not the guide's.
- [x] AC4 — A fresh `research-verifier`, not run by the session that made the change, checked C6.5 and C2.2,
      and their rows and the counts in the row files and `verification-log.md` match.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | how claims are written and verified |
| `research/book-design.md` (answers in brief, C5, C6) | AC1, AC3 |
| `research/payments-india.md` (C2) | AC2 |
| `research/verification-book-design.md`, `research/verification-payments-india.md`, `research/verification-log.md` | AC4 |

## Out of scope

- Any other claim.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-21, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | C6.5 names the four interior colour rules and no longer says "only" | IngramSpark's page, read in full |
| 2 | C2.2 says that GST at 18% is worked out on the standard 2% fee | The offer's conditions on Razorpay's pricing blog |
| 3 | The answer to question 3 lists contributors and illustration credits, and gives the author bio as KDP's (C5.4) | C5.2 and C5.4 side by side |
| 4 | Fresh verifiers `book-design-C6-r4` and `payments-india-C2-r4`, run by the session `s-Prashants-MacBook-Pro-2bf63931` under `p1-26`: both `CONFIRMED` | The rows, and the counts in both row files and the log, counted again: 38 / 15 / 0 / 1 and 41 / 9 / 0 / 0 |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Low | research/book-design.md:24 | The answer to question 3 lists "illustration credits" without C5.2's condition "(if not in captions or elsewhere)", and its one citation "(C5.2)" follows the front matter too, which comes from C5.1 | An illustration-credits page is added to every book; someone checking the front-matter order looks in C5.2 |

Notes: all four criteria hold. IngramSpark's page has five colour rules for interiors and C6.5 names all five; C2.2 matches the blog's "calculated on the standard 2% rate". Rows r4 for both, by the session that changed neither; counted 38 / 15 / 0 / 1 and 41 / 9 / 0 / 0, as the row files and the log say.
Not checked: the commit itself (no git history in the copy); what the verifiers were given, beyond the log.
```

Leftovers: finding 1 is AC6 of `p1-08-research-index`, which reads the answers in brief anyway.
- Round 2: pending

## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: filed from round 1 of `p1-19` and `p1-23`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: renumbered from p1-26, which `p1-26-verification-notes` had taken a minute before. AC1 overlaps that card's AC1: the claim is reworded here, and the fresh check of it closes both.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: made the three changes; the check was run by the session `s-Prashants-MacBook-Pro-2bf63931`. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
