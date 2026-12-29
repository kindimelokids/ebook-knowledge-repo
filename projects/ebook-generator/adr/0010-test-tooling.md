---
id: 0010
title: The app is tested with Node's own TypeScript and node:test, a .tsx load hook carried to every spawned child, a throwaway embedded Postgres and the system Chrome over DevTools, with no test package added
status: proposed
date: 2026-12-29
deciders: s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-tooling-adr-and-map-rows`, author), s-Prashants-MacBook-Pro-94498ec3 (architect, `p6-f02-adr-0010-pending-runner`, amended Decisions 2 and 8 while proposed), amit (accepts or rejects at the next gate)
modules: [app]   # constrains every module's tests; owns `package.json` "test", `test/helpers/` (module-map.md §Files no module owns)
supersedes:      # none; agrees with ADR 0002 Decision 6 (Postgres from `embedded-postgres`)
---

# ADR-0010 — Test tooling of the app: TypeScript, `node:test`, a `.tsx` hook, embedded Postgres, system Chrome

## INDEX
1. [Decision](#decision) — the commands, the `tests/PENDING` skip list, the hook rule for spawned children, the database and the browser
2. [Consequences](#consequences) — Chrome on any host that runs tests, the hook's cost, a deprecated API, follow-ups
3. [Alternatives rejected](#alternatives-rejected) — each with what would change our mind
4. [Evidence](#evidence) — every claim, with its source or the measurement and its command
5. [Context](#context) — why this is written down after it was built
6. [Revisit when](#revisit-when) — the triggers that reopen it

`E<n>`: [Evidence](#evidence). Describes ebook-app `card/p6-f02-01-order-form.m1-gathered` at `6e01f17` (on master
`2e769b0`), which built it; the text is that card's handoff log, "For the coordinator" item 1, with its round 1 finding 7
added. The `test` script and `tests/PENDING` (Decisions 2 and 8, E4, E20, E21) describe master `8e07e63`, after
`p6-f02-pending-test-suites`; amended in place by `p6-f02-adr-0010-pending-runner`, as the ADR was still `proposed`.
Every choice here is the author's, owner-delegated: recommended option, for the owner's bulk review at the next gate.

## Decision

1. **TypeScript with no build step for tests.** App and tests are TypeScript, run by Node's own type stripping (E1);
   `tsconfig.json` sets `erasableSyntaxOnly`, so `tsc` refuses the syntax Node cannot strip (E2). Node 24 or later (`engines`).
2. **The runner is `node:test`** (E3). `npm test` runs
   `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 <files>`: one test file at a time. `<files>`
   is every `test/*.test.ts` and `tests/**/*.test.ts`, sorted, **except those under a directory listed in `tests/PENDING`**
   (E4). An implementer's tests go in `test/`; a test-first card puts its files under `tests/<feature>/`. Only `*.test.ts`
   files run; helpers (`test/helpers/`, a suite's `support.ts`) are not matched. The **test script** (the `test` entry of
   `package.json`) builds that list and starts the **runner**, `node:test`; today its code is inline, `node -e '<code>'`
   (E4), and may move to a file under `test/helpers/` (Decision 8). Node built-ins only, no bash; that it behaves the same
   off this Mac is UNVERIFIED (it relies on a POSIX shell's single quotes, which Windows' `cmd.exe` lacks; Linux untried).
   - **`tests/PENDING`** lists the test-first suites whose implementer cards are open. Line format:
     `<dir>  <card> [<card>...]`, split on white space: `<dir>` an existing directory under `tests/`, spelled as on disk
     (case included), at most one trailing slash, no space in it; then one or more implementer card ids
     (`[a-z0-9][a-z0-9.-]*`). `#` lines and blank lines are ignored; no file means nothing is pending. The line goes in
     with the merge commit that brings the suite to master; the last of its cards removes it (HANDOFF §Decisions 2026-12-29).
   - **Loud failures.** Before any test runs, `npm test` exits 1 if a line names no existing directory under `tests/`
     (a path outside it, `..`, a doubled slash, a file, a wrong spelling), names no card, or has a word that is not a card
     id. It prints every bad line to stderr, `tests/PENDING line <n> (<line>): <why>`. It also exits 1 if no test file is
     left, rather than let `node --test` find its default set (E3). Otherwise it prints `tests/PENDING: skipping <dir>/…`
     when at least one line was skipped (nothing when none was), and exits with the runner's status (E20).
   - The flags and the hook are unchanged by the list. A pending suite still runs by hand with the hook (Decision 4),
     `<dir>` written as on its line, nested files included as the skip includes them:
     `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 '<dir>/**/*.test.ts'`
     (e.g. `'tests/f02-quote/**/*.test.ts'`); it fails until its cards land (E20, E21). **The run must report `tests` > 0:**
     a `<dir>` that matches nothing gives `tests 0`, exit 0, a false green (E21).
   - Known gaps, all Low, carried by `p6-f02-pending-test-suites.m1-gathered`: earlier parts of `<dir>` match without
     regard to case (its AC1); symlinked directories are followed (AC2); the missing-parent guard is untested (AC3); a path
     through a file, or a dangling symlink, crashes before the other bad lines are named, still exit 1 (AC4).
