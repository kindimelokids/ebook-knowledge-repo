---
id: p6-f02-adr-0010-pending-runner
title: "ADR 0010 describes the tests/PENDING runner that the test script now is"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0010-test-tooling.md]
depends_on: [p6-f02-pending-test-suites]
repo: knowledge-repo
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T16:28:47+0530
branch: 
review_round: 2
review_lines: 1
---

# p6-f02-adr-0010-pending-runner — ADR 0010 describes the `tests/PENDING` runner

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p6-f02-pending-test-suites` (round 1, finding 2) made the `test` script of `ebook-app/package.json` an inline runner that
reads `tests/PENDING` and hands `node --test` the test files outside the listed directories. ADR 0010 still describes the
old glob command. Amend it. **Gate prerequisite:** ADR 0010 is `proposed` and is accepted at the next gate that takes it; that
gate does not take it until this card passes (HANDOFF §Known gaps).

## Acceptance criteria

- [x] AC1 — Finding 2 of round 1 of `p6-f02-pending-test-suites`, verbatim, and its fix: "ADR 0010 now contradicts the shipped
  script. Decision 2 says `npm test` runs "exactly" the glob command. Decision 8 says a change to the script's runner is a new,
  superseding ADR. E4 still cites `package.json` `test` at `6e01f17`. The ADR is `proposed` (templates/adr.md: it becomes
  accepted only at the gate), and AGENTS.md forbids editing only accepted ADRs, so amending Decisions 2, 8 and E4 is enough;
  superseding is not needed. No card on the board does it." Concrete failure to prevent: "If Amit accepts 0010 as written, it
  records a command `npm test` no longer runs, and from then on only a new ADR can fix it. A session that follows Decision 2 by
  running the glob on master gets 31 quote failures (plus the pay suite's once it lands) and takes them for regressions. A later
  card reading Decision 8 treats the `tests/PENDING` runner as an unauthorised runner change." So: amend Decisions 2, 8 and E4
  of ADR 0010 to describe the `tests/PENDING` runner (the file's format, the checks that fail `npm test` loudly, the node
  flags and the hook unchanged, the hand-run command that still runs a pending suite); do **not** supersede the ADR, and do not
  change its status.
- [x] AC2 — Every other mention of the old command in ADR 0010 (Decisions 4-5, Consequences, Context) still reads true after
  AC1, and `adr/INDEX.md`'s line count for 0010 is updated.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/adr/0010-test-tooling.md` | the document to amend |
| `projects/ebook-generator/board/done/p6-f02-pending-test-suites.md` | the finding, the runner as built, its tests |
| `ebook-app/package.json` (on master after that card merges) | the script as shipped |
| `ebook-app/tests/PENDING` | the file format |

## Out of scope

- Superseding ADR 0010 or accepting it.
- The factory documents for test-writers and implementers (`p0f-63-test-first-branches-merge-with-implementer`).

## Pre-flight

- [x] Round 1 fixes re-checked against the same checklist on 2026-12-29: 1 item fixed (Decision 8 still said "the `test` script's runner"; the ADR now uses "runner" and "test script" only as Decision 2 defines them). ADR 178 lines, INDEX kept; `known-issues-rule.sh` and `gate-records.sh` pass.
- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card) on 2026-12-29, 2 items fixed: Decision 2 pointed at Decision 4's single-file command for the hand-run of a whole suite (reworded), and the `todo` alternative misstated `node:test`'s `todo` semantics (corrected; E3 extended with its source). One decision (test tooling, unchanged in scope); Alternatives rejected non-empty, four rows added, each with a reason and a trigger; no cost claim; the runner's behaviour re-measured in a temp folder (E20); no accepted ADR contradicted (0002 Decision 6 untouched); no new abstraction. Status stays `proposed`; not superseded. 169 lines, INDEX kept. `known-issues-rule.sh` and `gate-records.sh` pass.

## Review

