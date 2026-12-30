---
id: bug-worktree-stale-base.m1-gathered
title: "worktree.sh base change: split-code-cards.md wording and factory/INDEX.md entries"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
modules: [factory/standards/split-code-cards.md, factory/INDEX.md]
depends_on: [bug-worktree-stale-base]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of bug-worktree-stale-base round 1, 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-30T19:05:32+0530
branch: 
created: 2026-12-30
review_round: 1
review_lines: 1
---

# bug-worktree-stale-base.m1-gathered — documents that still describe the old worktree.sh base

## INDEX
1. [Goal](#goal)
2. [Findings, verbatim](#findings-verbatim)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: Mediums 2 and 3 of `bug-worktree-stale-base` round 1, outside that card's modules.
Source: review of `bug-worktree-stale-base` round 1. `worktree.sh create` now cuts a new
`card/<id>` from origin's main (`chain_main`) after a fetch, with `--no-track`, and reuses an existing branch.

## Findings, verbatim

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | factory/standards/split-code-cards.md:191-192 | Author's residual 1. The text still says `worktree.sh create` "otherwise branches from the app checkout's current branch". It now branches from origin's main after a fetch. The procedure below it (make the branch at `--tip`, then create) is still correct, because the existing branch is reused. | A session that reads that line has a false picture of where a new card branch starts. Either way, a chain card that skips the first step starts at the wrong place, so no work goes wrong. The file is not in the card's `modules:`, so the author was right not to edit it. This needs a one-line follow-up card. |
| 3 | Medium | factory/INDEX.md:89-100, 104-105 | The scripts table lists every test file except the new `scripts/tests/worktree-base.sh`. `FACTORY_APP_MAIN` is still described as being "for `chain.sh` and `merge-card.sh`", but `worktree.sh` now reads it through `chain_main`. `cleanup.sh`'s drift check only looks at `.md` files, so it does not catch this. | The next session that changes `worktree.sh` or `chain_main` follows INDEX ("board-scripts.sh … run after changing any script") and never runs `worktree-base.sh`. A regression in the base choice would go unnoticed. The file is not in `modules:`, so this needs a follow-up card. |

## Acceptance criteria

- [x] AC1 — Finding 2: `factory/standards/split-code-cards.md` §Starting a chain card says `worktree.sh create` reuses an existing `card/<id>`, and otherwise branches from origin's main after a fetch (not the app checkout's current branch). The procedure below it is unchanged.
- [x] AC2 — Finding 3: `factory/INDEX.md`'s scripts table lists `scripts/tests/worktree-base.sh` (run it after changing `worktree.sh` or `lib.sh`'s `chain_main`), and its `FACTORY_APP_MAIN` entry names `worktree.sh` among its readers.
- [x] AC3 — `factory/scripts/tests/any-tool.sh` exits 0.

## Files to load

- factory/standards/split-code-cards.md §Starting a chain card
- factory/INDEX.md (scripts table, settings)
- factory/scripts/worktree.sh (create)

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.

| AC | Evidence | Met |
|---|---|---|
| AC1 | `split-code-cards.md` §Starting a chain card now says create reuses `card/<id>`, else branches from origin's main after a fetch; procedure untouched | yes |
| AC2 | `factory/INDEX.md` lists `scripts/tests/worktree-base.sh` (run after changing `worktree.sh` or `chain_main`); `FACTORY_APP_MAIN` names `worktree.sh` | yes |
| AC3 | `factory/scripts/tests/any-tool.sh` exit 0; files 117 and 292 lines | yes |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: filed from `bug-worktree-stale-base` round 1.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: doc edits done, any-tool.sh green, released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 1). 
