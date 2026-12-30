---
id: bug-chrome-profile-rm-enotempty
title: "A test's Chrome close fails CI with ENOTEMPTY while removing its temporary profile"
phase: 8
agent: implementer
reviewer: reviewer-code
status: in-progress
severity: Medium
modules: [ebook-app/test/helpers/chrome.ts]
depends_on: []
repo: ebook-app
found_by: s-Prashants-MacBook-Pro-8ed7bbeb
found_at: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-31T02:02:35+0530
branch: card/bug-chrome-profile-rm-enotempty
created: 2026-12-31
---

# bug-chrome-profile-rm-enotempty — Chrome's profile removal fails CI with ENOTEMPTY

## INDEX
1. [Reproduction](#reproduction)
2. [Expected vs actual](#expected-vs-actual)
3. [Evidence](#evidence)
4. [Acceptance criteria](#acceptance-criteria)
5. [Files to load](#files-to-load)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Reproduction

1. Run the full suite on GitHub Actions (any branch); a test that launches Chrome closes it in `after`.
2. `test/helpers/chrome.ts:162` removes the profile with `rmSync(profile, { recursive: true, force: true })` while Chrome may still be
   writing into it.
3. Now and then the removal throws `ENOTEMPTY, Directory not empty: '/tmp/ebook-chrome-…'`, and the test file fails.

Environment: GitHub Actions, ubuntu, Node 24.24.0, 2026-12-31.

## Expected vs actual

- **Expected:** closing Chrome removes its temporary profile, or leaves it, and never fails a test.
- **Actual:** an intermittent `ENOTEMPTY` fails one test file, so the run fails and must be run again.
- **Blast radius:** CI only; no user data. Every card's full-suite run can go red at random.

## Evidence

- https://github.com/kindimelokids/ebook-app/actions/runs/52827477569 on `ae73a44`: `test/order-form-app.test.ts` failed only with
  `Error: ENOTEMPTY, Directory not empty: '/tmp/ebook-chrome-xvdFyH'`; the same content passed in run 52829382197.
- `p6-f05-03-write-how-to-book` run 95 on `95d10b1`: the same error, in `test/rendered-words.test.ts`.

## Acceptance criteria

- [ ] AC1 — The removal retries (for example `rmSync`'s `maxRetries` and `retryDelay`, which retry `ENOTEMPTY` and `EBUSY`), and a
  profile still not removable after the retries does not fail the test.
- [ ] AC2 — A regression test shows a removal that fails with `ENOTEMPTY` at first is retried (a stub, or a folder written into while it
  is removed), failing without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/test/helpers/chrome.ts` §close (around :150-170) | the removal |
| `ebook-app/test/chrome-close.test.ts` | where the close is tested |

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer of `p6-f02-01-order-form.m2-gathered`, at the coordinator's request): filed from that card's CI run 52827477569. Not claimed. `test/chrome-close.test.ts` is not in `modules:`: the claimer adds it if the regression test goes there.
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