- Reviewer agent: `reviewer-architecture`, Opus at `high`. Author: `architect`, Opus at `high`.
- Round 1: FAIL (fresh reviewer-architecture, Opus 5.5 high, 2026-12-29)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | adr/0010-test-tooling.md:48 (Decision 2, hand-run bullet) | The hand-run command does not match the ADR's own `<dir>`. At :38-39 the line format defines `<dir>` as the whole path (`tests/f02-quote`), and :45 prints `skipping <dir>/…` (the script prints `skipping tests/pend/`). The command at :48 is then `'tests/<dir>/*.test.ts'`. It also covers only the top level of the folder (`*.test.ts`), while the script skips a listed folder with everything inside it (:77, and `startsWith` in the script). AC1 asked for exactly this command ("the hand-run command that still runs a pending suite"). | An implementer of `p6-f02-06` or `-09` fills in the line's `<dir>` and gets `'tests/tests/f02-quote/*.test.ts'`. Measured on Node 24.14.0 in a scratch copy: `tests 0, pass 0, fail 0`, **exit 0**, so the suite looks green when nothing ran. The correct spelling skips nested `*.test.ts` files: `tests/pend/deeper/y.test.ts` was not run, while the script skips it. Once Amit accepts the ADR, fixing even this one token needs a superseding ADR, which is the failure AC1 was meant to prevent. The next step catches the false green (removing the line makes `npm test` fail), so this is not Critical. |
| 2 | Medium | adr/0010-test-tooling.md:35-36, :73-79, :126 | "Runner" means two things, and one case is left unclassified. Decision 2 calls the inline JS `node -e '<runner>'` and says it is "inline in `package.json`". Decision 8 says "a change to the `test` script's runner … is a new ADR", then defines "the runner (`node:test`)". Moving the script into a file is in neither Decision 8 list, and it contradicts Decision 2's "inline". The Alternatives row at :126 says such a move "is a refactor under Decision 8", but Decision 8 does not mention refactors. Otherwise the definition can be applied as written. I checked that `p6-f02-pending-test-suites.m1-gathered` AC1-3 (case of earlier path parts, symlinks, guard test) all fit "a fix that makes the script do what Decision 2 already says". | A card that takes the trigger at :126 ("a review cannot read its diff") and moves the runner to `test/helpers/run-tests.ts` gets two readings. Its reviewer can FAIL it on Decision 2 "inline" plus Decision 8 "change to the runner", or the card spends a superseding ADR on a refactor that the Alternatives row says needs none. |
| 3 | Medium | adr/0010-test-tooling.md:104-105, :111 | The `tsconfig` gap is real and has no card. At `8e07e63`, `tsconfig.json` `include` has `test/**/*.ts` but not `tests/**`. `tests/f02-quote` is on master, and `tests/f02-pay` comes with the next merge. Before this amendment, the ADR gave the fix to "the card that lands the first `tests/` suite", and that card did not do it (it was also round 1 finding 18 of `p6-f02-04-pay-tests`, left open as "not this card's module"). It now waits on an uncarded Follow-up in a `proposed` ADR. The fix is small: `tsc --noEmit` with `include` set to `tests/**/*.ts`, on ebook-app `8e07e63` (scratch tsconfig, no build info written), exits 0. **It needs a card now:** a code card in ebook-app (`tsconfig.json`, plus a test that `include` covers `tests/**`). | `p6-f02-06-catalog-quote` is in progress against `tests/f02-quote`. A type error in that suite, or in the pay suite when it merges, gets past `tsc` and `next build`. Nobody is assigned to catch it, because the one owner the ADR named has already closed. |
| 4 | Low | adr/0010-test-tooling.md:111 | "test-first cards check a copy of it meanwhile" has no source, and it generalises from one case. The only evidence is `p6-f02-04-pay-tests.f1…` AC8 (a scratch `tsconfig.suite.json`). The quote suite reached master with no such check on record. | A reader concludes that test-first suites are type-checked somewhere and gives finding 3 a lower priority. |
| 5 | Low | adr/0010-test-tooling.md:42-44 | "It prints every bad line" is false in two cases. The first is a path through a file (`tests/live/z.test.ts/sub  p6-x`): `readdirSync` throws ENOTDIR. The second is a dangling symlink under `tests/`: `statSync` throws ENOENT. In both, the script dies with a stack trace on that line and never reports the other bad lines. It still exits 1 before any test runs. This is not among `m1-gathered`'s gaps. | Measured: with a second bad line `tests/nope  p6-x`, that line is never named. The person fixing `tests/PENDING` sees a Node stack trace instead of `tests/PENDING line <n> (…)`. |
| 6 | Low | adr/0010-test-tooling.md:45-46, :95-96 | Two small mismatches with the script. "Otherwise it prints `tests/PENDING: skipping …`" happens only when a line was skipped; with no file, or only comments, nothing is printed. "the 21 tests … which run the script as written": 17 of the 21 run it, and 4 do not (the repo `PENDING` check, the `npm start` check, and the two regex checks). | A reader expects the `skipping` line on every run, or takes the 4 regex and file checks as tests of the runner's behaviour. |
| 7 | Low | adr/0010-test-tooling.md:36 | "runs the same wherever Node does" is not measured. The script relies on a POSIX shell's single quotes (npm on Windows uses cmd.exe), and Linux is untried (:87). No failure on today's hosts (Mac; Vercel does not run tests). | No failure on current hosts. It would fail only on a Windows host running `npm test`. |

Notes: Read ebook-app 8e07e63: package.json test (1,685 chars), tests/PENDING, test/package-scripts.test.ts (21 tests), tsconfig.json; compared with Decisions 2 and 8 line by line. Match: format, card regex, trailing slash, .., doubled slash, file, wrong case, no-files exit, sorting, both flags, hook. E4 holds (package.json diff 6b329e8..8e07e63 empty). E20 reproduced in scratch (skip exit 0; no file exit 1; 4 bad lines named, exit 1), scratch removed. E20 master runs supported by the done card's log. Four new Alternatives honest ("do not merge" matches HANDOFF rows 221-222; todo and --test-skip-pattern reasons match E3). status: proposed untouched, so amending in place is valid (templates/adr.md:84). 169 lines, INDEX present, adr/INDEX.md consistent. E3 clauses not re-fetched. No edits, no .env.local.
````

- Round 2: PASS (fresh reviewer-architecture, Opus 5.5 high, 2026-12-29)

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ebook-app `tests/PENDING`:2 (master `ebe800b`), against adr/0010-test-tooling.md:49-53 | The header comment of `tests/PENDING` on master still gives the hand-run command that round 1 found wrong: `node --import ./test/helpers/tsx-register.ts --test ... tests/<dir>/*.test.ts`, and it calls this "ADR 0010's command". The ADR now says `'<dir>/**/*.test.ts'` with the rule "tests > 0". This file is in ebook-app, outside this card's repo and module, so the card itself is not at fault. No card on the board carries the fix. | Implementers of `p6-f02-06`, `-07`, `-09` and `-11` edit this file. One of them takes `<dir>` from the line below (`tests/f02-quote`) and runs `tests/tests/f02-quote/*.test.ts`. I measured it on master: `tests 0`, exit 0, a false green, and the comment does not carry the "tests > 0" warning. Spelled the other way, the comment's form also skips nested `*.test.ts` files. It needs routing to an ebook-app card, for example `p6-f02-pending-test-suites.m1-gathered`, which owns the runner, or the next card that edits `tests/PENDING`. |
| 2 | Low | adr/0010-test-tooling.md:54-56 | "Known gaps, all Low (`p6-f02-pending-test-suites.m1-gathered`)" says that card carries all three gaps. It carries only two of them: its AC1-3 are earlier path parts, symlinks and the missing-parent guard. The third gap is a path through a file or a dangling symlink, which ends in a stack trace. It is on no card. `known-issues-architecture.md` §15 says only that "the coordinator routes it", and the card (in progress, claimed by another session) does not list it. | When `m1-gathered` closes, a reader of the ADR takes every known gap as fixed. A line like `tests/live/z.test.ts/sub  p6-x` still crashes before the other bad lines are named. |
| 3 | Low | board/todo/p6-f02-tsconfig-tests.md AC1-AC2 | The card has no committed test that `include` covers `tests/**`, which round 1 finding 3 asked for ("plus a test that `include` covers `tests/**`"). The red-first check is a deliberate type error that is reverted. Otherwise the card is sound: it is a code card in ebook-app, quotes finding 3 verbatim, has measurable ACs (`tsc --noEmit`, `npm run build`, `npm test`), and stops rather than fix a suite. | A later edit to `tsconfig.json` that drops `tests/**/*.ts` passes `npm test`, and the suites go unchecked again. |

