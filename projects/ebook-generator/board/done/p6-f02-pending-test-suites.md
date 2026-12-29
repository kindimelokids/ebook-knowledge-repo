---
id: p6-f02-pending-test-suites
title: "npm test skips the suites listed in tests/PENDING, so a test-first suite can merge while its implementer card is open"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/package.json, ebook-app/tests/PENDING, ebook-app/test/package-scripts.test.ts]
depends_on: []
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T15:36:30+0530
branch: card/p6-f02-pending-test-suites
review_round: 2
review_lines: 1
---

# p6-f02-pending-test-suites — `npm test` skips the pending suites

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [AC evidence](#ac-evidence)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Coordinator decision 2026-12-29, owner-delegated: recommended option (HANDOFF §Decisions). A test-first suite merges to master
when its card or chain closes, so the chain rules and `claim.sh` work unchanged. Master stays green because `npm test` skips
each directory listed in `ebook-app/tests/PENDING` (one line per suite: the directory, then the implementer card or cards that
make it pass; the last of them removes its line). The suite still runs by hand with ADR 0010's command.

## Acceptance criteria

- [x] AC1 — Given a directory listed in `tests/PENDING`, when `npm test` runs, then every `*.test.ts` under it is skipped and
  every other suite runs; a test in `test/package-scripts.test.ts` proves it with a throwaway pending directory (never a real suite).
- [x] AC2 — Given a line of `tests/PENDING` that does not name an existing directory under `tests/`, or names no implementer
  card, or is not `<dir>  <card> [<card>...]`, when `npm test` runs, then it fails loudly naming the line (comments `#` and blank lines allowed).
- [x] AC3 — `tests/PENDING` holds `tests/f02-quote  p6-f02-06-catalog-quote p6-f02-09-price-shown-and-held` and
  `tests/f02-pay  p6-f02-07-per-book-payment p6-f02-11-pay-accepts-order`. **Revised in round 1 (finding 4):** this card adds the quote line only, in the merge commit of the quote chain (AC4 step 2); the `tests/f02-pay` line is added by the merge commit of `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` (its AC9, AC10), because neither suite's directory is on master until its chain merges and a line naming a missing directory fails `npm test` (AC2).
- [x] AC4 — After this lands on master, merge chain `p6-f02-03-quote-tests` into master per split-code-cards rule 5, from
  `chain.sh --tip p6-f02-03-quote-tests`; run the full suite on master: green. Remove the chain's line from HANDOFF Known gaps.
- [x] AC5 — ADR 0010's command (`node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 tests/f02-quote/*.test.ts`)
  still runs the pending suite by hand, and still fails only on the missing catalog.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/package.json` | the `test` script |
| `projects/ebook-generator/adr/0010-test-tooling.md` §Decision 2, 4 | the command and what it globs |
| `factory/standards/split-code-cards.md` §Closing a chain card | AC4 |
| `projects/ebook-generator/board/HANDOFF.md` §Known gaps (the chain line) | AC4 |

## Out of scope

- The factory documents that tell test-writers and implementers about `tests/PENDING` → `p0f-63-test-first-branches-merge-with-implementer`.
- Making any pending suite pass.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 2 items fixed before round 1 (`tsc --noEmit` rejected the test's `env` typing twice: `7031ed7`, `049a85b`); round 1's findings are fixed below. Implementation-card items checked: full suite run (`npm test`: 118 pass, 0 fail), a test per criterion, failing-first (below), only the three declared modules touched, no dependency, no skipped or `.only` test, no dead code.

## AC evidence

Code: ebook-app branch `card/p6-f02-pending-test-suites`, commits `80c4831`, `7031ed7`, `049a85b` on master `c750d6a`. Tests: `test/package-scripts.test.ts`.

| AC | Result | Evidence |
|---|---|---|
| AC1 | met | tests `AC1: npm test skips every test file under a directory listed in tests/PENDING and runs every other suite` (incl. a sibling `tests/pend-also-live`, comments and blank lines) and `AC1: a suite that is not listed ... still fails npm test`. Each runs the `test` script exactly as written in `package.json`, with `sh -c`, in a throwaway folder (`mkdtemp`), so no real suite is touched. Skipped suites there fail on purpose: exit 0 and `ran.txt` prove they never ran |
| AC2 | met | six tests, one per bad line: missing directory, path outside `tests/`, `tests/../test`, no card, `-` as separator, upper-case card id. Each: exit non-zero, stderr holds `tests/PENDING line 3` and the line text, and no suite ran. Plus `AC2: tests/PENDING of this repo is a valid file` |
| AC3 | quote line: to be added at AC4 step 2; pay line: carried by `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` (AC9, AC10) | `tests/PENDING` holds its header comments only. Both directories it must name are not on master (`tests/f02-quote` is on the unmerged chain, `tests/f02-pay` on `p6-f02-04-pay-tests`, in `review/`); a line naming a missing directory fails `npm test` (AC2), so the lines go in with the chains |
| AC4 | **open** | closure plan in the log; to be done after the review passes |
| AC5 | met on a trial merge, shown again at AC4 | with `tests/f02-quote` from `origin/card/p6-f02-03-quote-tests.f1-suite-matches-map` and a line for it in `tests/PENDING` (both reverted, nothing committed): `npm test` printed `tests/PENDING: skipping tests/f02-quote/`, 118 pass 0 fail; ADR 0010's command on the suite: `tests 31, pass 0, fail 31`, all 31 `AssertionError: catalog (tiers, prices, quote) is not implemented yet: src/modules/catalog/index.ts does not exist (p6-f02-06 makes this pass)` |
| AC19 (earlier card) | still met | its test was rewritten to run the script the same way (the old one parsed the script's file patterns, which are now code) |

Failing first: with the new tests and no script change, `node --import ./test/helpers/tsx-register.ts --test test/package-scripts.test.ts` failed 9 of 12 before `package.json` and `tests/PENDING` were written; then 12 of 12. (The first version of this line said 11 of 12; the reviewer re-ran it against the `c750d6a` script and got 9: the AC19 run-the-script test, the `npm start` test and AC20 pass against the old script, since they check behaviour it already had.) Round 1 fixes were test-first too: of the 21 tests after them, 2 failed against the previous runner (a doubled slash, wrong case) and the rest are guards that pass and are killed by mutation: deleting `d.startsWith("tests/") && ` fails 3 tests, deleting the `isDirectory` check fails 1, deleting the empty-list refusal fails 1.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: FAIL (fresh reviewer-code, Opus 5.5 high, 2026-12-29)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | ebook-app test/package-scripts.test.ts:77 | The test "AC2: … for a path outside tests/" (`src  p9-card-one`) passes without checking the rule it is named for. The temp folder has no `src` directory, so the missing-directory check is what rejects the line. Mutation: with `d.startsWith("tests/") && ` deleted from the `test` script, the file still passes 12/12. No other test catches it (`tests/../test` is caught by the normalize check). | Once that guard goes, the line `test  p6-x` is accepted. `npm test` then skips every implementer test under `test/` and exits 0: master shows green while nothing runs. The guard works today: `test  p6-x` and `src  p6-x`, both existing directories, exit 1 and name the line. Rated High, not the agent file's default Critical, because the shipped behaviour is correct and the failure needs a later edit. |
| 2 | Medium | projects/ebook-generator/adr/0010-test-tooling.md:29, :55, :104 | (a) ADR 0010 now contradicts the shipped script. Decision 2 says `npm test` runs "exactly" the glob command. Decision 8 says a change to the script's runner is a new, superseding ADR. E4 still cites `package.json` `test` at `6e01f17`. The ADR is `proposed` (templates/adr.md: it becomes accepted only at the gate), and AGENTS.md forbids editing only accepted ADRs, so amending Decisions 2, 8 and E4 is enough; superseding is not needed. No card on the board does it. | If Amit accepts 0010 as written, it records a command `npm test` no longer runs, and from then on only a new ADR can fix it. A session that follows Decision 2 by running the glob on master gets 31 quote failures (plus the pay suite's once it lands) and takes them for regressions. A later card reading Decision 8 treats the `tests/PENDING` runner as an unauthorised runner change. Needs an architect card before the gate. |
| 3 | Medium | board/review/p6-f02-pending-test-suites.md:102 | (b) Closure plan step 3 leaves out deleting the chain branches on origin (`card/p6-f02-03-quote-tests`, `card/p6-f02-03-quote-tests.f1-suite-matches-map`). split-code-cards §Closing requires this after a rule-5 merge, and `cleanup.sh` does not delete remote branches. | Both branches stay on origin after the merge. Under rule 4, a later closer finds `origin/card/<root>` still there and must fall back to the merge-base check, and `chain.sh --tip` keeps printing a merged branch. |
| 4 | Medium | board/review/p6-f02-pending-test-suites.md:97, :103 | (b) Step 4 ticks "AC3 (quote line only)": a criterion half met is marked met. The pay half already sits in `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` (its merge commit adds the `tests/f02-pay` line, lines 96-101), but the plan does not cite it. It also asks the coordinator for a note that already exists. | AC3 reads as met while `tests/PENDING` has no `tests/f02-pay` line. If the f1 card's criterion is dropped or missed, the pay chain merges without the line and master goes red with the pay suite's failures, with nothing on this card pointing at the cause. |
| 5 | Low | ebook-app package.json:12 | Edge cases in the format. `tests/f02-quote//` and the wrong-case `tests/F02-Quote` (accepted because the Mac's disk ignores case) both pass validation and print "skipping …", yet the suite runs. A directory with a space cannot be listed at all: it is rejected as a missing directory, and the `tests/PENDING` header does not say so. | A closer who mistypes the line reads "skipping tests/F02-Quote/" and then sees 31 failures. Loud, but the message is false. |
| 6 | Low | ebook-app test/package-scripts.test.ts (whole file) | Guards with no test; mutations survive for each: the directory-only check, removing the trailing slash, the empty-file-list refusal, `--test-concurrency=1` (AC20 checks only `--import`), and reporting every bad line rather than the first. | With the directory-only check removed, a line naming a file (`tests/live/l.test.ts  p6-x`) is accepted and skips nothing. Nothing currently catches that edit. |
| 7 | Low | board/review/p6-f02-pending-test-suites.md:82 | Wrong count in the failing-first evidence: it says "failed 11 of 12". I re-ran the new tests against the `c750d6a` script with no `tests/PENDING`: 9 of 12 fail. The AC19, `npm start` and AC20 tests pass. | A later reviewer who checks the number gets a different one. |

Notes: Card branch 049a85b merges cleanly onto master 59a51fe; npm ci 0, tsc 0, npm test 142/142 (one run had 1 failure only because ../knowledge-repo was not beside the temp worktree). Closure trial (both suites + both PENDING lines): npm test printed skipping both, 142/142; ADR 0010 command on quote suite 31/31 fail on missing catalog. AC5 holds. Runner attacks under bash 3.2 and npm test: prefix collision, trailing slash, CRLF, tabs, spaces, BOM, comments, blanks, duplicates all correct; missing dir, no card, bad ids, inline #, tests, tests/, tests/., ./tests/x, a file all fail loudly naming the line; failing test exits non-zero; old glob and new list match file for file (22 on master, 30 with suites). Extra args ignored as before. AC3 deviation sound. AC4 a closure step, not graded. Not a chain card. Diff in 3 declared modules. Cleanup done; no .env read, no paid call.
````


- Round 2: PASS (fresh reviewer-code, Opus 5.5 high, 2026-12-29)

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | board/review/p6-f02-pending-test-suites.md:121-122 | Closure plan step 3 runs `cleanup.sh --card p6-f02-pending-test-suites --apply` while the card is still outside `done/`. Step 4 then releases it to `done` and runs no cleanup afterwards. definition-of-done §Closing order steps 4-5 say release first, then clean up. `cleanup.sh` (lines 69-80) treats a worktree whose card is not in `done/` as `live`: it removes nothing and does not count it as a finding. | A closer who follows the plan sees `findings: 0` in step 3 even though this card's worktree and local `card/` branch still exist. After step 4 the card is in `done/` with its worktree in place, which is an unfinished step 5. The next `cleanup.sh` run reports it as an orphan. |
| 2 | Low | ebook-app package.json:12 | The new exact-spelling check (`readdirSync(path.dirname(d)).includes(path.basename(d))`) checks only the last part of the path. Earlier parts are still matched without regard to case or Unicode form, because APFS matches names that way. | With the folder `tests/a/b`, the line `tests/A/b  p9-a` is accepted. The runner prints `tests/PENDING: skipping tests/A/b/` and then runs the suite, which fails, exit 1. A parent whose name is NFD on the line and NFC on disk does the same. Master goes red loudly, but the message is false. This is what round 1 finding 5 described, now only for the earlier parts of the path. |
| 3 | Low | ebook-app package.json:12 (`list`) | `readdirSync(dir, { recursive: true })` follows symlinked directories. The old glob does not (checked with `fs.globSync`). | Given `tests/link -> real` and the line `tests/real  p9-a`, the suite still runs, through `tests/link/r.test.ts`, and exits 1. Every symlinked directory also makes its files run twice. A symlink loop (`tests/loop -> ..`) lists 291 entries. No symlink is under `test/` or `tests/` today (the repo's only symlinks are the two under `.claude/`). |
| 4 | Low | ebook-app test/package-scripts.test.ts (bad-line table, :75-87) | No test covers the `fs.existsSync(path.dirname(d)) &&` guard. Of 16 mutants, it is the only one that survives (21/21 pass). | If that guard is deleted, the line `tests/nope/b  p9-a` makes `readdirSync` throw ENOENT. `npm test` exits 1 with a stack trace and never names the line, which AC2 requires. Today the line is named correctly. |

Notes: Card branch 6b329e8; real npm ci, ../knowledge-repo linked. tsc 0; npm test 151/151. Trial merge onto master 884b48b clean, npm test 165/165; quote chain tip then merges cleanly; ADR 0010 command on that suite 31 tests, 31 failing on missing catalog (AC5 holds). Round 1 closed: finding 1 mutation now fails 3 tests; 15 other mutants killed except finding 4's; new tests fail 2 of 21 against 049a85b; findings 3, 4, 7 fixed in card text; finding 2 became p6-f02-adr-0010-pending-runner (sound). Attacks held: trailing slash, nested dirs, parent+child, missing parent, doubled slash, wrong-case last part, NFC/NFD last part; unreadable dir crashes loudly; failing suite exits 1. File lists match (23 on master, 31 with both suites). Closure plan otherwise follows rule 5. AC4 not graded. No .env read, no paid call.
```


## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: seeded on the coordinator's decision. `modules:` names `ebook-app/test/package-scripts.test.ts` and also `ebook-app/test`: `claim.sh` matches module strings exactly, so the file alone would let this card and `p6-f02-01-order-form.m2-gathered` (which holds `ebook-app/test`) be claimed together; naming `ebook-app/test` serialises it after m2. `package.json` is also held by `p6-f02-07-per-book-payment`, so the two serialise. Not claimed.
- 2026-12-29 coordinator edit: dropped `ebook-app/test` from `modules:` so this card can run while `p6-f02-02-topic-check.m1-gathered` (in review, holds `ebook-app/test`, does not touch `package-scripts.test.ts`) closes. The coordinator will not start `p6-f02-01-order-form.m2-gathered` until this card is done, since `claim.sh` would not see that overlap.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-implementer (Sonnet 5.5): built AC1, AC2, AC5; released to review with **AC3 deferred and AC4 open**. Branch pushed, not merged.
  - **Mechanism.** The `test` script is now `node -e '<runner>'`, inline in `package.json` (the card's modules allow no runner file). It reads `tests/PENDING` (comments `#`, blank lines; `<dir>  <card> [<card>...]`; `<dir>` must be an existing directory under `tests/`, no `..`; cards `[a-z0-9][a-z0-9.-]*`), prints `tests/PENDING line N (<line>): <why>` to stderr and exits 1 on a bad line, else runs `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 <every test/*.test.ts and tests/**/*.test.ts outside the listed directories>`. No dependency; no bash, so it is the same on macOS bash 3.2 and anywhere node runs. It refuses to run with an empty file list (node would otherwise discover every file).
  - **Needs a decision, ADR 0010.** Decision 2 says `npm test` runs "exactly" the old glob command, and Decision 8 says a change to the script's runner is a new ADR. The flags and the hook are unchanged; only the file list now comes from a script. I took the card as authority and did not touch the ADR (not in the card's modules). Decision 2's text is now stale: carded by the coordinator as `p6-f02-adr-0010-pending-runner` (round 1, finding 2: amend Decisions 2, 8 and E4 of the proposed ADR; a gate prerequisite). `p0f-63` documents `tests/PENDING` for test-writers.
  - **AC3 deviation.** Cannot hold on this branch or on master after step 1 of AC4: neither `tests/f02-quote` nor `tests/f02-pay` is on master, and AC2 makes a line naming a missing directory fail `npm test`, so the lines would turn master red. Instead: the `tests/f02-quote  p6-f02-06-catalog-quote p6-f02-09-price-shown-and-held` line is added in the same merge commit that brings the quote chain (AC4 step 2). The `tests/f02-pay  p6-f02-07-per-book-payment p6-f02-11-pay-accepts-order` line is added by the merge commit of `p6-f02-04-pay-tests.f1-refunds-out-and-alert-key` (its AC9, AC10), so it is not this card's. AC3 above is revised to say so (round 1, finding 4).
  - **Test design note.** `test/package-scripts.test.ts` AC19 was rewritten, as its old form parsed the script for glob patterns. The new tests run the script for real in a temp folder with `NODE_TEST_CONTEXT` unset (otherwise the inner `node --test` behaves as a child of the outer run and runs nothing).
  - **Closure plan for AC4 (reviewer and closer follow this).** The card releases to `review/` with AC4 open. After `VERDICT: PASS`, the closer, in order:
    1. Closing order step 2 as usual: `git -C ebook-app` merge `card/p6-f02-pending-test-suites` into master `--no-ff`; full `npm test` on master green; push master.
    2. `git pull --rebase` in the board checkout; `chain.sh --may-merge p6-f02-03-quote-tests` must exit 0 (it did at 2026-12-29); `chain.sh --tip p6-f02-03-quote-tests` should print `origin/card/p6-f02-03-quote-tests.f1-suite-matches-map`. Merge that tip into master `--no-ff --no-commit`, add the line `tests/f02-quote  p6-f02-06-catalog-quote p6-f02-09-price-shown-and-held` to `tests/PENDING`, commit, run `npm test` on master (green; output shows `tests/PENDING: skipping tests/f02-quote/`), then run ADR 0010's command on the quote suite (expect 31 failing, 0 passing, all naming the missing catalog), push master. Record both in HANDOFF (split-code-cards rule 5).
    3. Remove the HANDOFF Known-gaps line about chain `p6-f02-03-quote-tests`; delete both chain branches on origin (`git -C ebook-app push origin --delete card/p6-f02-03-quote-tests card/p6-f02-03-quote-tests.f1-suite-matches-map`; `cleanup.sh` does not delete remote branches; split-code-cards §Closing), then run `cleanup.sh --card <id> --apply` for the cards of the chain (`p6-f02-03-quote-tests`, `p6-f02-03-quote-tests.f1-suite-matches-map`) and this card; re-run without `--apply` until `findings: 0`.
    4. Tick AC3 (as revised: the quote line) and AC4 on this card, release to `done`.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). AC1, AC2, AC5 built; AC3 deferred, AC4 open (closure plan in the handoff log)
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to in-progress/. round 1 FAIL: fixing High 1 and the Medium/Low findings
- 2026-12-29 s-implementer (Sonnet 5.5), round 1 fixes (app commit `6b329e8`, on a merge of master `59a51fe`; `tsc` clean; `npm test` 151 pass, 0 fail):
  - High 1: the outside-`tests/` test uses `src` and the new `test  p9-card-one` line, both existing directories in the fixture. Mutation: deleting `d.startsWith("tests/") && ` from the script now fails 3 tests (it survived 12/12 before).
  - Low 5: the runner compares the line with `readdirSync` of the parent (exact spelling, case included), refuses a doubled slash; one trailing slash stays allowed. `tests/PENDING` header says names cannot contain spaces. Low 6: tests for a file, doubled slash, wrong case, a space, every bad line reported, one trailing slash, the empty-list refusal, `--test-concurrency=1`.
  - Mediums 3 and 4, Low 7: this card's text (AC3 revised, closure plan step 3 deletes both remote branches, count corrected). Medium 2: card `p6-f02-adr-0010-pending-runner` seeded in `todo/` (architect), depends on this card; HANDOFF Known gaps carries the gate prerequisite.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 2). round 1 fixes: High 1, Mediums 2-4, Lows 5-7; AC4 still open for after the PASS
