---
id: p6-f02-05a-order-draft-kept.m1-gathered
title: "Start-up that does not depend on the working folder or orders' internals, a guarded graceful stop, and no edge-runtime warnings"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/instrumentation.ts, ebook-app/src/modules/orders, ebook-app/test/helpers/server.ts, ebook-app/test/server-helper.test.ts, ebook-app/test/start-up-database-app.test.ts, ebook-app/test/start-up-database.test.ts, ebook-app/test/instrumentation.test.ts]
depends_on: [p6-f02-05a-order-draft-kept.f1-language-cas-proven, p6-f02-17-local-order-makes-the-book]
milestone: side
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-30T23:19:12+0530
branch: card/p6-f02-05a-order-draft-kept.m1-gathered
---

# p6-f02-05a-order-draft-kept.m1-gathered — Start-up robustness gathered from round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the Mediums 2-4 of `p6-f02-05a-order-draft-kept` round 1 (FAIL on High 1, fixed in that card), verbatim from
that card's §Review, plus the edge-runtime warnings that `p6-f02-migrations-path-bundles` leaves to the card that holds
`src/instrumentation.ts` (dated note, 2026-12-29).

## Acceptance criteria

- [ ] AC1 — Medium 2: `src/instrumentation.ts:102-105`. `register` builds module paths from `process.cwd()`, and the default `LOCAL_PG_DIR` also resolves against cwd. Concrete failure: "Ran `next start <appdir>` from the parent folder: `ERR_MODULE_NOT_FOUND …/p205ar/src/modules/db/index.ts`. The server stayed up and answered 500 to every request. `npm run` from the app root works."
- [ ] AC2 — Medium 3: `src/instrumentation.ts:105`. Start-up imports `orders/orders.ts` instead of `orders/index.ts` (map rule 1: only `index.ts`). The reason is that the index re-exports a `.tsx` screen that Node cannot load natively. Concrete failure: "No failure today. If a later card makes `index.ts`'s `setup` do more, or moves it, start-up silently skips that or breaks. The `.tsx` re-export is the root cause."
- [ ] AC3 — Medium 4: `test/helpers/server.ts:52-60, 69-73`. No test guards the graceful SIGINT/SIGTERM-then-wait before SIGKILL. The tests assert only that the folder is gone and the port is closed, and both still hold under an immediate SIGKILL. Concrete failure: "Changing this back to an immediate SIGKILL passes the suite but leaks one SysV segment per app (32 max on macOS). After that, no Postgres starts for anyone." The test must not leak a segment: it asserts that the graceful signal was sent first (a spy, or the child's exit signal), and never runs a real SIGKILL on a Postgres.
- [ ] AC4 — Note of 2026-12-29 (`p6-f02-migrations-path-bundles` Out of scope): `next build` and `next dev` show 4 edge-runtime warnings for `src/instrumentation.ts` (`node:fs`, `node:path`, `node:url`, `node:process` loaded in the edge build). This card owns them: the build and a `next dev` start show none, and `register` still starts the database under `next dev` and `next start` (Next's way: the Node-only code in a second file that only the Node runtime imports).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/*/p6-f02-05a-order-draft-kept.md` §Review (round 1) and §Handoff log | the verdict these rows come from |
| `ebook-app/src/instrumentation.ts`, `ebook-app/src/modules/orders/` | what changes |
| `ebook-app/test/helpers/server.ts`, `ebook-app/test/start-up-database-app.test.ts` | AC3 |

## Out of scope

- The migrations path in `metering`, `catalog`, `content-policy` (`p6-f02-migrations-path-bundles`).
- Any real SIGKILL of a Postgres, and `ipcrm`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: pending

## Handoff log

- 2026-12-29: written from `p6-f02-05a-order-draft-kept` round 1, Mediums 2-4, and the edge-warnings note of `p6-f02-migrations-path-bundles`. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `depends_on` adds `p6-f02-17-local-order-makes-the-book`, the last A card on `orders` (after `p6-f03-17` on `src/instrumentation.ts`), so this hardening runs after A on them (collision check, `plans/milestones.md` §A); its findings do not change A's behaviour. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
