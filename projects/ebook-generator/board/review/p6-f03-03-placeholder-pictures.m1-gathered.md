---
id: p6-f03-03-placeholder-pictures.m1-gathered
title: "Placeholder pictures: a description that cannot be drawn answers a typed failure, and three tests and a clean-up that prove less than they say"
phase: 6
agent: implementer
reviewer: reviewer-code
status: review
modules: [ebook-app/src/modules/images, ebook-app/test/images.test.ts, ebook-app/test/images-picture.test.ts, ebook-app/test/images-settings.test.ts]
depends_on: [p6-f03-03-placeholder-pictures]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-c8968afb
claimed_at: 2026-12-30T14:31:15+0530
branch: card/p6-f03-03-placeholder-pictures.m1-gathered
created: 2026-12-30
milestone: side
review_round: 1
review_lines: 1
---

# p6-f03-03-placeholder-pictures.m1-gathered — Placeholder pictures: a description that cannot be drawn answers a typed failure, and three tests and a clean-up that prove less than they say

Implementer effort: Sonnet high. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f03-03-placeholder-pictures` round 1 (PASS, 2026-12-30), Mediums 4, 5 and 6 and Low 7, verbatim on its card
(§Review). Findings 1 (map sync) and 2-3 (`IMAGE_USD_INR` and `sharp` need an ADR) are not here: 1 is in
`architecture/known-issues-architecture-part2.md` §p6-f03-03-placeholder-pictures round 1, finding 1; 2 and 3 are the card
`p4-a23-images-settings-adr`.

## Acceptance criteria

- [ ] AC1 — Finding 4 (Medium) — `src/modules/images/adapters/placeholder/draw.ts:99, 105; types.ts:15` — A description containing a control character other than `\t \n \v \f \r` reaches the SVG unescaped. librsvg rejects it, and `make` throws instead of returning the typed failure that the port's doc comment promises ("never throws for a picture it cannot make"). Concrete failure: `description: 'ctrl \u0001 char'` (and `\u0000`) throws `Input buffer has corrupt header: glib: XML parse error … PCDATA invalid Char value 1`. Nothing is stored or metered, because the adapter runs before `put`. The same description throws on every attempt. It affects only the placeholder (refused in production), but generation's tests and local runs get an exception, not a failure. Done when a test passes both descriptions to `make` and gets `{ok: false, failure}` or a drawn picture, never a throw, with nothing stored or metered on a failure.
- [ ] AC2 — Finding 5 (Medium) — `test/images-settings.test.ts:44-48` — The test named "…kept as whole paise rounded up…" only checks prices that come to exact paise (0.04 × 93.5 = 374.0; 0.04 × 100 = 400). The mutant `Math.floor(price * rate * 100)` passes the whole suite. Today's code is correct. Concrete failure: If the rounding changed to `floor`, $0.039 at 93.5 would record 364 paise instead of 365, under-reporting every picture's cost, and the suite would still pass. Done when a price that is not a whole number of paise ($0.039 at 93.5 gives 365) is asserted, and the `floor` mutant fails the suite.
- [ ] AC3 — Finding 6 (Medium) — `test/images.test.ts:70-75` — "Two calls at once for one book" never actually races. A trace showed both selects sent but only one insert run: the second select returns after the first insert has committed. The mutant that removes `on conflict (book_id) do nothing` passes. Today's code is correct. Concrete failure: If that clause were removed, the suite would pass, and two real concurrent `styleGuide` calls for one book would throw a unique-key violation. Done when the test holds both calls between their existence check and their insert (a gate the test controls) so that both reach the insert, and the mutant fails the suite.
- [ ] AC4 — Finding 7 (Low) — `src/modules/images/images.ts:90-92` — If `remove` throws inside the `catch`, its error replaces the original transaction error, and the stored picture stays. Concrete failure: A blob-store failure during clean-up hides the database error in the logs. The orphan sits under `<bookId>/`, so a later per-book delete would remove it. Done when a test whose `remove` throws sees `make` reject with the database error, not the clean-up's.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/images` (`adapters/placeholder/draw.ts`, `images.ts`, `types.ts`) | AC1, AC4 |
| `ebook-app/test/images.test.ts`, `images-picture.test.ts`, `images-settings.test.ts` | AC1-AC4 |
| `board/review/p6-f03-03-placeholder-pictures.md` (or `done/`) | §Review round 1, findings 4-7 |

## Out of scope

- The map and plan rows (finding 1): `architecture/known-issues-architecture-part2.md`.
- `IMAGE_USD_INR` and `sharp` in an ADR (findings 2, 3): `p4-a23-images-settings-adr`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation) on 2026-12-30, 1 item fixed (the AC1 test first read a blob folder that a failure never creates; guarded).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `src/modules/images/adapters/placeholder/draw.ts` `undrawable`, used by `adapters/placeholder/index.ts` before drawing: a control character other than `\t \n \v \f \r` (also U+FFFE/FFFF and half a surrogate pair) in the description or place name answers `{ok:false, failure:{kind:'failed', ...reason}}`. Tests `test/images.test.ts` "AC1: a description with a control character ..." (`\u0001`, `\u0000`, `\u0007 \u001b`, `\uFFFE`, lone surrogate, and a bad place name: failure, no asset or metering row, no blob file) and "...tabs, newlines and other white space is still drawn". Both fail without the change | yes |
| AC2 | `test/images-settings.test.ts` "a price that is not a whole number of paise is rounded up": $0.039 at 93.5 gives 365, $0.03011 at 100 gives 302, $0.001 gives 10. Mutant `Math.floor(price * rate * 100)` in `settings.ts` made the new test fail (run, then restored) | yes |
| AC3 | `test/images.test.ts` "two calls at once ... even when both reach the insert together": a second connection holds `lock table images_guides in share mode`; a third counts the backends waiting on `insert into images_guides`; the lock is released only at 2. Mutant without `on conflict (book_id) do nothing` made it fail (run, then restored) | yes |
| AC4 | `src/modules/images/images.ts` `await remove('images', key).catch(() => {})` before `throw error`. Test "when the clean-up of the stored picture itself fails, make rejects with the database error": `remove` throws, `metering_usage` dropped; the rejection names `metering_usage`, not the blob store. Fails without the change | yes |

Commands, in `ebook-app-wt/knowledge-repo-p4-10/p6-f03-03-placeholder-pictures.m1-gathered` (head d1db3ce): images tests 42 of 42 pass; `tsc --noEmit` clean; `npm run build` ok; full `npm test` 891 tests, 781 pass, 103 skipped, 3 failed with 60 s timeouts in `test/render.test.ts` and `test/start-up-database.test.ts` (outside this card, machine load average 700 to 1000); those two files rerun alone: 38 pass, 0 fail.

`factory/scripts/pre-review.sh` (exit 0):
```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f03-03-placeholder-pictures.m1-gathered: all checks passed
```

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-30 implementer: filed from `p6-f03-03-placeholder-pictures` round 1 (PASS) Mediums 4, 5, 6 and Low 7 (coordinator decision). Each criterion's "Done when" sentence is the implementer's wording of what proves the finding fixed; the finding text before it is verbatim.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: AC1-AC4 done on branch `card/p6-f03-03-placeholder-pictures.m1-gathered` (head d1db3ce), tests first (0fdbe3b). AC1 also covers the place name, the same bug class in the same SVG. AC4 drops the clean-up's own error on purpose (an orphan stays under `<bookId>/`); no log line, since `images` has no logger.
- 2026-12-30 s-Prashants-MacBook-Pro-c8968afb: released to review/ (round 1). 
