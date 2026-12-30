---
id: p6-f03-05-render-screen-pdf
title: "Render a Course book's screen PDF with Typst and count its pages"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/render, ebook-app/test/render.test.ts]
depends_on: [p6-f03-04-compose-course-book]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-30T02:43:54+0530
branch: card/p6-f03-05-render-screen-pdf
created: 2026-12-29
review_round: 2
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

- [x] AC1 — Given a composed Course book, when `render(content, 'screen')` runs, then it returns the PDF's bytes, its page count read from the PDF, and `overflows` as `{partRef, neededPt, boxPt}` for each text taller than its fixed box (ADR 0003 Decisions 2, 5; plan §Generation interface); no Typst type or string crosses `render/index.ts`.
- [x] AC2 — Given a compile, then it runs as a child process with `--ignore-system-fonts --font-path <the theme's font folder>`, never inside a `db.tx`, and the same content rendered twice gives the same page count (ADR 0003 Decisions 1, 3; ADR 0002 Decisions 4, 5).
- [x] AC3 — Given an English book, then the document's first rule sets the book's language before any content, the binding side follows the book's direction, and the PDF's `/Lang` is the book's language, all read from the book, none written as English (ADR 0003 Decision 6); a Hindi book is `p6-f03-05a`'s (D).
- [x] AC4 — Given the theme's faces, then the PDF embeds the heading face at the theme's weight (its Heavy face, not Bold; `known-issues-renderer-bench.md` finding 2) and every face it uses; the screen PDF is sRGB, with bookmarks.
- [ ] AC5 — Given start-up, then a missing Typst 0.15.1 binary, or a missing font file of the course theme, stops it with a message naming what is missing (the path looked at, the version wanted, each font file); the binary is checked against the sha256 pinned for this platform's release archive and refused otherwise, naming the hash expected (ADR 0003 Decisions 1, 8; `known-issues-adr.md` §ADR 0003 round 1, finding 6). The theme's font files are read from a folder a setting names; no font file or binary is committed or downloaded by an agent (the owner's one-time step, `plans/milestones.md` §A). Each render is recorded by `metering` against `costRef`. The start-up check is an export of `render` that takes the expected sha256 as an argument, defaulting to the one pinned for this platform; `test/render.test.ts` passes a stand-in's hash through that argument; no setting, file or command-line argument changes it. — **unticked:** round 2 Medium 6 (a relative `RENDER_TYPST_PATH` or `RENDER_FONT_DIR` passes the check, then every render fails) is carried by `p6-f03-05-render-screen-pdf.f1-stable-tests` AC3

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
- **Round 2 pre-flight (2026-12-30):** app head `8beb441`, rebased onto `c61c7b8`; round 1 tests committed first (`ea00d2f`), then the fixes (`8beb441`).
  - H1: a PDF text-run reader (ToUnicode) checks each chapter title (30 pt) and section heading (14 pt) is shown once, in `AvenirNext-Heavy`; the always-true line is gone. H2: image XObjects counted, 0 with no picture, 1 with the cover, 2 with cover and an opener; the stand-in test checks `input.json` names the cover's file, with those bytes, and no file at a place without a picture.
  - M4: a question is kept with its options or lines, a label with its answer area, headings stick to what follows; a table that fits on a page is kept whole, and a longer one repeats its header (checked with an 80-row table). The English sample is now 28 pages; 26 is `p6-f03-05b`'s AC2.
  - M5: the environment holds the stand-in's hash under four names while `checkEngine` runs on its default; it still refuses. M6: the stand-in's work folder is gone after a render that is made, failed, has bad marks, or is stopped. M7: one deadline for compile and eval together; past it, SIGTERM, then SIGKILL to the child alone after 2 s; a late exit 0 is a failure (stand-in that ignores SIGTERM: ends in about 3.5 s). M9: every fixture folder is removed in `after`; a run leaves none.
  - Mutants re-run on `8beb441`, each killed: m08b (Bold headings), m19 (no `files.set`), m04 (hash default from the environment), m01 (no `rm`).
  - `npm test` 604 tests: 598 pass, 0 fail, 6 skipped (the real-engine tests, as before); then `tsc --noEmit` exit 0; then `npm run build` exit 0. With the scratchpad Typst 0.15.1 and the font copies: `test/render.test.ts` 32 of 32 pass.
  - Follow-ups: M3 is `p6-f03-05b-match-the-approved-course-layout` (A; `p6-f03-05a` now depends on it); M8 and L10 seed `p6-f03-05-render-screen-pdf.m1-gathered` (side); L11 is in `adr/known-issues-adr.md` §ADR 0003 with both hashes (`known-issues-rule.sh` ok).
- pre-review.sh output (round 2):
```
pre-review p6-f03-05-render-screen-pdf: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-07/p6-f03-05-render-screen-pdf
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f03-05-render-screen-pdf: all checks passed
```
- [x] Code gate, "full test suite passes": it passes, but two of its tests are racy (round 2 Highs 1-2) — carried by `p6-f03-05-render-screen-pdf.f1-stable-tests`. Fixed there and merged with it: 631 pass, 0 fail.
- [x] Merged with the chain on 2026-12-30, as `2088475` on the app's master, by `p6-f03-05-render-screen-pdf.f1-stable-tests` (rule 3). Before that: not merged, the chain is open (`chain.sh --may-merge` exit 2: `open p6-f03-05-render-screen-pdf.f1-stable-tests todo`); `card/p6-f03-05-render-screen-pdf` is pushed at `8beb441` (split-code-cards.md §Closing a chain card, rule 1).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high` (page fit, HANDOFF §Decisions 2026-12-27).
- Round 1: FAIL, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 high). Verdict verbatim:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | test/render.test.ts:375-376 | AC4's "heading face at the theme's weight (Heavy, not Bold)" is not asserted. Line 375 only checks that `AvenirNext-Heavy` is embedded somewhere, and callout labels, contents chapters and the summary label also use it. Line 376 can never fail: `!faces.has('AvenirNext-Bold') \|\| pdf.includes('AvenirNext-Heavy')` is always true once line 375 passes. Mutant m08b (book.typ `txt`: weight 700 for `chapterTitle` and `sectionHeading`) survives all 26 tests, real engine included. The output is right today: 30/14 pt headings are Heavy in the PDF, so this is not graded Critical. | A change in `txt` or in layout's heading weights puts every chapter title and section heading in Bold (known-issues-renderer-bench finding 2, the defect AC4 exists for). The suite stays green. `p6-f03-04.m2-gathered` makes table heads Heavy too, which weakens line 375 further. |
| 2 | High | src/modules/render/adapters/typst/index.ts:118,121; test/render.test.ts:222-231, :368-372 | Nothing checks that a given picture is drawn. The picture test only checks that the bytes land as a file in the work folder. The real-engine AC4 test passes a cover picture but asserts nothing about it. Mutant m19 (delete `files.set(image, file)`: the file is written but `input.json` never names it) survives all 26 tests. | A regression in the replacer or in `picture()`'s `"file" in el` turns every picture of every book into an empty frame, with the page count unchanged. Nothing fails. Today it works: the real PDF has 1 image XObject with a cover picture, 0 without. |
| 3 | Medium | src/modules/render/adapters/typst/book.typ:55-57, 101-108, 124-137, 149-166, 204-207, 242-256 | The element library departs from the approved `design/book-themes/course-workbook/sample-screen.pdf`, compared page by page as PNG. Callouts are always in the right column, where the sample puts them on the outer side. There are no rules under headings. Write areas are lines instead of grey fields. MCQ options are in one column (sample: two). The answer key is in one column (sample: two). Contents has no leader rules and no extras line. The cover puts the picture first and the title at the bottom (sample: title first). | The owner's first book (milestone A) does not look like the theme they approved. The English sample makes 27 pages against the sample's 26: the answer key spills onto page 26. `p6-f03-04.m2-gathered` covers only the style-table mismatches, not these arrangement ones. |
| 4 | Medium | src/modules/render/adapters/typst/book.typ:62-67, 189-196, 204-207 | Nothing keeps related blocks together, and table headers do not repeat. In the rendered English sample, quiz question 5 sits at the foot of p18 with its options on p19, and option D sits alone at the top of p24. Worksheet tables break away from their header: Day/Mon on p7 with Tue-Fri on p8 without the header, and a headerless table fragment at the top of p13 and of p18. | A reader sees a question with no options and table rows with no column names, in an ordinary 4-chapter book. |
| 5 | Medium | test/render.test.ts:254-266 | The test "no setting changes it" only shows that `settingsFromEnv` drops `RENDER_TYPST_SHA256`. Mutant m04 (`checkEngine`'s default becomes `process.env.RENDER_TYPST_SHA256 ?? pinnedSha256()`) survives. | Someone adds a hash override through the environment, which AC5 forbids. The test meant to stop it passes. |
| 6 | Medium | src/modules/render/adapters/typst/index.ts:137-139 | Removing the work folder is untested. Mutant m01 (drop the `rm`) survives. During that one mutant run, 25 work folders, each holding a book's text and pictures, were left in `$TMPDIR`. | A regression leaks a copy of every rendered book into the temp folder, and nothing fails. |
| 7 | Medium | src/modules/render/adapters/typst/index.ts:51-62, 127-128 | The time limit applies to each child run, not to the render. There are two runs (compile, then eval), so a render can take 2 x 300 s, while ADR 0002 allows no step over 300 s. `execFile`'s timeout sends only SIGTERM, with no SIGKILL after it. Verified with a stand-in that ignores SIGTERM, at `timeoutMs` 500: the render took 40 s. Its exit 0 after the timeout counted as success, and the render ended in `ENOENT book.pdf`. Real Typst dies on SIGTERM; no failure scenario identified on the real binary. | A Typst child that hangs and does not answer SIGTERM holds the worker step past ADR 0002's limit. |
| 8 | Medium | src/modules/render/render.ts:72 vs architecture/module-map.md:55-56 | The port is `render(content, format, request)`, and `request` is required. The map's `render` row, and `library`'s "built with `{render}` … `render(content, 'screen')`", have two arguments. This is recorded in the card's handoff log for the next map sync, but the map is unchanged. | `library` wired as the map says calls `render(content, 'screen')`, which throws `TypeError: Cannot read properties of undefined (reading 'pictures')`, so no file is made. |
| 9 | Medium | test/render.test.ts:47, 87, 275, 293 | The test fixtures (`render-standin-*`, `render-fonts-*`, `render-none-*`) are never removed. Each stand-in folder keeps copies of the work folders (`input.json`, `main.typ`, pictures). There were 428 in `$TMPDIR` before this review. | Every `npm test` run adds about 28-60 folders to the temp folder, without limit. |
| 10 | Low | test/render.test.ts:395-403 (with book.typ:48) | Nothing tests that an overflowing box is clipped. Mutant m15 (`clip: false`) survives. | An overflowing back-cover text draws past its box into the margin. That PDF is only refused later by validator's overflow check, so the damage is contained. |
| 11 | Low | src/modules/render/adapters/typst/index.ts:17-25 vs adr/0003-render-engine.md:30-31, E19 | Pinning the binary's sha256, not the archive's, is the right reading of Decision 1: the archive's hash (E19) cannot check an installed binary. I verified it myself: archive `7f9fdd95…e0fa` = E19, and the `typst` inside it is `a6fb5786…6b46` = `PINNED`. But the binary hash is recorded only in app code, nowhere in the knowledge repo. ADR 0003 is accepted, so this goes to `adr/known-issues-adr.md` §ADR 0003, beside finding 6 (darwin-x64 only). | A later reviewer or an operator setting up a host cannot trace `a6fb…` to any committed source. Only the archive hash is in the ADR. |

Notes: Branch fbbace8, tests first. Not a chain card. Only declared modules touched; no new dependency. Trial merge up to date with 894c19f: 585 tests, 581 pass, 0 fail, 4 skip; tsc 0; build 0. Real engine: 26/26 pass; 27 pages, byte-identical; all faces embedded; Heavy at 14/17/30/44/96 pt; /Lang(en), L2R, outlines, sRGB; overflow reported. Mutants: 15 of 21 killed (survivors m01, m04, m08b, m15, m19, m22 cosmetic). AC5 is right as built. A Hindi book is refused naming Kohinoor.ttc; nothing Hindi blocks English. Only the spawned child is signalled; the work folder is removed on every path.
````

- Round 2: FAIL, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 high). Verdict verbatim:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | test/render.test.ts:386-397 (with :91-94) | The test "the work folder is removed after every render" is racy. In its stopped case it sends SIGTERM to the stand-in at 300 ms. When that lands after the stand-in has made `calls/NNN` but before it writes `call.json` (while it copies the folder), `calls()` throws. On unchanged code, 5 of 12 isolated runs of this one test failed with `ENOENT …/render-standin-*/calls/000/call.json`. It also failed once during an unrelated mutant run. | Merged, `npm test` on master fails in about 2 runs out of 5, whatever the change, for every later card's pre-flight and review gate. |
| 2 | High | test/render.test.ts:372-377 | The test "the time limit is for the whole render" needs compile alone to finish within 1,300 ms: the stand-in's Node start-up plus a 500 ms wait, against a 1,300 ms limit. When the machine is loaded, compile alone passes the limit and the calls are `['compile']` or `[]`, not `['compile','eval']`. It failed in 2 of about 13 sequential runs where the mutation could not affect it (the m08b and m30 runs), and in 4 of 6 when 6 copies ran at once. | The factory runs parallel sessions on one machine, so the full suite goes red intermittently on master. That is the same gate damage as #1. |
| 3 | Medium | test/render.test.ts:379-384 | The test named "… and its late exit 0 is no success" never sees a late exit 0. Its stand-in is SIGKILLed (code null). Mutant m34 (`if (stopped && code !== 0)`) survives 32/32. The code is right: a stand-in that exits 0 on SIGTERM makes the render fail with "time limit", and nothing is recorded. Graded Medium rather than the default Critical because no failure exists on the real binary (Typst dies on SIGTERM), as round 1 graded M7. | A regression that lets a stopped engine's exit 0 count as success, so a book.pdf the engine may not have finished is returned. The suite stays green. |
| 4 | Medium | src/modules/render/adapters/typst/book.typ:187-188 (with :193) | `fits` compares the table with an empty page, not with the room left after the sticky heading, title and instructions that come before it. A worksheet table almost a page tall is kept whole and moved on, and the heading block is left alone on a page. The schema allows `blankRows` up to 20. Measured: a table of 1 row and 16 blank rows. With no title or instructions, page 8 holds only "Worksheet" and the table is on page 9, so the book is 30 pages where 17 blank rows gives 29. With a title, page 7 ends with the heading, title and instructions over an empty half-page. There is no overflow. | A worksheet whose table has about 14-16 blank rows prints a page with only a heading, then the table without it, and the book gets a page longer. |
| 5 | Medium | src/modules/render/adapters/typst/book.typ:172 (`together`) | A group kept together that is taller than a page runs off the bottom of the page, and that is not reported. Tested with a tip of about 1,600 words (the schema sets no length limit; a user edit could do it): page 8 holds "Tips" alone, page 9's text runs over the folio and off the page, and `overflows` is `[]`. The same happens for a Q&A question that long. Before this round the text broke across pages. | Text is silently lost from the PDF. Generated tips are 1-2 sentences, so this needs an unusual edit; hence Medium. |
| 6 | Medium | src/modules/render/adapters/typst/index.ts:61, :153 (with :43 and render.ts:18) | A relative `RENDER_TYPST_PATH` or `RENDER_FONT_DIR` passes the start-up check, which resolves it against the worker's folder. The child then runs in the work folder, where the same path means something else. Verified for the binary: `checkEngine` passed, then every render failed with `Typst compile could not start: spawn ../late/engine ENOENT`. The font folder goes the same way by reading: `--font-path` resolves in the work folder, no fonts are found, and the render fails on "unknown font family". | The owner's one-time setup (milestones §A) with `RENDER_TYPST_PATH=vendor/typst/typst` in `.env.local` starts cleanly, and then every book fails to render. |
| 7 | Medium | test/render.test.ts:549-578 | The M4 table rules are tested only through the sample, whose tables all fit on a page. Mutants m31 (`repeat: false`) and m32 (`breakable: true` always) each survive alone; they are killed only together. m40 (headings no longer sticky) also survives. The 80-row check in the pre-flight was done by hand and is not in the suite. | A regression in `fits` alone, or in the repeated header alone, gives headerless table rows or split tables on a long worksheet table, and nothing fails. |

