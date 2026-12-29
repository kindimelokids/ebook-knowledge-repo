---
id: p6-f03-05-render-screen-pdf
title: "Render a Course book's screen PDF with Typst and count its pages"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/modules/render, ebook-app/test/render.test.ts]
depends_on: [p6-f03-04-compose-course-book]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-30T02:43:54+0530
branch: card/p6-f03-05-render-screen-pdf
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f03-05-render-screen-pdf — Render a Course book's screen PDF and count its pages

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

`render(content, 'screen')` composes through `layout` and makes the screen PDF with Typst 0.15.1, run as a child process of the worker (ADR 0003), returning `{bytes, pages, overflows}`. Pages are counted from the PDF made, because the page count is the promise (N3). It creates `render` and its Typst adapter.

## Why these dependencies

`p6-f03-04` creates `layout`, which `render` calls for the `RenderInput`.

## Acceptance criteria

- [ ] AC1 — Given a composed Course book, when `render(content, 'screen')` runs, then it returns the PDF's bytes, its page count read from the PDF, and `overflows` as `{partRef, neededPt, boxPt}` for each text taller than its fixed box (ADR 0003 Decisions 2, 5; plan §Generation interface); no Typst type or string crosses `render/index.ts`.
- [ ] AC2 — Given a compile, then it runs as a child process with `--ignore-system-fonts --font-path <the theme's font folder>`, never inside a `db.tx`, and the same content rendered twice gives the same page count (ADR 0003 Decisions 1, 3; ADR 0002 Decisions 4, 5).
- [ ] AC3 — Given an English book, then the document's first rule sets the book's language before any content, the binding side follows the book's direction, and the PDF's `/Lang` is the book's language, all read from the book, none written as English (ADR 0003 Decision 6); a Hindi book is `p6-f03-05a`'s (D).
- [ ] AC4 — Given the theme's faces, then the PDF embeds the heading face at the theme's weight (its Heavy face, not Bold; `known-issues-renderer-bench.md` finding 2) and every face it uses; the screen PDF is sRGB, with bookmarks.
- [ ] AC5 — Given start-up, then a missing Typst 0.15.1 binary, or a missing font file of the course theme, stops it with a message naming what is missing (the path looked at, the version wanted, each font file); the binary is checked against the sha256 pinned for this platform's release archive and refused otherwise, naming the hash expected (ADR 0003 Decisions 1, 8; `known-issues-adr.md` §ADR 0003 round 1, finding 6). The theme's font files are read from a folder a setting names; no font file or binary is committed or downloaded by an agent (the owner's one-time step, `plans/milestones.md` §A). Each render is recorded by `metering` against `costRef`. The start-up check is an export of `render` that takes the expected sha256 as an argument, defaulting to the one pinned for this platform; `test/render.test.ts` passes a stand-in's hash through that argument; no setting, file or command-line argument changes it.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface (`render`) | the return shape |
| `projects/ebook-generator/adr/0003-render-engine.md` §Decision, §The numbers it must meet | the engine and its rules |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision (4, 5) | child process, repeatable steps |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `render`), §Allowed calls | interface |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0002 round 1, findings 3-9; §ADR 0003 round 1, findings 2-7 (and round 2) | by the rule (`render`); AC5 is §ADR 0003 finding 6 |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` whole | by the rule (`render`); AC4 is finding 2 |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` whole | by the rule (its header names the renderer); accounted in the plan |
| `projects/ebook-generator/plans/milestones.md` §A My first book, locally | English only; the owner's Typst and font step |
| `projects/ebook-generator/design/book-themes/course-workbook/tokens.md` §Type | the theme's faces (macOS system fonts, `tokens.md:14`) |

Known-issues lists by the rule for `render` (re-run 2026-12-29): the three above.

## Out of scope

