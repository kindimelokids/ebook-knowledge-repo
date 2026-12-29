---
id: p0f-64-closers-merge-in-own-worktree
title: "A closer merges a card into ebook-app master in its own merge worktree, never in the shared checkout"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
modules: [factory/standards/definition-of-done.md, factory/standards/claim-protocol.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T17:11:39+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-64-closers-merge-in-own-worktree — Closers merge in their own worktree

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Coordinator, 2026-12-29. Two closers merged into the shared `../ebook-app` checkout's `master` at the same time
(`f1715c4` for `p6-f02-tsconfig-tests` and `26c5311` for `p6-f02-pending-test-suites.m1-gathered`). The second
closer's push published the first closer's merge before the first closer had pushed it. Its test run had included
the other card's merge too. Nothing broke this time, but a closer's "full suite on the merged tree" can then test a
tree that it did not make, and it can push work that is not its own. AGENTS.md says to never share a working tree.
This card writes the safe closing order into the standards.

## Acceptance criteria

- [x] AC1: `definition-of-done.md` §Closing order says the closer merges in a fresh, throwaway worktree of
  `origin/master` that it creates and removes itself. It runs the suite there, pushes `HEAD:master` from there, and
  retries on a rejected push by fetching, re-merging and re-running the suite. It never merges in the shared
  `../ebook-app` checkout.
- [x] AC2: `claim-protocol.md` §Worktree rule says the same in one line and points at AC1's section.
- [x] AC3: the text gives the exact commands, which work under /bin/bash 3.2. They are proved by a dry run in a
  scratch clone, recorded in the handoff log.

## Files to load

| File | Why |
|---|---|
| `factory/standards/definition-of-done.md` | §Closing order |
| `factory/standards/claim-protocol.md` | §Worktree rule |

## Out of scope

- A script that does the merge (a later card may add one).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (walked against the diff) (a document card; the code checklist
  was walked as the card asked, and the items below are the ones that apply).
  - Implementation items: diff touches only the two declared files, plus `factory/standards/INDEX.md` line
    counts (its own rule: fix drift); no code, dead code, TODO or dependency: n/a. A test per AC: n/a, proved
    by the dry run below instead.
  - Factory-script items: no script changed: n/a. `any-tool.sh` and `gate-records.sh` ran and exit 0;
    `cleanup.sh` (the `--dry` flag does not exist; report mode is the default) says `findings: 0`.
  - Length: definition-of-done.md 299 lines (made room by tightening wording in three unrelated paragraphs,
    no rule changed), claim-protocol.md 258, INDEX.md figures set to ~300 and ~260.

| AC | Evidence |
|---|---|
| AC1 | `definition-of-done.md` §Closing order step 2 and §Merging in your own worktree: create, use and remove own worktree of `origin/master`; suite and `push origin HEAD:master` there; `until` loop fetches, resets, re-merges, re-runs the suite; never the shared checkout |
| AC2 | `claim-protocol.md` §Worktree rule, new "Closing:" bullet, linking `#merging-in-your-own-worktree` |
| AC3 | Dry run below, under /bin/bash 3.2 |

## Review

- Round 1:
- Round 2:

## Handoff log

- 2026-12-29 coordinator: seeded after two concurrent closers shared the `../ebook-app` master checkout.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: dry run (scratch bare origin, clone, a rival clone; scratch removed
  after). Worktree add of `origin/master` and `merge --no-ff card/a` gave "suite 1 ok". The rival then pushed;
  `git push origin HEAD:master` printed `! [rejected] HEAD -> master (fetch first)`; the loop fetched, reset,
  re-merged ("suite re-run ok (retry 1)") and the push succeeded. Origin master = the re-merge on top of the
  rival's commit. The shared clone ended with 0 changes and still on `master`; the worktree was removed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review. Note for the reviewer: the card lists
  `reviewer-code`, though the table in definition-of-done.md names `spec` for a standard.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 1). AC1-AC3 written; dry run proved reject then re-merge; tests clean