3. **A `.tsx` load hook.** Node does not load `.tsx` (E1), and a module whose `index.ts` re-exports a screen (`orders`)
   must load under test (map rule 10). `test/helpers/tsx-register.ts` registers `test/helpers/tsx-hooks.ts`, whose `load`
   hook turns `.tsx` into JavaScript with `typescript.transpileModule` (`typescript` is already a devDependency;
   `jsx: react-jsx`) and loads `.css` as an empty module (E4).
4. **Every run carries the hook.** `npm test` has it. One file by hand:
   `node --import ./test/helpers/tsx-register.ts --test test/<file>` (or `tests/<feature>/<file>`, pending or not); a bare
   `node --test <file>` that reaches a `.tsx` fails with `ERR_UNKNOWN_FILE_EXTENSION ".tsx"` (E5).
5. **A process a test spawns is given the hook through `process.execArgv`:**
   `spawn(process.execPath, [...process.execArgv, script])`, with the app's root as its working directory (the default
   when the test does not set `cwd`). Without the flags, a child that imports a module whose index re-exports a `.tsx`
   file exits 1 with `ERR_UNKNOWN_FILE_EXTENSION ".tsx"`; with them but another `cwd`, it exits 1 with
   `ERR_MODULE_NOT_FOUND`, since the `--import` path is relative (E6). Dropping the `--test…` flags first is allowed
   (`tests/f02-pay/support.ts` `childExecArgv`, E7).
6. **SQL is tested on a real, throwaway Postgres 17**, from the `embedded-postgres` package ADR 0002 Decision 6 already
   chose: `test/helpers/pg.ts` `startTestPg()` starts one in a temp folder on a random port and deletes it on `stop()`
   (E8). A suite may instead take any Postgres 17 by a setting of its own (`F02_PAY_DATABASE_URL`, E7). No test fakes SQL.
7. **Browser tests drive the system Chrome**, headless, over its DevTools socket with Node's own `WebSocket` (E9, E10):
   `test/helpers/chrome.ts`. Chrome is `CHROME_PATH`, else the first of the macOS and Linux paths `chromeCandidates()`
   lists; with none, the test fails naming `CHROME_PATH` and every path tried (E11). The app under test is started by
   `test/helpers/server.ts` as `next dev` in local mode on a free port. The rendered check's helpers,
   `test/helpers/explore.ts` (drives every form) and `test/helpers/conditionals.ts` (lists the conditionals of every
   `.tsx` with the TypeScript compiler, compared with its `KNOWN` list), belong to this tooling.
8. **No npm package is added by any of this** (E12). A new test dependency, a runner change (below), a change to the
   hook, or a second way to reach a browser or a database is a new ADR that supersedes this one. "Runner" and "test
   script" mean what Decision 2 says. **A runner change** is a change to any of: the runner (`node:test`); the flags it
   is given (`--import` of the hook, `--test-concurrency=1`); which files are tests (`test/*.test.ts`,
   `tests/**/*.test.ts`); or Decision 2's `tests/PENDING` rules (the line format, what fails loudly, that a listed
   directory is skipped whole). **Not a runner change:** adding or removing a `tests/PENDING` line (data that merges and
   implementer cards edit); a fix that makes the test script do what Decision 2 already says; and moving the test
   script's code from `package.json` into a file under `test/helpers/` with its behaviour unchanged. The last two keep
   or add tests in `test/package-scripts.test.ts` (as `p6-f02-pending-test-suites.m1-gathered` does).
9. **Ownership.** The `test` script of `package.json` and `test/helpers/` follow this ADR; a card that edits either names
   the file in its Acceptance criteria and in `modules:` (module-map.md §Files no module owns).

## Consequences

