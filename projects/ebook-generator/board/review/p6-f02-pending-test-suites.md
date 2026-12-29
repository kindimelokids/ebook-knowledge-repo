---
id: p6-f02-pending-test-suites
title: "npm test skips the suites listed in tests/PENDING, so a test-first suite can merge while its implementer card is open"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/package.json, ebook-app/tests/PENDING, ebook-app/test/package-scripts.test.ts]
depends_on: []
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T15:36:30+0530
branch: card/p6-f02-pending-test-suites
review_round: 1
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

- [ ] AC1 — Given a directory listed in `tests/PENDING`, when `npm test` runs, then every `*.test.ts` under it is skipped and
  every other suite runs; a test in `test/package-scripts.test.ts` proves it with a throwaway pending directory (never a real suite).
- [ ] AC2 — Given a line of `tests/PENDING` that does not name an existing directory under `tests/`, or names no implementer
  card, or is not `<dir>  <card> [<card>...]`, when `npm test` runs, then it fails loudly naming the line (comments `#` and blank lines allowed).
- [ ] AC3 — `tests/PENDING` holds `tests/f02-quote  p6-f02-06-catalog-quote p6-f02-09-price-shown-and-held` and
  `tests/f02-pay  p6-f02-07-per-book-payment p6-f02-11-pay-accepts-order`.
- [ ] AC4 — After this lands on master, merge chain `p6-f02-03-quote-tests` into master per split-code-cards rule 5, from
  `chain.sh --tip p6-f02-03-quote-tests`; run the full suite on master: green. Remove the chain's line from HANDOFF Known gaps.
