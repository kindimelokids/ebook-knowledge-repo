---
id: p6-f05-02-shared-front-pages.m2-render-styles-checked
title: "Make a theme that lacks a style render reads, or a body that asks for a place its theme lacks, fail tsc or a layout test"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
severity: Medium
modules: [ebook-app/src/modules/layout/types.ts, ebook-app/src/modules/layout/front-matter.ts, ebook-app/src/modules/layout/templates/course.ts, ebook-app/test/layout.test.ts]
depends_on: [p6-f05-02-shared-front-pages.m1-theme-contract]
milestone: B
repo: ebook-app
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-30T19:54:01+0530
branch: card/p6-f05-02-shared-front-pages.m2-render-styles-checked
---

# p6-f05-02-shared-front-pages.m2-render-styles-checked — A theme's style and place gaps fail before Typst

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f05-02-shared-front-pages.m1-theme-contract` round 1 (PASS), Medium 1 and Low 2, verbatim from the reviewer.
Since that card, a type's theme carries only the front matter's styles and its own, and `composeBook` casts them to
`RenderInput['styles']`. Nothing checks that a theme carries every style `render` reads without a run naming it, or that a
body asks only for its own theme's places. Before the type cards (`p6-f05-04`, `-06`, `-07`) add their themes, those gaps
must fail tsc or a layout test, with no Typst needed (CI has none).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `src/modules/layout/front-matter.ts:120` (`theme.stylesFor(script) as RenderInput['styles']`) | Before this card, every theme had to supply every `StyleName`, so tsc guaranteed that any style `render` reads without a run naming it was present. The cast removes that guarantee, and nothing replaces it. The code comment says the type's styles are "all `render` looks up for it", but no check enforces that. `book.typ` reads `folio` on any `folio: true` part (line 151), and `contentsSection`, `calloutLabel` and `calloutText` on chapter-kind parts (lines 218, 330, 343, 428). The author recorded this as a residual risk in Pre-flight, but no card tracks it, so `p6-f05-04`, `-06` and `-07` will not see it. | Suppose `p6-f05-06` (how-to) builds a part with `folio: true` and leaves `folio` out of its theme's `S`. `npx tsc --noEmit` and `layout.test.ts` both pass. The Typst compile then fails with `dictionary does not contain key "folio"`, and no PDF is made. CI cannot catch this because it has no Typst; only a local real-engine run or the e2e card `p6-f05-10` would. This is Medium, not High: no user work is lost, it fails loudly at the type card's own render, it affects only cards not yet written, and it is already recorded. Narrowing `RenderInput.styles` would need `types.ts`, which is outside this card's modules. |
| 2 | Low | `src/modules/layout/templates/course.ts:22` (`courseBody(…, { run, fixed, image }: Kit)`) | The course body's kit is typed as the bare `Kit`, which allows every place and style. Because `Kit`'s members use method syntax, TypeScript checks their parameters bivariantly, so tsc accepts a body asking for a place its theme lacks. The author recorded this too. | In a scratch copy, after `'case-photo'` joins `PlaceRef`, changing courseBody to `image('case-photo', …)` compiles with no error at `templates/course.ts`. At runtime, `theme.frames['case-photo']` is `undefined`, so `composeBook`'s `image` throws a TypeError when it destructures it. |

## Acceptance criteria

- [ ] AC1 — Given a type's theme that lacks a style `render` reads for a part kind the type uses (`folio` on `folio: true`
  parts, the chapter-kind styles such as `contentsSection`, `calloutLabel`, `calloutText`), when it is type-checked or
  composed, then `npx tsc --noEmit` or a test in `test/layout.test.ts` fails, naming the style. No Typst is needed.
- [ ] AC2 — Given a body that asks for a place its theme lacks (for example `image('case-photo', …)` with the course theme),
  then `npx tsc --noEmit` fails.
- [ ] AC3 — Given the Course book, then its `compose` output is byte-identical to before (compare the JSON before and after).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/board/done/p6-f05-02-shared-front-pages.m1-theme-contract.md` §Pre-flight, §Review | the contract as built, its choices and the findings |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `layout`) | the public interface, unchanged |

## Out of scope

- Each type's own places, styles and body → `p6-f05-04`, `-06`, `-07`. `render`'s element library (`book.typ`): unchanged.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: filed from `p6-f05-02-shared-front-pages.m1-theme-contract` round 1, Medium 1 and Low 2 (coordinator's instruction). Added to `depends_on` of `p6-f05-04`, `-06`, `-07` (owner-delegated 2026-12-30: recommended option). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
