---
id: p0f-67-faster-card-cycle.f2-round2-merge-path
title: "A merge that fails after a round-2 PASS goes to a fresh fix card with its own review loop, never merged unreviewed"
phase: 0
agent: implementer
status: todo
modules: [factory/scripts/split.sh, factory/scripts/release.sh, factory/scripts/tests/board-scripts.sh, factory/scripts/tests/merge-card.sh, factory/standards/definition-of-done.md, factory/standards/review-loop.md, factory/agents/implementer.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-67-faster-card-cycle
depth: 1
source: review of p0f-67-faster-card-cycle round 2, 2026-12-30
created: 2026-12-30
claimed_by:
claimed_at:
branch:
---

# p0f-67-faster-card-cycle.f2-round2-merge-path — fix surviving finding: round2-merge-path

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

Paste the reviewer's row and its concrete failure from `p0f-67-faster-card-cycle`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

Finding 2 of round 2 (High), source: review of `p0f-67-faster-card-cycle` round 2:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | High | factory/standards/definition-of-done.md:59-60 vs factory/scripts/split.sh:33 and release.sh:301 | Round 1 High 3 is fixed only for a round-1 PASS. The fix added "after a round-2 PASS it is a split". But `split.sh` refuses unless the round's verdict is FAIL, and `release.sh <id> in-progress` refuses a third round. review-loop.md:119 and implementer.md:67 say "the fix goes back to review as a new round", with no exception for round 2. | Take a card with a round-2 PASS (like this one). `release.sh X done --merge` exits 5 because main moved after the CI run. The documented split is refused ("the verdict of this round ... is not a FAIL"), and going back to in-progress is refused ("no third round"). That leaves two ways out. One is `release.sh X done` without `--merge`: the card is done and its branch is unmerged. The other is to fix `card/X` and run `merge-card.sh X` directly: unreviewed code reaches main, the exact failure in round 1 High 3. |

Direction: owner-delegated 2026-12-30: recommended option (the coordinator's split instruction).

## Reproduction

```sh
# a code card in review/ with a round-2 VERDICT: PASS, and origin's main moved after its CI run:
factory/scripts/release.sh X done --merge --ci <run> --suite '<cmd>'   # exit 5: not the tree CI tested
factory/scripts/split.sh X fix-merge        # refused: the verdict of this round is not a FAIL
factory/scripts/release.sh X in-progress    # refused: no third round
```

Observed 2026-12-30: the documents say "after a round-2 PASS it is a split", but both ways back are refused; what is left is `release.sh X done` with the branch unmerged, or fixing `card/X` and running `merge-card.sh X` by hand: unreviewed code on main.

## Acceptance criteria

- [ ] AC1 — A card in `review/` whose last round is a PASS and whose `release.sh --merge` failed has a documented, script-
      checked way out: `split.sh --after-pass <card-id> <slug>` (or a new mode the card names) files a fresh fix card
      `<card-id>.f<n>-<slug>` with its own two rounds, records the outcome on the parent, and the parent closes without
      merging, as a split code card does (split-code-cards.md: the fix card starts from the parent's branch tip and the
      chain merges as one when it passes).
- [ ] AC2 — The mode refuses a card whose round is not a PASS, a card that is not a code card, and a card whose branch is
      already in main; each refusal changes nothing, exits non-zero and names the way out. Self-tests fail without each.
- [ ] AC3 — After a round-1 PASS the mode is also allowed (the card author's choice is recorded), or the documents say
      round 1 goes back to review as round 2; whichever, `release.sh` and the documents agree, with a self-test.
- [ ] AC4 — No path merges the fix unreviewed: a self-test shows `release.sh <parent> done --merge` refused once the
      mode has run, and `merge-card.sh <parent>` is named in the documents as not for this case.
- [ ] AC5 — `definition-of-done.md` §Merging, `review-loop.md` §Review depth and §The split, and `implementer.md` step 7
      say the same; each stays at most 300 lines with an exact INDEX; every file in `factory/scripts/tests/` exits 0
      under /bin/bash 3.2.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/split.sh` | the refusal (:33) and the split path |
| `factory/scripts/release.sh` §rounds (:301), §--merge | the third-round refusal and the merge |
| `factory/standards/definition-of-done.md` §Merging in your own worktree | the rule as written |
| `factory/standards/review-loop.md` §The split, §Review depth | the same |
| `factory/standards/split-code-cards.md` §Closing a chain card | how an unmerged parent closes (read only) |
| `projects/ebook-generator/board/done/p0f-67-faster-card-cycle.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Medium 3 (`merge-card.sh --suite` without CI): `p0f-67-faster-card-cycle.m5-merge-card-suite-ci`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-67-faster-card-cycle`
- Round 2: pending — fresh

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: created by split.sh from p0f-67-faster-card-cycle round 2 (depth 1).
