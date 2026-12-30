---
id: p6-f04-02-disclaimer-page-drawn
title: "Show a book's disclaimer page as its own page after the copyright page, in English and Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/layout, ebook-app/src/modules/render, ebook-app/test/layout.test.ts, ebook-app/test/render.test.ts]
depends_on: [p6-f03-05-render-screen-pdf]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-747442ec
claimed_at: 2026-12-30T14:34:28+0530
branch: card/p6-f04-02-disclaimer-page-drawn
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f04-02-disclaimer-page-drawn — Draw the disclaimer page in the Course book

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

When a Course book's content holds a `disclaimerPage`, `layout.compose(content, 'screen')` draws it as its own page right after the copyright page and before the contents page (feature-05 AC8), one block per wording (its heading, then its paragraphs) in the course theme, in the book's language; with no page, nothing changes. The rendered screen PDF is then one or more pages longer, which generation's fit accounts for (`p6-f04-05`). The other three types' templates get the page with their own cards (`p5-04`, plan Risk 1).

## Why these dependencies

`p6-f03-05` renders the screen PDF and counts its pages, and follows `p6-f03-04`, the last open card on `layout`, which composes the Course book.

## Acceptance criteria

- [ ] AC1 — Given Course content whose `disclaimerPage` holds one wording, when `compose(content, 'screen')` runs, then the `RenderInput` has the disclaimer page as its own page after the copyright page and before the contents page (feature-05 AC8), with the wording's heading and paragraphs and no engine string (ADR 0003 Decision 2).
- [ ] AC2 — Given a page with three wordings (a ticked book in which no kind was found, feature-04 AC26), then each kind's heading and paragraphs appear in the order medical, legal, financial, and the page continues onto a second page rather than shrinking text or overflowing a fixed box (ADR 0003 Decision 5).
- [ ] AC3 — Given an English and a Hindi book, then the page is set in the course theme's body and heading styles for that script, every text of 24 pt or below in 100% black (owner G8), and the Hindi wording shows in the face the Indian-language tokens name.
- [ ] AC4 — Given content with `disclaimerPage: null`, then `compose`'s output is the same as before this card, and a render's page count is unchanged.
- [ ] AC5 — Given the same content rendered with and without its page (`p6-f03-05`'s `render`), then the page count differs by the disclaimer page's pages and nothing else moves out of order.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-04-validator.md` §Phase table, §Risks (row 1) | why this card draws the Course page and `p5-04` the others |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §A. Parts and page order, every type (AC8) | where the page goes |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §E. Disclaimer page (AC26) | one wording per kind, or all three |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision (2, 5) | `RenderInput`, overflow |
| `projects/ebook-generator/board/done/p6-f03-04-compose-course-book.md` §Acceptance criteria | the compose this card extends |
| `projects/ebook-generator/architecture/book-schema.md` §Parts of a book: stored or composed | the page is stored, not composed |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `layout`) | interface |
| `projects/ebook-generator/adr/known-issues-adr.md` §6 | by the rule (tagged `layout`); accounted in the plan |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §6 | by the rule (tagged `layout`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` INDEX only | the feature's list; every entry is accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 2, findings 3-6 | by the rule (tagged `generation`, `orders`, `notifications`, `languages`, `layout`); the plan's round 2 findings left open, accounted in the plan |

Known-issues lists by the rule for `layout` (re-run 2026-12-29): the two sections above, and the plan's round 2 section (tagged `layout`).

## Out of scope

- The disclaimer page in the case, how-to and picture-book templates → `p5-04`'s cards (plan Risk 1).
- Deciding whether a book has the page, and its wording → `p6-f04-05`, `p6-f04-01`.
- Print interior and EPUB pages → feature 08's later slice.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 1 item fixed (a Hindi real-engine test skipped by a call inside it, `.skip(`-like; now skipped by its options, saying why, as the other real-engine tests: commit 63c938d).

Branch `card/p6-f04-02-disclaimer-page-drawn`, head `63c938d`, cut from origin/master `c969741`; merges into `b6d3cc4` with no conflict (`git merge-tree`). Tests first: `7ed4410` (tests only, failed: compose threw "does not lay out the disclaimer page yet"), then `ff15fc7` (code), `ea49258`, `63c938d` (test fixes). Real engine: Typst 0.15.1 (pinned sha256 passed), `RENDER_FONT_DIR` with Charter, Avenir Next, Devanagari Sangam MN, Kohinoor.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `test/layout.test.ts:526` (part order cover, title-page, copyright, disclaimer, contents…; heading and paragraphs; no engine string; not in the contents); `test/render.test.ts:1189` real engine: heading on page 4, copyright on 3, contents on 5. Code: `src/modules/layout/templates/course.ts:151-176`, `types.ts:86-103`, `render/adapters/typst/book.typ:190-198, 501` | Yes |
| AC2 | `test/layout.test.ts:542` (stored financial, medical, legal → drawn medical, legal, financial); `test/render.test.ts:1223` real engine: three long wordings in order, each paragraph under its own heading, ≥2 pages (4 measured), every line at its style's size (14 / 11 pt), inside the text area, unclipped, `overflows` empty | Yes |
| AC3 | `test/layout.test.ts:548` (en, hi: headings `sectionHeading`, paragraphs `body`, faces Avenir Next / Charter and Kohinoor Devanagari / Devanagari Sangam MN, all ≤24 pt `#000000` CMYK 0,0,0,100, not reversed); `test/render.test.ts:1189` (en faces AvenirNext-Heavy, Charter-Roman on the page), `test/render.test.ts:1262` (hi page 4 fonts exactly DevanagariSangamMN, KohinoorDevanagari) | Yes |
| AC4 | `test/layout.test.ts:570` (en, hi: no disclaimer part with `null`; with a page the input minus that part deep-equals the input without it); existing `test/render.test.ts` "approved 26 pages" test still passes with `null` | Yes |
| AC5 | `test/render.test.ts:1189` (pages = without + 1; every line from the contents on is the same text, face and size in the same order one page later, only page numbers +1; running heads left out, they swap with page parity by design); `test/render.test.ts:1223` (pages = without + disclaimer pages) | Yes |

Runs (2026-12-30, load average 400-750 from parallel sessions):
- `npm test` with the real engine: 896 tests, 875 pass, 20 fail, 1 cancelled, 98 min. Every failure environmental: `ai-text-metering`, `billing` "shared test Postgres could not start … could not create shared memory segment" (shmget: the machine's IDs taken by other sessions' Postgres), `agents-md-untouched` dev start "timed out after 120000ms". Rerun of those 3 files at load 10: 19/19 pass. `generation.test.ts` passed whole in that run, its 80-render real fit matrix included (0 real-engine failures, 105 real-engine passes overall).
- `layout.test.ts` + `render.test.ts`, real engine, at low load: 83/83 pass, 0 skipped.
- `npx tsc --noEmit`: exit 0. `npm run build`: exit 0 (warnings only, `src/instrumentation.ts` Edge-runtime notes, not this card's).
- `pre-review.sh`: `OK pre-review p6-f04-02-disclaimer-page-drawn: all checks passed` (a-e PASS).

Page-count effect, real engine (English sample / Hindi sample): no page 26 / 10; one wording of 3 paragraphs 27 / 11; three wordings of 3 paragraphs 27 / 11 (one page); the AC2 test's three long wordings 30 / 13. Generation never makes a disclaimer page yet (`attempt.ts` sets `null`; `p6-f04-05`), so its fit is unchanged.

Residual: the heading style is the theme's `sectionHeading` and the page has no title of its own; no theme token names a disclaimer style (`style-spec.md` has no disclaimer page), so a later design pass may restyle it. The Hindi real-engine test skips, saying why, when `RENDER_FONT_DIR` lacks the Devanagari faces (as the owner's English-only folder does).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| — | — | — | No Critical, High, Medium or Low findings | — |

Notes:
- Scope: all of `c969741..63c938d`, every file in a declared module. No new dependency, TODO, `.only`, `.skip(` or dead code. Not a chain card.
- Tests first: at `7ed4410`, the 7 new AC tests fail with the old guard message. At head: `tsc` exits 0; `layout` + `render` with the real engine 83/83, 0 skipped.
- The Hindi real-engine AC3 test ran, with a scratch symlink font folder; nothing downloaded or installed.
- AC4: with `disclaimerPage: null`, the `compose` JSON and the Typst PDFs are byte-identical to `c969741` for en and hi.
- Injection: a wording full of Typst markup was drawn literally, with no overflow and no page-size change. Text reaches Typst only through `json("input.json")` as a string, never evaluated.
- Long wordings, order and page numbering all correct in English and Hindi; nothing clipped.
- GitHub Actions not checked (API rate limit).
````

- coordinator 2026-12-30: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52752760929
- Closure: Passed (round 1, `VERDICT: PASS`, no findings). The branch took origin/master `b6d3cc4` by a merge (`1ba2140`, no force-push) for `.github/workflows/test.yml`; GitHub run 52752760929 on `1ba2140`: success. Merged to ebook-app master at `7807cef8a15956275515e937a8fcddfaa8506ffa` (`merge-card.sh`, `npm ci --offline`, AI keys empty, suite `tsc --noEmit` + `test/layout.test.ts` 31/31).

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: written by `p5-03-plan-f04-validator` (plan `plans/feature-04-validator.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f03-04`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): milestone C → B: `p6-f05-02` (B) waits on it, and `p6-f12-04` (D, outside this card's `modules:`) waits only on `p6-f05-07` and shares `layout`, so this card can only come before B's layout cards. depends_on and criteria unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): round 2: stays B. Every B type card draws or tests the disclaimer page this card draws (`p6-f05-02` AC1, AC4; `p6-f05-04`, `-06`, `-07` AC1 match it), so it is B's scope; moving the waiting cards to C would leave B with no book type.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: released to todo/. SCOPE STOP, no code written: drawing the page needs ebook-app/src/modules/render, which modules: does not declare. layout.compose only emits RenderInput parts; the Typst element library that draws each part kind is render's (ADR 0003 Decision 2; src/modules/render/adapters/typst/book.typ, the draw dictionary dispatches on part.kind, so a new 'disclaimer' part throws in render and AC5, which needs a real render, cannot pass). No existing part kind fits a heading-plus-paragraphs page without misusing it. Sibling cards that draw the same page (p6-f05-02, -04) declare layout + render. Planner: re-cut modules to [layout, render]; note p6-f03-05b-match-the-approved-course-layout.m1-gathered (todo, layout + render) will then contend for the same modules. Worktree and branch removed.
- 2026-12-30 coordinator: modules re-cut to add `render` and the layout and render test files: drawing a page kind is `book.typ`'s `draw` table in render (ADR 0003 Decision 2), as p6-f05-02 and p6-f05-04 already declare. `p6-f03-05b…m1-gathered` (side, same modules) now waits on this card.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: released to review/ (round 1). branch card/p6-f04-02-disclaimer-page-drawn at 63c938d; full suite green bar environmental Postgres shm and load timeouts (rerun green); real Typst layout+render 83/83, generation passed
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec: released to done/. round 1 PASS