Notes: All 7 round 1 findings closed or routed. Fixed in the ADR: High 1 (:49-53, E21), Medium 2, Lows 4, 6, 7. Medium 3 and Low 5 verbatim in known-issues-architecture.md §15; 3 has its card. Hand-run command on a git archive of ebook-app ebe800b, Node 24.14.0: tests/f02-quote 31 tests, fail 31, exit 1 (also with trailing slash and wrong case); a nested test included (32); wrong dir tests 0, exit 0, caught by the "tests > 0" rule; tests/f02-pay 68, fail 68, exit 1. Scratch removed. Test script and tsconfig unchanged 8e07e63..ebe800b. Terminology consistent; Decision 8 unambiguous. ADR 178 lines, INDEX, status proposed, matches adr/INDEX.md; known-issues 292 lines matches architecture/INDEX.md. E20 not re-run; E3 URL not re-fetched. No edits, no .env.local.
```

Closure: Passed. Findings 1-2 to `p6-f02-pending-test-suites.m1-gathered` (AC4, AC5); finding 3 to `p6-f02-tsconfig-tests`.

## Handoff log

- 2026-12-29 implementer of `p6-f02-pending-test-suites`: seeded from that card's round 1 finding 2, on the coordinator's instruction. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3 (architect, Opus 5.5 high): amended `adr/0010-test-tooling.md` in place (still `proposed`), read-only against ebook-app master `8e07e63`.
  - AC1: Decision 2 now gives the command with `<files>` = the glob minus `tests/PENDING` directories, the line format, the loud failures (every bad line named, exit 1 before any test; empty file list refused), the unchanged flags and hook, the hand-run command for a pending suite, and the two Low gaps carried by `p6-f02-pending-test-suites.m1-gathered`. Decision 8 defines a runner change (runner, flags, which files are tests, Decision 2's `tests/PENDING` rules) and what is not one (a `tests/PENDING` line; a fix that makes the script match Decision 2). E4 cites `6b329e8`, merged `07bc831`, unchanged at `8e07e63`. New E20: the `8e07e63` script re-run in a scratch temp folder (skip, no-file, four bad lines) plus the master runs from the pending-test-suites card. E3 gains the default-pattern, `todo` and `--test-skip-pattern` lines (nodejs.org/api/test.html).
  - Alternatives added: do not merge test-first branches (the superseded HANDOFF row; dropped because `claim.sh` exits 3 on a closed unmerged chain and the chain rules require the merge), `todo` marks, glob exclusion, a runner file of its own.
  - AC2: Decision 4 (hand-run, now "pending or not"), Consequences (two new accepted costs: pending suites unseen by `npm test`; a 1,685-character inline script pinned by 21 tests), the `tsconfig` constraint (was "the card that lands the first `tests/` suite adds it"; that suite landed at `8e07e63` without it, so now an uncarded follow-up), Revisit when (a runner change; a stale line) and Context checked. `adr/INDEX.md`: line count 135 -> 169, trigger names `tests/PENDING`.
  - For the coordinator: the `tsconfig.json` `include` of `tests/**` is not carded; it is listed under the ADR's Follow-ups.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). round 1: ADR 0010 Decisions 2, 8, E4 amended for the tests/PENDING runner
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to in-progress/. round 1 FAIL: fixing High 1; Mediums/Lows per the coordinator
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to in-progress/ after round 1 FAIL (verdict above).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3 (architect, Opus 5.5 high), round 1 fixes:
  - High 1: the hand-run command is `'<dir>/**/*.test.ts'` with `<dir>` as on the line, plus the rule "the run must report `tests` > 0". Measured on Node 24.14.0 in a scratch copy (removed): nested and top files both run (`tests 2`); a wrong `<dir>` gives `tests 0`, exit 0; the old `*.test.ts` form runs only the top file; a directory argument fails `ERR_UNSUPPORTED_DIR_IMPORT`. New E21.
  - Medium 2: Decision 2 defines "runner" (`node:test`) and "test script" (`package.json` `test`, inline today); Decision 8 uses only those and lists the move to a file under `test/helpers/` as not a runner change; the Alternatives row points there.
  - Lows 4, 6, 7: the unsourced "copy of it meanwhile" dropped; `skipping` printed only when a line was skipped; 17 of 21 tests run the script; "the same off this Mac" tagged UNVERIFIED (POSIX quotes, Linux untried).
  - Medium 3: code card `p6-f02-tsconfig-tests` seeded in `todo/`; ADR Follow-up points at it. Finding 5 (Low): stated in Decision 2's known gaps; both 3 and 5 copied verbatim to `architecture/known-issues-architecture.md` (the coordinator routes 5 to `p6-f02-pending-test-suites.m1-gathered`).
  - INDEX counts: `adr/INDEX.md` 0010 = 178; `architecture/INDEX.md` known-issues-architecture = 292.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 2). round 2: High 1 fixed, Mediums/Lows per the coordinator
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 2 PASS recorded. Finding 2 fixed in the ADR (known gaps now cite m1-gathered AC1-AC4) and known-issues-architecture.md §15 (finding 5 routed to m1-gathered AC4). ADR stays `proposed` for the gate.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 2 VERDICT: PASS
