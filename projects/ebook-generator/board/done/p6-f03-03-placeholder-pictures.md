---
id: p6-f03-03-placeholder-pictures
title: "Make a book's pictures in one style as placeholder pictures, stored and metered"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/images, ebook-app/package.json, ebook-app/package-lock.json, ebook-app/test/images.test.ts, ebook-app/test/images-picture.test.ts, ebook-app/test/images-settings.test.ts]
depends_on: [p6-f03-02-first-version-in-library, p6-f02-07-per-book-payment]
milestone: M2
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-1f155ad0
claimed_at: 2026-12-29T23:43:13+0530
branch: card/p6-f03-03-placeholder-pictures
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f03-03-placeholder-pictures — Make a book's pictures in one style as placeholders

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

`images.styleGuide(bookId, presetId)` fixes one style guide per book and `images.make(guide, request, costRef)` returns a picture for an image place through the placeholder adapter (ADR 0005), with no account, key or network. It creates `images` (generated pictures in one style guide and the preset styles, the map's core part; uploads, restyle and swaps are feature 06's later plan) and adds the image-encoding dependency to `package.json`.

## Why these dependencies

`p6-f03-02` creates `blob-store`, where pictures are stored. `p6-f02-07` is the last card before this one to edit `package.json` (after `p6-f02-01`, `-02`).

## Acceptance criteria

