---
id: p0f-61-claim-respects-open-chains.m2-split-code-cards-text
title: "split-code-cards.md: --tip and --check-base now fail on a failed fetch; --merged and a mistyped FACTORY_APP_MAIN"
phase: 0
agent: spec-writer
status: done
modules: [factory/standards/split-code-cards.md]
depends_on: [p0f-61-claim-respects-open-chains.m1-gathered]
milestone: side
repo: knowledge-repo
severity: Low
source: p0f-61-claim-respects-open-chains.m1-gathered (AC1, AC7, AC11 script changes), 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T01:42:17+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-61-claim-respects-open-chains.m2-split-code-cards-text — the standard follows chain.sh

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p0f-61-claim-respects-open-chains.m1-gathered` changed `chain.sh` in ways
`factory/standards/split-code-cards.md` (outside that card's modules) still describes the old way.
That standard's exit-code list "governs" over the script's header, so it must say what the script
now does.

## Acceptance criteria

- [x] AC1 — §The chain and its tip, exit-code list: exit 1 of `--tip` and of `--check-base` adds
      "no origin, or a failed fetch" and, for every option that reads main, "a `FACTORY_APP_MAIN` that
      names no branch on origin".
- [x] AC2 — The paragraph "`--tip` and `--check-base` fetch the app repo first. If they warn that the fetch
      failed ..." says they now stop with exit 1 naming the fetch failure (no stale answer).
- [x] AC3 — §Starting a chain card: the sentence "`--tip` itself only warns on a failed fetch, so the fetch is
      made first" is corrected (the snippet's own fetch may stay; it is no longer the only guard).
- [x] AC4 — The table row "Has the chain merged? (not whether a card is open)" and the `--merged` exit-1 bullet
      say that with the root's branch gone from origin and a chain card open, `--merged` answers "not merged"
      (exit 2), naming the open card.
- [x] AC5 — Optional, one line: the fetch reads every branch of origin whatever the clone's refspec, so a
      `--single-branch` clone is no "branch gone".

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/chain.sh` (header) | the behaviour to describe |
| `factory/standards/split-code-cards.md` §The chain and its tip, §Starting a chain card | the text to change |

## Out of scope

- Any script change.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-31, 0 items fixed (the text was re-read against `chain.sh` and `lib.sh`: AC1 exit-1 list for `--tip`, `--check-base`, `--merged` plus the `FACTORY_APP_MAIN` line; AC2 fetch paragraph; AC3 snippet note; AC4 table row and `--merged` open-card exit 2; AC5 refspec line; also rule 3's "failed fetch is only a warning" and the base-check "fetch warning" fixed. 299 lines, INDEX unchanged. `any-tool.sh` passes under /bin/bash 3.2; no other test greps the file's text (`merge-card.sh` only names it in a message).)

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/split-code-cards.md:138-139, :151-152 | Rule 4 says "`--merged` never looks at open cards". Rule 5 says "`--merged` does not look". Both are now wrong, because this commit added that `--merged` exits 2 naming an open card when the root's branch is gone (lines 70-72, and chain.sh:169-176). It still ignores open cards when the root's branch is on origin. The advice to ask `--may-merge` first is unchanged and still right. | A reader of rule 4 or 5 who then sees `--merged` print "not merged: ... card 'X' of the chain is open" on a chain with a deleted root branch will think the script or the standard is broken. Reword to "looks at open cards only when the root's branch is gone". |

Notes:
- Every exit-code and fetch statement checked against chain.sh and the chain_* functions in lib.sh; all match.
- File 299 lines; INDEX of 7 entries exact.
- Not verified: worktree.sh line 199 claim (outside AC1-AC5); any-tool.sh not re-run.
````

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: filed from `p0f-61-claim-respects-open-chains.m1-gathered`: its script changes (AC1, AC7, AC11) left this standard's text behind, and the file is outside that card's modules.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: AC1-AC5 done in `split-code-cards.md` only; also corrected rule 3 and the base-check section, which still called a failed fetch a warning.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-31. Medium 1 folded into `split-code-cards.md` rules 4 and 5 (`--merged` looks at open cards only when the root's branch is gone; coordinator exception to rule 6). Document card, no merge.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS; M1 folded