- The fit loop → `p6-f03-10`. Print formats (CMYK, bleed), the wrap cover, EPUB → feature 08's later slice.
- A Typst upgrade → its own card (ADR 0003 Decision 8).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-30, 4 items fixed (untested error paths: a non-image picture, no pin for the platform, an `unknown font family` warning on exit 0, non-JSON overflow marks; each now has a test; an untestable language-code guard replaced by writing the code as a JSON string).
- App branch `card/p6-f03-05-render-screen-pdf`, head `fbbace8`, based on `894c19f`; tests committed first (`e61b934`).
- `npm test` 585 tests: 582 pass, 0 fail, 3 skipped; then `tsc --noEmit` exit 0; then `npm run build` exit 0.
- **Skipped when absent (3 tests, `test/render.test.ts`, "real engine, ..."):** they need the real Typst 0.15.1 and the theme fonts (milestones §A, the owner's step) and run only when `RENDER_TYPST_PATH` and `RENDER_FONT_DIR` name them; the skip reason says so. Run locally against the verified 0.15.1 archive left in this session's scratchpad by `p4-10` (archive sha256 `7f9fdd95…e0fa`, equal to the pin; nothing downloaded or installed) with a scratch copy of the two theme fonts: 26 of 26 pass (Avenir Next Heavy and Charter embedded, sRGB ICC, outlines, `/Lang(en)`, `/L2R`, byte-identical twice, back-cover overflow reported). The 4-chapter English sample renders to 27 pages; checked page by page as PNG.
- **Hash interpretation (AC5), for the reviewer:** the pin ADR 0003 records (E19) is the *archive's* sha256; a check of the extracted binary against it would refuse every real install. The default expected sha256 is therefore the sha256 of the `typst` binary inside that pinned archive, `a6fb5786…6b46`, taken 2026-12-30 from the archive whose hash matches E19; the code comment and every refusal name the archive and the hash expected. Only darwin-x64 is pinned; any other platform is refused, saying so (known-issues-adr §ADR 0003 finding 6).
- pre-review.sh output:
```
pre-review p6-f03-05-render-screen-pdf: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-07/p6-f03-05-render-screen-pdf
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f03-05-render-screen-pdf: all checks passed
```

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high` (page fit, HANDOFF §Decisions 2026-12-27).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: A` (A's path). `modules:` adds `ebook-app/test/render.test.ts`, its new test file (map §Files no module owns (a)). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (`p5-replan-milestones-a-f` round 1, findings 7, 8; coordinator decision, owner-delegated: recommended option; owner decision "English only to start", 2026-12-30): AC3 and AC4 keep the language plumbing and drop the Hindi book and the Hindi face, which move to `p6-f03-05a` (D); AC5 adds the start-up check for a missing Typst binary and missing theme fonts. Files to load add milestones §A and the theme's tokens.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f1-render-in-worker`; coordinator decision, owner-delegated: recommended option): `p6-f03-17c-render-in-worker` (A) calls AC5's start-up check in the worker and wires this card's adapter there; AC5's check is the export it calls. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0 (implementer of `p6-f03-04-compose-course-book`, round 1 Medium 5): `layout.compose` is `compose(content, format, pictures?)`; `pictures` is a `ReadonlyMap<assetId, Uint8Array>` of the picture bytes, and a place whose picture is not in it is drawn as an empty frame of its size. Call it with the pictures, or every place is empty. The map's `layout` row still reads `compose(content, format)` until `p6-f03-04-compose-course-book.m1-gathered` AC1 lands.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f1-render-in-worker.f1-hash-seam`; coordinator decision, owner-delegated: recommended option, the round 2 reviewer's wording): AC5 ends with the sentence on the start-up check's expected-sha256 argument (replacing this card's earlier log line on a spawned-worker seam); `p6-f03-17c` passes a stub's hash through it from a test-only entry.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627 (implementer): built; released to review. Interface as built, for `p6-f03-10`, `p6-f03-17c` and the next map sync (row `render`): `settingsFromEnv(env) → {binaryPath, fontDir}` (`RENDER_TYPST_PATH`, `RENDER_FONT_DIR`); `checkEngine(settings, expectedSha256 = pinned) → Engine`; `createRender({engine, inTx, record?, now?, timeoutMs?})` returns `render(content, format, {costRef, pictures?}) → {bytes, pages, overflows}`. The third argument carries AC5's `costRef` and the picture bytes `layout.compose` needs (this card's log, `p6-f03-04` line); `inTx` is `db.inTx`, injected because `render` may not call `db` (map §Allowed calls), so the worker wiring (`p6-f03-17c`) passes it. Each render is metered as kind `render`, units `{format, pages}`, cost 0 paise (ADR 0003, locally ₹0). Overflows on a Course book: its back cover's text is the one fixed box (partRef `{kind: 'back-cover'}`).
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). built at app fbbace8; pre-review OK; 3 real-engine tests skip when Typst is absent
