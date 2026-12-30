---
id: bug-worktree-stale-base
title: "worktree.sh create branches from the main app checkout's local HEAD, which goes stale"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/worktree.sh, factory/scripts/tests/board-scripts.sh, factory/scripts/tests/worktree-base.sh]
depends_on: []
milestone: side
repo: knowledge-repo
severity: Medium
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-30T18:47:19+0530
branch: 
created: 2026-12-30
review_round: 1
review_lines: 1
---

# bug-worktree-stale-base

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)

## Goal
`worktree.sh` line 36 takes `base` from `symbolic-ref HEAD` of `../ebook-app` (local `master`). Nobody pulls that checkout, so on 2026-12-30 three cards (f09-01.m1, f03-03.m2, f03-02.m2) were cut from `c969741`, up to 86 commits behind origin, and had to reset by hand. The coordinator fast-forwarded the checkout once (to `ed5970b`); it will go stale again.

## Acceptance criteria
- [x] AC1 — `worktree.sh create` fetches origin and cuts a non-chain card's branch from `origin/master` (a chain card keeps `chain.sh --tip`), never from the local HEAD. A test in `board-scripts.sh` (or a new test file added to modules) with a stale local master fails first.
- [x] AC2 — It prints the base sha it used.
- [x] AC3 — The suites pass.

## Files to load
- factory/scripts/worktree.sh
- factory/standards/split-code-cards.md §tip

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (one kind: factory script) on 2026-12-30, 0 items fixed.
- Test first: `92f9eba4` committed `factory/scripts/tests/worktree-base.sh` red (11 failures, 22 checks) before the fix `8d247505`; after it, 0 failures.
- Suites run (owner instruction: not the 50-minute `board-scripts.sh`): `worktree-base.sh` 0 failure(s); `any-tool.sh` exit 0 (137 ok); `dry-run.sh` (also calls `worktree create`) 0 unexpected step(s).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `worktree-base.sh` §AC1: origin 3 commits ahead of a stale local master; the new branch and worktree are origin/master's sha, not the local one; local master untouched; the branch has no upstream (M1, shown failing on a scratch copy without `--no-track`); a pre-made (chain `--tip`) branch is reused unmoved; origin/HEAD `trunk` is honoured; failed fetch uses last-fetched main, and with none refuses naming the fetch (L4); no origin falls back to the local HEAD with a WARN. Red at `92f9eba4` (11/22), L4 red at `9f8a0091`. | Yes |
| AC2 | `worktree-base.sh` §AC2: `base <sha> (origin/master)` printed; the OK line kept; the `cd` line still last. | Yes |
| AC3 | `worktree-base.sh` 0 failure(s) of 26 at `aff94166`; `any-tool.sh` exit 0; `dry-run.sh` 0 unexpected step(s) (round 1); reviewer ran `board-scripts.sh` lines 683-734, 27/27. | Yes |

- Out of scope, not edited: `factory/standards/split-code-cards.md` §Starting a chain card (line 191-192) still says `worktree.sh create` "otherwise branches from the app checkout's current branch"; it now branches from origin's main. The chain procedure there is unchanged and still correct (the branch is made first at `--tip`, and is reused). Needs a one-line follow-up card.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/worktree.sh:52 (no check in factory/scripts/tests/worktree-base.sh) | No test covers `--no-track`. I removed the flag in a scratch copy and `worktree-base.sh` still reported 0 failures. | If a later edit drops the flag, the suite stays green, and each new `card/<id>` tracks `origin/master` (checked in scratch: `branch.card/x.merge=refs/heads/master` without the flag, none with it). With `push.default=upstream`, a bare `git push` from the worktree would then push card work to main. Today the code is correct, so this is a gap in the tests, not a defect. |
| 2 | Medium | factory/standards/split-code-cards.md:191-192 | Author's residual 1. The text still says `worktree.sh create` "otherwise branches from the app checkout's current branch". It now branches from origin's main after a fetch. The procedure below it (make the branch at `--tip`, then create) is still correct, because the existing branch is reused. | A session that reads that line has a false picture of where a new card branch starts. Either way, a chain card that skips the first step starts at the wrong place, so no work goes wrong. The file is not in the card's `modules:`, so the author was right not to edit it. This needs a one-line follow-up card. |
| 3 | Medium | factory/INDEX.md:89-100, 104-105 | The scripts table lists every test file except the new `scripts/tests/worktree-base.sh`. `FACTORY_APP_MAIN` is still described as being "for `chain.sh` and `merge-card.sh`", but `worktree.sh` now reads it through `chain_main`. `cleanup.sh`'s drift check only looks at `.md` files, so it does not catch this. | The next session that changes `worktree.sh` or `chain_main` follows INDEX ("board-scripts.sh … run after changing any script") and never runs `worktree-base.sh`. A regression in the base choice would go unnoticed. The file is not in `modules:`, so this needs a follow-up card. |
| 4 | Low | factory/scripts/worktree.sh:44-47 | Case: origin is configured but has never been fetched, and the fetch now fails. The script dies with "main branch … not found on origin. Set FACTORY_APP_MAIN", when the real cause is the failed fetch, which was only given as a WARN line just before. | The message points the user at the wrong fix. The WARN line comes first, so a reader can still work it out. |
| 5 | Low | projects/ebook-generator/board/review/bug-worktree-stale-base.md (Pre-flight) | The Pre-flight has no AC-to-evidence table (`\| AC \| Evidence \| Met? \|`), which review-loop.md §Pre-flight requires. | The reviewer has to find the evidence for each AC by hand. It changes no behaviour. |

Notes:
- `worktree-base.sh`: 11 of 22 checks fail at 92f9eba4, each naming the missing behaviour; 0 failures at head. `any-tool.sh` exit 0; `dry-run.sh` 0 unexpected steps.
- `board-scripts.sh` lines 683-734 (walk, link-a/b/c, link-b2) run against the head scripts: 27/27. The other `worktree create` calls reasoned about: no-origin sandbox, same start commit as before, no script parses the create output.
- AC1 met (fetch, then `chain_main`; an existing branch is reused untouched, so chain cards keep `--tip`); warn-and-fallback paths correct and tested; AC2 met (`base <sha> (<ref>)`, OK and `cd` lines kept); AC3 met.
````

- Round 2: not needed (round 1 PASS)
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Medium 1 and Lows 4, 5 folded (coordinator exception to rule 6, 2026-12-30): `9f8a0091` tests, `aff94166` L4 fix, L5 table in Pre-flight. Mediums 2, 3 to `bug-worktree-stale-base.m1-gathered`. No app merge: a knowledge-repo card.

## Handoff log
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: implemented (f8bf493a modules, 92f9eba4 failing tests, 8d247505 fix). New branches: fetch, then `chain_main` (FACTORY_APP_MAIN, origin/HEAD, origin/main, origin/master), `--no-track`. Existing branch reused untouched. No origin: local HEAD + WARN. Failed fetch: last-fetched origin main + WARN. New output line `base <sha> (<ref>)` between the OK line and the `cd` line. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 1). fix 8d247505, tests 92f9eba4 (red first); worktree-base.sh, any-tool.sh, dry-run.sh green
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: round 1 PASS; M1, L4, L5 folded; M2, M3 filed as `bug-worktree-stale-base.m1-gathered`; closed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to done/. round 1 PASS; M1 L4 L5 folded
