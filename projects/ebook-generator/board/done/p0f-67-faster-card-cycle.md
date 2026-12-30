---
id: p0f-67-faster-card-cycle
title: Cut a simple code card's claim-to-done time from ~45 min to 15-20 min, with every check kept
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/pre-review.sh, factory/scripts/merge-card.sh, factory/scripts/release.sh, factory/scripts/claim.sh, factory/scripts/lib.sh, factory/scripts/tests/, factory/standards/definition-of-done.md, factory/standards/review-loop.md, factory/agents/implementer.md, factory/agents/reviewer-code.md, factory/templates/task-card.md]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-30T20:05:08+0530
branch: 
created: 2026-12-30
review_round: 2
review_lines: 1
---

# p0f-67-faster-card-cycle — a simple card in 15-20 minutes, no check removed

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Owner, 2026-12-30, in chat: "Seed the card", after asking that a simpler card finish "within 4-5 minutes" and agreeing
to target 15-20 min, as the timeline below shows that independent review and a 4-5 min card can't both fit.

Measured from git (knowledge-repo and ebook-app commit times), `p6-f02-18-author-name-on-the-form`, 2026-12-30:

| Step | Min |
|---|---|
| claim, release (modules missed two test files), claim again | 3 |
| read card, worktree, failing tests | 3 |
| code, tests green | 2 |
| implementer pre-flight: full suite, lint, `pre-review.sh`, AC evidence table, handoff | 15 |
| reviewer-code round 1: read, re-run tests, verdict | 14 |
| merge, re-test, closure, release | 8 |

`p6-f02-16` and `p6-f08-12` match (44 min each; code in 3-7 min). Across 55 `p6-` cards: median 55 min,
build 16 min, review 40 min. Code is ~10% of a card; verification ~65%; ceremony ~25%. The full suite runs about
three times per card.

This card removes the repeated work and the hand-written paperwork. **Quality bar unchanged:** every card still has
an independent reviewer, test-first evidence, a full-suite run that gates the merge, and max 2 review rounds; payment,
refund and deletion cards keep `xhigh` review.

## Acceptance criteria

- [x] AC1 — **One full-suite run per card, on the merge result.** The implementer's pre-flight and the reviewer run
  only the tests the card touches (its new and changed test files, plus the suites of the modules in `modules:`);
  `merge-card.sh` runs the full suite once on the merge result and refuses the merge on any failure. A planted
  failing test in an untouched module is caught by that run (self-test in `factory/scripts/tests/`).
- [x] AC2 — **Paperwork by script.** `pre-review.sh` (or a script it calls) writes the card's AC-to-evidence table
  skeleton from the test run (test names, pass/fail, commit ids) and the pre-flight handoff line; the implementer
  fills only the evidence it cannot derive. No AC is ticked by the script without a passing test or a recorded
  artifact naming it.
- [x] AC3 — **Closure in one command.** One command does merge (AC1), records the verdict and the merge commit on the
  card, and releases to `done` in a single knowledge-repo commit, where today it takes three or more. `release.sh`'s
  verdict check still reads the same line.
- [ ] AC4 — **Review depth by risk, written down.** `review-loop.md` and `reviewer-code.md` give two tiers: *light* for
  a card with no payment, refund, deletion, auth or migration path and a diff under a stated size (diff + touched
  tests + ACs only; effort `medium`); *full* for the rest (today's review; `high`, or `xhigh` for payment, refund and
  deletion). The tier is set by a rule the script can check (paths and diff size), not by the author's say-so.
  — Broken by round 2 High 1 (money words): `p0f-67-faster-card-cycle.f1-money-words`.
- [x] AC5 — **Modules checked at claim.** `claim.sh` warns (exit code documented) when a card's `Files to load` or its
  named test files fall outside `modules:`, so the claim, release and claim again seen on `p6-f02-18` does not recur.
- [ ] AC6 — **Measured.** After the change, run three simple `p6-` cards (or replay three done ones on a scratch
  branch) and record claim-to-done per step in the table above's shape on this card. Target ≤ 20 min each. If a card
  misses the target, record why; do not remove a check to hit it. — Partly; see
  `p0f-67-faster-card-cycle.m3-measure-the-cycle` (round 1, Medium 5).
