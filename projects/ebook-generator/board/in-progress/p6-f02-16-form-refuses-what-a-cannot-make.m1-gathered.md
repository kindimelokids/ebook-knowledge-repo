---
id: p6-f02-16-form-refuses-what-a-cannot-make.m1-gathered
title: "Not offered yet: the Hindi note says priced, not decided"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/languages, ebook-app/test/languages.test.ts]
depends_on: [p6-f02-16-form-refuses-what-a-cannot-make, p6-f02-17-local-order-makes-the-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-5f62ec3d
claimed_at: 2026-12-30T14:40:02+0530
branch: card/p6-f02-16-form-refuses-what-a-cannot-make.m1-gathered
created: 2026-12-30
milestone: side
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3 (coordinator decision, owner-delegated): seeded from `p6-f02-16-form-refuses-what-a-cannot-make` round 1, Low 2, verbatim. `milestone: side`. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, `p5-author-name-on-the-book`; owner-delegated 2026-12-30: recommended option): depends on `p6-f02-17`, A's last card on `languages`, so this side card waits behind A (`plans/milestones.md` §Picking cards); found by the collision check for `p6-f02-18`. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: claimed.