- [ ] AC5 — ADR 0010's command (`node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 tests/f02-quote/*.test.ts`)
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-29, 2 items fixed (`tsc --noEmit` rejected the test's `env` typing twice: `7031ed7`, `049a85b`). Implementation-card items checked: full suite run (`npm test`: 118 pass, 0 fail), a test per criterion, failing-first (below), only the three declared modules touched, no dependency, no skipped or `.only` test, no dead code.

## AC evidence

Code: ebook-app branch `card/p6-f02-pending-test-suites`, commits `80c4831`, `7031ed7`, `049a85b` on master `c750d6a`. Tests: `test/package-scripts.test.ts`.

| AC | Result | Evidence |
|---|---|---|
| AC1 | met | tests `AC1: npm test skips every test file under a directory listed in tests/PENDING and runs every other suite` (incl. a sibling `tests/pend-also-live`, comments and blank lines) and `AC1: a suite that is not listed ... still fails npm test`. Each runs the `test` script exactly as written in `package.json`, with `sh -c`, in a throwaway folder (`mkdtemp`), so no real suite is touched. Skipped suites there fail on purpose: exit 0 and `ran.txt` prove they never ran |
| AC2 | met | six tests, one per bad line: missing directory, path outside `tests/`, `tests/../test`, no card, `-` as separator, upper-case card id. Each: exit non-zero, stderr holds `tests/PENDING line 3` and the line text, and no suite ran. Plus `AC2: tests/PENDING of this repo is a valid file` |
| AC3 | **deferred, see log** | `tests/PENDING` holds its header comments only. Both directories it must name are not on master (`tests/f02-quote` is on the unmerged chain, `tests/f02-pay` on `p6-f02-04-pay-tests`, in `review/`); a line naming a missing directory fails `npm test` (AC2), so the lines go in with the chains |
| AC4 | **open** | closure plan in the log; to be done after the review passes |
| AC5 | met on a trial merge, shown again at AC4 | with `tests/f02-quote` from `origin/card/p6-f02-03-quote-tests.f1-suite-matches-map` and a line for it in `tests/PENDING` (both reverted, nothing committed): `npm test` printed `tests/PENDING: skipping tests/f02-quote/`, 118 pass 0 fail; ADR 0010's command on the suite: `tests 31, pass 0, fail 31`, all 31 `AssertionError: catalog (tiers, prices, quote) is not implemented yet: src/modules/catalog/index.ts does not exist (p6-f02-06 makes this pass)` |
| AC19 (earlier card) | still met | its test was rewritten to run the script the same way (the old one parsed the script's file patterns, which are now code) |

Failing first: with the new tests and no script change, `node --import ./test/helpers/tsx-register.ts --test test/package-scripts.test.ts` failed 11 of 12 (every PENDING test, and the AC2 file test: `ENOENT tests/PENDING`) before `package.json` and `tests/PENDING` were written; then 12 of 12.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: seeded on the coordinator's decision. `modules:` names `ebook-app/test/package-scripts.test.ts` and also `ebook-app/test`: `claim.sh` matches module strings exactly, so the file alone would let this card and `p6-f02-01-order-form.m2-gathered` (which holds `ebook-app/test`) be claimed together; naming `ebook-app/test` serialises it after m2. `package.json` is also held by `p6-f02-07-per-book-payment`, so the two serialise. Not claimed.
- 2026-12-29 coordinator edit: dropped `ebook-app/test` from `modules:` so this card can run while `p6-f02-02-topic-check.m1-gathered` (in review, holds `ebook-app/test`, does not touch `package-scripts.test.ts`) closes. The coordinator will not start `p6-f02-01-order-form.m2-gathered` until this card is done, since `claim.sh` would not see that overlap.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-implementer (Sonnet 5.5): built AC1, AC2, AC5; released to review with **AC3 deferred and AC4 open**. Branch pushed, not merged.
  - **Mechanism.** The `test` script is now `node -e '<runner>'`, inline in `package.json` (the card's modules allow no runner file). It reads `tests/PENDING` (comments `#`, blank lines; `<dir>  <card> [<card>...]`; `<dir>` must be an existing directory under `tests/`, no `..`; cards `[a-z0-9][a-z0-9.-]*`), prints `tests/PENDING line N (<line>): <why>` to stderr and exits 1 on a bad line, else runs `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 <every test/*.test.ts and tests/**/*.test.ts outside the listed directories>`. No dependency; no bash, so it is the same on macOS bash 3.2 and anywhere node runs. It refuses to run with an empty file list (node would otherwise discover every file).
  - **Needs a decision, ADR 0010.** Decision 2 says `npm test` runs "exactly" the old glob command, and Decision 8 says a change to the script's runner is a new ADR. The flags and the hook are unchanged; only the file list now comes from a script. I took the card as authority and did not touch the ADR (not in the card's modules). Decision 2's text is now stale: the coordinator should amend or supersede it (a card for it; also `p0f-63`, which documents `tests/PENDING` for test-writers).
  - **AC3 deviation.** Cannot hold on this branch or on master after step 1 of AC4: neither `tests/f02-quote` nor `tests/f02-pay` is on master, and AC2 makes a line naming a missing directory fail `npm test`, so the lines would turn master red. Instead: the `tests/f02-quote  p6-f02-06-catalog-quote p6-f02-09-price-shown-and-held` line is added in the same merge commit that brings the quote chain (AC4 step 2). The `tests/f02-pay  p6-f02-07-per-book-payment p6-f02-11-pay-accepts-order` line must be added by whoever merges `p6-f02-04-pay-tests` (its chain closer); **the coordinator should put that in `p6-f02-04-pay-tests`'s notes or `p0f-63`**. The reviewer should judge AC3 against this plan.
  - **Test design note.** `test/package-scripts.test.ts` AC19 was rewritten, as its old form parsed the script for glob patterns. The new tests run the script for real in a temp folder with `NODE_TEST_CONTEXT` unset (otherwise the inner `node --test` behaves as a child of the outer run and runs nothing).
  - **Closure plan for AC4 (reviewer and closer follow this).** The card releases to `review/` with AC4 open. After `VERDICT: PASS`, the closer, in order:
    1. Closing order step 2 as usual: `git -C ebook-app` merge `card/p6-f02-pending-test-suites` into master `--no-ff`; full `npm test` on master green; push master.
    2. `git pull --rebase` in the board checkout; `chain.sh --may-merge p6-f02-03-quote-tests` must exit 0 (it did at 2026-12-29); `chain.sh --tip p6-f02-03-quote-tests` should print `origin/card/p6-f02-03-quote-tests.f1-suite-matches-map`. Merge that tip into master `--no-ff --no-commit`, add the line `tests/f02-quote  p6-f02-06-catalog-quote p6-f02-09-price-shown-and-held` to `tests/PENDING`, commit, run `npm test` on master (green; output shows `tests/PENDING: skipping tests/f02-quote/`), then run ADR 0010's command on the quote suite (expect 31 failing, 0 passing, all naming the missing catalog), push master. Record both in HANDOFF (split-code-cards rule 5).
    3. Remove the HANDOFF Known-gaps line about chain `p6-f02-03-quote-tests`; run `cleanup.sh --card <id> --apply` for the cards of the chain (`p6-f02-03-quote-tests`, `p6-f02-03-quote-tests.f1-suite-matches-map`) and this card; re-run without `--apply` until `findings: 0`.
    4. Tick AC4 and AC3 (quote line only) on this card, release to `done`.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). AC1, AC2, AC5 built; AC3 deferred, AC4 open (closure plan in the handoff log)
