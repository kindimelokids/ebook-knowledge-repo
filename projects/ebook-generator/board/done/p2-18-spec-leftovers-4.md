---
id: p2-18-spec-leftovers-4
title: "SPEC.md: the Medium and Low findings of p2-17 round 1, before any feature file"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-17-spec-leftovers-3]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T08:14:46+0530
branch: 
severity: Medium
source: review of p2-17-spec-leftovers-3 rounds 1 and 2, 2026-12-22
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-18-spec-leftovers-4 — SPEC.md: the Medium and Low findings of p2-17 round 1, before any feature file

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Close the Medium and Low findings of `p2-17`'s round 1 before any feature card is claimed.

## Acceptance criteria

- [x] AC1 (2) — R43 says what Phase 4 does when too few of a pair's harder chapters score 2 or less (ask the
      owner if it is a choice), so no pair's fail bound is empty.
- [x] AC2 (3) — F11 and N4 say the admin view lists orders and fixes older than 30 minutes that have not yet
      ended.
- [x] AC3 (4) — F7 and R38 agree on when a failed rewrite's or check's credits return: when its attempts are
      used up, and at the latest at 30 minutes.
- [x] AC4 (5) — F10 and R41 say what a failed fix returns when the part fixed was changed by more than one
      rewrite in its window (ask the owner if it is a choice).
- [x] AC5 (p2-17 round 2: 1) — `factory/agents/reviewer-spec.md` loads `specs/TRACEABILITY.md` when it exists.
- [x] AC6 (p2-17 round 2: 2) — HANDOFF's decisions point to `specs/TRACEABILITY.md` for R19 and R24.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SPEC.md`, `specs/TRACEABILITY.md` | the findings' lines |
| `board/done/p2-17-spec-leftovers-3.md` | the findings |

## Out of scope

- The feature files themselves.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

Owner asked 2026-12-22 (2 questions): R41 and R43 in `specs/TRACEABILITY.md`.

| AC | Change | Checked by |
|---|---|---|
| 1 | Owner: where fewer than 5 harder chapters score 2 or less, harder ones are written until 5 do (Left to Phase 4, R43) | Read the row and R43 |
| 2 | F11 and N4: orders and fixes "not yet ended after 30 minutes" | `grep 'older than 30'` finds nothing |
| 3 | F7 and R38: credits return when the attempts are used up, at the latest at 30 minutes | Read F7, R38, R42 |
| 4 | Owner: a failed fix returns the credits of every rewrite it covered (F10, R41) | Read F10, R41 |
| 5 | `reviewer-spec.md` loads `specs/TRACEABILITY.md` when it exists | Read "What you load" |
| 6 | HANDOFF's decisions point to `specs/TRACEABILITY.md` for R19 and R24 | Read the two rows |


- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | specs/SPEC.md:86 (F3), 147-148 (F9, R22), 164-165 (F10) | Returned credits that came from a plan's allowance after it has reset | F3 keeps them, F9 drops them |
| 2 | Medium | specs/SPEC.md:71-72 (F2), R15 | Whether the paid book keeps the free preview; how many free previews | Different chapter 1, or unlimited free AI spend |
| 3 | Medium | specs/SPEC.md:68 (F2) | "How much did you learn" check defined nowhere | F2 and F5 define it differently |
| 4 | Medium | specs/SPEC.md:124-125 (F7), 157-160 (F10), R41 | What one "rewrite with AI" acts on | A whole-book rewrite opens a whole-book fix window |
| 5 | Medium | specs/SPEC.md:60-62 (F1), 153-154 (F9), R14 | Account deletion with an active plan or running order, fix or refund | The mandate keeps charging; a refund has no account |
| 6 | Low | specs/SPEC.md:95, 97 (F4) vs 83-84 (F3) | Part regenerations per attempt, and whether they count as retries | Refund after 3 part regenerations, or unlimited regeneration |
| 7 | Low | specs/SPEC.md:132 (F7) vs glossary 257 | F7's "fails" omits a version that did not pass the validator | A failing rewrite is delivered |
| 8 | Low | specs/SPEC.md:238, R43 | No rule when fewer than 5 at-level chapters score 4 or more | Limits rest on hard samples alone |
| 9 | Low | specs/SPEC.md:165-166 (F10), R41 | Whether a rewrite whose own window has ended counts in "every rewrite the fix covered" | One or both rewrites' credits returned |

Notes: AC1-AC6 hold; no requirement credited to the owner reads as the author's; 263 and 58 lines, INDEX, no TBD. No gap is Critical or High; findings 1 and 5 cross parallel feature cards (F3/F9/F10, F1/F9) and are best settled once before them.
Not checked: the interview; a diff; cleanup.sh.
```
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed from round 1 of `p2-17` (1 Medium, 3 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 and AC6 added from round 2 of `p2-17` (2 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed; owner asked; all 6 criteria done. Next: review by `reviewer-spec`.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). evidence per criterion
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: round 1 PASS. The nine Medium and Low findings are `p2-19`. Closing.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 1 PASS
