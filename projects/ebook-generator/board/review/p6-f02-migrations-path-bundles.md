---
id: p6-f02-migrations-path-bundles
title: "metering, catalog and content-policy find their migrations in a way the Next bundler can resolve"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/modules/metering, ebook-app/src/modules/catalog, ebook-app/src/modules/content-policy]
depends_on: [p6-f02-05a-order-draft-kept.f1-language-cas-proven]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-29T21:36:19+0530
branch: card/p6-f02-migrations-path-bundles
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f02-migrations-path-bundles: Migrations paths the bundler can resolve

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The `p6-f02-05a` implementer found this on 2026-12-29. Turbopack cannot resolve `new URL('./migrations', import.meta.url)`
in `metering`, `catalog` and `content-policy`. Any bundle that imports them fails with "Can't resolve './migrations'", so
every page returns 500. 05a worked around it in `register`. But `p6-f02-05`'s routes (and 05b's `/refused-topics` page)
import these modules through the bundle and will hit the same wall. 05a's `orders` uses
`dirname(fileURLToPath(import.meta.url))`, which bundles. Coordinator, owner-delegated: recommended option.

## Acceptance criteria

- [ ] AC1. All three modules find their migrations folder using the same form as `orders`, or another form that both
  Node and the Next bundler resolve. Each module's `setup()` still applies its migrations, and the existing tests
  pass unchanged.
- [ ] AC2. Proof that it bundles: under `next build` and `next start`, a route that imports each module's index
  renders 200 and does not report "Can't resolve './migrations'". Record the command and output in Pre-flight. If a
  test can show this inside the modules held, write it. Otherwise the recorded run is the evidence.

## Files to load

| File | Why |
|---|---|
| `src/modules/{metering,catalog,content-policy}/index.ts` (and their migration loaders) | the fix |
| `src/modules/orders/orders.ts` on master after 05a merges | the working form |

## Out of scope

- The edge-runtime warnings on `instrumentation.ts` (a note goes to the next card that holds it).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist, with an AC-to-evidence table.

| AC | Evidence |
|---|---|
| AC1 | The three `index.ts` use `join(dirname(fileURLToPath(import.meta.url)), 'migrations')`, as `orders` does. `catalog`'s `seed.json` path has the same form, since it had the same flaw. Full `npm test`: 280 pass, 0 fail, tests unchanged. `tsc --noEmit` clean. |
| AC2 | A scratch route (not committed) imported the three index files. `next build` succeeded with the route listed. `APP_MODE=local next start -p 3917` then served `GET /scratch-bundle` with 200, and the log had 0 "Can't resolve" lines. No test fits inside the held modules (`test/` is not held), so this run is the evidence. |

Notes: the build still prints the known edge-runtime warning on `instrumentation.ts` (out of scope). Without `APP_MODE=local`, `next start` fails in instrumentation by design. The check covers bundling and import only. It did not call `setup()` under the bundle.

## Review

- Round 1:
- Round 2:

## Handoff log

- 2026-12-29 coordinator: seeded from 05a's report. `p6-f02-05` and `p6-f02-05b` now depend on it.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-29 implementer: fix pushed on card/p6-f02-migrations-path-bundles; released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). fix pushed; AC-to-evidence in Pre-flight
