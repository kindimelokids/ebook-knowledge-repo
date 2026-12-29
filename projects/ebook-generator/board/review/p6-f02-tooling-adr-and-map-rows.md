---
id: p6-f02-tooling-adr-and-map-rows
title: "Test-tooling ADR, the map rows for exports built in f02-01, and an owner for root config files"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr, projects/ebook-generator/architecture/module-map.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T14:41:17+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-tooling-adr-and-map-rows — Test-tooling ADR, the map rows for exports built in f02-01, and an owner for root config files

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

`p6-f02-01-order-form.m1-gathered` (round 1, findings 4 and 7) left four hand-offs that no card carried: the `p6-f02-map-sync`
that was to take them was already in review when the card was released. This card writes them: one ADR for the test tooling,
and three map edits. It changes no code.

## Acceptance criteria

- [x] AC1 — **Test-tooling ADR** (new file under `adr/`, next number, status accepted or proposed as the ADR standard says).
  Text to carry, from the f02-01.m1 handoff log, item 1, verbatim: "Title: 'Test tooling of the app: TypeScript, `node:test`, a
  `.tsx` hook, system Chrome'. Decision: (a) app and tests are TypeScript run by Node's own type stripping
  (`erasableSyntaxOnly`), no build step for tests; (b) the runner is `node:test`, started by `npm test` as `node --import
  ./test/helpers/tsx-register.ts --test --test-concurrency=1 'test/*.test.ts' 'tests/**/*.test.ts'`; a test-first card puts its
  files under `tests/<feature>/`; (c) a module whose `index.ts` re-exports a `.tsx` screen loads under test through the hook in
  `test/helpers/tsx-hooks.ts`, which uses `typescript.transpileModule` (a devDependency already) with `jsx: react-jsx`, and
  loads `.css` as an empty module; the alternative of dropping the screen from `orders/index.ts` was refused because `src/app`
  imports screens through the index (map rule 1); (d) browser tests drive the system Chrome over its DevTools socket with
  Node's WebSocket, no package; Chrome is found by `CHROME_PATH`, else the macOS and Linux paths in `test/helpers/chrome.ts`,
  and with none the test fails naming `CHROME_PATH` and the paths tried. No npm package is added by any of this.
  Consequences: a CI runner or build host that runs `npm test` needs Chrome or `CHROME_PATH`; a Vercel build does not run tests.
  Refused: `tsx`, `jest`, `vitest`, `puppeteer`, `playwright` (each a new dependency)."
- [x] AC2 — The same ADR also states, from round 1 finding 7: a process that a test spawns must be given the hook through
  `process.execArgv` (`spawn(process.execPath, [...process.execArgv, script])`); without it, a child that imports a module
  whose index re-exports a `.tsx` file exits 1 with `ERR_UNKNOWN_FILE_EXTENSION ".tsx"` (`f02-04` already does this as
  `childExecArgv`). And the command to run one test file by hand: `node --import ./test/helpers/tsx-register.ts --test
  test/<file>` (`npm test` has the hook; a bare `node --test file` does not).
- [x] AC3 — **Map rows** (`module-map.md`), from the log, item 2: `accounts` public surface gains "`refuseStandInUnlessLocal(env)`
  (start-up check, called by `src/instrumentation.ts`; goes when the real sign-in replaces the stand-in)". `languages` public
  surface gains "`OFFERED` (the offered codes, the one list), `LANGS`, `dir`, `pickLang`, `t`, and the types `Lang`, `Key`,
  `LangInfo`; catalogue keys `notfound.*` and `error.*` for the 404 and error pages". Check each against the map as it is now
  (a row may already name some); add only what is missing.
- [x] AC4 — **`orders` May call** (Allowed calls), from the log, item 3: add `languages` (`t`, `pickLang`) and `ui-kit` to the
  `orders` row's "May call" (both rank 0, already lawful by the general rule): `orders` draws its screen through `languages.t`
  and `ui-kit`.
