---
id: bug-test-chrome-close-hang
title: Test helper chrome close() hangs forever when headless Chrome ignores SIGTERM
phase: 8
agent: implementer
reviewer: reviewer-code
status: in-progress
severity: Medium
modules: [ebook-app/test/helpers/chrome.ts, ebook-app/test/chrome-close.test.ts]
depends_on: []
milestone: side
repo: ebook-app
found_by: agent report
found_at: 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-30T18:00:32+0530
branch: card/bug-test-chrome-close-hang
---

# bug-test-chrome-close-hang — Test helper chrome close() hangs forever when headless Chrome ignores SIGTERM

## INDEX
1. [Reproduction](#reproduction)
2. [Expected vs actual](#expected-vs-actual)
3. [Evidence](#evidence)
4. [Acceptance criteria](#acceptance-criteria)
5. [Files to load](#files-to-load)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## Reproduction

1. Run `test/order-form-app.test.ts` or `test/orders-topic-refusal.test.ts` on a machine where headless Chrome ignores SIGTERM.
2. Let the last test finish; the `afterAll` calls `close()` in `test/helpers/chrome.ts`.
3. `close()` sends SIGTERM and waits for the child's `exit` event, which never comes. The run hangs.

Environment: local, 2026-12-30. Not yet reproduced by the filer; the AC2 test is the reproduction.

## Expected vs actual

- **Expected:** `close()` returns in bounded time.
- **Actual:** it waits forever for `exit`, so both test files hang after their last test.
- **Blast radius:** test runs only; no user data. It blocks any session running those files.

## Evidence

- Reported by an agent on 2026-12-30; no log attached.
- First seen: 2026-12-30, frequency: not recorded.

## Acceptance criteria

- [ ] A regression test reproduces this bug and **fails** before the fix; the full suite passes after.
- [ ] The root cause is named in the handoff log.
- [ ] AC1: `close()` is bounded. After SIGTERM and a short grace period it escalates for the Chrome child process it spawned itself, or gives up and resolves. It never hangs.
- [ ] AC2: a test with a fake child that ignores SIGTERM shows `close()` resolving within the bound. It fails first on the old code.
- [ ] AC3: it never signals any process the helper did not spawn.

## Files to load

| Path | Why |
|---|---|
| ebook-app/test/helpers/chrome.ts | the cause: `close()` |
| ebook-app/test/order-form-app.test.ts | a caller that hangs |
| ebook-app/test/orders-topic-refusal.test.ts | a caller that hangs |

## Out of scope

- Separate note: `start-up-database-app` AC4 (`ebook-app/test/start-up-database-app.test.ts`) counts temp folders in the shared temp dir, so it fails when other sessions leave folders. File separately if not already covered by p6-f02-05a (tmpdir race). Checked 2026-12-30: it is covered. `p6-f02-05a-start-up-test-tmpdir-race` is in `done/`, and its follow-up `p6-f02-05a-start-up-test-tmpdir-race.m1-gathered` is in `in-progress/`. No new card needed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-30 planner: filed.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb (implementer): `ebook-app/test/chrome-close.test.ts`, a new file, added to `modules:` for the regression test the criteria require (pre-review check (a): a card declares its test file). No in-progress or review card holds it or any path over it (checked 2026-12-30). No criterion changed.
