---
id: p6-f05-02-shared-front-pages.m2-render-styles-checked
title: "Make a theme that lacks a style render reads, or a body that asks for a place its theme lacks, fail tsc or a layout test"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
severity: Medium
modules: [ebook-app/src/modules/layout/types.ts, ebook-app/src/modules/layout/front-matter.ts, ebook-app/src/modules/layout/templates/course.ts, ebook-app/test/layout.test.ts]
depends_on: [p6-f05-02-shared-front-pages.m1-theme-contract]
milestone: B
repo: ebook-app
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-30T19:54:01+0530
branch: card/p6-f05-02-shared-front-pages.m2-render-styles-checked
review_round: 1
review_lines: 1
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

- [x] AC1 — Given a type's theme that lacks a style `render` reads for a part kind the type uses (`folio` on `folio: true`
  parts, the chapter-kind styles such as `contentsSection`, `calloutLabel`, `calloutText`), when it is type-checked or
  composed, then `npx tsc --noEmit` or a test in `test/layout.test.ts` fails, naming the style. No Typst is needed.
- [x] AC2 — Given a body that asks for a place its theme lacks (for example `image('case-photo', …)` with the course theme),
  then `npx tsc --noEmit` fails.
- [x] AC3 — Given the Course book, then its `compose` output is byte-identical to before (compare the JSON before and after).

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (Implementation card) on 2026-12-30, 0 items fixed.

Branch `card/p6-f05-02-shared-front-pages.m2-render-styles-checked`, head `349e452`, cut from origin/master `61cab36`. Tests first:
`4064923` (tests only; on it `npx tsc --noEmit` fails with 4 errors: `has no exported member named 'KitOf'` and 3 x `Unused
'@ts-expect-error' directive`; `test/layout.test.ts` 45 tests, 42 pass, 3 fail: the two AC1 tests (no error thrown) and AC2
(a `TypeError` that does not name `section-figure`)), then `349e452` (code). Changed: `front-matter.ts`, `templates/course.ts`,
`test/layout.test.ts`; `types.ts` untouched.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `src/modules/layout/front-matter.ts:68-83`: `FOLIO_STYLES` (`folio`, on any part with `folio: true`), `KIND_STYLES` (`chapter`: `contentsSection`, `calloutLabel`, `calloutText`), the styles `book.typ` reads with no run naming them (lines 151, 218, 330, 343, 427-428; `runningHead`, read on every page, is already a front style by tsc); `checkStyles` throws `the theme has no style "<name>", which render reads on a <kind> part`; called at `:139` on the body's parts before the `RenderInput` is built. `test/layout.test.ts:839` (a theme without `folio` and an answer-key part: throws `/"folio"/`; with `folio` it composes; the front pages alone need no `folio`), `:857` (a real Course chapter in the course theme minus each of `contentsSection`, `calloutLabel`, `calloutText`, `folio` in turn: throws naming it), `:867` (the course theme composes en, hi, the rich sample and a disclaimer book). No Typst | Yes |
| AC2 | `front-matter.ts:51-57`: `Kit`'s members are function-typed properties, not methods, so tsc checks their parameters contravariantly; `:60` `KitOf<T>`, a theme's own kit (`FrontPlace \| P`, `FrontStyle \| S`); `templates/course.ts:22` `courseBody(…, KitOf<typeof course>)`. `test/layout.test.ts:871`: `@ts-expect-error` on passing a bare-`Kit` body to `composeBook` for a theme without `section-figure`, and on `kit.image('section-figure', …)` and `kit.run(…, 'chapterTitle')` in a `KitOf<typeof own>` body (each unused directive fails tsc on the old code); at runtime `front-matter.ts:112` throws `the theme has no frame for the place "section-figure"`. The reviewer's scenario, in the worktree and reverted (`git checkout -- src`): `'case-photo'` added to `PlaceRef` and `courseBody` asking `image('case-photo', …)`: tsc `templates/course.ts(34,63): error TS2345: Argument of type '"case-photo"' is not assignable to parameter of type '"cover" \| CoursePlace'`; with `courseBody` typed as the bare `Kit` instead: `templates/course.ts(18,86): error TS2345: Argument of type 'Kit<CoursePlace \| "cover", …>' is not assignable to parameter of type 'Kit'`. (Both runs also show the expected `index.ts:34` `imagePlaces` error the type card edits anyway.) | Yes |
| AC3 | Course `compose` byte-identical: 14 books (en, hi x sample, no subtitle, one wording, three wordings out of order, 40 chapters, no extras, a cover picture as bytes) plus `imagePlaces('course')`, as one JSON (a scratch script, not committed): sha1 `6cefcb4cf9efd54fe4434373c313bd3b22a18126`, 1,732,900 bytes, at `61cab36` and at `349e452`. `test/layout.test.ts:726` (the Course book is the front matter with the Course body) passes unchanged | Yes |

