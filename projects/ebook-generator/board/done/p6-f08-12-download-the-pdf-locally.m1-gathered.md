---
id: p6-f08-12-download-the-pdf-locally.m1-gathered
title: "Local download: pin the file name's safety, the web's and worker's blob folder, and the surviving mutants"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/app/library/versions, ebook-app/src/app/composition.ts, ebook-app/test/library-download-local.test.ts]
depends_on: [p6-f03-17a-worker-entry-and-dev, p6-f02-17-local-order-makes-the-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-999d211c
claimed_at: 2026-12-30T20:13:57+0530
branch: card/p6-f08-12-download-the-pdf-locally.m1-gathered
created: 2026-12-30
milestone: side
review_round: 1
review_lines: 1
---

# p6-f08-12-download-the-pdf-locally.m1-gathered — Local download: pin the file name's safety, the web's and worker's blob folder, and the surviving mutants

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Source: `p6-f08-12-download-the-pdf-locally` round 1 (PASS), findings 1, 2 and 4, verbatim on its card. Finding 3 is not here:
it closes when `p6-f03-17a-worker-entry-and-dev` merges (its `SETUP_MODULES` runs `library.setup()` in the web and the worker).
Depends on 17a so that finding 2 can pin the web and the worker to one shared default.

## Why these dependencies

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/library/versions`, `src/app/composition.ts`. The entry behind each edge it keeps, as it now stands: `p6-f03-17a-worker-entry-and-dev` (done); `p6-f02-17-local-order-makes-the-book` (done).

## Acceptance criteria

- [ ] AC1 — Round 1 Finding 1 (Medium) — `src/app/library/versions/[versionId]/screen.pdf/route.ts` `fileName()`; `test/library-download-local.test.ts` — No test checks that the file name is safe against header injection. Mutant m06 lets `"`, CR and LF through the character filter, and it survives. The code itself is safe: I ran these titles through the real `fileName`: `a"b`, `x\r\nSet-Cookie: y=1`, `a;filename*=UTF-8''evil.exe`, `ﬁne`, `Ｆｕｌｌ`, `Straße`, `İstanbul`, an emoji, an empty title, `-`, and 200 characters. Every result matched `^[A-Za-z0-9-]+\.pdf$` and was accepted by `Headers`. Concrete failure: No failure today. A later edit to the filter that let a quote or CR/LF back in would pass every test. Follow-up card.
- [ ] AC2 — Round 1 Finding 2 (Medium) — `src/app/composition.ts:27` (`DEFAULT_BLOB_DIR`) vs 17a `src/worker/index.ts:16` — The web and the worker each hold their own `'.tmp/blobs'` literal, and no test pins the two together. Mutant m11 changes the web's default and survives. Concrete failure: No failure today; the two match. A later change to one default would make the web read a different folder than the worker writes to, and every download would answer `file-missing`. Follow-up card.
- [ ] AC3 — Round 1 Finding 4 (Low) — route.ts (`.slice(0, 80)`, `cache-control`); composition.ts:34 (`libraryStore` mode guard); library.ts (`f.format = 'screen'`) — Mutants m07, m09, m13 and m16 survive. None of these is in an AC. m13 is a backup guard, because the route checks the mode first. m16 changes nothing while `screen` is the only format. Concrete failure: No user-visible failure today. Fold into the card for #1.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/app/library/versions/[versionId]/screen.pdf/route.ts` | `fileName()`, the `.slice(0, 80)`, `cache-control` |
| `ebook-app/src/app/composition.ts` | `DEFAULT_BLOB_DIR`, `libraryStore`'s mode guard |
| `ebook-app/src/worker/index.ts` (17a's) | the worker's `LOCAL_BLOB_DIR` default, to share with the web's |
| `ebook-app/test/library-download-local.test.ts` | the tests |
| `board/done/p6-f08-12-download-the-pdf-locally.md` | §Review round 1, findings 1, 2, 4 |

## Out of scope

- Finding 4's `f.format = 'screen'` in `library.ts` (m16): `src/modules/library` is not this card's module; it changes nothing
  while `screen` is the only format, and a later format card (`p6-f08-04` and after) owns it.
- `library.setup()` at start-up (finding 3): 17a's.

## Pre-flight

Head `be1eedb45f76deeae2778e50ae866d1423b8aeb2` on `card/p6-f08-12-download-the-pdf-locally.m1-gathered`, one commit on `cc5eb3c` (origin/master). Only `test/library-download-local.test.ts` changed: the code already behaves as the findings say, so no `src/` edit and the tests cannot fail on it; each is shown to fail on a mutant of the old code instead (owner-delegated 2026-12-30: recommended option).

| AC | Evidence | Met |
|---|---|---|
| AC1 (file name safe against header injection, m06) | `m1 AC1` tests: 11 titles (`a"b`, CR/LF with `Set-Cookie`, `;filename*=`, `ﬁne`, `Ｆｕｌｌ`, `Straße`, `İstanbul`, emoji, `-`, 200 chars) each answer 200 with `content-disposition` matching `^attachment; filename="[A-Za-z0-9-]+\.pdf"$` and no `set-cookie`; an all-quotes/CRLF title gives `book.pdf`. m06 (filter lets `"`, CR, LF through) fails both | yes |
| AC2 (web and worker blob folder, m11) | `m1 AC2` test: reads `DEFAULT_BLOB_DIR` from `src/worker/index.ts` and `composition.ts`, asserts equal; then, with `LOCAL_BLOB_DIR` unset and cwd a temp folder, a fresh copy of `composition.ts` connects and the file lands under the worker's default folder. m11 (web default changed) fails it. `src/worker/index.ts` is not in `modules:`, so the pin reads it and does not edit it | yes |
| AC3 (m07, m09, m13; m16 is out of scope) | `m1 AC3` tests: 200-char title cut to 80 and a trailing hyphen after the cut dropped (m07, and the trailing trim); `cache-control: private, no-store` (m09); `libraryStore()` rejects with APP_MODE production/unset (m13) | yes |

- Mutants run on the old code, each restored after: m06 fails 2 tests, m07 (no slice) 1, trailing-trim removed 1, m09 1, m13 1, m11 1; 14 of 14 tests pass on the unmutated code. `npx tsc --noEmit` clean. The card's test file, run by hand with `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1`: 14 pass, 0 fail.
- `tests/PENDING`: no line names this card, nothing to remove.
- pre-review.sh: `OK pre-review ...: all checks passed` (checks a to e PASS; c passes as no commit touches `src/`).
- Full suite (tsc, npm test, build): GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52773636405 on `be1eedb`, Status Success, read from the HTML page.
- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 0 items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | test/library-download-local.test.ts, the `m1 AC2` test (`literal()` regex) | The pin reads `DEFAULT_BLOB_DIR` as text with `/const DEFAULT_BLOB_DIR = '([^']+)';/`. A rename of the constant, double quotes, or `as const` makes the test fail on `the worker entry holds a DEFAULT_BLOB_DIR`. | A harmless refactor turns CI red with a clear message. It never passes silently. The web side is also pinned by behaviour (the file lands under the default folder). The worker side is pinned by the literal only, so a worker that stops using its constant would not be caught. This is not a defect, and no action is needed now. |

Notes:
- Tests-only implementation card; only `test/library-download-local.test.ts` changed; `src/worker/index.ts` only read.
- `tsc` exit 0; the test file 14/14. CI run 52773636405: Success.
- Mutants m06, m07, trailing-hyphen trim, m09, m13 and m11 (web and worker default) each fail the test that names them.
- The `process.chdir` test is not CI-fragile: own child process, serial, last in the file, restored in `finally`.
- Tests-only is acceptable: the mutant runs are the failing-first evidence.
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3 (coordinator decision, owner-delegated): seeded from `p6-f08-12-download-the-pdf-locally` round 1, findings 1, 2 (Medium) and 4 (Low), verbatim. `milestone: side`. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book`; owner-delegated 2026-12-30: recommended option): depends on `p6-f02-17`, A's last card on `src/app`, so this side card waits behind A (`plans/milestones.md` §Picking cards); found by the collision check for `p6-f02-18`. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5; ADR 0011 and ADR 0013 accepted): modules: `src/app` → `src/app/library/versions`, `src/app/composition.ts`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: claimed.
- 2026-12-30T20:26:07+0530 s-Prashants-MacBook-Pro-999d211c (implementer; owner-delegated 2026-12-30: recommended option): tests only, no src change; head be1eedb; CI run 52773636405 Success. Not merged.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c (owner-delegated 2026-12-30: recommended option): merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `cbb7091` on the app's master. coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run 52773636405.

Closure: Passed (round 1 `VERDICT: PASS`), Low 1 accepted, no action (reviewer: not a defect). Merged at cbb7091.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: released to done/. round 1 PASS
