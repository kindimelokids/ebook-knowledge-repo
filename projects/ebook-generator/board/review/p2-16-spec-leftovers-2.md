---
id: p2-16-spec-leftovers-2
title: "SPEC.md: the Medium and Low findings of p2-14 round 1, before any feature file"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-14-spec-leftovers]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T01:20:31+0530
branch: 
severity: Medium
source: review of p2-14-spec-leftovers rounds 1 and 2, 2026-12-22
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-16-spec-leftovers-2 — SPEC.md: the Medium and Low findings of p2-14 round 1, before any feature file

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Close the Medium and Low findings of `p2-14`'s round 1 before any feature card is claimed, since three of them
change what the feature writers load or trace to.

## Acceptance criteria

- [x] AC1 (2) — N4, F3 and F10 say whether "refunded within 24 hours" means the refund is issued or the money
      has arrived, consistent with `payments-india` C6.1's refund times.
- [x] AC2 (3) — C7's Source no longer cites `payments-india` C5.1 (one provider's retry schedule), and `p2-10`
      no longer loads it.
- [x] AC3 (4) — The free readability check's limits have a rule that bounds them from both sides (not only "lax
      enough"), and the samples it is set from cover every reader level and language, or SPEC.md says how the
      unmeasured pairs are set (ask the owner if it is a choice).
- [x] AC4 (5) — `p2-06` (feature 05, book types) loads the template research (`book-design` C3.3, C5, C8, C9)
      and C7.2.
- [x] AC5 (6) — C6 states R36: the AI judge adds the page to an unticked book it finds sensitive.
- [x] AC6 (7) — HANDOFF's board snapshot lists `p2-01-spec` and its fix card in its done row.
- [x] AC7 (p2-14 round 2: 1) — N2's fix target and N4 agree with R39: a fix that needs more attempts is held
      to 24 hours, and that limit has a verification.
- [x] AC8 (p2-14 round 2: 2) — The glossary's "Attempt" covers "check with AI", and SPEC.md says what a failed
      check is (it could not run), as opposed to a check that reports problems.
- [x] AC9 (p2-14 round 2: 4) — F10 says whether a version made by "rewrite with AI" restarts the 7 days (ask).
- [x] AC10 (p2-14 round 2: 5) — A rewrite or check with AI has a time after which an attempt counts as failed,
      and the user is told (ask).
- [x] AC11 — SPEC.md stays within 300 lines; if these changes push it over, move a section (such as
      Traceability) into its own file under `specs/` with its own INDEX, and link it.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SPEC.md` | the findings' lines |
| `research/payments-india.md` C5.1, C6.1; `research/book-design.md` C3.3, C5, C7.2, C8, C9 | the sources |
| `board/done/p2-14-spec-leftovers.md` | the findings |

## Out of scope

- The feature files themselves.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

Owner asked 2026-12-22 (4 questions): R40 to R43 in `specs/TRACEABILITY.md`.

| AC | Change | Checked by |
|---|---|---|
| 1 | A refund is "issued" within 24 hours and the user is told the bank may take up to 2 weeks; credits return at once (F3, F10, N4, R32, R40) | `grep -n 'refund'` over SPEC.md |
| 2 | C7's Source no longer cites C5.1; `p2-10` no longer loads it | `grep -n C5.1` over SPEC.md and p2-10 |
| 3 | Left to Phase 4: limits from 5 sample chapters for each of the 36 level-language pairs; 90% of chapters scored 4+ pass and 90% scored 2 or less fail, so bounded both ways (R43) | Read the row |
| 4 | `p2-06` loads `book-design` C3.3, C5, C6.1, C7.2, C8, C9 | Read its load list |
| 5 | C6 states R36 | Read C6 |
| 6 | HANDOFF's done row lists `p2-01-spec`, its fix card and `p2-14` | Read the row |
| 7 | N2's fix target is for a first-attempt fix; N4 now holds orders and fixes to 24 hours, with a forced fix failure in Phase 7 (R39) | Read N2, N4, F10 |
| 8 | "Attempt" covers a check with AI; a failed attempt is one that could not finish (or a generated version that did not pass); a check that reports problems has not failed (F7, glossary) | Read F7 and the glossary |
| 9 | A part rewritten with AI has its own 7-day window; its failed fix returns that rewrite's credits (F10, R41) | Read F10 |
| 10 | A rewrite or check: 5 minutes, "taking longer" after 5, credits back if not done by 30 (F7, N2, N4, R42) | Read F7, N2, N4 |
| 11 | Traceability moved to `specs/TRACEABILITY.md` (own INDEX, linked from SPEC.md's Traceability section and `specs/INDEX.md`); feature cards load it | `wc -l` both files; `cleanup.sh` no drift |

Pre-flight fix: N4's name became "Nothing left hanging", since it now covers fixes and rewrites too.


- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed from round 1 of `p2-14` (5 Medium, 1 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC7 to AC11 added from round 2 of `p2-14` (4 Medium; SPEC.md is at 298 lines).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed; owner asked; all 11 criteria done. Next: review by `reviewer-spec`.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). evidence per criterion
