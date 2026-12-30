---
id: p0f-67-faster-card-cycle.m10-post-review-merge-wait.f2-chain-cards-merge-up
title: Fix surviving finding — chain-cards-merge-up
phase: 0
agent: implementer
reviewer: reviewer-plan
status: review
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
review_round: 1
review_lines: 1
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

- [x] AC1 — m11's design excludes split-code chain cards from merge-up (recommended option, owner-delegated 2026-12-31):
  `merge-up.sh` refuses a card of a chain (`chain.sh` / `split-code-cards.md` decides which) with exit 1 and nothing done,
  and m11's AC1 has that test case.
- [x] AC2 — The class: m11's AC3 wording no longer claims `main...card/<id>` for every card; every other place m11 assumes a
  card's base is main is listed and fixed or excluded.
- [x] AC3 — Re-running the reproduction on the updated m11 finds the chain-card exclusion and its test case.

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

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-31, 0 items fixed (plan checklist: no
  new card, so no collision; m11's `modules:` and `depends_on` unchanged, and every open card holding one of m11's modules
  (grep of `modules:` in todo/, in-progress/, review/, blocked/) is already in `depends_on`; the four added `Files to load`
  rows name files with line ranges or a section, never a directory; m11 has 245 lines, ≤300).

| AC | Evidence | Met |
|---|---|---|
| AC1 | m11 §Design "Split-code chain cards are refused" (lines 69-83): `merge-up.sh` asks `chain.sh --tip <id>` as `pre-review.sh:92-97` does; exit 3 goes on, exit 0 and any other exit give exit 1, nothing done, naming `split-code-cards.md` §Closing a chain card; `--clean` exempt, with the reason. Test case AC1 (d2) (lines 122-128): a chain fix card in `review/` with a PASS, main moved; default, `--watch`, `--land` each exit 1, no `ci-scratch/<id>`, `card/<id>` and worktree unchanged; a `chain.sh` exit 1 case; the in-no-chain card served. Goal (lines 41-43) says it too. | yes |
| AC2 | No `main...card/<id>` left in m11 (grep: none). Every place that assumes main is the base: Goal 34-43 (exclusion added); §Design bullets 59, 61, 64-67 and AC1 (a)-(i) (now scoped to cards in no chain: §Design's chain paragraph, AC1 header line 110 "in no split-code chain (all but (d2))"); the table row for `pre-review.sh` (line 91: names both bases, a chain card's `<tip>...HEAD` never takes main); AC3's land sentence (lines 162-164: limited to cards in no chain) and a new AC3 bullet (165-166: a chain card has no merge-up step, its diff stays `<chain tip>...card/<id>`); Out of scope (208-209). Lines 41 and 153 ("a head that contains main") is `merge-card.sh`'s unchanged check, true for both kinds. AC4's "the head under review is `card/<id>`'s head as sent" holds for both. | yes |
| AC3 | The reproduction's `grep -n "chain\|main\.\.\.card"` on the updated m11 finds the exclusion (42, 69-83, 91, 110, 162-166, 208) and the test case (122-128); no `main...card`. `any-tool.sh` exit 0 under /bin/bash 3.2.57. | yes |

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-67-faster-card-cycle.m10-post-review-merge-wait`
- Round 2: pending — fresh

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: created by split.sh from p0f-67-faster-card-cycle.m10-post-review-merge-wait round 2 (depth 1).
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: filled in (finding verbatim, reproduction, ACs); reviewer-plan in all three places. m11 depends on this card. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: done the recommended option in m11 (§Design chain paragraph, AC1 (d2), AC3 lines,
  table row, Goal, Out of scope, Files to load); Pre-flight filled; any-tool.sh exit 0 under /bin/bash 3.2. Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: released to review/ (round 1). m11 refuses split-code chain cards; AC1 (d2); AC3 scoped
