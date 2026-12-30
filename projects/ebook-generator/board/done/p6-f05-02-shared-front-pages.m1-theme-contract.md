---
id: p6-f05-02-shared-front-pages.m1-theme-contract
title: "Key the Theme contract on the shared front matter's places and styles only, so a type adds its own in its own theme"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
severity: Medium
modules: [ebook-app/src/modules/layout/front-matter.ts, ebook-app/src/modules/layout/themes, ebook-app/test/layout.test.ts]
depends_on: [p6-f05-02-shared-front-pages]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-30T19:22:47+0530
branch: card/p6-f05-02-shared-front-pages.m1-theme-contract
created: 2026-12-30
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (Implementation card) on 2026-12-30, 1 item fixed (`runningHead` joined the contract: `render`'s `part-page` reads it on every page, the front pages' too; a real Typst compile of a front-only book without it fails `dictionary does not contain key "runningHead"`).

Branch `card/p6-f05-02-shared-front-pages.m1-theme-contract`, head `2679c57`, cut from origin/master `7c6cd1d`. Tests first: `0528308` (tests only; on it `npx tsc --noEmit` fails with 6 errors, among them `Type 'Theme' is not generic` and a front-only theme `missing ... "chapter-opener", "section-figure"`, and `test/layout.test.ts` does not load: `does not provide an export named 'FRONT_STYLES'`), then `2679c57` (code).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `src/modules/layout/front-matter.ts:11-43`: `FrontPlace = 'cover'`, `FRONT_STYLES` (cover, title page, copyright, disclaimer `sectionHeading` and `body`, `contentsTitle`, back cover, `runningHead`; `satisfies readonly StyleName[]`), `Theme<P = never, S = never>` with `frames: Record<FrontPlace \| P, Frame>`, `stylesFor → Record<FrontStyle \| S, TextStyle>`. `test/layout.test.ts:766` (en, hi, with subtitle and a disclaimer page: every style the front pages and back cover set is in `FRONT_STYLES`, the only one they leave unused is `runningHead`, the only place they draw is `cover`; no Course-only style such as `chapterNumeral`, `calloutLabel`, `contentsChapter`, `folio` is in it); `test/layout.test.ts:750` the fixture typed as the bare `Theme` holds only `cover` and `FRONT_STYLES`, and type-checks | Yes |
| AC2 | `src/modules/layout/themes/course.ts:34-45` `CoursePlace`, `CourseStyle` (the Course body's own), `:74` `specs`, `:144` `frames`, `:151` `course: Theme<CoursePlace, CourseStyle>`; `front-matter.ts:49` `Kit<P, S>` and `:73` `composeBook<P, S>(…, theme: Theme<P, S>, …, body: (kit: Kit<FrontPlace \| P, FrontStyle \| S>) => Body)`: a body can ask only its own theme's places and styles. `test/layout.test.ts:807` (a `Theme<'section-figure', 'caption'>` fixture with no chapter opener and no other Course style: its body's picture comes in that theme's 64 x 48 mm frame with its bytes, its run in its own style, the book's styles are its theme's; the course theme keeps its three frames and `theme.css`'s styles). Adding a type's place or style now means its name in `types.ts` and its own theme; `front-matter.ts` and the course theme are untouched | Yes |
| AC3 | `test/layout.test.ts:785` (en and hi with a two-wording disclaimer page, in the front-only fixture: the same parts, text and styles as in the course theme; `styles`, `page`, `colours`, `fonts`, `spacingMm` and the 100 x 75 mm cover frame are the fixture's; no course face, font path or colour in the JSON). `npx tsc --noEmit`: exit 0. `test/layout.test.ts`: 41 tests, 41 pass. Course `compose` byte-identical: 12 inputs (en, hi x plain, no subtitle, one wording, three wordings out of order, a cover picture, 40 chapters) plus `imagePlaces('course')`: sha1 `ee0ba7ea7b84718e29d047be36e37eec97f66618`, 1,436,926 bytes, at `7c6cd1d` and at `2679c57` | Yes |

Runs (2026-12-30):
- `npx tsc --noEmit`: exit 0. `test/layout.test.ts`: 41/41 pass, 0 skipped.
- `test/render.test.ts`: not run. `render` is unchanged, the test does not import `front-matter.ts` or a theme, and every Course `RenderInput` is byte-identical.
- Real Typst 0.15.1 (the existing scratch binary and font folder, nothing downloaded), a scratch script, not committed: a book composed by `composeBook` in a theme holding only `FRONT_STYLES` (course values) and the cover frame renders (26,258-byte PDF); the same theme without `runningHead` fails to compile.
- Full suite (`npx tsc --noEmit`, `npm test`, `npm run build`): GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52764979529 on `2679c57`: Success (real-engine tests skip there: no Typst on the runner).
- `factory/scripts/pre-review.sh p6-f05-02-shared-front-pages.m1-theme-contract <worktree>`:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f05-02-shared-front-pages.m1-theme-contract: all checks passed
```

Choices (owner-delegated 2026-12-30: recommended option):
1. `runningHead` is in the front contract although no front page shows a running head: `render`'s `book.typ` `part-page` sizes every page's head box from it, so a theme without it cannot render even its cover (measured above). `folio` is not: `render` reads it only on a part with a page number, which is a type's body.
2. `Theme`'s parameters default to `never`, so the bare `Theme` is exactly the front pages' contract; `Kit`'s default to the full `PlaceRef` and `StyleName`, so `templates/course.ts` (outside `modules:`) compiles unchanged. `composeBook` hands a body `Kit<FrontPlace | P, FrontStyle | S>`, its own theme's only.
3. `RenderInput.styles` stays `Record<StyleName, TextStyle>` (`types.ts`, outside `modules:`), so `composeBook` casts the theme's styles to it, with a comment: a book carries its own type's styles, all its runs name and all `render` reads.
4. `PlaceRef` and `StyleName` stay the shared name lists in `types.ts`; a type card adds its names there (the engine-neutral `RenderInput` carries them) and its frames and styles only in its own theme. The AC2 fixture stands a type's own place and style in with `section-figure` and `caption`, since `case-photo` is not a name yet.

Residual risks:
- The cast in choice 3: the type of `RenderInput.styles` claims every style for every type. A type whose `render` path reads a style its theme lacks (as `part-page` reads `runningHead`, or a folio page reads `folio`) type-checks and fails only in Typst. Narrowing `RenderInput.styles` needs `types.ts`, outside this card.
- `templates/course.ts` annotates `courseBody`'s kit as the bare `Kit` (every place and style), not `Kit<…course's…>`, so tsc would not stop it asking a place the course theme lacks. Today the two sets are equal.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `src/modules/layout/front-matter.ts:120` (`theme.stylesFor(script) as RenderInput['styles']`) | Before this card, every theme had to supply every `StyleName`, so tsc guaranteed that any style `render` reads without a run naming it was present. The cast removes that guarantee, and nothing replaces it. The code comment says the type's styles are "all `render` looks up for it", but no check enforces that. `book.typ` reads `folio` on any `folio: true` part (line 151), and `contentsSection`, `calloutLabel` and `calloutText` on chapter-kind parts (lines 218, 330, 343, 428). The author recorded this as a residual risk in Pre-flight, but no card tracks it, so `p6-f05-04`, `-06` and `-07` will not see it. | Suppose `p6-f05-06` (how-to) builds a part with `folio: true` and leaves `folio` out of its theme's `S`. `npx tsc --noEmit` and `layout.test.ts` both pass. The Typst compile then fails with `dictionary does not contain key "folio"`, and no PDF is made. CI cannot catch this because it has no Typst; only a local real-engine run or the e2e card `p6-f05-10` would. This is Medium, not High: no user work is lost, it fails loudly at the type card's own render, it affects only cards not yet written, and it is already recorded. Narrowing `RenderInput.styles` would need `types.ts`, which is outside this card's modules. |
| 2 | Low | `src/modules/layout/templates/course.ts:22` (`courseBody(…, { run, fixed, image }: Kit)`) | The course body's kit is typed as the bare `Kit`, which allows every place and style. Because `Kit`'s members use method syntax, TypeScript checks their parameters bivariantly, so tsc accepts a body asking for a place its theme lacks. The author recorded this too. | In a scratch copy, after `'case-photo'` joins `PlaceRef`, changing courseBody to `image('case-photo', …)` compiles with no error at `templates/course.ts`. At runtime, `theme.frames['case-photo']` is `undefined`, so `composeBook`'s `image` throws a TypeError when it destructures it. |

Notes:
- Diff 7c6cd1d..2679c57 touches only declared modules; tests (0528308) before code. Not a chain card.
- At 0528308: `tsc` exit 2 with the 6 claimed errors; `layout.test.ts` does not load. At 2679c57: `tsc` exit 0, `layout.test.ts` 41/41.
- Course output byte-identical: 20 books plus `imagePlaces('course')`, same SHA-1 at 7c6cd1d and 2679c57.
- Original Medium gone: a scratch `case` theme with only cover, case-photo and its own styles needed no edit to `front-matter.ts` or `themes/course.ts`; the only new tsc error was `index.ts:34` (`imagePlaces`), which the type card edits anyway.
- The `as` cast hides nothing today and is needed; its residual is row 1. All four delegated choices agreed.
- CI run 52764979529: Success on 2679c57.
````

- Follow-up card (review-loop.md §Follow-up cards): Medium 1 and Low 2 → `p6-f05-02-shared-front-pages.m2-render-styles-checked`.
- coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run 52764979529
- Closure: Passed (round 1, `VERDICT: PASS`, Medium 1 and Low 2 filed as follow-up card `p6-f05-02-shared-front-pages.m2-render-styles-checked`). Merged to ebook-app master at `61cab360f878fc350abe4785b2f90071b0223399` (`merge-card.sh`, `npm ci --offline`, AI keys empty, suite `npx tsc --noEmit` + `test/layout.test.ts` 41/41).

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: filed from `p6-f05-02-shared-front-pages` round 1, Medium 1 (coordinator's instruction). Added to `depends_on` of `p6-f05-04`, `-06`, `-07` (owner-delegated 2026-12-30: recommended option). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: implemented on `card/p6-f05-02-shared-front-pages.m1-theme-contract` (head `2679c57`, tests first `0528308`); CI run 52764979529 Success; pre-review all PASS; four choices recorded in Pre-flight (owner-delegated 2026-12-30: recommended option). Released to review, not merged.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to done/. round 1 PASS
