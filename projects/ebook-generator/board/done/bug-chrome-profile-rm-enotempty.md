---
id: bug-chrome-profile-rm-enotempty
title: "A test's Chrome close fails CI with ENOTEMPTY while removing its temporary profile"
phase: 8
agent: implementer
reviewer: reviewer-code
status: done
severity: Medium
modules: [ebook-app/test/helpers/chrome.ts, ebook-app/test/chrome-close.test.ts]
depends_on: []
repo: ebook-app
found_by: s-Prashants-MacBook-Pro-8ed7bbeb
found_at: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-31T02:02:35+0530
branch: card/bug-chrome-profile-rm-enotempty
created: 2026-12-31
review_round: 1
review_lines: 1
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

- [x] AC1 — The removal retries (for example `rmSync`'s `maxRetries` and `retryDelay`, which retry `ENOTEMPTY` and `EBUSY`), and a
  profile still not removable after the retries does not fail the test.
- [x] AC2 — A regression test shows a removal that fails with `ENOTEMPTY` at first is retried (a stub, or a folder written into while it
  is removed), failing without the fix.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/test/helpers/chrome.ts` §close (around :150-170) | the removal |
| `ebook-app/test/chrome-close.test.ts` | where the close is tested |

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed. Full-suite evidence: CI run https://github.com/kindimelokids/ebook-app/actions/runs/52836634510 Success on f58e60b (the first run, 52834802919, failed only on an unrelated peer-start flake test).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review bug-chrome-profile-rm-enotempty at `f58e60b` (base `a58ea91`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 8 file(s), 8 pass, 0 fail: `test/chrome-close.test.ts` pass, `test/chrome-finder.test.ts` pass, `test/explore.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/rendered-words.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/chrome-close.test.ts:146` AC1, AC2: a profile removal that fails with ENOTEMPTY at first is retried until it succeeds (pass, dedbfe2); `test/chrome-close.test.ts:154` AC1: a profile still not removable after the retries does not throw (pass, dedbfe2) | yes |
  | AC2 | `test/chrome-close.test.ts:146` AC1, AC2: a profile removal that fails with ENOTEMPTY at first is retried until it succeeds (pass, dedbfe2) | yes |

  ```
  pre-review bug-chrome-profile-rm-enotempty: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-34/bug-chrome-profile-rm-enotempty
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 8 test file(s) are this card's: test/chrome-close.test.ts test/chrome-finder.test.ts test/explore.test.ts test/order-form-app.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/rendered-words.test.ts
  PASS (t) test/chrome-close.test.ts
  PASS (t) test/chrome-finder.test.ts
  PASS (t) test/explore.test.ts
  PASS (t) test/order-form-app.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/rendered-words.test.ts
  REVIEW light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review bug-chrome-profile-rm-enotempty: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2 Lows (folded)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/chrome-close.test.ts:143-161 | Both new tests call `removeProfile` directly. None checks that `close()` calls it. | If `close()` went back to a bare `rmSync` (chrome.ts:182), both new tests would still pass and the ENOTEMPTY flake would return. I did not run this revert. |
| 2 | Low | test/helpers/chrome.ts:70-72 | The empty `catch` drops every error, including EACCES and EPERM, with no log. | A profile that can never be removed leaves a `/tmp/ebook-chrome-*` directory behind with no signal. |

Notes:
- Swallowing cannot hide a real failure: `removeProfile` only cleans Chrome's temporary profile in `close()`, after `stopChild`; AC1 asks for exactly this.
- The retry is bounded: at most 10 attempts, 200 ms apart, about 1.8 s.
- The `modules:` addition is justified by the card's handoff log, Files to load and AC2; the diff touches only the two declared files.
- Tests: `node --test test/chrome-close.test.ts` at f58e60b, AI keys emptied: 5 pass, 0 fail. CI run 52836634510 Success covers the rest.
- Light tier matches the REVIEW line (0 changed source lines).
````

- Closure: Passed (round 1, `VERDICT: PASS`), 2026-12-31. Both Lows folded (L1: `close()` goes through `removeProfile`, tested by an injected rm; L2: a `console.warn` names the profile and error code). Merged as 2c81cf0. coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52846313252

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer of `p6-f02-01-order-form.m2-gathered`, at the coordinator's request): filed from that card's CI run 52827477569. Not claimed. `test/chrome-close.test.ts` is not in `modules:`: the claimer adds it if the regression test goes there.
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: pre-review at `f58e60b`: OK, all checks passed; the card's tests 8 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: released to done/. round 1 PASS; Lows folded
