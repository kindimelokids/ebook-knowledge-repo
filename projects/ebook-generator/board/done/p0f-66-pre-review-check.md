---
id: p0f-66-pre-review-check
title: "Pre-review check script: catch the repeat round-1 failures before review"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
priority: High
milestone: M1
modules: [factory/scripts/pre-review.sh, factory/scripts/tests/pre-review.sh, factory/agents/implementer.md, factory/INDEX.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-29T22:33:07+0530
branch: 
created: 2026-12-29
review_round: 2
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

### Round 1 fixes (2026-12-30)

Tests were committed first and failed (20 failing), then the script was fixed.

| Finding | Fix and evidence |
|---|---|
| High 1 | (c) passes when a card in `depends_on:` is done with `agent: test-writer`; `tests/PENDING` is left out of a commit's file list, so emptying it is not a test-first commit. Tests: a test-writer dependency (alone and among others) passes; an implementer, an open or a missing dependency fails; PENDING alone fails; a test plus PENDING passes |
| High 2 | The reviewer's four mutants are each killed: `tests` out of (d)'s pathspec, `--no-renames` out of (a), `tests/*` and `*.test.*` out of `is_test` (each of the six patterns on its own too), `ln++` or the path offset out of (d). The "(d) names the check" test now asserts `FAIL (d) added <path>:<line>:`, with a file whose hit is on line 3 and a later hunk in a second file |
| Medium 3, Medium 4 | Fixed here by the coordinator's decision of 2026-12-29 (a recorded exception to rule 6): (b) reads multi-line, spaced, backtick and trailing-comment forms, and blanks line and block comments (also after code); (d) catches `{ only: true }`, `{ skip: true }`, `{ todo: true }`, `.todo(`, `.only.each` and `.only (`, and leaves a conditional `{ skip: cond }` alone. Tests for each form and for the pass cases |
| Low 5, Low 6 | `todo/p0f-66-pre-review-check.m1-gathered.md` |

AC4 re-run after the fixes: that card's branch has since been merged, so against today's `origin/master` its diff is empty; in a throwaway `git clone --local` with `origin/master` set to e7a3d81^ the result is the same as before (FAIL (a) on `test/validator.test.ts`, FAIL (b) now naming `src/modules/validator/index.ts:26`, PASS (c) (d) (e)).

Mutants run again, 31 in all (the reviewer's four above, the (c), (b) and (d) forms, each pattern alone): all killed except two that are equivalent or redundant. Joining lines with a space instead of a newline changes nothing. `tests/PENDING` in `is_test` was redundant with the file-list filter, so it was removed. Two others first survived (the end of a multi-line match, the word boundary before `only:`); each gained a test and is killed.

## Review

- Round 1: FAIL, 2026-12-29, fresh `reviewer-code` (Opus 5.5 medium). Verdict, verbatim:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/pre-review.sh:75-88 | Check (c) only looks for a test-only commit on the card's own branch. It doesn't consider implementer cards whose failing tests a test-writer card already put on main. | 18 test-writer cards have implementer dependants, e.g. `p6-f02-14-deadlines-and-delay-notice`, whose AC1 is "p6-f02-13's tests ... pass, unchanged". I reproduced it: main holds `tests/f99/x.test.ts` and `tests/PENDING`, and the branch's first commit adds `src/mod/x.ts` and empties `tests/PENDING`. Result: `FAIL (c) ... commit the failing tests first`, exit 1. implementer.md step 6 says "Fix every FAIL", and here the only fix is a hollow commit. Emptying `tests/PENDING` in a commit of its own (it counts as a test file) turns (c) to PASS. So the check fails honest cards and passes a gamed one. |
| 2 | High | factory/scripts/tests/pre-review.sh:125-131, 39 (script) | Behaviours the script documents have no test that fails without them. I ran 4 of my own mutants and all 4 survived with 0 failures. (1) Dropping `tests` from the pathspec in (d) (line 91). (2) Dropping `--no-renames` from (a) (line 39). (3) Dropping `tests/*` and `*.test.*` from `is_test` (line 37). (4) Removing `ln++`, or reading the path at the wrong offset, in (d). Also, the test called "(d) ... names the check and the line" only checks for `FAIL (d)`. | The app keeps 15 test files under `tests/`. If someone later drops `tests` from the pathspec, an `it.only(` added in `tests/f02-pay/` passes pre-review and the suite stays green. If rename detection comes back, a file moved from another module into a declared one passes (a), because only the new path is listed. |
| 3 | Medium | factory/scripts/pre-review.sh:63-65 | Check (b) matches `new URL('./` and `new URL("../` only when they sit on one line. | Each of these passes (b) with exit 0: `new URL(` with `'./migrations',` on the next line (the split form named in the brief); `new URL ('./x', import.meta.url)`; `` new URL(`./x`, import.meta.url) ``; and `/* x */ const m = new URL('./x', import.meta.url)`, because a line starting with `/*` is dropped as a comment. Review would still catch these at normal cost, so this is not High. |
| 4 | Medium | factory/scripts/pre-review.sh:95 | Check (d) only knows the chained `.only(`/`.skip(` form. The app's runner is node:test, which marks tests skipped or exclusive through an options object. | Each of these passes (d): `test('x', { skip: true }, ...)`, `{ only: true }`, `{ todo: true }`, `it.todo(`, `it.only.each(`, `describe.skip.each(`, `it.only (`. The app already uses this form: `test/book-schema-copy.test.ts:14` passes `{ skip }`. The AC only names `.only(`/`.skip(`, so this is not High. |
| 5 | Low | factory/scripts/pre-review.sh:18, 104 | The header says "writes nothing", but `git status` refreshes the worktree's index. | After `touch src/mod/old.ts`, a run changed `.git/index`'s mtime (1798566773 to 1798566776). Only cached file metadata changes; no content or refs. |
| 6 | Low | factory/scripts/pre-review.sh:39, 62, 79, 92 | Git quotes non-ASCII paths in `--name-only` output, and adds a tab after a path containing a space on `+++` lines. | Adding `src/mod/café.ts` gives a false `FAIL (a) "src/mod/caf\303\251.ts"`, and (b) and (c) skip the file. A spaced file prints as `test/mod/my d.test.ts<TAB>:1:`. There are no such names in the app today. |

Notes: Whole script, tests, implementer.md step 6, INDEX rows and lib.sh module_overlap/chain_main/fm_list read; probed under /bin/bash 3.2 in throwaway clones. Held up: spaced files in (a)/(b), deleted files, renames (both paths), files outside src/test caught by (a), mixed first commit fails (c), merge commits, ebook-app/ prefix and file-vs-folder modules. Tests first (fa7441d2 then 127c9314); diff within modules. Not a finding: many implementer cards declare only src/modules/X, so expect (a) FAILs on their test edits once in force. All ten factory/scripts/tests/*.sh exit 0 on 5f5b9cc6.
````

Coordinator decision 2026-12-29, owner-delegated: Mediums 3 and 4 are cheap, fixed in this loop as a recorded exception to rule 6, with tests. Lows 5 and 6 go to `p0f-66-pre-review-check.m1-gathered`.
- Round 2: PASS, 2026-12-30, fresh `reviewer-code` (Opus 5.5 medium). Verdict, verbatim:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/pre-review.sh:78 (tests: none) | (b) relies on its comment blanker tracking quotes, so `//` or `/*` inside a string is not read as a comment. No test covers this. A mutant that deletes the quote-state line (`if (c == sq \|\| ...) q = c`) survives the whole test file with 0 failures. | `const api = 'https://api.example/'; const m = new URL('./migrations', import.meta.url);` The real script flags it (exit 0, line 1). The mutant returns nothing, because the `//` in the URL cuts off the rest of the line. A later edit could break this and no test would notice. |
| 2 | Medium | factory/scripts/pre-review.sh:42, 112, 129 | Every check reads `origin/master...HEAD`. On a split-code chain card, that diff includes the parent card's commits, which are not yet on main. (AC1 sets this base, so this is not High.) | Reconstructed `p6-f02-05a-order-draft-kept.f1-language-cas-proven` at e340438 against 7e3901b. Result: `FAIL (a) src/instrumentation.ts`, a file only the root card changed. The f1 card cannot fix this, yet implementer.md step 6 says "Fix every FAIL". (c) also passes on the root's test-first commit f7d4602, so a chain fix card that commits src/ before its own tests passes (c). |
| 3 | Low | factory/scripts/pre-review.sh:55 | (a) flags `package-lock.json` when a card declares only `package.json`. | Merged cards `p6-f02-07-per-book-payment` (e83ce0c) and `p6-f02-02-topic-check` (14e521c) passed review, but each gets `FAIL (a) package-lock.json`. Any card that adds a dependency hits this, unless cards are told to declare the lockfile. |
| 4 | Low | factory/scripts/pre-review.sh:87 | (b) names only the first hit in each file. | `p6-f02-06-catalog-quote` (631e716): it names `catalog/index.ts:30` (migrations) and not line 31 (`seed.json`), which is the same defect. The author sees the second one only after fixing the first and running again. |

Notes: High 1 re-checked in throwaway clones: done test-writer dependency → PASS (c); PENDING-only first commit → FAIL (c); open test-writer dependency with no own tests → FAIL (c), with own tests first → PASS. High 2: 32 mutants, 30 killed, 2 survived (#1 and an equivalent --no-merges). (b) and (d) give 0 false hits over all of src/, test/ and tests/ on 5fb0163; conditional { skip } is allowed. 14 merged branches reconstructed: 9 pass, the rest fail only on true findings or #3. All factory/scripts/tests/*.sh exit 0 under bash 3.2.57.
````

Closure: Passed. Findings 1-4 to `.m1-gathered` (Mediums 1 and 2, Lows 3 and 4, with Lows 5 and 6 of round 1).

## Handoff log

- 2026-12-29 coordinator: seeded on the owner's request to cut build time without lowering quality.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: built; tests first (failing), script, docs, AC4 against two real branches, mutants. Released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). built: tests first, pre-review.sh, docs, AC4, mutants; Pre-flight filled
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: released to in-progress/. round 1 FAIL: two Highs
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: round 1 fixes (Highs 1 and 2, Mediums 3 and 4); Lows 5 and 6 seeded as `p0f-66-pre-review-check.m1-gathered`. Released for round 2.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 2). round 1 fixes: Highs 1 and 2, Mediums 3 and 4; Lows to .m1-gathered
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: round 2 PASS. `factory/agents/implementer.md` was already in this card's `modules:`; on the coordinator's instruction, as a recorded exception, step 6 gained one line (a FAIL caused only by the parent's commits on a split-code chain fix card is noted in Pre-flight, not fixed) until `.m1-gathered` AC1 fixes the diff base. Round 2 findings 1-4 appended to `.m1-gathered`. Factory card: no app merge.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: released to done/. Passed: round 2 VERDICT: PASS