- [x] AC5 — **Root config owner**, from the log, item 4: "Root config files (`next.config.ts`, `tsconfig.json`, `package.json`,
  `package-lock.json`, `.gitignore`, `src/instrumentation.ts`, and `src/app` glue such as `layout.tsx`, `not-found.tsx`,
  `error.tsx`, `global-error.tsx`) belong to no module. A card may edit one only when its Acceptance criteria name the file; a
  root config change that no card names goes to the planner as its own card. `package.json` scripts and `test/helpers` are owned
  by the tooling ADR above." Put it in the map (or a standard, the architect's choice) and reconcile it with the `app` row of
  the map and with `known-issues-architecture.md` §p6-f02-map-sync round 2, last note (the `app` row says "route files only";
  `error-screen.tsx` and `client-lang.ts` are not route files).

## Evidence (finding 4 of the round 1 verdict of `p6-f02-01-order-form.m1-gathered`, verbatim)

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | card §Handoff log "For the coordinator" 1-4; AC3-AC6 | None of the four proposals is in the map after map-sync (knowledge b955a56). The `languages` row lacks `OFFERED`, `Lang`, `Key`, `LangInfo` and the `notfound.*`/`error.*` keys. The `accounts` row lacks `refuseStandInUnlessLocal`. The `orders` "May call" list (Allowed calls) still omits `languages` and `ui-kit`. No owner is named for root config files. There is no test-tooling ADR, and no card for it in `todo/`, although AC3 says "file it as a card". The named carrier `p6-f02-map-sync` was already in review when this card was released. AC4's done-when ("the map names each ... or the export is gone") is unmet. | This is the original finding 7 failure, still open. The next card trusts the map, does not see `languages.OFFERED`, and builds a second list. A reviewer of an `orders` card flags lawful `t`/`ui-kit` imports. Every proposal is now orphaned. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/templates/adr.md` | the ADR shape |
| `projects/ebook-generator/board/review/p6-f02-01-order-form.m1-gathered.md` §Handoff log, "For the coordinator" (or its `done/` copy) | the four items, in full |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `accounts`, `languages`, `orders`, `app`), §Allowed calls | AC3-AC5 |
| `projects/ebook-generator/adr/INDEX.md` | the next ADR number |

## Out of scope