- [ ] AC7 — `definition-of-done.md` §Closing order, `implementer.md` and `task-card.md` describe the new flow;
  `factory/scripts/tests/` passes, including new self-tests for AC1, AC3, AC4 and AC5.
  — Broken by round 2 High 2 (no legal path after a round-2 PASS whose merge fails): `p0f-67-faster-card-cycle.f2-round2-merge-path`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Which gate applies, §Closing order | the flow to shorten |
| `factory/standards/review-loop.md` §Rounds, §Follow-up cards | review tiers (AC4) |
| `factory/agents/reviewer-code.md` | what the reviewer runs today |
| `factory/scripts/pre-review.sh`, `merge-card.sh`, `release.sh`, `claim.sh`, `lib.sh` | the scripts changed |
| `factory/scripts/tests/` (list, then only the files for these scripts) | self-tests |
| `projects/ebook-generator/board/done/p6-f02-18-author-name-on-the-form.md` | a real card's pre-flight and closure |

## Out of scope

- Merging before review, or batching reviews per milestone (owner chose not to trade quality for speed, 2026-12-30).
- Lowering review effort on payment, refund, deletion or auth cards.
- Chain length across cards: `p5-reorder-milestones-b-to-e` and `p5-a22-remodule-screens`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (§Factory script card) and `reviewer-spec.md`'s
  (§Factory document card, for the five documents) on 2026-12-30, 4 items fixed: (1) the AC table took every test in a
  touched file that named `AC1`, other cards' too: evidence is now the card's own tests (`650993fc`, `8df291ba`);
  (2) a name with an escaped quote was cut short (same commits); (3) two new `FACTORY_` variables broke
  `board-scripts.sh` test 16 (index drift: every variable must be listed in `factory/INDEX.md`, outside `modules:`):
  they became flags, `pre-review.sh --runner` and `merge-card.sh --result` (`84f96c4f`, `b29f5c83`); (4) the
  `--merge` handoff line ended in two full stops (`15e0d80b`, `7755afdd`).

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `pre-review.sh --tests` (`factory/scripts/pre-review.sh:196`, `lib.sh:346` `app_tests_reaching`): changed tests, tests under `modules:`, tests reaching a declared module (by its path, through helpers and `support.ts`, or through the running app; round 1 High 3), less `tests/PENDING`; `tests/pre-review.sh:312` (a failing test of an undeclared module is not run); the full suite runs in CI on the branch head before review, and `merge-card.sh` runs it again on the merge result (header :36): `tests/merge-card.sh:362` (a planted failing test in an untouched module: exit 5, nothing pushed); `reviewer-code.md` Implementation card, `implementer.md` step 4, `definition-of-done.md` implementation gate | yes |
  | AC2 | `pre-review.sh --write` (`:312`): AC table from the run (test name, file:line, pass/fail, commit), the pre-flight block and a handoff line; never ticks without a passing test (`?` / `no`); `tests/pre-review.sh:344`; replay on 3 done cards below: 13 of 14 rows derived, 1 `?` | yes |
  | AC3 | `release.sh <id> done --merge` (`release.sh:335`, `:371`): merge-card.sh, then the `- Closure:` line with the merge commit and the release in one board commit; refusals before any merge (FAIL verdict, not done/, knowledge-repo card, chain card, split); merge failure exits with merge-card's code, nothing moved; a narrower `--suite` only with `--ci <run-url>`, checked against the exact head, and the closure says what ran (round 1 High 2); `tests/merge-card.sh:393`, `:412`; the verdict check is untouched (`board-scripts.sh` 27 AC2 passes) | yes |
  | AC4 | `review-loop.md:107` §Review depth, `reviewer-code.md:35` §Review depth; rule checked by `pre-review.sh`'s `REVIEW` line (`LIGHT_MAX_LINES=200` at `:51`; money and deletion words, this project's included: xhigh; auth, admin, account, secret, migration words and the always-full modules: high; paths, modules and title; round 1 High 1); `tests/pre-review.sh:390` (incl. the limit equal in script and both documents) | yes |
  | AC5 | `claim.sh:29` `scope_warnings` (header documents: WARN, claim stands, exit 0); `tests/board-scripts.sh:1767`; on `p6-f02-18` as first cut (modules without the two re-cut files, main `b15f7f7`) it names `test/orders-not-offered-yet.test.ts` and `test/orders-topic-refusal.test.ts`, the two that forced the release | yes |
  | AC6 | the table under "Measured" below | partly: script steps measured, agent steps carried over; ≤ 20 min missed, why recorded; the real measure is `p0f-67-faster-card-cycle.m3-measure-the-cycle` |
  | AC7 | `definition-of-done.md:40` (Closing order step 4), `implementer.md` steps 4, 6, 7 and Done, `task-card.md` Pre-flight and Review; `tests/pre-review.sh:460`-`:467`; every file in `factory/scripts/tests/` exits 0 (below) | yes |

  Tests (all under macOS `/bin/bash` 3.2.57): tests first, seen failing before each change: `e4d91333` (pre-review 49,
  merge-card 18, claim AC5 8 failures), `650993fc` (3), `84f96c4f` (unknown flags), `15e0d80b` (1). Final runs, all exit 0:
  `pre-review.sh` 177 ok, `merge-card.sh` 194 ok, `board-scripts.sh` 930 ok, `chain.sh` 151 ok, `any-tool.sh`,
  `dry-run.sh`, `fold-scope.sh`, `gate-records.sh`, `known-issues-rule.sh`, `pending-rule.sh`, `session-identity.sh`,
  `worktree-base.sh`. Documents: `review-loop.md` 300 lines, `definition-of-done.md` 300 (their prose re-wrapped to fit;
  the re-wrap alone changed no word: `diff` of the two after `tr -s ' \n'` was empty), `reviewer-code.md` 170, `implementer.md` 96, `task-card.md`
  127; INDEX entries match the `##` headings. Cited elsewhere and not in `modules:`: `factory/INDEX.md` rows and
  `claim-protocol.md` row 0 are incomplete, not wrong: follow-up `p0f-67-faster-card-cycle.m1-index-and-claim-rows`.

  Round 2 (after the round 1 fixes; re-checked against both checklists on 2026-12-30, 1 item fixed: the `pre-review.sh`
  and `claim.sh` headers still said "import" for the wider reach, `12203f7d`): the new tests failed first in `7fe5ea98`
  (pre-review 35, merge-card 29 failures). All exit 0 under `/bin/bash` 3.2.57: `pre-review.sh` 222 ok, `merge-card.sh`
  231 ok, `board-scripts.sh` 930 ok (run on `1776cd1a`; `12203f7d` after it changed only comments and one word of a `claim.sh` WARN, which no test reads), `chain.sh` 151 ok, `any-tool.sh`, `dry-run.sh`, `fold-scope.sh`, `gate-records.sh`,
  `known-issues-rule.sh`, `pending-rule.sh`, `session-identity.sh`, `worktree-base.sh`. Documents: `review-loop.md` 300,
  `definition-of-done.md` 300, `reviewer-code.md` 171, `implementer.md` 98, `task-card.md` 129 lines; INDEX unchanged
  (no heading added). The branch's CI run (implementer step 7) is n/a here: a factory card has no app branch.

