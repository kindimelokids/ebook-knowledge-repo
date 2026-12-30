---
id: p6-f03-10-attempt-makes-book
title: "One attempt writes, illustrates and renders a book within N to N+2 pages"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/generation, ebook-app/test/generation.test.ts]
depends_on: [p6-f03-01-write-course-book, p6-f03-03-placeholder-pictures, p6-f03-05-render-screen-pdf, p6-f03-book-model-version-time]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-1f155ad0
claimed_at: 2026-12-30T05:42:17+0530
branch: card/p6-f03-10-attempt-makes-book
created: 2026-12-29
---

# p6-f03-10-attempt-makes-book — One attempt writes, illustrates and renders a book within N to N+2 pages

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

Inside `generation`, one attempt of an order job writes the outline and chapters (`writer`), makes the book's pictures (the cover, every chapter opener, then section pictures up to the tier's count; plan Risk 18) in the book's one style guide (`images`, at the sizes `layout.imagePlaces` gives), and renders the screen PDF (`render`), fitted to N to N+2 pages; each is a resumable `jobs.step` that records its stage and counts for `status`. It creates `generation` and its tables; the queues and the policy are `p6-f03-12`'s. Tested by calling the attempt directly, on fakes.

## Why these dependencies

`p6-f03-01` (`writer`), `p6-f03-03` (`images`), `p6-f03-05` (`render`, and `layout` through `p6-f03-04`).

## Acceptance criteria

- [ ] AC1 — Given an order job's spec (plan §Generation interface) and the fakes, when an attempt runs, then it writes the outline (at most `chapterCap` chapters, 01 AC1) and each chapter, makes m = max(`imageCount`, 1 + the outline's chapters) pictures (`imageCount` the tier's count T, admin-set in `catalog`, `p6-f02-06` AC2; plan Risk 18), the cover and every chapter opener first, then section pictures in book order up to m (feature-05 AC21, AC22), in one style guide at the sizes `layout.imagePlaces` gives, and renders the screen PDF, each as a `jobs.step`; after a crash a finished step is not run again and its result, each picture's `standIn` mark included, is read back (ADR 0002 Decision 4; `known-issues-adr.md` §ADR 0005 round 2, finding 2).
- [ ] AC2 — Given a render outside N to N+2 pages, when the attempt fits it, then it gives `writer` per-chapter word targets and renders again, each change one of that chapter's 2 regenerations (feature-04 AC19), at most 6 fit renders (page-fit §AC2); still outside, the attempt fails and never reaches the save (feature-05 §I; `known-issues-architecture.md` §p4-12-architecture-gate round 2, finding 1).
- [ ] AC3 — Given a picture `images.make` fails, when it is made again up to 2 times and still fails, then the attempt fails; no book goes on with a picture missing (SPEC F6 failure modes; known-issues-f04 m3).
- [ ] AC4 — Given a running attempt, when each step ends, then `generation_attempts` holds its stage (contents, chapters, images, checking, files) and counts, chapters "k of n" (n from the outline) and pictures "k of m" (m as AC1, fixed once the outline is written; no images stage at m = 0), which `status` returns (feature-03 AC1, A6).
- [ ] AC5 — Given an attempt, then every AI call, picture and render is recorded by `metering` with `costRef` `{bookId, jobId, attempt}` (map A7), and no step runs inside a `db.tx` (rule 9).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface, §Risks rows 7, 18 | the job spec, status, `imagePlaces`; where `imageCount` comes from, and m |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §G. Image places (AC21, AC22) | required pictures first, then optional ones in book order |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC1, AC6, AC11), §Assumptions (A4, A6) | stages and counts |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §D. Regeneration and attempts (AC18, AC19) | fit changes count as regenerations |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §G. Image places, §I. Fit, and what happens when it fails | places and fit |
| `projects/ebook-generator/specs/SPEC.md` §F3, §F5, §F6 | the flow and its failure modes |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `writer`, `images`, `render`, `layout`), §Allowed calls (row `generation`) | interfaces; Risk 7 adds `layout` |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision (4, 5), §The core-first slice, traced (step 5) | resumable steps |
| `projects/ebook-generator/prototypes/page-fit/README.md` §A writer biased one way, §AC2: the fit loop | the loop and its stop rule |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-12-architecture-gate round 2, findings 1-2 | the fit loop beyond ±25%; AC2 |
| `projects/ebook-generator/adr/known-issues-adr.md` §1, §3, §5 | by the rule (`generation`); accounted in the plan |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` whole | by the rule (its header names the generation module); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `generation`, `app`); accounted in the plan |

Known-issues lists by the rule for `generation` (re-run 2026-12-29): `known-issues-adr.md` §1, §3, §5, `known-issues-ai-cost.md`, `known-issues-f02.md` §4.

## Out of scope

- The checks and the save → `p6-f03-11`. Queues, policy, events → `p6-f03-12`.
- The disclaimer page → `p5-03`. The other types → `p5-04`. Uploads → feature 06's later plan.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high` (page fit, HANDOFF §Decisions 2026-12-27).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: p5-02 round 1, High 1: AC1 cites the catalog's per-tier image count.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f1-image-count-per-chapter`: Goal, AC1 and AC4 make m = max(imageCount, 1 + chapters), required pictures first (plan Risk 18 (c)); loads feature-05 §G.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: `p5-02-plan-f03-generation.f1-image-count-per-chapter` round 1 fix: AC1's outline holds at most `chapterCap` chapters (plan Risk 18 (e)).
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 1 Medium 2, at the coordinator's request): now depends on `p6-f03-book-model-version-time`, which builds `book-model.versionTime(ms)`; this card stamps each version's `createdAt` with it from its injected `now()` and sets `copyrightPage.year` from the same value (map row `book-model`; choices A24). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: A` (A's path). `modules:` adds `ebook-app/test/generation.test.ts`, its new test file (map §Files no module owns (a)). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer of `p6-f03-04-compose-course-book`, round 1 Medium 5): `layout.compose` is `compose(content, format, pictures?)`; `pictures` is a `ReadonlyMap<assetId, Uint8Array>` of the picture bytes, and a place whose picture is not in it is drawn as an empty frame of its size. Call it with the pictures, or every place is empty. The map's `layout` row still reads `compose(content, format)` until `p6-f03-04-compose-course-book.m1-gathered` AC1 lands.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: claimed.