- Any change to the app repo. The ADR describes the files that exist on `card/p6-f02-01-order-form.m1-gathered` (merged by then).
- Moving `error-screen.tsx` or `client-lang.ts`: AC5 decides whether the row changes or the files move; a move is a code card.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-29, 3 items fixed. ADR part: one
  decision (the test tooling, as AC1 asks: runner, hook, database and browser together); 7 alternatives, each with a
  reason and a trigger; every number measured (E5, E6, E13) or tagged UNVERIFIED (E15's esbuild; the `tsx` row's
  "may accept"); no prototype folder (n/a); ADR 0002 Decision 6 agreed with, not contradicted; no new abstraction.
  Map part: each changed row keeps one sentence and one interface; no vendor type; `module-map.md` 287 lines, INDEX
  first. Fixed in pre-flight: the suite time (84-105 s, not 86-105), the probe described so it can be rerun, and E2,
  E9, E16, E17 re-sourced to pages that were opened (E15's site refused TLS; GitHub used).

## AC evidence

| AC | Evidence |
|---|---|
| 1 | `adr/0010-test-tooling.md` (proposed, as `adr/INDEX.md` and the template say: accepted at the gate), Decisions 1-3, 7-8, Consequences, Alternatives (the five refused packages plus dropping the screen, a `tsc` build, Docker Postgres, `registerHooks` now). Carries the handoff text in full; adds what was found at `6e01f17`: embedded Postgres (Decision 6, agreeing with ADR 0002 Decision 6), `server.ts`, `explore.ts`, `conditionals.ts`, and that `module.register` is deprecated (Node 25.9; DEP0205 at runtime in 26, E14) |
| 2 | Decision 4 (the hand-run command; a bare `node --test` fails, measured E5) and Decision 5 (`process.execArgv`; measured E6: without it exit 1 `ERR_UNKNOWN_FILE_EXTENSION`, with it exit 0, minus `--test…` exit 0, with another `cwd` exit 1 `ERR_MODULE_NOT_FOUND`, a rule the handoff text lacked) |
| 3 | `module-map.md` row `languages`: `OFFERED`, types `Lang`, `Key`, `LangInfo`, keys `notfound.*`, `error.*` added; `LANGS`, `dir`, `pickLang`, `t` were already named. Row `accounts`: `refuseStandInUnlessLocal(env)` added. Checked against `src/modules/{languages,accounts}/index.ts` at `6e01f17` and master `2e769b0` (identical exports) |
| 4 | Allowed calls, `orders`: `languages` and `ui-kit` added. As built (`6e01f17`) `orders` calls `t`, `dir`, `LANGS`, `OFFERED` and type `Lang` (`form-model.ts`, `order-form.tsx`, `order-form-screen.tsx`), not `pickLang` (`src/app/page-context.ts` calls it); the row lists all five, so the AC's `pickLang` stays lawful and the built calls are named |
| 5 | `module-map.md` §Files no module owns (new, under §Modules) and the `app` row: root config files named file by file in ACs and in `modules:`; `package.json`'s `test` and `test/helpers/` follow ADR 0010; `src/app/` with its glue is the `app` row's, listed whole as `ebook-app/src/app`. Reconciled: the `app` row says route glue (`page-context.ts`, `client-lang.ts`, `error-screen.tsx`) may sit beside route files; choice A22 in `module-map-choices.md` with what it beat (moving the files into `ui-kit` or `languages`; the AC's "no module" for `src/app` glue). The coordinator's note in `known-issues-architecture.md` §p6-f02-map-sync round 2 gets a dated "Settled" line. Rule 10 now points to ADR 0010 |

## Review

- Reviewer agent: `reviewer-architecture`, Opus at `high`
- Round 1: pending

## Handoff log

- 2026-12-29 coordinator (via the implementer of `p6-f02-01-order-form.m1-gathered`): seeded from that card's round 1, Medium 4 and Low 7. Architect Opus `high`; reviewer-architecture Opus `high`. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, Opus 5.5 high): claimed; read app code by `git show` only (master
  `2e769b0`, `card/p6-f02-01-order-form.m1-gathered` `6e01f17`, `origin/card/p6-f02-04-pay-tests` `1da538a`); probes ran on a
  `git archive` copy in the scratchpad, the app untouched; no paid call, no key read. Wrote ADR 0010 (proposed) and its
  INDEX row; map rows `languages`, `accounts`, `app`, `orders`' calls, §Files no module owns, rule 10; A22 in
  `module-map-choices.md`; a Settled line in `known-issues-architecture.md`. The last three are outside `modules:` (the
  map's own split-out choices file and its known-issues list); no card in flight holds them.
- Deviations from the AC text, said plainly: (a) AC5's "`src/app` glue belongs to no module" is not taken: `src/app` stays
  the `app` row's, listed whole, because `claim.sh` compares `modules:` as exact strings (A22); (b) a card editing a root
  config file must also list it in `modules:` (the AC asked only for its ACs); (c) AC4's list gains `dir`, `LANGS`,
  `OFFERED`, which `orders` calls as built.
- For the coordinator: when `p6-f02-01-order-form.m2-gathered` is seeded, add to its Low 6 item (`tsx-hooks.ts`) the move
  from `module.register` to `module.registerHooks` (ADR 0010 Follow-ups; DEP0205 warns on Node 26).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). ADR 0010 and map rows done; next: reviewer-architecture round 1 (Opus high)
