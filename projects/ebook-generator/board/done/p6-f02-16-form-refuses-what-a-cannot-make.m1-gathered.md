---
id: p6-f02-16-form-refuses-what-a-cannot-make.m1-gathered
title: "Not offered yet: the Hindi note says priced, not decided"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/languages, ebook-app/test/languages.test.ts]
depends_on: [p6-f02-16-form-refuses-what-a-cannot-make, p6-f02-17-local-order-makes-the-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-5f62ec3d
claimed_at: 2026-12-30T14:40:02+0530
branch: card/p6-f02-16-form-refuses-what-a-cannot-make.m1-gathered
created: 2026-12-30
milestone: side
review_round: 1
review_lines: 1
---

# p6-f02-16-form-refuses-what-a-cannot-make.m1-gathered — Not offered yet: the Hindi note says priced, not decided

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f02-16-form-refuses-what-a-cannot-make` round 1 (PASS), Low 2, verbatim on its card. Medium 1 is not here: it
went to `p6-f02-17-local-order-makes-the-book` AC2, as the reviewer routed it.

## Acceptance criteria

- [ ] AC1 — Round 1 Finding 2 (Low) — `src/modules/languages/catalogue/hi.ts` `form.notYet.note` — "कुछ भी तय, बनाया या चार्ज नहीं किया गया है" uses तय ("decided" or "fixed") where the English says "priced". Concrete failure: A Hindi reader is told that nothing was decided, not that nothing was priced. Wording only.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/languages/catalogue/en.ts`, `hi.ts` | `form.notYet.note`, and the English it translates |
| `ebook-app/test/languages.test.ts` | the test |
| `board/done/p6-f02-16-form-refuses-what-a-cannot-make.md` | §Review round 1, finding 2 |

## Out of scope

- `form.error.note`, which has the same "तय": not named by the finding; a card of its own if wanted.
- Any test that compares the rendered notice with `t(...)`: it reads the catalogue, so it needs no change.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 1 item fixed (my first sed also changed `form.error.note`, out of scope; reverted before the second commit).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `src/modules/languages/catalogue/hi.ts` `form.notYet.note` now reads "न कीमत लगाई गई है, न कुछ बनाया या चार्ज किया गया है। ..." (कीमत = price, as `form.next.price` and `form.error.title` already use it); `form.error.note` untouched. Test `test/languages.test.ts` last test "p6-f02-16.m1 AC1" failed first (commit 25f46e9), passes after (3f36ec6); `node --import ./test/helpers/tsx-register.ts --test test/languages.test.ts`: 14 pass, 0 fail | Yes |

Runs (head 3f36ec6): `tsc --noEmit` exit 0; `npm run build` exit 0; `test/languages.test.ts` 14/14. The full `npm test` could not complete: the machine ran at load 600-980 and, later, out of shared-memory segments ("could not create shared memory segment: No space left on device"), so every Postgres-backed file failed to start its database (metering, jobs, images, generation, library-download-local, instrumentation) and `test/explore.test.ts` timed out. `test/render.test.ts` (two 60 s timeouts under load in the first run) passed 29 pass, 0 fail, 19 skipped when rerun alone. These files do not import the languages catalogue's `form.notYet.note` text; the change is one string. Reviewer: please rerun the full suite on a quiet machine.

pre-review.sh: PASS (a)-(e), "OK ... all checks passed".

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| – | – | – | No Critical, High, Medium or Low findings. | – |

Notes:
- The new Hindi note at hi.ts:82 matches the English, and uses the same कीमत root as `form.next.price` (hi.ts:62) and `form.error.title` (hi.ts:68). The "answers kept, change these" tail is unchanged.
- `form.error.note` (hi.ts:69) is untouched, which the card's out-of-scope section allows.
- Test-first order holds: test commit 25f46e9 changes only `test/languages.test.ts`, and code commit 3f36ec6 changes one line of hi.ts. Scope is two files, both inside the declared modules.
- Other tests that touch the key don't pin the Hindi wording: `orders-not-offered-yet.test.ts:254` compares with `t(key, lang)`.
- `npx tsc --noEmit` exit 0. `test/languages.test.ts` 14 of 14 pass with the AI keys emptied. Full suite not run (host load).
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3 (coordinator decision, owner-delegated): seeded from `p6-f02-16-form-refuses-what-a-cannot-make` round 1, Low 2, verbatim. `milestone: side`. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book`; owner-delegated 2026-12-30: recommended option): depends on `p6-f02-17`, A's last card on `languages`, so this side card waits behind A (`plans/milestones.md` §Picking cards); found by the collision check for `p6-f02-18`. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to review/ (round 1). 
- 2026-12-30 coordinator: narrow merge suite under host load (one catalogue string): `npx tsc --noEmit && node --test test/languages.test.ts` (languages 14 of 14), AI keys emptied.
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Merged by `merge-card.sh` as `f7d6da6` on the app's master (narrow suite: tsc and `test/languages.test.ts` only, host load).
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to done/. round 1 PASS
