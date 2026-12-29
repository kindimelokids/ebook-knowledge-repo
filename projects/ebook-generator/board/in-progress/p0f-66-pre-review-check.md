---
id: p0f-66-pre-review-check
title: "Pre-review check script: catch the repeat round-1 failures before review"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
priority: High
milestone: M1
modules: [factory/scripts/pre-review.sh, factory/scripts/tests/pre-review.sh, factory/agents/implementer.md, factory/INDEX.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T22:33:07+0530
branch: 
created: 2026-12-29
---

# p0f-66: pre-review check

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Pre-flight](#pre-flight)
5. [Review](#review)
6. [Handoff log](#handoff-log)

## Goal

On 2026-12-29 the owner asked for faster delivery without lowering quality. About half of all code cards fail round 1 on
the same few defects. Each such failure costs 1-2 hours on the critical path. A script that the implementer runs before
release catches these defects mechanically. The review stays as strict as before.

Coordinator decision, owner-delegated: recommended option.

## Acceptance criteria

- [ ] AC1. `factory/scripts/pre-review.sh <card-id> <app-worktree>` runs under /bin/bash 3.2. It exits non-zero and
  names each failure for every check below:
  - (a) A file in the diff `origin/master...HEAD` is not covered by the card's `modules:`. Use the same segment-prefix
    rule as `module_overlap` in lib.sh.
  - (b) Any `new URL('./` or `new URL("../` together with `import.meta.url` under `src/`.
  - (c) The tests were not committed first: no commit touches only test files before the first commit that touches
    `src/`.
  - (d) `.only(`, `.skip(`, `TODO` or `FIXME` added under `src/` or `test/`.
  - (e) `git status --porcelain` is not empty.
- [ ] AC2. Each check has a test in `factory/scripts/tests/pre-review.sh`, with a passing case and a failing case.
  Mutants are listed in Pre-flight.
- [ ] AC3. `factory/agents/implementer.md` says to run the script before `release.sh` and to paste its output into
  Pre-flight. `factory/INDEX.md` lists the script.
- [ ] AC4. Run the script against two real branches already on origin and record the result: one card that passed
  round 1 and one that failed on (b) (`card/p6-f03-06-free-checks-decide` before 396a07b, or a reconstructed copy).

## Files to load

| File | Why |
|---|---|
| `factory/scripts/lib.sh` (`module_overlap`) | the shared path rule |
| `factory/agents/implementer.md` | the hook point |
| `factory/standards/claim-protocol.md` §Module exclusivity | the rule being checked |

## Pre-flight

- [ ] AC-to-evidence table, mutants, all `factory/scripts/tests/*.sh` pass.

## Review

- Round 1:
- Round 2:

## Handoff log

- 2026-12-29 coordinator: seeded on the owner's request to cut build time without lowering quality.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
