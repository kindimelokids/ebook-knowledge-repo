---
id: p0f-66-pre-review-check
title: "Pre-review check script: catch the repeat round-1 failures before review"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
priority: High
milestone: M1
modules: [factory/scripts/pre-review.sh, factory/scripts/tests/pre-review.sh, factory/agents/implementer.md, factory/INDEX.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T22:33:07+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-29, 2 items fixed (a surviving mutant, which gained a test; a whole-file false positive in check (b), which now reads added lines only). AC-to-evidence table, mutants, all `factory/scripts/tests/*.sh` pass.

Tests were committed first and failed (62 failing; no script yet), then the script was added. Run under /bin/bash 3.2.
`module_overlap` is called from lib.sh, not copied (a test greps for both).

| AC | Evidence |
|---|---|
| AC1 | `factory/scripts/pre-review.sh <card-id> <app-worktree>`: exit 0 all passed, 1 a check failed (each named `FAIL (x)`), 2 bad use. A card's `ebook-app/<path>` module is read as `<path>` (cards write modules that way; without it every file fails (a)). (b) reads only lines the branch adds, so code already on main in a touched file is not flagged: a first version that read whole files failed a branch that passed round 1 |
| AC2 | `factory/scripts/tests/pre-review.sh`: 0 failures, a passing and a failing case for each of (a) to (e), plus several-at-once and bad use |
| AC3 | `factory/agents/implementer.md` Method step 6; `factory/INDEX.md` lists the script and its tests (the test checks both) |
| AC4 | below |

Mutants, each run against the test file; all killed: (a) every file counted covered; (a) `ebook-app/` prefix not stripped; (a) plain prefix instead of `module_overlap`; (b) pattern broken (`\.\.?/` to `\.\.X/`); (b) `import.meta.url` not required (this one first SURVIVED, so a test was added: a relative `new URL` without `import.meta.url` passes); (b) comment lines read; (c) test-only commit never noticed; (c) first `src/` commit ignored; (d) `.only(` / `.skip(` / `TODO` / `FIXME` each unmatched; (e) status not read; exit 1 turned into exit 0.

AC4, in throwaway ebook-app worktrees under the scratchpad (removed afterwards; `../ebook-app` was only read, apart from the worktree entries `git worktree add` and `remove` make):

```
p6-f03-06-free-checks-decide @ 5f0a311 (round-1 failure state, defect (b) present)
FAIL (a) test/validator.test.ts is not under any of the card's modules (modules: src/modules/validator)
FAIL (b) src/modules/validator/index.ts adds a relative new URL(...) and uses import.meta.url: ...
PASS (c) (d) (e)                                                              exit 1

p6-f03-06-free-checks-decide @ 396a07b (the round-1 fix)
FAIL (a) test/validator.test.ts is not under any of the card's modules (modules: src/modules/validator)
PASS (b) (c) (d) (e)                                                          exit 1
```

So (b) catches the real defect and clears after the fix. The (a) hit is a true finding: that card declares only `src/modules/validator` yet edits `test/validator.test.ts`. A card must declare its test file, as `p6-f02-05b-refused-topics-read` does.

The pass case: `p6-f02-05b-refused-topics-read` passed round 1, but its branch is already merged, so against today's `origin/master` the diff is empty. It was run in a throwaway `git clone --local` of `../ebook-app` (a worktree cannot move `origin/master`, and a moved ref in a worktree is a write to the shared repo), at 0d36f42 with `origin/master` set to 0550379, its base:

```
PASS (a) (b) (c) (d) (e)
OK pre-review p6-f02-05b-refused-topics-read: all checks passed          exit 0
```

That is the order of the commits as it was: tests (744974d), then source (0d36f42). Running this case first found the whole-file (b) false positive above: `content-policy/index.ts` already had `new URL('./migrations', import.meta.url)` on main.

All of `factory/scripts/tests/*.sh` once on the final tree, /bin/bash 3.2: any-tool, board-scripts (0 failures), chain (0), dry-run (0 unexpected steps), gate-records, known-issues-rule, merge-card (0), pre-review (0), session-identity (0). The card changes no app code, so there is no app worktree of its own to run the script on; AC4 is its run.

## Review

- Round 1:
- Round 2:

## Handoff log

- 2026-12-29 coordinator: seeded on the owner's request to cut build time without lowering quality.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: built; tests first (failing), script, docs, AC4 against two real branches, mutants. Released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). built: tests first, pre-review.sh, docs, AC4, mutants; Pre-flight filled
