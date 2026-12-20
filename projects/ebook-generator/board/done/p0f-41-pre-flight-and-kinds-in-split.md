---
id: p0f-41-pre-flight-and-kinds-in-split
title: Pre-flight and kinds where a card is split
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-40 round 1, 2026-12-20 (findings 4 to 9, 11)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T14:58:23+0530
branch: 
created: 2026-12-20
review_round: 1
---

# p0f-41 — Pre-flight and kinds where a card is split

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What round 1 of `p0f-40` left over.

## Acceptance criteria

- [x] AC1 — `review-loop.md#pre-flight`, `fix-card.md` and the line that `split.sh` writes ask for every checklist that applies, as `task-card.md` does.
- [x] AC2 — A fix card names the reviewer of what it changes: `split.sh` tells the author to check the reviewer it copied.
- [x] AC3 — The rule for cards of two kinds always gives one reviewer.
- [x] AC4 — AC5 of `p1-08` can be judged with the load list of `reviewer-research`.
- [x] AC5 — The kind table on `p0f-18` is right for `p0h-01`.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/split.sh` | the cards it writes, the steps it prints |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |
| `factory/standards/review-loop.md` | §Pre-flight |
| `factory/standards/definition-of-done.md` | §Which gate applies |
| `factory/templates/fix-card.md`, `factory/agents/reviewer-research.md` | the lines to change |
| `projects/ebook-generator/board/done/p0f-18-*.md` | the kind table |

## Out of scope

- Pre-flight lines of closed cards stay as they are.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `review-loop.md`, `fix-card.md` and both cards that `split.sh` writes ask for every checklist that applies | `tests/board-scripts.sh` "41 AC1", which fails on the script before. Walked `reviewer-code` and the document checklist of `reviewer-spec` |
| 2 | The steps that `split.sh` prints say that the reviewer was copied and where to look up the right one | "41 AC2", which fails on the script before |
| 3 | If two reviewers are left, the one that comes first in the table | Read the rule for a schema with a script, two documents, and a document with app code: one answer each |
| 4 | `board/HANDOFF.md` is in the list for an index card that updates it | AC5 of `p1-08` |
| 5 | `p0h-01` moved to "Both", dated | AC6 of that card. Searched `factory/` and the board for "pre-flight" and "Checked against" |

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-20, independent `reviewer-code` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | split.sh:54-58, 148, 261 | The copied reviewer stands in two places of the new card, the Pre-flight line and "Reviewer agent:". The printed step says to name the right one, and also to leave the Pre-flight line alone | Split a `reviewer-code` card whose finding is about a guide and follow step 1: Review says `reviewer-spec`, Pre-flight still says `reviewer-code.md`, and `release.sh` accepts it |
| 2 | Medium | tests/board-scripts.sh:419 | The same change to the `risk-` card (split.sh:148) has no check | With line 148 alone reverted the suite still passes |
| 3 | Medium | this card, Pre-flight | It delivers a script and documents, but the line names one checklist | Reads as half checked; only the evidence for AC1 names the other |
| 4 | Low | definition-of-done.md:87-88 | "The one that comes first in the table" can mean the reviewer's name or the row of the part | A schema with app code: `code` by name, `architecture` by row |
| 5 | Low | review-loop.md:152-160; fix-card.md:14-16, 92 | Neither says that the reviewer is copied from the parent and has to be checked | A card filled in later from the template keeps the wrong reviewer |

Notes: AC1 to AC5 hold. Board suite 359 ok, 0 failures; identity 67 ok; dry run 0 unexpected; gate records agree. With the old `split.sh` exactly the two new checks fail.
```

- Round 2: pending (must be a **fresh** reviewer)

Findings 1, 2, 4 and 5 are carried by `p0f-44-rare-board-and-cleanup-cases`. Finding 3 is about this card only and stays as recorded.

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 5 criteria. Next: independent review by `reviewer-code`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
