---
id: p2-17-spec-leftovers-3
title: "SPEC.md: the Medium and Low findings of p2-16 round 1, before any feature file"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-16-spec-leftovers-2]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T02:10:33+0530
branch: 
severity: Medium
source: review of p2-16-spec-leftovers-2 rounds 1 and 2, 2026-12-22
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p2-17-spec-leftovers-3 — SPEC.md: the Medium and Low findings of p2-16 round 1, before any feature file

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Close the Medium and Low findings of `p2-16`'s round 1 before any feature card is claimed.

## Acceptance criteria

- [x] AC1 (2; partly done by `p2-16`'s fix: grade the current R40) — R40 agrees with F3 and N4 on when a refund is issued (at once when an order or fix finally
      fails, and always within 24 hours of the order or fix request).
- [x] AC2 (3) — N2's rewrite and check target is for a first attempt; N4's 5-minute notice covers checks too;
      N4's forced failures include a check with AI.
- [x] AC3 (4) — F11's admin view lists overdue fixes as well as orders, as N4's verification needs.
- [x] AC4 (5) — R43 says where chapters scored 2 or less come from (for example, written on purpose for a
      harder level), so the "90% fail" bound cannot be empty (ask the owner if it is a choice).
- [x] AC5 (6) — F10 says what a failed fix returns when the book's and a rewrite's windows overlap, and what a
      fix through a rewrite's window may regenerate; the glossary's "Fix" agrees (ask).
- [x] AC6 (8) — `factory/agents/spec-writer.md`, `factory/skills/spec-interview/SKILL.md` and
      `factory/templates/spec.md` allow the traceability table in its own file, as `specs/TRACEABILITY.md` is.
- [x] AC7 (9) — HANDOFF's Phase 2 gate cell matches the board.
- [x] AC8 (p2-16 round 2: 1) — The refund-time message does not promise one provider's figure: it tells the
      user the time the chosen provider publishes, with Razorpay's (C6.1) as the researched case, and Phase 4
      confirms it for each provider chosen.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SPEC.md`, `specs/TRACEABILITY.md` | the findings' lines |
| `board/done/p2-16-spec-leftovers-2.md` | the findings |

## Out of scope

- The feature files themselves.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

Owner asked 2026-12-22 (2 questions): R41 and R43 in `specs/TRACEABILITY.md`.

| AC | Change | Checked by |
|---|---|---|
| 1 | R40 and F3: a refund is issued at once when an order or fix finally fails, so within N4's 24 hours | Read F3, N4, R40 |
| 2 | N2: a rewrite or check that passes on its first attempt within 5 minutes; N4: the 5-minute notice covers checks; forced failures include a check | Read N2, N4 |
| 3 | F11 lists orders and fixes older than 30 minutes | Read F11 |
| 4 | R43 and Left to Phase 4: 5 chapters per pair written for the next level up supply the chapters scored 2 or less; expert, with none above, by the pass rule only | Read R43 and the row |
| 5 | F10's Steps and failure modes, R41 and the glossary's "Fix": within the book's 7 days a fix covers the whole book and an unfixable one returns its price; after them only a rewritten part, returning that rewrite's credits | Read F10, R41, glossary |
| 6 | `spec-writer.md`, the `spec-interview` skill and `templates/spec.md` allow the table in `specs/TRACEABILITY.md` | Read the three |
| 7 | HANDOFF's Phase 2 gate cell matches the board | Read HANDOFF |
| 8 | F3 tells the user the bank time "as the payment provider publishes it"; R40 gives Razorpay's 12 working days as the researched case; Left to Phase 4 has each provider's refund time | Read F3, R40, Left to Phase 4 |

Pre-flight fix: the decision that expert's limits are bounded by the pass rule only (there is no harder level
to write up to) is stated in R43 rather than left implicit.


- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, independent `reviewer-spec` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | specs/TRACEABILITY.md:58 (R43); specs/SPEC.md:238; card AC4 | "Expert, by the pass rule only" was the author's decision, cited as the owner's; it has more than one real answer and leaves expert's fail bound empty, against AC4 and R31 | Loose expert limits; a user's edit into 80-word sentences in a reference book gets no warning, an outcome the owner never chose |
| 2 | Medium | specs/SPEC.md:238; R43 | Chapters written a level up are not guaranteed to score 2 or less; no minimum or fallback | Adult-Tamil gets loose limits when no chapter scores 2 or less |
| 3 | Low | specs/SPEC.md:171 (F11), 209 (N4) | "Orders and fixes older than 30 minutes" does not say "not yet ended" | The list holds every delivered order; N4's check proves nothing |
| 4 | Low | specs/SPEC.md:132-134 (F7) vs R38 | F7 returns credits "if not done by 30 minutes"; R38 when the attempts are used up | Credits back at minute 10 or 30 |
| 5 | Low | specs/SPEC.md:165-166 (F10); R41 | "That rewrite's credits" assumes one rewrite | A failed fix covering two rewrites: one or both returned |

Notes: AC1-AC3 and AC5-AC8 hold; 263 and 58 lines, INDEX, no TBD. Not checked: the interview; a diff; cleanup.sh; Razorpay's pages.
```
**Fixes before round 2**

Finding 1 needed the owner: asked 2026-12-22 (1 question), "too-dense samples".

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High | Yes: R43 said expert was bounded "by the pass rule only", the author's decision cited as the owner's | Owner chose: Phase 4 writes 5 chapters per language over-dense on purpose for expert, which the judge must score 2 or less, so expert gets a real fail bound. Left to Phase 4 and R43 say so; R43 now cites three owner answers, all asked | Read R43 and the Left to Phase 4 row; `grep 'pass rule only'` finds nothing |

Findings 2 to 5 (Medium and Low) are filed as `p2-18-spec-leftovers-4`, before the feature cards.

- Round 2: 2026-12-22, independent `reviewer-spec` agent (fresh)

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Low | factory/agents/reviewer-spec.md "What you load" | Names specs/SPEC.md but not specs/TRACEABILITY.md | A spec reviewer cannot check every requirement's source |
| 2 | Low | board/HANDOFF.md:95-96 | "Recorded in" still says SPEC.md R24 and R19, which now live in TRACEABILITY.md | A reader opens SPEC.md and finds only the id |

Notes: round 1's High is gone: expert's readability rule is the owner's answer ("too-dense samples") and gives expert a fail bound; R43, the Left to Phase 4 row, R31, N6 and F4 agree; no other requirement reads as the author's decision. AC1-AC8 hold; 263 and 58 lines, INDEX, no TBD; the three factory files agree.
Not checked: the interview; a diff; cleanup.sh.
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed from round 1 of `p2-16` (findings 2 to 6, 8, 9; finding 7 was fixed with 1).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC8 added from round 2 of `p2-16`; AC1 noted as partly done.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed; owner asked; all 8 criteria done. Next: review by `reviewer-spec`.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). evidence per criterion
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (1 High): I had decided expert's rule myself. Owner asked; fixed. Mediums and Lows are `p2-18`.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round 2: the High fix
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS. Lows are AC5 and AC6 of `p2-18`. Closing.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 PASS
