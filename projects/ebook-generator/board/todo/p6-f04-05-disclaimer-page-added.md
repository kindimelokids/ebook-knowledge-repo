---
id: p6-f04-05-disclaimer-page-added
title: "Give an order's book the disclaimer page its tick or the AI judge's kinds call for, inside N to N+2 pages"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/generation]
depends_on: [p6-f04-04-disclaimer-check, p6-f04-02-disclaimer-page-drawn, p6-f04-03-disclaimer-tests, p6-f03-12-attempts-to-the-callers-policy]
milestone: M3
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f04-05-disclaimer-page-added — Generation puts the disclaimer page in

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

Inside an order's attempt, `generation` builds the book's `disclaimerPage` from the profile and the AI judge's kinds by the plan's disclaimer rule, with each wording from `content-policy.disclaimer(kind, language, orderedAt)`: a ticked book has it before its first render; an unticked book the judge finds medical, legal or financial gets it before delivery without asking the user; a book confirmed not sensitive never does, and the finding is kept (feature-04 AC23 to AC26). The book is re-rendered and fitted to N to N+2 pages, and every check runs again. It extends `p6-f03-11`'s check loop.

## Why these dependencies

`p6-f04-04` checks the page; `p6-f04-02` draws it; `p6-f04-03` holds the failing tests (G2); `p6-f03-12` is the last open card on `generation`.

## Acceptance criteria

- [ ] AC1 — Given `p6-f04-03`'s group G2, when this card ends, then each of its tests passes, unchanged.
- [ ] AC2 — Given an attempt, then a ticked book's page (kinds as the rule, `addedBecause: 'tick'`) is in the content before the first render; after the judge, the kinds found are those of each chapter's latest judging in the attempt (feature-04 D7), and a kind not yet on the page is added (a new page `addedBecause: 'ai-judge'` for an unticked book, a wording more on a ticked one) before the save; every `freeChecks` call gets `ctx` `{costRef, judgedKinds, files: {screen}}` (plan §Validator interface).
- [ ] AC3 — Given a page added, when the book is rendered again, then it is fitted to N to N+2 pages by `p6-f03-10`'s fit inside its 6-render stop, each change one of that chapter's 2 regenerations (feature-04 AC19, AC24); still outside, the attempt fails (`known-issues-architecture.md` §6 finding 1).
- [ ] AC4 — Given a book confirmed not sensitive whose judge finds a kind, then no page is added and it is delivered as written; the judged kinds are kept with the attempt in `generation_attempts`, from which `p6-f04-07` writes `confirmedNotFindings` (feature-04 AC25).
- [ ] AC5 — Given a `disclaimerPage` failure, then the page is rebuilt from `content-policy`, never by `writer` (feature-04 AC20).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Phase table, §Validator interface | the rule, `ctx`, check names |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §D. Regeneration and attempts, §E. Disclaimer page, §Open questions (D7, D10) | the behaviour |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface | `freeChecks`, `judge`, `render`, `jobSpec.profile` |
| `projects/ebook-generator/board/done/p6-f03-10-attempt-makes-book.md` §Acceptance criteria | the fit this card reuses |
| `projects/ebook-generator/board/done/p6-f03-11-save-only-a-passing-book.md` §Acceptance criteria | the check loop this card extends |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `content-policy`), §Allowed calls (row `generation`), §Rules every module keeps (6, 9) | interfaces, no render in a `db.tx` |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §6 | AC3 |
| `projects/ebook-generator/specs/features/known-issues-f04.md` INDEX only | the feature's list; every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13 | by the rule (tagged `generation`, `app`, `orders`, `notifications`); the plan's review findings left open, accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 2, findings 3-6 | by the rule (tagged `generation`, `orders`, `notifications`, `languages`, `layout`); the plan's round 2 findings left open, accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` whole | by the rule (its header names `generation`); accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §3, §5 | by the rule (tagged `generation`); accounted in the plan |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` whole | by the rule (its header names the generation module); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `generation`); accounted in the plan |

Known-issues lists by the rule for `generation` (re-run 2026-12-29): the six above.

## Out of scope

- Telling the user the page was added → `p6-f04-12`. The full record, and a `template` failure (`page:<n>`) ending the attempt → `p6-f04-07`, after `p6-f04-09` builds that check.
- Later versions (`library.disclaimerOf`, rule 6) → F7, F10 and `p5-06`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `high` (page fit, HANDOFF §Decisions 2026-12-27).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: re-cut by `p5-03`'s round 1 fix (High 2): AC5's `page:<n>` clause moved to `p6-f04-07` AC3; Files to load gains the plan's round 1 known-issues section. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f03-10`, `p6-f03-11`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 High 1; coordinator decision 2026-12-29, owner-delegated: fail closed): every `validator.freeChecks` call this card makes or tests must pass `ctx.createdAt`, the `Version.createdAt` the version will carry (required; missing or malformed, the `schema` check fails, never `not-checked`) (map rows `validator`, `library`; choices A24; known-issues-architecture-part2.md open item 3). No criterion changed here; the coordinator brings the AC text level.
