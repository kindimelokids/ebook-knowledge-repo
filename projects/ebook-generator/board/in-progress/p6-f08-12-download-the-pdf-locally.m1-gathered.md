---
id: p6-f08-12-download-the-pdf-locally.m1-gathered
title: "Local download: pin the file name's safety, the web's and worker's blob folder, and the surviving mutants"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/app/library/versions, ebook-app/src/app/composition.ts, ebook-app/test/library-download-local.test.ts]
depends_on: [p6-f03-17a-worker-entry-and-dev, p6-f02-17-local-order-makes-the-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-999d211c
claimed_at: 2026-12-30T20:13:57+0530
branch: card/p6-f08-12-download-the-pdf-locally.m1-gathered
created: 2026-12-30
milestone: side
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3 (coordinator decision, owner-delegated): seeded from `p6-f08-12-download-the-pdf-locally` round 1, findings 1, 2 (Medium) and 4 (Low), verbatim. `milestone: side`. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book`; owner-delegated 2026-12-30: recommended option): depends on `p6-f02-17`, A's last card on `src/app`, so this side card waits behind A (`plans/milestones.md` §Picking cards); found by the collision check for `p6-f02-18`. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5; ADR 0011 and ADR 0013 accepted): modules: `src/app` → `src/app/library/versions`, `src/app/composition.ts`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: claimed.