Notes: Branch 8beb441 (base c61c7b8), tests first. Only declared modules touched; no new dependency; not a chain card. Real Typst 0.15.1 (binary sha256 = the pin): render.test.ts 32/32. The English sample is 28 pages; no question is split from its options and no table fragment lacks its header. Mutants: m08b, m08c, m19, m19b, m04, m01, m30, m35, m36, m41 killed; m34, m31, m32, m40 survive (m42 cosmetic). Trial merge onto 44db51b: 618 tests, 617 pass, 0 fail, 1 skip; tsc 0; build 0. Merge aborted.
````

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
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to in-progress/. round 1 FAIL (H1, H2); coordinator: fix Mediums 4-7, 9 in this loop
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627 (implementer, round 1 fix): fixed H1, H2 and, by the coordinator's decision of 2026-12-30 (a recorded exception to rule 6: they touch the owner's first book or machine, each small), Mediums 4, 5, 6, 7 and 9; app `8beb441`, rebased onto `c61c7b8`. M3 → `p6-f03-05b-match-the-approved-course-layout` (A); M8, L10 → `.m1-gathered` (side); L11 → `adr/known-issues-adr.md` §ADR 0003. Released for round 2.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 2). round 1 fixed at app 8beb441: H1, H2, M4-M7, M9; M3 -> 05b, M8/L10 -> .m1-gathered, L11 -> known-issues-adr
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: round 2 FAIL (Highs 1-2, racy tests; the code right) split by `split.sh` into `p6-f03-05-render-screen-pdf.f1-stable-tests` (Highs 1-2, and Mediums 3, 6, 7 by the coordinator's decision, 2026-12-30). Mediums 4, 5 → `p6-f03-05b-match-the-approved-course-layout` AC3, AC4. Closed with the scope that passed (AC1-AC4); AC5 left unticked for Medium 6. Branch pushed, unmerged: the chain merges when `.f1` passes.

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| stable-tests | `p6-f03-05-render-screen-pdf.f1-stable-tests` |

See standards/review-loop.md#the-split.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: released to done/. round 2 split into 1 fix card(s)
- 2026-12-30 s-Prashants-MacBook-Pro-29c28627: chain merged by `p6-f03-05-render-screen-pdf.f1-stable-tests` (round 1 PASS) as `2088475` on the app's master; this card's AC5 is met there by `.f1` AC3. Branch `card/p6-f03-05-render-screen-pdf` deleted on origin.
