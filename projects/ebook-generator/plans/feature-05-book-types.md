# Plan — feature-05-book-types (core-first slice: the four types' screen PDF, English and Hindi)

## INDEX
1. [Phase table](#phase-table) — the plan: which card, when, on which modules
2. [Type interface](#type-interface) — the shapes the writer, layout and generation cards build to, beside f03's
3. [Module exclusivity map](#module-exclusivity-map) — the collision check, against every open card
4. [Modules used and who creates them](#modules-used-and-who-creates-them) — no card here uses a module or queue no card makes
5. [Feature criteria covered](#feature-criteria-covered) — every AC of the feature file: a card, or later with its carrier
6. [Known-issues accounting](#known-issues-accounting) — every list found, and every entry loaded
7. [Cards produced](#cards-produced)
8. [Risks and open questions](#risks-and-open-questions) — G8, page fit, cost per type, edits for the coordinator

Source spec: `specs/features/feature-05-book-types.md` (Terms, AC5, AC6, AC9, AC20, AC22, AC24, AC28, AC30, A5, D10-D12 and
six trace rows amended by this card: G8 and known-issues entries, [accounting](#known-issues-accounting))
Planned: 2026-12-29 by s-Prashants-MacBook-Pro-b497c1a2 (card `p5-04-plan-f05-book-types`)
Slice: core first (HANDOFF §Decisions 2026-12-23), local stand-ins only (2026-12-28): text AI by setting (a fake in
every test here), placeholder pictures (ADR 0005), the screen PDF through Typst (ADR 0003), English and Hindi. The
Course / workbook type is built by `plans/feature-03-generation.md` (`p6-f03-01` writer, `-04` compose, `-05` render,
`-10` attempt); this plan adds the other three types to those modules and the pages every type shares, never a
second `writer`, `layout`, `render` or `generation`.
Module keys as `plans/feature-02-order.md`: `m/<name>` = `ebook-app/src/modules/<name>`; `ebook-app/tests/<suite>`.
Only 11 holds routes (the order form's type list, the order API's price and payment), so only 11 declares `src/app`. Card ids are written short
(`01` = `p6-f05-01-…`, `f03-10` = `p6-f03-10-…`).

## Phase table

Cards in one phase are parallel-safe. All are `repo: ebook-app`, `phase: 6`. Review per HANDOFF §Decisions 2026-12-27,
2026-12-28: `reviewer-code` at Opus 5.5 `high` (no payment, refund or deletion code here); authors Sonnet 5.5 `medium`,
`high` for page fit (08, 09). A phase starts when the cards it depends on are in `done/`.

| Phase | Card id | Behaviour (one line) | Agent (author effort) | Reviewer | Modules touched | Depends on | Files to load (beyond the agent file) |
|---|---|---|---|---|---|---|---|
| 1 | p6-f05-01-write-case-book | Write a reference / case book as valid content: chapters by category, one-page cases in their heading set, English or Hindi | implementer (medium) | high | m/book-model, m/writer | f03-01 | f05 §C, §F; book-schema `CaseBody`; page-fit §AC1, §AC3; ADR 0004; KI f05, f03 §7 |
| 1 | p6-f05-02-shared-front-pages | Front pages every type shares: unnumbered, contents onto more pages, subtitle only when there is one, no blank page | implementer (medium) | high | m/layout, m/render | f04-02 | f05 §A; ADR 0003; course and case style-specs; KI arch §5-6, f08 m1 |
| 2 | p6-f05-03-write-how-to-book | Write a how-to / guide as valid content: five parts a chapter, numbered steps | implementer (medium) | high | m/book-model, m/writer | 01 | f05 §D, §F; book-schema `HowToBody`; page-fit §AC1; ADR 0004 |
| 1 | p6-f05-11-case-and-picture-off-sale | Hold case and picture books off sale (D10): a per-type for-sale term in `catalog`, refused at the price and the payment start, never at confirmation | implementer (high) | xhigh (payment code, HANDOFF §Decisions 2026-12-28) | m/catalog, m/orders, src/app, m/languages, tests/f05-on-sale | f04-12 | f05 D10; f02 AC14-AC17, AC26, AC28; f02-01, -06, -09, -11, f11-03 cards; KI f05 §4, f02 §4, f09 §4-§5, f12 |
| 2 | p6-f05-04-lay-out-case-book | Lay out a case book in its theme, A4: title bars, one page a case, the two heading sets in English and Hindi | implementer (medium) | high | m/layout, m/render, m/languages | 01, 02, f02-17 | f05 §A, §C, §G, §H; ADR 0003; case theme; Hindi tokens; KI adr §6, renderer-bench, print-files, f12 |
| 3 | p6-f05-05-write-picture-book | Write a children's picture book: titled parts, 1 to 3 sentences a page, "Let's talk and play" once | implementer (medium) | high | m/book-model, m/writer | 03 | f05 §E, §F; book-schema `PictureBody`; page-fit §AC1; KI f05 m1, f03 §7 |
| 3 | p6-f05-06-lay-out-how-to-book | Lay out a how-to book in its theme, 6×9 in, steps with optional pictures that close up | implementer (medium) | high | m/layout, m/render, m/languages | 03, 04 | f05 §A, §D, §G, §H; how-to theme; Hindi tokens; same KI as 04 |
| 4 | p6-f05-07-lay-out-picture-book | Lay out a picture book in its theme, 8.5×8.5 in, one picture a page, extras once at the end | implementer (medium) | high | m/layout, m/render, m/languages | 05, 06 | f05 §A, §E, §G, §H; picture theme; Hindi tokens; same KI as 04 |
| 5 | p6-f05-08-type-attempt-tests | Failing tests: pictures per type, whole-page fit, how-to fit beyond ±25% bias | test-writer (high) | high | tests/f05-types | 07, f03-10 | §Type interface; f03 §Generation interface; page-fit; KI arch §6, f03 §6-7 |
| 6 | p6-f05-09-attempt-makes-every-type | One attempt makes a case, how-to or picture book: its pictures and its fit, English or Hindi | implementer (high) | high | m/generation | 08, 07 | f03 plan §Generation interface, Risk 18; f05 §G, §I; ADR 0002; KI adr §1, §3, §5, ai-cost |
| 7 | p6-f05-10-every-type-e2e | End to end: an order of each type, English and Hindi, ends delivered with its type's screen PDF | e2e-tester (medium) | high | tests/f05-e2e | 09, f03-16 | f05 §AC; SPEC N2, N3; f03-16's suite |

Test-first pair: 08 → 09. Every other implementer card writes its own failing tests first; 11 writes its group
`tests/f05-on-sale` before its code, each test setting the types' state in its own fixture (11 AC4). The write cards (01, 03, 05)
are a surface split (`task-sizing.md` §Splitting, 3), verified at `writer`'s interface, as `p6-f03-01` is; the layout
cards are verified on content fixtures valid against schema 1.1, and 09 joins them in an attempt.

## Type interface

Course keeps every shape of `plans/feature-03-generation.md` §Generation interface and of `p6-f03-01`, `-04`, `-05`. The
rows below add the three other types to the same calls; no call is renamed (Risk 9 asks the coordinator to copy them
into the map). Types are `book-model`'s: `reference-case-book`, `how-to-guide`, `picture-book`.

| Call | Shape and rule |
|---|---|
| `book-model.sectionsOf(type)` | feature-05 AC1's order for the type; a case chapter is `[titleBar, cases, extras]`, a case `[title, photo, part×7]`; a how-to chapter `[title, achieve, needs, steps, mistakes, check, extras]`; a picture book `[parts, letsTalkAndPlay?]`, a part `[title, pages]` |
| `writer.outline(spec)` | `spec` as f03's `jobSpec` (`profile`, `chapterCap` K); case → `{chapters: [{title, cases: [{title}]}]}`; how-to → `{chapters: [{title}]}`; picture → `{parts: [{title, pages}], letsTalkAndPlay: boolean}`; K caps chapters of course, how-to and case books, never cases or a picture book's parts (Risk 5) |
| `partRef` (extends f03-01's) | `{kind: 'case', chapter, case}`, `{kind: 'extras', chapter}`, `{kind: 'howto-chapter', chapter}`, `{kind: 'story-part', part, pages}`, `{kind: 'lets-talk-and-play'}`; indexes from 0 into the outline |
| `writer.writePart(spec, partRef, feedback?)` | f03-01's; a `case` index equal to its chapter's case count writes one more case, titled anew; a `story-part` writes exactly `pages` pages of 1 to 3 sentences; `feedback.targetWords` per part as f03-01 AC4 |
| `layout.imagePlaces(type, 'screen')` | `[{placeRef, widthPx, heightPx}]`, frames at 300 ppi from the theme: case `cover`, `case-photo`; how-to `cover`, `step-figure`; picture `cover`, `story-picture` |
| `layout.compose(content, 'screen')`, `render(content, 'screen')` | f03-04's and f03-05's, for every type; the `RenderInput` carries the type's page size; a required place with no picture yet is drawn as an empty frame of its size, at the same page count (Risk 6); `overflows` lists a case's title and seven parts and a story page's text box |
| m and R (in `generation`) | m = max(T, R): R = 1 + chapters (course, f03 D7), 1 + cases (case), 1 (how-to), 1 + story pages (picture); required places first, then optional (course sections, how-to steps) in book order up to m (feature-05 AC22, A5) |

## Module exclusivity map

| Module key | Cards that touch it | Phases | Collision? |
|---|---|---|---|
| m/book-model, m/writer | f03-01, 01, 03, 05 | —, 1, 2, 3 | No — chain 05 → 03 → 01 → f03-01 |
| m/layout, m/render | f03-04, f03-05, f04-02, 02, 04, 06, 07, f12-04, f03-05a | —, 1, 2, 3, 4, — | No — chain 07 → 06 → 04 → 02 → f04-02 → f03-05 → f03-04; f12-04 and f03-05a wait on 07 (`p5-reorder-milestones-b-to-e` round 2) |
| m/languages | A's f02-17; 04, 06, 07; f03-15, f08-04 … -07 (B); the f02, f03, f01, f09 cards, f04-12, 11; then the f04-11, f12, f11 cards | —, 2, 3, 4, —, 1, — | No — 04 depends on f02-17; 06, 07 follow 04; C's chain follows B's f08-07; 11 depends on f04-12; f04-11 on 11 (`p5-reorder-milestones-b-to-e` round 2) |
| m/catalog | f02-06, f09-06, 11, f11-03, f12-05 | —, 1, — | No — f02-06 is done; 11 follows f09-06 through f04-12 → f09-10; f12-05 and f11-03 follow 11 (`p5-reorder-milestones-b-to-e` round 2) |
| m/orders, src/app | A's f02-17; B's f03-15, f08-04 … -07; the f02, f03, f01, f09 cards; f04-12; 11; then the f12, f11 cards | —, 1, — | No — 11 depends on `p6-f04-12`, the card before it on them; D's and E's cards follow 11 (`p5-reorder-milestones-b-to-e` round 2) |
| tests/f05-on-sale | 11 | 1 | No — single card |
| tests/f05-types | 08 | 5 | No — single card |
| m/generation | f03-08, f03-10, 09, f03-11, f03-12, f04-05, f04-07 | —, 6, — | No — 09 is the first open card on it (after f03-10, through 08); f03-11 depends on 09; f03-12, f04-05, f04-07 follow (`p5-reorder-milestones-b-to-e` round 2) |
| tests/f05-e2e | 10 | 7 | No — single card |

Checked by script over every card in `todo/`, `in-progress/`, `review/` and `blocked/` (109 with these 11 and
`p5-03`'s and `p5-09`'s cards, re-run in the round-1 fix, 2026-12-29), path prefixes counted as one module (parent and child shared): a pair
sharing a module must reach each other through `depends_on`. Result: 0 pairs among app cards, no cycle, no missing
dependency; 9 factory and planning pairs, none with a `p6-` card (Risk 8).

## Modules used and who creates them

| Module or queue | Used by | Created and registered by |
|---|---|---|
| `book-model`, `writer` (+ `outline`, `write` purposes) | 01, 03, 05, 09 | `p6-f03-01` |
| `ai-text`, `metering`, `db` | 01, 03, 05 (calls only) | `p6-f02-02` |
| `layout`, `languages` (Course words) | 02, 04, 06, 07 | `p6-f03-04`; `languages` by `p6-f02-01` |
| `render` (Typst adapter, font path, pin) | 02, 04, 06, 07, 09 | `p6-f03-05` |
| `images` (placeholder adapter, style guide) | 09 (calls only) | `p6-f03-03` |
| `generation`, its tables; queues `generation.attempts`, `generation.events` | 09 | `p6-f03-10`; queues and worker wiring `p6-f03-12` |
| `generation`'s own `step` and `generation_steps` (`jobs` has no `step`: map row `jobs`) | 09 | `p6-f03-10` |
| `catalog.tier` (T, K) | 09 (through `jobSpec`) | `p6-f02-06` |
| the order flow, the e2e harness | 10 | `p6-f02-*`, `p6-f03-16` |
| `catalog`'s dated rows, seed file and admin setters; the form, summary and pay routes | 11 | `p6-f02-06`, `p6-f11-03`; `p6-f02-01`, `-09`, `-11` |

## Feature criteria covered

| AC | Card | Notes |
|---|---|---|
| AC1 | 02 (front pages), 04, 06, 07 (each with its disclaimer page); Course: f03-04, f04-02 | |
| AC2, AC3 | 02 (no blank page, chapters on a new page), 04, 06, 07, 09 (N to N+2) | print interior's blank page: feature 08's later slice |
| AC4, AC5, AC6 | 02 (subtitle, copyright for every type), 04, 06, 07; Course: f03-04 | back-cover cap (`fieldLimits`): feature 07's plan |
| AC7 | 02 (contents onto more pages, no page numbers), 04 (cases listed, D9), 07 ("Let's talk and play") | |
| AC8 | f04-02 (Course), 04, 06, 07 (the page in each type's theme); 02 (the pages around it) | the page's content and its place in an attempt: `p5-03` (f04-01, f04-05) |
| AC9 | 02, 04, 06, 07 (same values, G8) | |
| AC10 | f03-04 | Course |
| AC11, AC12 | 01, 04 | |
| AC13 | 01 (slots by set), 04 (headings in the book's language), 10 AC2 | recorded with the order: `p6-f02-14`, coordinator (Risk 7) |
| AC14 | 03, 06 | |
| AC15, AC16, AC17 | 05, 07 | |
| AC18, AC19 | 01, 03, 05 (counts written), 04, 06, 07 (order); Course f03-01, f03-04 | the counts' check: `p5-03` (feature-04 AC8) |
| AC20 | 04, 06, 07 | |
| AC21, AC22 | 09 (m per type), 04, 06, 07 (places, no gap) | |
| AC23 | 06 (step captions), 04, 07 (none) | |
| AC24 | 02 (A4 Course), 04 (A4), 06 (6×9), 07 (8.5×8.5) | print interior, wrap cover, EPUB: feature 08's later slice |
| AC25, AC26 | later | feature 08's later slice (print interior, wrap cover; map §Core-first `layout`, `render`) |
| AC27 | 09, 10 | overflow: 04, 07 report it; f03-06 fails it |
| AC28 | 09 (fit), 10 AC5 (order fails, refunded); f03-11 regenerates | rewrite and fix branches: features 07 and 10 |
| AC29, AC30 | later | user's edits: feature 07's plan (`edits` not in the core) |
| D10 (case and picture books off sale) | 11 (seeded off; refused at the price and the payment); 10 turns them on in its fixture | the admin page for the switch: feature 11's later card (Risk 9) |
| AC31 | f03-06 AC1 (`book-model.validate` refuses content missing a part schema 1.1 requires of its type, naming it), 01, 03, 05 (valid per type), f03-11 and 09 (AC28's path) | feature-04 AC9's own per-type check: `p5-03` (Risk 8) |
| card AC6 (G8) | spec edit (Terms, AC9, D12); 02, 04, 06, 07 AC4 | Risk 1 |
| card AC7 (fit beyond ±25%) | 08 AC3, 09 AC4; Risk 2 | |

EPUB, Urdu mirroring (every AC's Urdu half, feature-12 AC17) and production fonts: features 08 and 12's later launches.

## Known-issues accounting

`find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` re-run 2026-12-29: 18 lists, as seeded;
`known-issues-rule.sh` passes. Modules scheduled: `book-model`, `writer`, `layout`, `render`, `languages`, `generation`;
from the round-1 fix also `catalog`, `orders`, `app` (card 11), re-run on 2026-12-29 with the lists then present.
Step 3 applied literally, with the reading passed plans used: a feature list's header names its feature for the whole
file, so an untagged section of `known-issues-fNN.md` is about feature NN.

| List | Loaded (step 4) |
|---|---|
| specs/features/known-issues-f05.md | whole (the feature planned) |
| specs/known-issues-spec.md | whole (header: read at every Phase 5 planning card) |
| specs/features/known-issues-f03.md | whole (header: feature 03, generation) |
| specs/features/known-issues-f12.md | whole (header: feature 12, languages) |
| prototypes/ai-cost/… | whole (header: the generation module) |
| prototypes/print-files/…, prototypes/renderer-bench/… | whole (headers: the renderer; `render`) |
| adr/known-issues-adr.md | §1, §3, §5 (`generation`), §4 (`writer`, `book-model`), §6 (`render`, `layout`); §2 skipped: names only features and modules this plan does not touch (`images`, `validator`, `edits`) |
| architecture/known-issues-architecture.md | §5, §7 (tagged none), §6 (`layout`), §3, §4 (`catalog`, from the round-1 fix); §1, §2, §8 skipped: names only features and modules this plan does not touch (`billing`) |
| specs/features/known-issues-f02.md | §4 (tagged `generation`, `languages`), §2 (`orders`, round-1 fix); §1, §3 skipped: names only features and modules this plan does not touch (feature 02) |
| specs/features/known-issues-f09.md | §5 (tagged `languages`), §4 (`catalog`, `orders`, round-1 fix); §1-§3 skipped: names only features and modules this plan does not touch (feature 09) |
| specs/features/known-issues-f01.md | §4, §5, §7 (`app`, `orders`, round-1 fix); §1-§3, §6 skipped: names only features and modules this plan does not touch (feature 01; §6 `accounts`, `tests`: f01's sign-in group) |
| specs/features/known-issues-f11.md | §4 (`orders`, `languages`; added after this plan's first commit); §1-§3 skipped: names only features and modules this plan does not touch (feature 11) |
| specs/features/known-issues-f04, f06, f07, f08, f10 | skipped: names only features and modules this plan does not touch (headers: validator, images, editor, library, fixes and refunds; no section tagged) |

| Entry | Becomes |
|---|---|
| f05 m2, m4, m6, m8, m9; m5, m11 | spec edits: AC24 trim per file; AC9 template values; AC5 subtitle, Terms "Content page", AC20 picture key; AC30 continuation page (D11); A5 and AC22 m = max(T, R) (D10); trace rows AC6, AC8, AC24, AC30 |
| f05 m3 | spec edit A5 and D10 (the cost stated); Risk 4 (owner-delegated: build now, sale decided before a paying tier) |
| f05 m1 | dropped: settled by SIGN-OFF X8 (feature-04 AC8 and SPEC F2 count a picture book's extras once); 05 AC3 writes them once |
| f05 m7, m10 | dropped: m7 moves dates into a column, no criterion changes, and the file is at 297 of 300 lines; m10 a done card's record |
| spec p2-20.m1, m5 | spec edits: AC28 follows feature-04 AC7 (X9); AC6 states the back-cover cap |
| spec p2-20.m2, m6 | dropped: features 03, 04, 12 and their traces, not this file; feature-05 AC2 already counts the screen PDF and AC25 the interior |
| spec p2-15.m1-m3, m5, m6; p2-20.m3, m4, m7-m12; owner-answers.m1 | dropped: SPEC, SIGN-OFF, ANSWERS, GLOSSARY, features 04, 06-11 or done cards, outside this card's modules; p2-20.m9 resolved 2026-12-29 |
| f03 Medium and Low (f1.m1-f1.m4, m1-m11) | dropped: settled by `p5-02` (feature-03 D1-D7, AC6a) or previews and credits; none is about a book type |
| f03 §4 f4, f5, f6, f8, f9 | dropped: f03's adapters, card 03's list, the judge's marks, factory pairs, the time type; no card here wires or judges |
| f03 §4 f7 (`Profile` type) | dropped here: `p6-f03-01` must make it before `p6-f03-02` needs it, long before 01; Risk 9 for the coordinator |
| f03 §5 f3-f7; §8; §9 f1-f5 | dropped: library's orphan files, fixtures, the job's end and fence; 09 changes no save or end path |
| f03 §6 f2; §7 f1 | Risk 4 (the cost check here includes the fee); f03's Course figures stay f03's coordinator items |
| f03 §6 f3 | spec edits AC22, A5; feature-06 AC7 for the coordinator (Risk 9) |
| f03 §7 f2 (K per type) | criteria 01 AC2, 05 AC2 (K caps chapters, never cases or parts); Risk 5 |
| f03 §6 f4; §7 f3 | dropped: fixed on that card; a closed card's record |
| f12 m4-m6, m8, m10-m13; m9; m7 | dropped: digits, characters, shaping, set-apart English, Urdu: `p5-08`, `p5-03`, later launches; m9 wording; m7 carried by f02-01 AC4 |
| ai-cost f1-f4 | dropped: README wording; 01, 03, 05 keep f03-01 AC4's best valid answer |
| print-files f1-f5 | dropped: print files are feature 08's later slice; the screen PDF is sRGB (ADR 0003 D4) |
| renderer-bench f2 / f1, f3, f4 | criterion: 04, 06, 07 AC5 (theme weights and Hindi face embedded) / dropped: cost, other engines |
| adr §1 f3 | criterion: 04, 06, 07 (`imagePlaces` per type), 09 AC2 (frames from it) |
| adr §1 f4 | criterion: 10 AC4 (300-page picture and case books timed against N2) |
| adr §1 f5, f6 | dropped: ADR structure; a map pointer |
| adr §3 f3 | criterion: 09 AC5 (the new fit step resumable, read back after a crash) |
| adr §3 f7; §6 f5 | criterion: 09 AC4 (renders per book logged on Typst), 10 AC4 |
| adr §3 f4-f6, f8, f9; r2 f2 | dropped: `account-closure`, worker restart (`p4-07`), demo wording, `jobs` settings, key growth, a backoff sum |
| adr §4 r1 f3 | criterion: 01, 03, 05 AC5 (each type's parts through f03-01 AC3's strict or JSON mode, schema not loosened) |
| adr §4 r1 f2, f4-f11; r2 f2-f6; fix-card f1 | dropped: ADR structure, the judge, the release bar and its costs (no card opens a paying tier), metering's price; f7's +10% Hindi only seeds a target 09's fit corrects |
| adr §5 f1-f6 | dropped: `jobs`' deletes and guard, carried by f02-07 AC3-AC4; messaging payloads |
| adr §6 f3 | criterion: 04, 06, 07 AC3 (each fixed box reports `overflows`; the element kinds drawn in `render`'s adapter); map, Risk 9 |
| adr §6 r2 f1 | criterion: 04, 06, 07 AC5 (book-level language and direction, as f03-04 AC2) |
| adr §6 f2, f4, f6, f7; r2 f2 | dropped: PDF/X and the wrap cover (feature 08 later), ADR structure, the Linux hash (`p4-07`), wording |
| arch §5 f4 | recorded: Risk 1 (no document argued G8's (a) over (b)); criteria 02, 04, 06, 07 AC4; spec edit D12 |
| arch §6 f1 | criteria 08 AC3, 09 AC4; Risk 2 (the free `fit_bias.py` runs) |
| arch §5 f2, f3, f5-f9; §6 f2; §7 f1-f2 | dropped: G12 is `p5-06`'s; f3 honoured (every list found); gate-packet lines and counts; a done card's check |
| f02 §4 f4-f7, r2 f1 | dropped: f02's interim gates and card sizes, settled or the coordinator's; no card here depends on a planning card |
| f09 §5 f11-f15 | dropped: `billing`'s alerts and settings; 04, 06, 07 add only book words to `languages` |
| f05 §4 f3-f10 (this plan's round 1) | carried, not fixed (lean review): loaded by the cards their tags name (01-09, 11) and by f02-06, f02-14, f11-03 (f6, f7) |
| arch §3 f2-f7 | dropped: addressed in `p4-11`'s round-1 fix, kept there as the record |
| arch §4 f1; f2; f3 | carried as f05 §4 f3 (D10's sentence uses text at ₹0, which holds); carried as f05 §4 f10; dropped: `p4-11`'s card record |
| f02 §2 m1-m4, m9 | dropped: the owner's choices on previews, part payment, the topic check and the style pick are features 02's and 06's; 11 changes none |
| f09 §4 f2-f10 | dropped: f09's accounting, e2e count, decline reason, notices, receipt, refunds, duplicates; 11 refuses before any payment starts |
| f11 §4 f1-f7 | dropped: the admin refund, its states, its test stand-in, f11's records; 11 adds no admin route (Risk 9) |
| f01 §4 f4-f6; §5 f3-f6; §7 f1-f6 | dropped: sign-in queues, the link record, f01's accounting; 11 uses the form's existing session only |

## Cards produced

- `board/todo/p6-f05-01-write-case-book.md` · `p6-f05-02-shared-front-pages.md` · `p6-f05-03-write-how-to-book.md`
- `board/todo/p6-f05-04-lay-out-case-book.md` · `p6-f05-05-write-picture-book.md` · `p6-f05-06-lay-out-how-to-book.md`
- `board/todo/p6-f05-07-lay-out-picture-book.md` · `p6-f05-08-type-attempt-tests.md` · `p6-f05-09-attempt-makes-every-type.md`
- `board/todo/p6-f05-10-every-type-e2e.md` · `p6-f05-11-case-and-picture-off-sale.md`

## Risks and open questions

Each choice is owner-delegated 2026-12-28: recommended option (the owner's standing instruction, for the next bulk
review), options weighed.

| # | Risk or choice | Affects | Mitigation / who decides |
|---|---|---|---|
| 1 | **G8 (card AC6).** The owner accepted (a), every template's text of 24 pt or below 100% black ink on screen and in print (HANDOFF 2026-12-29). Recorded: **no document argued (a) over (b)** (`known-issues-architecture.md` §5 finding 4); the gate packet bolded it, both cited sources left it to the owner. The themes draw small headings in navy and accent (case `--c-navy`, tip labels), which turn black. Open reading: text reversed out of a coloured ground (white, no ink). (a) the ink reading — **recommended**: text in ink is black; reversed text stays as drawn, until the printer question (G7) says otherwise; (b) every small text black on any ground — redraws the approved covers and bars; (c) print only — against G8's "on screen" | 02, 04, 06, 07; f03-04 | owner-delegated: (a), feature-05 D12; **coordinator**: f03-04 AC4 reads the same (note on that card) |
| 2 | **Page fit beyond ±25% writer bias** (card AC7; `known-issues-architecture.md` §6 finding 1). `p4-08` measured how-to at +74% / +75% and case at +47% / +73% (cost-model §3); page-fit tested ±25%, where the loop already used its 6 renders. Case and picture books fit by whole pages, whose count the words do not move (page-fit §A writer biased one way: "writer = any"); the risk is the how-to's (and Course's, f03-10 AC2). Carried: 08 AC3 and 09 AC4 test how-to at +75% and −29% on the real Typst templates; a miss fails the attempt, never a book outside N to N+2. Settles the prediction for free: `fit_bias.py WORK RESULTS 0.35`, `0.50`, `0.75` (page-fit README item 4; about 17 minutes each, Chrome, no paid call), run by the owner or coordinator before 09. If the loop misses there, the fix is ADR 0004 B3 (length control), not more renders | 08, 09 | coordinator or owner: the three free runs |
| 3 | **The `languages` chain.** 32 open cards edit `languages`, ending at `p6-f04-12` (f09-10 → f11-01…09 → f04-11 → f04-12). (a) 11, then 04, depend on `p6-f04-12` — **recommended**: no other plan's card changes, and the core flow (Course, order, pay, admin, checks) stays first; (b) insert 04 before `p6-f02-14` — the coordinator edits f02-14, and the core order flow waits for three type cards; (c) one early card with every type's words — still a `languages` card in the same chain | 11, 04, 06, 07 | owner-delegated: (a) |
| 4 | **Cost of a case or picture book** (f05 m3, m9; f03 §6 f2, §7 f1). Owner-kept Q11 makes every case photo and picture-book page a required place, so R ≈ one picture a page. At the sizes each tier is sold at (`p6-f02-06` AC2: Basic 24-50 pages at ₹23, Premium 24-300 at ₹122; G5, G6), worst case with no extras (most pages for cases or story pages), make cost = text C at peak (cost-model §3) + R × I14 (₹0.658-4.71) + the 2.36% fee (₹0.54 / ₹2.88): **Basic case** R 45: ₹46.21-47.42 at the cheap end (₹228-230 dear); **Basic picture** R 46: ₹31.39-32.10 (₹218 dear); **Premium case** R ≈ 287: ₹280-281 (₹1,443 dear); **Premium picture** R ≈ 294: ₹200-203 (₹1,391 dear). All four lose money at every listed image price; break-even per picture ₹0.10-0.48 (Basic picture ₹0.46-0.48, Basic case ₹0.12-0.14, Premium case ₹0.10, Premium picture ₹0.38-0.39), under I14's cheapest. **How-to** (R 1, m = T): Basic ₹19.33-20.44, Premium ₹74.83-96.12 at the cheap end, both under the price; at the dear end Basic loses (₹39.59-40.70) and Premium Hindi does (₹136.64; English ₹115.35 does not), as Course does (f03 Risk 18). Locally every picture is ₹0. (a) build all four types now; sell case and picture books at a paying tier only once the owner picks (b)-(e) with `p4-09`'s real price — **recommended**: nothing here opens a paying tier (ADR 0004's bar, f03 Risk 11), and the choice needs a price no one has; (b) a price per type (reverses G6); (c) a page range per type, e.g. picture books 24-32 pages (Basic 24 pages: R ≈ 20, ₹14.28 at the cheap end), a `catalog` change; (d) fewer required pictures, e.g. one a spread (reverses owner-kept Q11, AC12, AC15); (e) an image model at or under the break-even price. C is `UNVERIFIED` (a floor beyond +25%); R from page-fit's counts | 04, 07, 09; feature-05 A5, D10 | owner-delegated: (a), enforced by 11 (case and picture seeded off sale; the order API refuses them); **owner bulk review**: D10's plain sentence; **coordinator**: cost-model rows, `p4-09` per type (Risk 9) |
| 5 | **The chapter cap K for other types** (f03 §7 f2). K is per tier in `catalog` (Basic 7, Premium 45), sized on Course chapters, whose openers are required pictures. (a) K caps chapters of course, how-to and case books (categories), never cases or picture-book parts — **recommended**: page-fit's chapters, max(3, round(N/8)), give 6 at 50 pages and 38 at 300, under K, and cases and story pages, which drive R, are bounded by N; no `catalog` change; (b) a K per type in `catalog` — code and admin work, and a cap on cases would not bound pictures, N does; (c) K on every unit — an 8-case Basic case book refused three times, then refunded (that finding's failure) | 01, 03, 05 | owner-delegated: (a) |
| 6 | **m fixed for case and picture books.** f03's `status.images.total` is fixed once known (feature-03 A6, D2), but a whole-page fit adds or removes cases and story pages, so R moves. (a) fit first, on a render whose frames are empty at their size (frames fix the page), then make the pictures — **recommended**: one count, no wasted pictures; (b) fit after the pictures — m changes mid-attempt and made pictures are thrown away; (c) arithmetic only, no fit — page-fit's picture books needed a second render at 60 and 120 pages | 04, 07, 09 | owner-delegated: (a); `images.total` fixed when the images stage starts, as 09 AC3 says |
| 7 | **The heading set with the order** (AC13, D6). Schema 1.1 requires `profile.caseHeadingSet` for a case book, medical exactly when `topicCheckKinds` holds medical; `p6-f02-14` builds `jobSpec.profile` and does not say so. (a) the coordinator adds it to f02-14 AC2 — **recommended**: one line, no new card; (b) a new `orders` card here — after f03-15, a fourth module chain; (c) `generation` sets it — the profile is fixed at the order (D6) | f02-14; 01, 10 | **coordinator**: f02-14 AC2 gains "a case book's `profile.caseHeadingSet` is `medical` exactly when the topic check found medical, else `general` (feature-05 AC13, D6; book-schema)" |
| 8 | **Overlaps with planners whose cards landed during this card** (both in `review/`). `p5-03` (validator) owns feature-04 AC8, AC9, AC14 (per-type counts AC19, required parts AC31, a picture page's sentences AC28) and the disclaimer page: `p6-f04-02` draws it in the Course theme (its plan Risk 1 leaves the other three to this plan: 04, 06, 07 AC1), `p6-f04-05` adds it in an attempt. So 02 follows `p6-f04-02` (`layout`), 11, then 04, follow `p6-f04-12` (`languages`, `orders`, `src/app`, as `p5-03`'s Risk 2 asks) and 09 follows `p6-f04-07` (`generation`). `p5-09`'s f11 cards sit inside the `languages` chain before f04-11. Factory pairs: 9. Fix cards in flight (`p5-02…f2`, `p5-07…f2`) may change f03 and f01 cards' `depends_on`; this plan depends only on f03-01, -10, -16, f04-02, -07, -12 | 02, 04, 06, 07, 09 | **coordinator**: if either plan's review re-cuts those three cards, re-point 02, 11, 09 to the new last card on each module; re-run the exclusivity script when the fix cards close |
| 9 | **Edits outside this card's modules, for the coordinator**: module-map `layout` row (the four templates; `imagePlaces(type, format)` per type, §Type interface), `render` row (each type's element kinds in the adapter, ADR 0003 D2; `overflows` per fixed box), `writer` row (outline shapes and `partRef` per type), `generation` row (m = max(T, R) per type), §Boundary test (K caps chapters, never cases or picture-book parts); feature-06 AC7 (a book holds max(T, R), f03 §6 f3); feature-03 D7 and AC1 (R per type); f03-04 AC4 (Risk 1); f02-14 AC2 (Risk 7); `book-model`'s `Profile` type in f03-01 (f03 §4 f7); cost-model (Risk 4); SPEC N5 or F5 gains G8's sentence (f08 m1 AC2); SIGN-OFF's delegated list gains feature-05 D10-D12; `specs/INDEX.md` feature-05's line count (285 → 297). From round 1: `p4-09`'s pass condition per type, not Course only (break-even per picture: Basic case ₹0.12-0.14, Basic picture ₹0.46-0.48, Premium case ₹0.10, Premium picture ₹0.38-0.39; how-to as Course), and putting a type on sale is the owner's call under D10, not `p4-09`'s pass; module-map `catalog` row gains `typeForSale`, `setTypeForSale`, `orders` the refusal `type-not-for-sale` (11); a feature-11 card for the admin's per-type switch; feature-02 a criterion for an off-sale type on the form (11 AC2); **owner bulk review**: D10's sentence, case and picture books lose money at every listed image price | map, specs, cards, HANDOFF | coordinator |
| 10 | **Hindi pages of three types have no approved sample**: only the Hindi course book and the Urdu picture book were drawn. The cards apply `indian-languages/tokens.md` §Hindi's two font tokens to each theme; the native reader before the core launch (owner 2026-12-23) reads one of each type | 04, 06, 07 | Phase 7, with the native reader |
| 11 | **No real AI call here** (DeepSeek balance $0.43). Every test runs on fakes; whether `deepseek-flash` writes the three types well enough is ADR 0004's B1-B4 rerun (G3), the owner's | 01, 03, 05, 10 | owner (G3) |
| 12 | Until 09 is done, a case, how-to or picture-book order fails its attempts and is refunded (f03-10 writes Course only); harmless locally, and no paying tier opens | 09 | none |
