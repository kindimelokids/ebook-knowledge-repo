---
id: p2-01-spec.f1-unticked-sensitive-wait
title: "What happens to an unticked book judged sensitive when the user does not answer"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: p2-01-spec
depth: 1
source: review of p2-01-spec round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T00:53:17+0530
branch: 
review_round: 1
review_lines: 1
---

# p2-01-spec.f1-unticked-sensitive-wait — fix surviving finding: unticked-sensitive-wait

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p2-01-spec`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | specs/SPEC.md:175 (C6), 233 (R24), 92-93 (F4) vs 158 (N2), 160 (N4), 77-80 (F3) | The AI check "stops an unticked book it judges sensitive until the user ticks or confirms", with no time limit and nothing for a user who never answers; N2 and N4 promise every order ends within 30 minutes; a tick after rendering adds a page and can break N3 | An unticked diabetes book is flagged at minute 12 while the user is away; at minute 30 N4 wants it ended and C6 says it is stopped; p2-04 and p2-05 choose different outcomes |

## Reproduction

Read together, in `specs/SPEC.md`: C6, R24 and F4's failure mode (the book is stopped until the user acts),
F3 step 2 (the user may leave), N2 and N4 (every order ends within 30 minutes), N3 (N to N+2 pages).

Observed 2026-12-22: no line says what happens to a stopped book when the user has not answered by minute 30,
nor how a tick after rendering keeps the page count within N+2.

## Acceptance criteria

- [x] AC1 — SPEC.md says what happens to an unticked book the AI judges sensitive, when the user answers and when
      they do not by the 30-minute mark, as the owner decides (asked with `spec-interview`); C6, R24, F3, F4, N2, N4
      and N7 agree with it.
- [x] AC2 — Adding the disclaimer page keeps the book within N to N+2 pages (N3), or SPEC.md says how the page
      is counted.
- [x] AC3 — The class: every other place in SPEC.md where a flow waits for the user (payment, the free outline,
      the 7-day fix) is checked against N2 and N4, and the result is recorded on this card.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/SPEC.md` | the defect |
| `factory/skills/spec-interview/SKILL.md` | the owner decides |
| `projects/ebook-generator/board/done/p2-01-spec.md` | the parent's round-2 verdict |

## Leftovers

The Medium is AC15 of `p2-14-spec-leftovers`.

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | Owner asked (2026-12-22, `AskUserQuestion`): "Ask at order time". F2: an unticked topic the order-time check judges sensitive must be ticked or confirmed before paying, recorded with the order. F4: the judge's finding on content is recorded and never stops the book. C6, R24, N4 ("no step after acceptance waits for the user"), N7 and HANDOFF's decision row agree | `grep -nE 'stops|until the user'` finds no wait after acceptance; C6, R24, F2, F4, N4, N7 read together |
| 2 | F5: the disclaimer page counts toward the N to N+2 pages; since the tick is known at order time, the page is in the layout from the start | Read F5 against N3 |
| 3 | Other waits checked against N2 and N4. Payment: before acceptance, and N2 now runs from the accepted (paid) order. Free outline and chapter 1: before payment, so outside N2; its own time is not stated. 7-day fix: a regeneration after delivery; no time is stated. Both added to `p2-14` as AC14 | `grep -nE 'free|outline|fix'` over SPEC.md |


- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, independent `reviewer-spec` agent (graded neither round of `p2-01`)

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | specs/SPEC.md:95-97 | F4's reason "the user already confirmed at order time (R24)" is false when the topic check did not flag the topic; the behaviour (not stopped, judgement recorded) is clear | "Healthy lunchboxes for kids" passes the topic check; the judge flags a diabetic-diet chapter; the book ships with no disclaimer, no confirmation and no message; feature-04 may look up a confirmation that does not exist |

Notes: the finding is gone: no step after a paid order waits for the user (C6, R24, F2-F5, N2-N4, N7 read together); the disclaimer page counts toward N to N+2; AC3's account of the other waits is accurate. p2-14 AC13 is now partly answered by R24 (order time only); p2-14 AC1's 3 retries must fit N4.
Not checked: the interview; the HANDOFF row's earlier text; no research cited.
```
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p2-01-spec round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed; owner answered; SPEC.md fixed; evidence recorded. Next: independent review by `reviewer-spec`, a reviewer who graded neither round of `p2-01`.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). evidence per criterion
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: round 1 PASS (0 Critical/High). Its Medium is AC15 of `p2-14`. Closing.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 1 PASS
