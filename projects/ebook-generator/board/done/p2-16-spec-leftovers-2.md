---
id: p2-16-spec-leftovers-2
title: "SPEC.md: the Medium and Low findings of p2-14 round 1, before any feature file"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-14-spec-leftovers]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T01:20:31+0530
branch: 
severity: Medium
source: review of p2-14-spec-leftovers rounds 1 and 2, 2026-12-22
created: 2026-12-22
review_round: 2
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
- Round 1: 2026-12-22, independent `reviewer-spec` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | specs/SPEC.md:87 (F3), 164 (F10); specs/TRACEABILITY.md:55 (R40) vs research/payments-india.md:105 (C6.1) | Users are told the bank may take "up to 2 weeks", citing C6.1, which says 3-5 working days then 5-7 more: up to 12 working days | A buyer told 14 days sees the money after about 18 |
| 2 | Medium | TRACEABILITY.md:55 (R40) vs SPEC.md:208 (N4), 85-87 (F3) | R40 says "within 24 hours of the order or fix failing"; F3 and N4 say issued at once, within 24 hours of the order | Feature-10 allows up to 47 hours after the order |
| 3 | Medium | SPEC.md:206 (N2), 208 (N4) vs 131-134 (F7), R42 | N2's 5 minutes lacks "first attempt"; N4's notice omits the check; no forced check failure | A retried rewrite at 8 minutes fails N2 |
| 4 | Medium | SPEC.md:171 (F11) vs 208 (N4) | N4's verification lists overdue fixes in the admin view; F11 lists only orders | Nothing for N4 to read |
| 5 | Medium | SPEC.md:236; R43 | Nothing says where chapters scored 2 or less come from | The "90% fail" clause is empty; lax limits pass |
| 6 | Medium | SPEC.md:157-165 (F10), 256 (Fix) | Overlapping windows: what a failed fix of a version with both rewritten and original parts returns; Steps say "the book"; glossary "Fix" says only 7 days | Day-5 whole-book fix returns only rewrite credits, or day-20 rewrite opens a whole-book fix |
| 7 | Medium | board/todo/p2-04-feature-03-generation.md:51 | F3 carries R40's bank-time message but p2-04 does not load C6.1 | Feature-03 cannot check the claim |
| 8 | Low | factory/agents/spec-writer.md:45,50; skills/spec-interview/SKILL.md:66; templates/spec.md:73-77 | These still put traceability inside SPEC.md | A later session splits the table |
| 9 | Low | board/HANDOFF.md:76 | Phase 2 gate cell says "p2-14 next" | Conflicting status |

Notes: AC2-AC11 hold. Not checked: the interview; wc and cleanup.sh; the Razorpay pages; a diff; eight feature cards beyond their load lists.
```
**Fixes before round 2**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High | Yes: F3 said "up to 2 weeks" and R40 cited C6.1, which gives 3-5 working days then 5-7: up to 12 working days. The owner chose "issued in 24 hours, and say the bank time"; the "2 weeks" was the question's rough figure, not the source's | F3 (and F10, "issued as in F3") now say "up to 12 working days"; R40 gives C6.1's split and separates what the owner chose (issued, bank time told) from what the research gives (the days) | `grep -n 'working days'` over SPEC.md and TRACEABILITY.md against payments-india.md:105 |

Findings 2 to 9 (Medium and Low) are filed as `p2-17-spec-leftovers-3`, before the feature cards. Finding 7
(p2-04 loads C6.1) was a one-line load-list change made with finding 1, since finding 1's check depends on it.

- Round 2: 2026-12-22, independent `reviewer-spec` agent (fresh)

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | specs/SPEC.md:87 (F3); TRACEABILITY.md:55 (R40) vs SPEC.md:232 | "Up to 12 working days" is Razorpay's figure (C6.1); the provider is left to Phase 4 and no Stripe refund time is researched | Phase 4 picks Stripe; users get a refund-time promise no source supports |
| 2 | Low | TRACEABILITY.md:55 vs p2-17 AC1 | The fix already changed R40's timing to "within N4's 24 hours", outside the High and not in the fixes table | p2-17's author looks for a mismatch that may be gone |

Notes: round 1's High is gone: every user-facing refund time agrees with C6.1 (CONFIRMED); R40 separates the owner's choice from the research. The fix went beyond the finding in two harmless places (p2-04 loads C6.1; R40's timing clause). AC1-AC11 hold; SPEC.md 261 and TRACEABILITY.md 58 lines, INDEX, no TBD.
Not checked: a diff; the interview; Razorpay's pages; cleanup.sh; most feature cards beyond their load lists.
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed from round 1 of `p2-14` (5 Medium, 1 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC7 to AC11 added from round 2 of `p2-14` (4 Medium; SPEC.md is at 298 lines).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed; owner asked; all 11 criteria done. Next: review by `reviewer-spec`.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). evidence per criterion
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (1 High): fixed from C6.1. Mediums and Lows are `p2-17`. Next: round 2, fresh reviewer.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round 2: the High fix
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS. The fixes table left out one change: R40's timing became "within N4's
  24 hours" (round 2 finding 2). Finding 1 is AC8 of `p2-17`. Closing.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 PASS
