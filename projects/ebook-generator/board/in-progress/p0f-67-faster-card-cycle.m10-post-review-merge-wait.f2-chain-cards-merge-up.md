---
id: p0f-67-faster-card-cycle.m10-post-review-merge-wait.f2-chain-cards-merge-up
title: Fix surviving finding — chain-cards-merge-up
phase: 0
agent: implementer
reviewer: reviewer-plan
status: in-progress
modules: [projects/ebook-generator/board/todo/p0f-67-faster-card-cycle.m11-merge-up-during-review.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-67-faster-card-cycle.m10-post-review-merge-wait
depth: 1
source: review of p0f-67-faster-card-cycle.m10-post-review-merge-wait round 2, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-6ecbcbef
claimed_at: 2026-12-31T02:49:52+0530
branch: 
---

# p0f-67-faster-card-cycle.m10-post-review-merge-wait.f2-chain-cards-merge-up — fix surviving finding: chain-cards-merge-up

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

Paste the reviewer's row and its concrete failure from `p0f-67-faster-card-cycle.m10-post-review-merge-wait`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

````
| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | High | m11:41-51 (AC1 has no chain-card case), :61 (AC3 "grades `main...card/<id>`"); factory/scripts/pre-review.sh:92-95, :106 | m11 never mentions split-code chain cards. On a chain card, `pre-review.sh` diffs `<chain tip>...HEAD`, not main. If master is merged into a chain card's branch, the merge base with the tip stays at the tip, so every master change since the tip shows up in the card's diff. Chain cards close by "only push it" and never take master in today, so this situation is new. AC3's `main...card/<id>` is also wrong for them. | A `.f1` chain fix card is in review and master moves. `merge-up.sh` merges master in. The reviewer's `pre-review.sh` now counts master's files: it reports "changed file outside its modules", and the tier flips to full or `xhigh` if master touched `orders`. The reviewer has to raise a High. The round FAILs, and after round 2 the card splits, all for code that is not the card's. |
````

## Reproduction

```sh
# pre-review.sh diffs a chain card against its chain tip, not main:
sed -n 92,95p factory/scripts/pre-review.sh; sed -n 106p factory/scripts/pre-review.sh
# m11 has no chain-card case and says the reviewer grades main...card/<id>:
grep -n "chain\|main\.\.\.card" projects/ebook-generator/board/todo/p0f-67-faster-card-cycle.m11-merge-up-during-review.md
```

Observed 2026-12-31: m11 would merge master into a split-code chain card's branch, so every master change since the chain tip shows in the card's `<tip>...HEAD` diff.

## Acceptance criteria

- [ ] AC1 — m11's design excludes split-code chain cards from merge-up (recommended option, owner-delegated 2026-12-31):
  `merge-up.sh` refuses a card of a chain (`chain.sh` / `split-code-cards.md` decides which) with exit 1 and nothing done,
  and m11's AC1 has that test case.
- [ ] AC2 — The class: m11's AC3 wording no longer claims `main...card/<id>` for every card; every other place m11 assumes a
  card's base is main is listed and fixed or excluded.
- [ ] AC3 — Re-running the reproduction on the updated m11 finds the chain-card exclusion and its test case.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p0f-67-faster-card-cycle.m11-merge-up-during-review.md` | the design to fix |
| `factory/scripts/pre-review.sh` lines 85-110 | how a chain card's diff is taken |
| `factory/standards/split-code-cards.md` §Closing a chain card | how chain cards close |
| `projects/ebook-generator/board/done/p0f-67-faster-card-cycle.m10-post-review-merge-wait.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-67-faster-card-cycle.m10-post-review-merge-wait`
- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: created by split.sh from p0f-67-faster-card-cycle.m10-post-review-merge-wait round 2 (depth 1).
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: filled in (finding verbatim, reproduction, ACs); reviewer-plan in all three places. m11 depends on this card. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