**Accepted costs**
- A CI host or build host that runs `npm test` needs Chrome or `CHROME_PATH`; a Vercel build does not run tests (the
  `build` script is `next build`, E12). Linux paths are listed but untried (`p6-f02-01…m1` round 1 notes).
- The hook costs about 0.6 s in every process that carries it (0.63-0.74 s against 0.09 s, E13): once per test file,
  again per spawned child. `typescript` is imported eagerly; loading it on the first `.tsx` is the round 1 Low 6 of
  `p6-f02-01-order-form.m1-gathered`, for its `.m2-gathered` card.
- One file at a time: the suite took 84-105 s for 90 tests at `20c7a34` (that card's round 1 notes; 109 tests at `6e01f17`),
  and grows with it.
- A suite in `tests/PENDING` is not run by `npm test`: a break in it, or a line left after its cards pass, shows only when
  it is run by hand or its line removed. The line names its cards so the last of them knows to remove it.
- The test script is one 1,685-character line of JavaScript in `package.json`: hard to read in a diff. Its rules are
  pinned by `test/package-scripts.test.ts` (E4): 17 of its 21 tests run the script as written.
- The hook uses `module.register`, deprecated since Node 25.9 and runtime-deprecated (DEP0205) in Node 26, the LTS line
  today; `module.registerHooks` (in-thread, release candidate since 24.13.1) replaces it (E14). On Node 24 it runs
  without a warning.

**Constraints this imposes**
- No test, helper or spawned child may rely on a loader other than this hook, or on `.tsx` loading without it.
- A module's screens stay in its `index.ts` (map rule 1); the hook, not a second entry file, makes them load.
- `tsconfig.json`'s `include` names `test/**/*.ts` but not `tests/**`, so `tsc` does not check test-first suites. The
  first one (`tests/f02-quote`) reached master at `8e07e63` without it (follow-up below).

**Follow-ups**
- Move `tsx-hooks.ts` to `module.registerHooks` before the app's Node moves to 26: not yet carded; proposed for
  `p6-f02-01-order-form.m2-gathered` with Low 6 (same file).
- The first CI host: decide Chrome there with `p4-07` (hosting, ADR 0002 Decision 7).
- Add `tests/**/*.ts` to `tsconfig.json`'s `include`: card `p6-f02-tsconfig-tests`.

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| `tsx` as the loader (E15) | A package for what Node does itself (E1); a transform of its own may accept code that Node's stripping refuses, so a test could pass on code the app cannot run (UNVERIFIED) | Node drops type stripping, or the app needs syntax Node cannot strip |
| `jest` (E16) or `vitest` (E17) | A runner plus its TypeScript transform (Babel or `ts-jest`; Vite) beside Node's own; `node:test` is stable (E3) and holds the 20 test files at `6e01f17` | A need `node:test` lacks (snapshot review, a watch UI) costing more than the package, or a suite over ~10 min that needs their parallel isolation |
| `puppeteer` (E18) or `playwright` (E19) | Each a dependency; both download a browser by default (`puppeteer-core` or Playwright's `chrome` channel avoid that, still a dependency); `chrome.ts` is ~100 lines over a stable socket | A test must run in Firefox or Safari, or the raw DevTools drive breaks on a Chrome change more than once a quarter |
| Drop the screen from `orders/index.ts` instead of a hook | `src/app` imports screens through the index (map rule 1); and it is a change in `orders` | Screens move out of modules into `src/app` by a new map rule |
| Compile tests with `tsc` and run the JavaScript | A build step and an output folder for every run; Node already runs the source (E1) | Type stripping proves too slow (it was not measured as a cost) |
| Postgres from Docker or a system install for tests | ADR 0002 Decision 6 already chose `embedded-postgres` for this Mac; Docker adds a daemon | A CI host where `embedded-postgres` binaries do not run |
| Do not merge a test-first branch; its implementer card branches from it and merges both (HANDOFF §Decisions, first 2026-12-29 row, superseded) | It fought the chain rules and the claim guard: with chain `p6-f02-03-quote-tests` closed and unmerged, `claim.sh p6-f02-06` and `p6-f02-09` exit 3, and every session's first step is to merge a closed chain. Dropped when that card closed | `split-code-cards.md` and `claim.sh` let a closed chain stay unmerged |
| Mark a pending suite `todo` in its own files | A failing `todo` test runs but does not fail the run (E3), so master would stay green as it does here; but the mark sits in every test file, put by the test-writer and taken out by the implementer, with nothing that names who removes it or checks it is still due. `tests/PENDING` is one file, checked on every run | Pending suites become so many that the one shared file conflicts on most merges |
| Exclude in the glob arguments of `node --test` | `node --test` has no file exclusion (`--test-skip-pattern` filters test names, not files, E3); a list built in shell needs a shell, the inline Node script does not | Node adds a file-exclusion option to `--test` |
| The test script's code in its own file (e.g. `test/helpers/run-tests.ts`) | Readable, and would have been accepted; the card that built it could touch only `package.json`, `tests/PENDING` and the script's test, and the behaviour is the same. Moving it is not a runner change (Decision 8) | The script gains another rule, or a review cannot read its diff |
| `module.registerHooks` for the hook now | The file already works on Node 24, where `register` is not yet deprecated; a code change belongs to a code card | Node 26 on any machine that runs the tests (follow-up above) |

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Type stripping is on by default since 23.6/22.18, stable since 24.12; `.tsx` is unsupported | https://nodejs.org/api/typescript.html | 2026-12-29 |
| E2 | "`--erasableSyntaxOnly` will cause TypeScript to error on most TypeScript-specific constructs that have runtime behavior" | https://www.typescriptlang.org/tsconfig/erasableSyntaxOnly.html ; ebook-app `6e01f17` `tsconfig.json` | 2026-12-29 |
| E3 | `node:test` is stable; each file runs in a child process; `--test-concurrency` caps them; glob arguments; with no file argument it runs its default patterns; a failing `todo` test does not affect the exit code; `--test-skip-pattern` filters test names and does not change the files run | https://nodejs.org/api/test.html | 2026-12-29 |
| E4 | The hook as built; the test script of Decision 2 (before it, the glob command of `6e01f17`) | ebook-app `6e01f17`: `test/helpers/tsx-register.ts`, `test/helpers/tsx-hooks.ts`. `package.json` `test` and `tests/PENDING`: `6b329e8` (`p6-f02-pending-test-suites`), merged at `07bc831`, unchanged at master `8e07e63`, which adds the `tests/f02-quote` line; its 21 tests `test/package-scripts.test.ts` (that card's round 2 notes) | 2026-12-29 |
| E5 | `node --test test/tsx-modules.test.ts`: pass 0, fail 2, `ERR_UNKNOWN_FILE_EXTENSION ".tsx"`; with `--import ./test/helpers/tsx-register.ts`: pass 2, fail 0 | measured by the author on a `git archive` of `6e01f17`, Node 24.14.0 | 2026-12-29 |
| E6 | From a test under the hook, a child importing `src/modules/orders/index.ts`: `[script]` exit 1 `ERR_UNKNOWN_FILE_EXTENSION`; `[...process.execArgv, script]` exit 0; `execArgv` without `--test…` exit 0; `execArgv` with another `cwd` exit 1 `ERR_MODULE_NOT_FOUND`. `process.execArgv` there held 27 flags, `--import ./test/helpers/tsx-register.ts` among them | measured as E5: a probe `test/zz-probe.test.ts`, run by the `npm test` command on that one file, writes a child `test/zz-child.ts` that does `import('../src/modules/orders/index.ts')` and runs it with `spawnSync(process.execPath, args)` for each `args` above (the probe is not committed: this repo holds no code); agrees with `p6-f02-01…m1` round 1 finding 7 | 2026-12-29 |
| E7 | `childExecArgv`, `F02_PAY_DATABASE_URL` | ebook-app `origin/card/p6-f02-04-pay-tests` `1da538a`: `tests/f02-pay/support.ts:50`, `tests/f02-pay/VERIFY.md:131` | 2026-12-29 |
| E8 | `startTestPg`; used by the `db`, `metering` and `content-policy` tests | ebook-app `6e01f17` `test/helpers/pg.ts`; ADR 0002 Decision 6 | 2026-12-29 |
| E9 | Chrome runs headless with `--headless`; started with `--remote-debugging-port=0` it prints `DevTools listening on ws://…`, which `launchChrome` reads and drives | https://developer.chrome.com/docs/chromium/headless (the flag); the port and socket from the code that runs: ebook-app `6e01f17` `test/helpers/chrome.ts`, `npm test` 90/90 three times at `20c7a34` (that card's round 1 notes); the protocol itself: https://chromedevtools.github.io/devtools-protocol/ | 2026-12-29 |
| E10 | Node's global `WebSocket`: unflagged 22.0, stable 22.4 | https://nodejs.org/api/globals.html | 2026-12-29 |
| E11 | `chromeCandidates`, `findChrome`, `launchChrome` | ebook-app `6e01f17` `test/helpers/chrome.ts`; `test/chrome-finder.test.ts` | 2026-12-29 |
| E12 | devDependencies `@types/*`, `embedded-postgres`, `typescript` (all on master `2e769b0` already); `build` is `next build` | ebook-app `6e01f17` `package.json` | 2026-12-29 |
| E13 | `node --import ./test/helpers/tsx-register.ts -e ""`: 0.70, 0.63, 0.74 s; `node -e ""`: 0.09 s ×3 (`/usr/bin/time -p`, this Mac) | measured as E5 | 2026-12-29 |
| E14 | `module.register`: deprecated 25.9, runtime DEP0205 in 26; `registerHooks` release candidate since 24.13.1/25.4 | https://nodejs.org/api/module.html (docs v26.15.1) | 2026-12-29 |
| E15 | `tsx` is an npm package that runs TypeScript in Node through a loader of its own; that the transform is esbuild is only in the repo's topic tags | https://github.com/privatenumber/tsx (https://tsx.is refused the TLS check); esbuild UNVERIFIED | 2026-12-29 |
| E16 | Jest runs TypeScript through Babel or `ts-jest` | https://jestjs.io/docs/getting-started (§Using TypeScript) | 2026-12-29 |
| E17 | Vitest is "powered by Vite" and requires Vite >= 6.4 | https://vitest.dev/guide/ | 2026-12-29 |
| E18 | `puppeteer` downloads Chrome for Testing on install; `puppeteer-core` does not | https://pptr.dev/guides/installation | 2026-12-29 |
| E19 | Playwright needs its own browser builds (`npx playwright install`) unless `channel: 'chrome'` | https://playwright.dev/docs/browsers | 2026-12-29 |
| E20 | The `8e07e63` script in a temp folder (empty hook file, `test/a`, `tests/live`, a failing `tests/pend`), Node 24.14.0: line `tests/pend  p6-x` prints `skipping tests/pend/`, exit 0; no `tests/PENDING`, exit 1; lines `tests/Pend  p6-x`, `src  p6-x`, `tests/live`, `tests/live - p6-x` exit 1 and name all four lines. On master `8e07e63`: `npm test` skips `tests/f02-quote/`, 165 pass 0 fail; the hand-run command of Decision 2 on that suite: 31 fail, all on the missing catalog | measured by the amending author (temp folder); master runs: `p6-f02-pending-test-suites` handoff log (closure b) and round 2 notes | 2026-12-29 |
| E21 | Hand-run command, Node 24.14.0, a temp folder with an empty hook file, failing `tests/pend/x.test.ts` and `tests/pend/deeper/y.test.ts`: `'tests/pend/**/*.test.ts'` runs both (`tests 2`, `fail 2`, exit 1); `'tests/tests/pend/**/*.test.ts'`: `tests 0`, `pass 0`, `fail 0`, exit 0; `'tests/pend/*.test.ts'` runs only the top file (`tests 1`); a directory argument (`tests/pend`) fails with `ERR_UNSUPPORTED_DIR_IMPORT` | measured by the amending author (temp folder, removed); the exit-0 case agrees with round 1 finding 1 | 2026-12-29 |

## Context

`p6-f02-01-order-form` and its `.m1-gathered` card built this tooling while adding a test for every word on a rendered
page in Hindi; the f02 test-first cards (`p6-f02-03`, `-04`) wrote suites under `tests/` against it. No ADR named it,
so the hand-run command and the spawned-child rule lived only in card logs; a suite that spawned a worker without
`execArgv` failed on the `.tsx` import (that card's round 1 finding 7; known-issues-architecture.md
§p6-f02-map-sync round 2, finding 4). The cost and stability lines above were measured or read on 2026-12-29;
nothing here costs money or calls a paid service.

## Revisit when

- Any machine that runs the tests moves to Node 26 (DEP0205 warns), or Node removes `module.register`.
- The first CI host is chosen (`p4-07`): Chrome and the `embedded-postgres` binaries must run there.
- `npm test` passes 10 minutes on this Mac, or a test needs a browser other than Chrome.
- A card proposes any test package: a new ADR, superseding this one.
- A card proposes a runner change as Decision 8 defines it, or `tests/PENDING` lists a suite whose cards are all `done`.