### Measured (AC6)

Replay, 2026-12-30: three done simple `p6-` cards, each card branch's tip in a scratch clone with its own merge's first
parent as main (`FACTORY_APP_MAIN`), `pre-review.sh <id> <clone> --tests`, AI keys empty. Every card came out
`REVIEW light (effort medium)` (66, 83, 101 changed source lines), all checks passed, its tests all passed, and the AC
table had 4/4, 5/5 and 4/5 rows with evidence (`f08-12` AC5: `?`). Minutes; **bold** = measured here, the rest
carried from the timeline in the Goal (agent work this card does not change) or estimated (est.):

| Step | `f02-18` before | `f02-18` | `f02-16` | `f08-12` |
|---|---|---|---|---|
| claim (scope WARN at claim: no release and claim again) | 3 | 1 (est.) | 1 (est.) | 1 (est.) |
| read card, worktree, failing tests | 3 | 3 | 3 | 3 |
| code, tests green | 2 | 2 | 5 (est.: 3-7) | 5 (est.: 3-7) |
| implementer pre-flight: `pre-review.sh --write` + fill `?`, walk the checklist (est. 2) | 15 | **3.7** + 2 | **4.4** + 2 | **4.0** + 2 |
| review, light tier: `pre-review.sh --tests` + read diff and ACs at `medium` (est. 3) | 14 | **3.7** + 3 | **4.4** + 3 | **4.0** + 3 |
| `release.sh --merge`: the full suite on the merge (CI proxy, **6.7**) + closure + cleanup (est. 1) | 8 | 7.7 | 7.7 | 7.7 |
| claim to done | 45 | ~26 | ~31 | ~30 |