- 2026-12-29 s-implementer (Sonnet 5.5), closure after round 2 PASS. Closing order followed as the reviewer's finding 1 requires: merge, push, release to `done`, then cleanup (the plan above put cleanup before the release; superseded by this entry).
  - (a) ebook-app master `884b48b` -> `07bc831` `merge card/p6-f02-pending-test-suites` (`--no-ff`): `tsc` clean, `npm test` 165 pass, 0 fail; pushed.
  - (b) `chain.sh --may-merge p6-f02-03-quote-tests` exit 0; `--tip` = `origin/card/p6-f02-03-quote-tests.f1-suite-matches-map`. Merged `--no-ff` as `8e07e63`, its commit adding `tests/f02-quote  p6-f02-06-catalog-quote p6-f02-09-price-shown-and-held` to `tests/PENDING` (AC3, quote line). `npm test` on master: `tests/PENDING: skipping tests/f02-quote/`, 165 pass, 0 fail. ADR 0010's command on the quote suite: 31 tests, 0 pass, 31 fail, all 31 `catalog (tiers, prices, quote) is not implemented yet` (AC5). Pushed.
  - (c) Deleted on origin: `card/p6-f02-03-quote-tests`, `card/p6-f02-03-quote-tests.f1-suite-matches-map`, `card/p6-f02-pending-test-suites`.
  - (d) HANDOFF Known-gaps chain line removed; merge recorded there.
  - Round 2 findings 2-4 (Low) are card `p6-f02-pending-test-suites.m1-gathered`; finding 1 is this entry.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 2 VERDICT: PASS