- [x] AC1 — Given a book and a preset, when `styleGuide` runs twice, then one guide exists, holding the preset and the model `placeholder-1` (ADR 0005 §What a placeholder picture is, row Model id); `presets()` lists the presets `images`' own migration seeds, one marked the default, used when an order names none (known-issues-f02 m9).
- [x] AC2 — Given a request `{placeRef, widthPx, heightPx, description, attempt, references}`, when `make` runs, then it returns an sRGB JPEG of exactly that pixel size with `standIn: true`, the `PLACEHOLDER` band, the place label, the corner mark and the preset's palette (ADR 0005 §What a placeholder picture is); the same request gives the same bytes, another attempt a visibly different picture.
- [x] AC3 — Given a picture made, then it is stored under `images/` through `blob-store` at a new key, its asset row holds the description and the `standIn` mark, and `metering` records one image at `IMAGE_PRICE_PER_IMAGE` (default 0) against `costRef`.
- [x] AC4 — Given the settings, when the adapter is chosen, then an unset, empty or unknown `IMAGE_PROVIDER` is refused naming the setting or the folders that exist, and `placeholder` is refused under `VERCEL_ENV=production` (ADR 0005 Decisions 3, 6); the worker wires it in `p6-f03-12`.
- [x] AC5 — Given the test fake told to fail a chosen place on a chosen attempt, when `make` runs there, then it returns a typed failure, so generation's tests can force a picture that cannot be made (plan §Generation interface).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-03-generation.md` §Phase table, §Generation interface | the request and `costRef` |
| `projects/ebook-generator/adr/0005-image-ai.md` §Decision, §What a placeholder picture is, §Choosing the adapter by setting | the adapter, the picture, the settings |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `images`), §Allowed calls (row `images`) | interface |
| `projects/ebook-generator/specs/features/feature-06-images.md` §Acceptance criteria (AC2, AC3) | one style guide and model per book |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0005 round 1, findings 3-6; §ADR 0005 round 2, findings 1-2 | by the rule (`images`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f06.md` whole | by the rule (its header names `images`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §Medium | its INDEX line names images; accounted in the plan |

Known-issues lists by the rule for `images` (re-run 2026-12-29): the three above. `package.json` is no module of the map.

## Out of scope

- Uploads, `restyle`, `checkUpload`, swaps, `deleteForBook`, `eraseUser` → feature 06's later plan and feature 01's deletion slice.
- A real image model → `p4-09` (deferred until before launch). Frame sizes: the caller's (`p6-f03-10`, from `layout.imagePlaces`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 1 item fixed (a type error in a test).
  `pre-review.sh` (final output, after the coordinator declared the lockfile and the three new test files):
  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only(, .skip(, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review p6-f03-03-placeholder-pictures: all checks passed
  ```
  Full `npm test`: 408 tests, 407 pass; the one failure, `test/start-up-database-app.test.ts` AC4, compares the shared OS temp folder and fails while other sessions run their own start-up tests (card `p6-f02-05a-start-up-test-tmpdir-race`); run alone with its own `TMPDIR` it passes 4 of 4. `tsc --noEmit` clean; `npm run build` succeeds; `git status` clean.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/images/types.ts:28; architecture/module-map.md:56 (`images` row); plans/feature-03-generation.md §Generation interface row `images.make` | Map drift (map-sync). `make` returns `{ok: true, assetId, bytes, standIn}` or `{ok: false, failure}`. The map row and the plan say `{bytes, standIn}` or a typed failure, with no failure shape. The row also leaves out `setup`, `connect`, `close`, `settingsFromEnv` and `fakeAdapter`. The extra fields are acceptable and needed: `book-schema` `Image.asset` needs the id. The map is out of date, not the code. | `p6-f03-10`, built to the map row, has no `assetId` to write into `Image.asset`, and does not know `ok` is how to tell a picture from a failure. |
| 2 | Medium | src/modules/images/settings.ts:9-11, 54 | `IMAGE_USD_INR` (default 93.5) is a setting that no ADR names. ADR 0005's settings table is accepted and has no rate. ADR 0009 keeps `AI_USD_INR` inside `ai-text`. Confirm the setting; do not drop it. Record it with a new ADR that amends ADR 0005's settings table, the way ADR 0009 amended ADR 0004's. Have ADR 0009's "rate moves more than 5%" trigger name both rates. | When the rate is reset under ADR 0009's revisit trigger, only `AI_USD_INR` is named. Image costs stay at 93.5 while text costs move, so one book's cost total (`metering.totalFor`) mixes two rates. It has no effect at the default price of 0. |
| 3 | Medium | package.json:22 | `sharp` 0.35.6 becomes a direct dependency, but no ADR names it. ADR 0005 only cites it in Evidence E11, and the plan says "the image-encoding dependency" without naming a package. This breaks the checklist rule "No new dependency without an ADR". It can go in the same ADR as finding 2. | No failure scenario identified. The pin itself is correct (see Notes). |
| 4 | Medium | src/modules/images/adapters/placeholder/draw.ts:99, 105; types.ts:15 | A description containing a control character other than `\t \n \v \f \r` reaches the SVG unescaped. librsvg rejects it, and `make` throws instead of returning the typed failure that the port's doc comment promises ("never throws for a picture it cannot make"). | `description: 'ctrl \u0001 char'` (and `\u0000`) throws `Input buffer has corrupt header: glib: XML parse error … PCDATA invalid Char value 1`. Nothing is stored or metered, because the adapter runs before `put`. The same description throws on every attempt. It affects only the placeholder (refused in production), but generation's tests and local runs get an exception, not a failure. |
| 5 | Medium | test/images-settings.test.ts:44-48 | The test named "…kept as whole paise rounded up…" only checks prices that come to exact paise (0.04 × 93.5 = 374.0; 0.04 × 100 = 400). The mutant `Math.floor(price * rate * 100)` passes the whole suite. Today's code is correct. | If the rounding changed to `floor`, $0.039 at 93.5 would record 364 paise instead of 365, under-reporting every picture's cost, and the suite would still pass. |
| 6 | Medium | test/images.test.ts:70-75 | "Two calls at once for one book" never actually races. A trace showed both selects sent but only one insert run: the second select returns after the first insert has committed. The mutant that removes `on conflict (book_id) do nothing` passes. Today's code is correct. | If that clause were removed, the suite would pass, and two real concurrent `styleGuide` calls for one book would throw a unique-key violation. |
| 7 | Low | src/modules/images/images.ts:90-92 | If `remove` throws inside the `catch`, its error replaces the original transaction error, and the stored picture stays. | A blob-store failure during clean-up hides the database error in the logs. The orphan sits under `<bookId>/`, so a later per-book delete would remove it. |

Notes: Whole diff (13 files) reviewed against AC1-AC5, ADR 0005, ADR 0009, the map row and the plan. Not a chain card. Tests first (c71f331, 5e551af before e6c5193); only declared modules. Card's tests 38/38. Trial merge onto 5fb0163 clean, lockfile unchanged: npm test 426 (425 pass, 1 skipped env), tsc 0, next build 0; aborted. Mutants 7 of 11 caught; 2 uncaught are rows 5-6, 2 are equivalent. sharp pinned exactly; lockfile only drops "optional" on sharp and its three deps; offline --ignore-scripts install works, nothing downloaded at run time. Performance: 0.78-1.0 s per picture, 502 KB; Premium's 46 pictures fit easily in one attempt's 3,600 s. sharp failure stores nothing; db failure after put rolls back and removes the picture (tested); migration path form correct.
````

- Closure: Passed round 1; Mediums 4-6 and Low 7 to `p6-f03-03-placeholder-pictures.m1-gathered`; finding 1 to `architecture/known-issues-architecture-part2.md`; findings 2-3 to `p4-a23-images-settings-adr`; merged at 097e54f.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: written by `p5-02-plan-f03-generation` (plan `plans/feature-03-generation.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-1f155ad0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: built on branch `card/p6-f03-03-placeholder-pictures` (pushed; tests `c71f331`, `5e551af` first and failing, code `e6c5193`). `src/modules/images` (public `index.ts`: `setup`, `connect`, `close`, `presets`, `styleGuide`, `make`, `settingsFromEnv`, `fakeAdapter`), adapter `adapters/placeholder/`, migration `001-images.sql` (presets seeded, one default), `sharp` 0.35.6 pinned in `package.json` (already a lockfile entry, optional via `next`; the lockfile now lists it as a direct dependency).  `pre-review.sh` (a) fails on 3 new test files and `package-lock.json`, which the card's `modules:` does not name (the planner named neither; sibling cards name their tests). Next session: the coordinator adds `ebook-app/package-lock.json`, `ebook-app/test/images.test.ts`, `ebook-app/test/images-picture.test.ts`, `ebook-app/test/images-settings.test.ts` to `modules:` (or rules otherwise), then release to review.
  Choices for the reviewer: (1) `make` answers `{ok: true, assetId, bytes, standIn}` or `{ok: false, failure}`, a superset of the map's `{bytes, standIn}` (callers need `assetId` for `Image.asset`). (2) Dollars to paise needs a rate, and ADR 0009 allows `AI_USD_INR` only inside `ai-text`, so `images` reads a new `IMAGE_USD_INR` (default 93.5, same source), not in ADR 0005's table: owner/coordinator to confirm or drop. (3) Preset names and palettes are a starting set of 5 (design in Phase 3 not read). (4) The picture takes about 2 s at 2067 x 1240 (ADR: about 1 s), 474 KB. (5) The worktree's `node_modules` is a clone of a sibling worktree's; no download.
- coordinator 2026-12-30: own new tests and lockfile declared; planner omission. `modules:` now also holds `ebook-app/package-lock.json` and `ebook-app/test/images.test.ts`, `images-picture.test.ts`, `images-settings.test.ts`.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0, for the reviewer to grade (the five notes of the first report):
  1. `make` answers `{ok: true, assetId, bytes, standIn}` or `{ok: false, failure}`, a superset of the map's `{bytes, standIn}`: callers need `assetId` for `Image.asset`. The map row wants the same wording (`p6-f03-10` reads it).
  2. DECISION NEEDED, `IMAGE_USD_INR`: dollars to paise needs a rate; ADR 0009 allows `AI_USD_INR` to be read only inside `ai-text` ("never read outside `ai-text`"), and ADR 0005's settings table has no rate. `images` therefore reads a new `IMAGE_USD_INR` (default 93.5, same source as ADR 0009 E5; `settings.ts`). It is inert at the default price of 0. Author's recommendation: keep it, and add the setting to ADR 0005's table by a superseding ADR or the next map revision. The alternative is to drop it and make `IMAGE_PRICE_PER_IMAGE` paise, which contradicts ADR 0005 (USD). The reviewer is to confirm or require the drop against ADR 0005 and ADR 0009.
  3. The five presets (watercolour default, flat colour, pencil sketch, bold comic, soft pastel) and their palettes are a starting set; Phase 3's designs were not read.
  4. A picture takes about 2 s at 2067 x 1240 (ADR 0005 says about 1 s) and weighs 474 KB (ADR: 0.27 to 0.74 MB).
  5. The worktree's `node_modules` is a clone of a sibling worktree's; nothing was downloaded.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: round 1 PASS; follow-ups filed (`.m1-gathered`, `p4-a23-images-settings-adr`, known-issues part 2 finding 1); merged at 097e54f (merge-card.sh, run 1, offline install; 425 pass, 1 skipped); closing.
- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: released to done/. Passed: round 1 VERDICT: PASS