Runs (2026-12-30):
- `npx tsc --noEmit`: exit 0. `test/layout.test.ts`: 45/45 pass, 0 skipped.
- `test/render.test.ts`: not run. `render` is unchanged and every Course `RenderInput` is byte-identical (AC3); the check only throws before a `RenderInput` is made.
- Full suite (`npx tsc --noEmit`, `npm test`, `npm run build`): GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52770188033 (Run 46 of `test`) on `349e452`: Success (real-engine tests skip there: no Typst on the runner).
- `factory/scripts/tests/pending-rule.sh`: exit 0; this card is on no `tests/PENDING` line.
- `factory/scripts/pre-review.sh p6-f05-02-shared-front-pages.m2-render-styles-checked <worktree>`:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f05-02-shared-front-pages.m2-render-styles-checked: all checks passed
```

Choices (owner-delegated 2026-12-30: recommended option):
1. AC1 is a compose-time check in `composeBook`, not a type: a body's parts are typed `Part[]`, so tsc cannot see which part kinds a type uses without making every body declare them. The check throws before any `RenderInput` exists, naming the style and the part kind, so a type card's first `layout.test.ts` compose of a page-numbered part fails without Typst. `RenderInput.styles` and its cast stay as m1 left them (`types.ts` unchanged).
2. The list of styles `render` reads lives in `front-matter.ts`, by part kind and folio, conservatively: a chapter needs all three chapter styles whether or not it has extras, callouts or entries. Adding a read to `book.typ` means adding it here; the code comment names the lines.
3. `Kit`'s members became function-typed properties, so even a body typed with the bare `Kit` fails tsc for a theme lacking a place or style; `KitOf<T>` (internal to `layout`, not in `index.ts`) is the kit a body should be typed with. `Kit`'s defaults stay (the full `PlaceRef` and `StyleName`).
4. `composeBook`'s `image` throws, naming the place, on a frame the theme lacks (Low 2's runtime `TypeError`), a cast-around of AC2.

Residual risks:
- The style list in choice 2 is a hand copy of what `book.typ` reads; a new fixed-style read there that is not added here type-checks and fails only in Typst. No layout test can read `render`'s Typst file without reaching through its boundary.
- Run styles are checked by tsc only (the kit's types); a body that casts a style name is not caught before Typst.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | `src/modules/layout/front-matter.ts:68-83` (`KIND_STYLES`) | The check is deliberately conservative, and the code comment and Pre-flight say so. A `chapter` part must carry `contentsSection`, `calloutLabel` and `calloutText`. `book.typ` reads them only when a chapter has extras, callouts or entries (lines 218, 330, 343, 427-428). | A later type with `chapter` parts and no extras or callouts, whose theme leaves out `calloutText`, throws at compose although Typst would never read it. This is the delegated choice 2, and the card's AC1 names these styles. It is not a defect today; type cards `-04`, `-06` and `-07` should know it. |

Notes:
- Diff 61cab36..349e452, three declared files; `types.ts` untouched; tests (4064923) before code.
- Style list vs `src/modules/render/adapters/typst/book.typ`: every fixed read is a front style or is covered (`folio` by `FOLIO_STYLES`; `contentsSection`, `calloutLabel`, `calloutText` by chapter kind). No missed read.
- AC1: `checkStyles` runs before the `RenderInput` is built; removing `calloutText` from `KIND_STYLES` fails the chapter test. AC2: wrong place and bare `Kit` both fail tsc (TS2345). AC3: 7 books with and without picture, byte-identical JSON at 61cab36 and 349e452.
- At 4064923: tsc exit 2 (4 errors), layout 42/45. At 349e452: tsc exit 0, layout 45/45. `pending-rule.sh --card` exit 0. CI run 52770188033 Success.
- Full local suite inconclusive (scratch copy had no `.git`); CI is the full-suite evidence.
````

- Low 1: folded as a coordinator exception to rule 6 (2026-12-30): a handoff-log line on `todo/p6-f05-04-lay-out-case-book.md`, `todo/p6-f05-06-lay-out-how-to-book.md` and `todo/p6-f05-07-lay-out-picture-book.md`.
- coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run 52770188033
- Closure: Passed (round 1, `VERDICT: PASS`, Low 1 folded into `p6-f05-04`, `-06`, `-07` as a coordinator exception to rule 6). Merged to ebook-app master at `a4cb254a040f46c5bd6001039c72cb36038047de` (`merge-card.sh`, `npm ci --offline`, AI keys empty, suite `npx tsc --noEmit` + `test/layout.test.ts` 45/45).

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: filed from `p6-f05-02-shared-front-pages.m1-theme-contract` round 1, Medium 1 and Low 2 (coordinator's instruction). Added to `depends_on` of `p6-f05-04`, `-06`, `-07` (owner-delegated 2026-12-30: recommended option). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0 (implementer): tests `4064923` (fail first: tsc 4 errors, 3 of 45 layout tests), code `349e452`; tsc exit 0, `layout.test.ts` 45/45, Course `compose` byte-identical (sha1 `6cefcb4c…`), CI run 52770188033 Success, pre-review all PASS. Released to review; not merged. Choices recorded in Pre-flight (owner-delegated 2026-12-30: recommended option).
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-0e0fb9a0'. head 349e452, CI run 52770188033 Success; not merged
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to done/, claimed as 's-Prashants-MacBook-Pro-0e0fb9a0'. round 1 PASS; Low folded
