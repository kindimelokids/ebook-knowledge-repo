---
id: p6-f05-02-shared-front-pages.m1-theme-contract
title: "Key the Theme contract on the shared front matter's places and styles only, so a type adds its own in its own theme"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
severity: Medium
modules: [ebook-app/src/modules/layout/front-matter.ts, ebook-app/src/modules/layout/themes, ebook-app/test/layout.test.ts]
depends_on: [p6-f05-02-shared-front-pages]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-30T19:22:47+0530
branch: card/p6-f05-02-shared-front-pages.m1-theme-contract
created: 2026-12-30
---

# p6-f05-02-shared-front-pages.m1-theme-contract — The theme contract holds only what the front matter needs

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f05-02-shared-front-pages` round 1 (PASS), Medium 1, verbatim from the reviewer. Before a type card
(`p6-f05-04`, `-06`, `-07`) adds its own image places and styles, the `Theme` that `composeBook` takes must ask only for
what the shared front pages draw. Each type's own places and styles then live in its own theme, and a type card adds
only its body.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `src/modules/layout/front-matter.ts:14-22` (`Theme.frames: Record<PlaceRef, Frame>`, `stylesFor → Record<StyleName, TextStyle>`); `themes/course.ts:139` | The `Theme` contract every type must satisfy is keyed on Course's unions. `PlaceRef` is `'cover' \| 'chapter-opener' \| 'section-figure'`, and `StyleName` includes `chapterNumeral`, `calloutLabel` and similar. So a type's theme has to supply Course-only frames and styles, and adding a type's own place changes every theme. | `p6-f05-04` adds `'case-photo'` to `PlaceRef` (the map's `imagePlaces` row requires it). After that, `course: Theme` stops type-checking until the course theme carries a case-photo frame. The case theme also has to carry `chapter-opener` and `section-figure` frames that it has no token for. The type card therefore has to edit `front-matter.ts`'s `Theme`, which goes against AC5's "a type card adds only its body". The AC5 fixture is a copy of the course tokens, so it cannot catch this. |

## Acceptance criteria

- [ ] AC1 — Given `front-matter.ts`'s `Theme`, then it requires only the shared front matter's places (the cover) and
  styles (cover, title page, copyright, disclaimer, contents, back cover). No Course-only frame (`chapter-opener`,
  `section-figure`) or style (`chapterNumeral`, `calloutLabel` and the like) is part of the contract.
- [ ] AC2 — Given a type's own places and styles, then they live in that type's own theme (the course theme keeps
  Course's). Adding a place or style to one type changes no other theme and not `front-matter.ts`, so a type card adds
  only its body.
- [ ] AC3 — Given a non-course theme fixture that lacks every course-only frame and style, when the front pages are
  composed with it, then they come out in that theme's values, and the test type-checks (`npx tsc --noEmit`) and passes
  in `test/layout.test.ts`. The Course book's `compose` output is byte-identical to before.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/board/done/p6-f05-02-shared-front-pages.md` §Review | the finding, and the front matter as built |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Type interface | each type's places (`case-photo`, `step-figure`, `story-picture`) |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `layout`) | the public interface, unchanged |

## Out of scope

- Each type's own places, styles and body → `p6-f05-04`, `-06`, `-07`. `render`'s element library: unchanged.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: filed from `p6-f05-02-shared-front-pages` round 1, Medium 1 (coordinator's instruction). Added to `depends_on` of `p6-f05-04`, `-06`, `-07` (owner-delegated 2026-12-30: recommended option). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