Target ≤ 20 missed on all three, by 6 to 11 minutes; no check was removed to close it. Why: the card's own tests take
3.7-4.4 min a run on this Mac (12, 13 and 8 files; the browser files dominate; measured while other sessions ran full
suites, so high) and run twice, once for the author and once for the reviewer; the full suite at the merge is ~6.7 min
(median of the last 20 `test` runs on master on GitHub, tsc + `npm test` + build; `merge-card.sh` was not run here,
since the standing rule forbids a full `npm test` on this Mac). Not measured: the agent steps; the next three real
cards will show them. Levers that keep every check, for a later card: run the card's test files in parallel, and let
the reviewer read CI's run on the branch head instead of a second local run.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (factory script card: full tier; it also walks `reviewer-spec.md`'s
  factory document checklist for the five documents). Author: `implementer`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-30 (a fresh `reviewer-code`, Opus 5.5 high): 3 High, 2 Medium, 1 Low.

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/pre-review.sh:236-237 | The light/full rule matches a fixed word list. That list leaves out this project's own words for deletion, auth and payment: `erasure` (used about 73 times in the specs and architecture), `admin`, `sign in` written with a space (the pattern is only `sign-?in`), and `razorpay`. AC4 says no deletion or auth path may get light review. | I ran the real `pre-review.sh` at 7b6eec09 against scratch app branches. (a) A copy of the todo card `p6-f11-01-admin-gate`, titled "Only the admin opens the admin view: a visitor is sent to sign in, a user is refused…", with modules `src/app/admin`, `src/app/api/admin`, `src/modules/admin`, printed `REVIEW light (effort medium)`. That is an authorisation card. (b) A card titled "A user's erasure removes the stray files of their books", with modules `src/modules/library` and `src/modules/blob-store` and a change to `library.ts` (where `eraseStrayFiles` lives), also printed `REVIEW light (effort medium)`. Testing the regexes directly: `src/adapters/razorpay/webhook.ts`, `chargeback`, `gdpr forget a user` and `remove a user's books` all come out LIGHT. `src/modules/billing` is xhigh as it should be. |
| 2 | High | factory/scripts/release.sh:372 (`--suite` at :148) | `release.sh --merge --suite '<cmd>'` lets the closer shrink the card's one full-suite run to any command. The closure line still says "the full suite on the merge result", whatever ran. In practice the full suite is shrunk: 11 done cards closed with a "narrow suite", and this card's own AC6 note cites "the standing rule [that] forbids a full `npm test` on this Mac". So AC1's promise ("runs the full suite once on the merge result and refuses the merge on any failure") does not hold locally, and the gate record is wrong. | `release.sh X done --merge --suite 'npx tsc --noEmit'` merges and pushes after a type check alone, with no test run at all (the author and reviewer ran only the card's own tests). It then writes "Merged by `release.sh --merge` (`merge-card.sh`, the full suite on the merge result)". A test in an untouched module that this card breaks is first seen when CI turns master red after the push. That is the exact failure AC1's planted-test self-test claims to prevent. |
| 3 | High | factory/scripts/lib.sh:346 (`app_tests_reaching`); factory/standards/definition-of-done.md:60 | The card's-tests selection only finds tests that name a declared module's path in their own text. It misses tests that reach the module through a test helper or through the running app (`helpers/server.ts`). Without a narrowed suite, the merge suite does catch such a test (I confirmed this with the planted-test self-test at `tests/merge-card.sh:362`). But by then the review has already passed. The documented way back ("fix `card/<id>` first … rerun") merges the fix with no reviewer seeing it. Before this card, the author's full-suite run caught these failures before review. That breaks the card's own promise that "every card still has an independent reviewer". | For `src/modules/orders` the selection is 7 files. It misses `test/order-form-app.test.ts`, which drives the running app and checks `[data-order-form]`, an attribute that lives in `src/modules/orders/order-form.tsx:153`. It also misses `conditionals.test.ts`, `rendered-words.test.ts` and `start-up-database-app.test.ts`. Path: an orders card changes the form markup → author and reviewer runs pass → PASS → `release.sh --merge` exits 5 → the author edits card/<id> and runs it again → unreviewed code reaches master. For `src/modules/billing`, 10 of 11 `tests/f09-refund` files reach billing only through `./support.ts`. That suite is in `tests/PENDING` today, so this is not live yet, but it will be once the suite comes off the list. |
| 4 | Medium | factory/agents/reviewer-code.md:40-43 vs :114 | The light tier tells the reviewer to load "no feature file, module map or ADRs" and then walk the card kind's checklist. That checklist includes "Public interfaces match the module map". | A light-tier reviewer must either skip that item or break the tier's load rule. Either way, a boundary leak in a card of 200 lines or less is not graded the same way every time. |
| 5 | Medium | board card, Pre-flight AC6 row and §Measured | AC6 is ticked `[x]`, but its own row says "partly". The agent steps are carried over from before or estimated. The 6.7 min merge figure is a CI median, not a `merge-card.sh` run (and given #2, local merges are usually narrowed). "The next three real cards will show them" has no card filed to do it. Missing the 20-minute target is allowed by the AC as recorded, and no check was removed, so this is not High. | The ~26-31 min results are mostly estimates, and with no follow-up card nobody will measure the real cycle. |
| 6 | Low | factory/scripts/tests/merge-card.sh:401 | The chain-card refusal check passes on its exit code even with the refusal removed: `rc-chain` has no card branch, so `merge-card.sh` exits 1 anyway. Only the message check catches the mutation. The root-of-chain branch (`CHAIN_IDX $2 == id`) and `--merge` on a SPLIT or ACCEPTED closure have no self-test. | I mutated `release.sh` so the parent check was disabled. `tests/merge-card.sh` then failed only on "it points to the chain's own rules". |

Notes:
- Read every diff e4d91333..7b6eec09 on `factory/`. All `factory/scripts/tests/` files exit 0 at 7b6eec09 under /bin/bash 3.2.57 (board-scripts 930, merge-card 194, pre-review 177, chain 151).
- `release.sh --merge` refuses each listed case before any merge; a failed merge leaves the board untouched; nothing force-pushes; a rerun after a failed board push is safe.
- Re-wrapped `review-loop.md` and `definition-of-done.md` change no word (word-level diff); both are 300 lines.
- Not verified: a real `merge-card.sh` run against the app; import aliases (none exist today). A re-export through another module's index is not matched (finding 3).
````

- Fix (round 1, Highs only; owner-delegated 2026-12-30: recommended option). Tests first in `7fe5ea98` (pre-review 35,
  merge-card 29 failures before the change), scripts `1f86599c`, documents `1776cd1a`:

  | Finding | Reproduced? | Change | Verified by |
  |---|---|---|---|
  | 1 High: the tier's word list missed this project's words | yes: the admin-gate and erasure cards, `razorpay/webhook.ts`, `chargeback`, `gdpr forget a user`, `remove a user's books` all printed `REVIEW light` (`7fe5ea98`, 29 of the 35 failures) | `pre-review.sh:234-255`: the words erasure/erase, admin, sign in (with a space), signin, login, razorpay, webhook, chargeback, payout, invoice, gdpr, forget, purge, password, token, secret, role, permission, remove a user; and `FULL_MODULES_RE`, modules always full whatever the words: admin, billing, payments, accounts, auth, `src/modules/library` (the erase path), `src/modules/blob-store`, `src/app/api` | `tests/pre-review.sh:495-526`: the reviewer's two cards, 8 paths and 19 titles come out `REVIEW full`; two titles near the words (`Remove the blank line`, `a design in the margin`) stay light |
  | 2 High: `--suite` shrank the merge suite and the closure still said "the full suite" | yes: `--merge --suite` merged with no CI check (`7fe5ea98`) | `release.sh`: `--suite` is refused without `--ci <run-url>`; `--ci` reads the run page by curl (no login) and refuses unless it shows `Status Success` for card/<id>'s exact head (the page's only `/commit/<sha>`) and the head contains origin's main (merge-base); with `--suite`, `merge-card.sh --tested <head>` refuses any merge, the first or one after a lost race, that is not the head's tree (exit 5). `merge-card.sh --result` adds `merged` or `already`; the closure names what ran: the full suite (`npm test`), or `<cmd>` plus the CI run URL, or "no suite ran" when already merged | `tests/merge-card.sh:383-397` (`--tested`: same tree passes, a race refuses, a stale head refuses before the suite), `:454-487` (no `--ci`, `--ci` without `--merge`, a bad URL, a run of another commit, a failed run, an unreadable page, a head without main's latest: each refused, nothing ran, nothing pushed, board unmoved; then the closure names the suite and the run and never "the full suite"); the parser on two real run pages: `Status Success` + one commit (run 52800912147), `Status Failure` (run 52801101456) |
  | 3 High: the card's tests missed tests that reach a module through a helper or the running app; a fix after PASS merged unreviewed | yes: for `src/modules/orders` 7 files, none of the four named | `lib.sh:343-403` `app_tests_reaching`: follows relative imports (`from`, `import(`, `require(`, with or without extension, `index`) through any non-test file under `test/`, `tests/` (helpers, `support.ts`), however deep; a test that imports a helper named `server.*` or one that runs `next/dist/bin/next` reaches every module under `src/app` and every module with a `.tsx` file. Documents: before review the branch's full-suite CI run shows Success on the head sent (implementer step 7, DoD implementation gate, review-loop §Review depth, task-card Pre-flight), the reviewer reads it (`reviewer-code.md` Implementation card: a missing or failed run is High); a fix after a PASS goes back to review as a new round, never merged unreviewed (DoD §Merging, review-loop, implementer, `release.sh` header) | `tests/pre-review.sh:96-111`, `:384-393`; on the real app at `origin/master`, `src/modules/orders` now selects 14 files, among them `test/order-form-app.test.ts`, `test/conditionals.test.ts`, `test/rendered-words.test.ts` and `test/start-up-database-app.test.ts`; `src/modules/billing` selects all 11 `tests/f09-refund` files (through `./support.ts`) |

  Mediums 4 and 5 and Low 6 are follow-up cards (review-loop.md §Follow-up cards), each with its finding word for word:
  `p0f-67-faster-card-cycle.m2-light-tier-module-map`, `.m3-measure-the-cycle`, `.m4-merge-refusal-tests`.

- Round 2: FAIL, 2026-12-30 (a fresh `reviewer-code`, Opus 5.5 high): 2 High, 2 Medium.

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/scripts/pre-review.sh:241 (`XHIGH_RE`) | Round 1 High 1 is not fully fixed: a risky card can still come out light. The money words match `pay`, `pays` and `paid`, but not `paying`. They also miss this project's own money words `price`, `quote`, `unpaid`, `buy` and `credits`. Meanwhile `src/modules/orders` holds "quote, pay, refund" (module-map.md:173), plus the local-mode guard that stops a book being made unpaid (`orders.ts:256-257`), and orders is not an always-full module. | The real todo card `p6-f02-09-price-shown-and-held` sets the price the user is charged. Its title is "See the order's per-book price before paying, held while the order is unchanged", with modules `src/app/new`, `languages/catalogue/f02` and `src/modules/orders`. I ran the real `pre-review.sh` on a scratch app clone with a 5-line change to `orders.ts` and `new/actions.ts`. It printed `REVIEW light (effort medium): ... no payment, deletion, auth, admin, secret or migration word or module`. AC4 says a payment path is reviewed full at `xhigh`. A medium-effort light review of the held price is exactly the case AC4 rules out. `p6-f02-10` ("before paying") is light too. |
| 2 | High | factory/standards/definition-of-done.md:59-60 vs factory/scripts/split.sh:33 and release.sh:301 | Round 1 High 3 is fixed only for a round-1 PASS. The fix added "after a round-2 PASS it is a split". But `split.sh` refuses unless the round's verdict is FAIL, and `release.sh <id> in-progress` refuses a third round. review-loop.md:119 and implementer.md:67 say "the fix goes back to review as a new round", with no exception for round 2. | Take a card with a round-2 PASS (like this one). `release.sh X done --merge` exits 5 because main moved after the CI run. The documented split is refused ("the verdict of this round ... is not a FAIL"), and going back to in-progress is refused ("no third round"). That leaves two ways out. One is `release.sh X done` without `--merge`: the card is done and its branch is unmerged. The other is to fix `card/X` and run `merge-card.sh X` directly: unreviewed code reaches main, the exact failure in round 1 High 3. |
| 3 | Medium | factory/scripts/merge-card.sh:73; definition-of-done.md:51-53 | Only `release.sh` makes a narrower suite need a CI run. `merge-card.sh --suite '<cmd>'` still merges with any suite and no CI or `--tested` check. DoD says "Run `merge-card.sh <id>`, or `release.sh --merge`", and then that `--suite` needs `--ci`, a flag `merge-card.sh` rejects. Chain cards must use `merge-card.sh` directly. At least 6 done cards' closures record exactly `merge-card.sh --suite <narrow>`. This is Medium, not High: the head's full-suite CI run before review is now required, so what is left is only drift from main. | `merge-card.sh X --suite 'npx tsc --noEmit'` merges and pushes a merge result whose full suite never ran. A test broken by the card combined with main's newer commits is first seen when CI turns master red. |
| 4 | Medium | factory/scripts/lib.sh:343-403 (`app_tests_reaching`) | Imports are followed only through files under `test/` and `tests/`. A test that reaches the module through another source file is not found. | For `src/modules/orders`, `test/library-download-local.test.ts` imports `src/app/composition.ts`, which imports `../modules/orders/index.ts`. It is not selected. The branch's CI run before review would catch it, hence Medium. |

Notes:
- Round 1 High 2 (`release.sh` path) resolved: `--suite` needs `--ci`; one `/commit/<sha>` equal to `card/<id>`; `Status Success`; head contains main; `--tested` rechecked on retries; closure names the suite actually run. Parser checked on real run page 52800912147.
- Round 1 High 3 selection part resolved: helper imports followed however deep; `src/modules/orders` selects 14 including the four named; documents require a Success CI run on the head before review. The "fix after PASS" rule holds for round 1 only (#2).
- `tests/pre-review.sh` 222 ok; `tests/merge-card.sh` 231 ok under bash 3.2. board-scripts.sh not run.
- Not verified: a live `release.sh --merge --ci`; #2 is from reading the scripts.
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (coordinator, owner's word "Seed the card"): seeded from the card
  timeline measured in chat. Large for one card: if the author finds it over `task-sizing.md`'s limit, split AC1-AC3
  (scripts) from AC4-AC5 (review tiers, claim check) before starting. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer; every choice owner-delegated 2026-12-30: recommended option):
  built in `e4d91333`..`7755afdd`. Choices: (1) the card's tests are the changed tests, those under `modules:` and those
  that import a declared module by path (no module-to-suite map exists in the app); (2) light tier limit 200 changed
  non-test lines; payment words include `billing` and `metering`, auth words include `account` and `session`, and the
  card's title counts too (it can only raise the tier); (3) claim.sh warns and still claims, exit 0 (a new exit code
  would make callers drop a card that is claimed), and also names tests on main that import a declared module, the
  case `p6-f02-18` actually hit; (4) `release.sh done --merge` rather than a new script; refuses chain cards; (5) flags,
  not `FACTORY_` variables, so `factory/INDEX.md` (outside `modules:`) needs no new line. Filed
  `p0f-67-faster-card-cycle.m1-index-and-claim-rows` (Medium) for the INDEX and claim-protocol rows.
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). pre-flight filled; every factory/scripts/tests file exits 0; AC6 target missed, why recorded
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: released to in-progress/. round 1 FAIL: fixing Highs 1-3; Mediums 4-5 and Low 6 filed as cards
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 2). round 1 Highs 1-3 fixed (tests first 7fe5ea98); Mediums 4-5 and Low 6 filed as .m2-.m4; every factory/scripts/tests file exits 0

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| money-words | `p0f-67-faster-card-cycle.f1-money-words` |
| round2-merge-path | `p0f-67-faster-card-cycle.f2-round2-merge-path` |

See standards/review-loop.md#the-split.
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: round 2 FAIL; split into 2 fix card(s). Remaining scope closed, not parked.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851 (owner-delegated 2026-12-30: recommended option): round 2 split by one `split.sh` call with both slugs (a second call is refused once the marker is written); fix cards filled with their findings verbatim, reviewer set to `reviewer-code` (split.sh copied `reviewer-spec.md` from the last backticked span of this card's `Reviewer agent:` line), modules narrowed to what each touches. Round 2 Mediums 3 and 4 filed as `p0f-67-faster-card-cycle.m5-merge-card-suite-ci` and `.m6-reach-through-source`. AC4 and AC7 unticked with the fix card beside each. Next: the fix cards, then the follow-ups.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 2 split into 2 fix card(s)
