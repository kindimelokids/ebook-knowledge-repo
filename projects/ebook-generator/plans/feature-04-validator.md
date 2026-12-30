# Plan — feature-04-validator (core-first slice)

## INDEX
1. [Phase table](#phase-table) — the plan: which card, when, on which modules
2. [Validator interface](#validator-interface) — the calls, record and payloads these cards build to
3. [Module exclusivity map](#module-exclusivity-map) — the collision check, against every open card
4. [Feature criteria covered](#feature-criteria-covered) — every AC of the feature file: a card, an earlier plan's card, or later with its carrier
5. [Known-issues accounting](#known-issues-accounting) — every list found, and every entry loaded
6. [Cards produced](#cards-produced)
7. [Risks and open questions](#risks-and-open-questions) — owner-delegated choices, overlaps with p5-04/p5-06/p5-08/p5-09, edits for the coordinator

Source spec: `specs/features/feature-04-validator.md` (AC9a and D6-D10 added by this card, and the spec edits in §Known-issues accounting)
Planned: 2026-12-29 by s-Prashants-MacBook-Pro-94498ec3 (card `p5-03-plan-f04-validator`)
Slice: core first (HANDOFF §Decisions 2026-12-23), local stand-ins only (2026-12-28): text AI by setting (DeepSeek
default, a fake in tests), placeholder pictures (never judged, ADR 0005 Decision 7), English and Hindi, the Course type,
the screen PDF; the order's version only (no previews, rewrites, fixes, edits or checks with AI: map A6).
Module keys as `plans/feature-02-order.md`: `m/<name>` = `ebook-app/src/modules/<name>`; `src/app` = route files; `src/worker` = the
worker entry and subscriptions (`p5-generation-interface-decisions` D1); `ebook-app/package.json`; `ebook-app/tests/<suite>`. Ids short: `01` = `p6-f04-01-…`,
`f03-07` = `p6-f03-07-…`. This plan **extends** `validator` as `p6-f03-06` and `-07` create it (free checks that decide
delivery, the AI judge), and `generation` after `p6-f03-12`; it cuts neither again.

## Phase table

All `repo: ebook-app`, `phase: 6`. Reviews (HANDOFF §Decisions 2026-12-27, 2026-12-28): `reviewer-code` at Opus 5.5
`high` for every card (none is payment, refund or deletion code); authors Sonnet 5.5, `high` for page fit (05).

| Phase | Card id | Behaviour (one line) | Agent (author effort) | Modules touched | Depends on | Files to load (beyond the agent file) |
|---|---|---|---|---|---|---|
| 1 | p6-f04-01-dated-disclaimer-wording | The disclaimer wording in force when a book was ordered, per kind and language; the admin's change adds, never overwrites | implementer (medium) | m/content-policy | f02-02 | f04 §E, D2; map `content-policy`; book-design §C5; schema `DisclaimerPage` |
| 1 | p6-f04-02-disclaimer-page-drawn | A book with a disclaimer page shows it as its own page after the copyright page, English and Hindi | implementer (medium) | m/layout | f03-05 | f05 AC8 via f04 §E; ADR 0003 D2; f03-04 AC; adr KI §6; arch KI §6 |
| 2 | p6-f04-03-disclaimer-tests | Failing tests: which page and wordings a version must carry, and when generation adds it | test-writer (medium) | tests/f04-disclaimer | 01, f03-12 | f04 §E, D2, D7; §Validator interface; schema `DisclaimerMatchesOrder` |
| 3 | p6-f04-04-disclaimer-check | Fail a version whose disclaimer page is missing, unwanted, or worded otherwise than the order's wording | implementer (medium) | m/validator | 03, 01, f03-07 | f04 AC12, AC23-AC26; §Validator interface; adr KI §1, §2, §4, §6 |
| 4 | p6-f04-05-disclaimer-page-added | An order's book gets the disclaimer page its tick or the AI judge's kinds call for, inside N to N+2 pages | implementer (high) | m/generation | 04, 02, 03, f03-12 | f04 §D, §E; f03 plan §Generation interface; arch KI §6; KI f03 |
| 4 | p6-f04-06-named-content-checks | Report each free check by name; fail an MCQ with no correct option and an empty model answer | implementer (medium) | m/validator | 04 | f04 AC8-AC10, D6; schema §What the schema does not check |
| 5 | p6-f04-08-readability-check | Check each chapter's sentence and word length against its level and language's limits, English and Hindi | implementer (medium) | m/validator | 06 | f04 AC11, D8; SPEC Left to Phase 4 |
| 6 | p6-f04-09-template-check | Fail a screen PDF page whose fonts, colours or spacing differ from the template; a fake's bytes are `not-checked` | implementer (medium) | m/validator, package.json | 08, 05, f03-05, f01-02 | f04 AC14, D10; SPEC N5; ADR 0003 D2; adr KI §6; f03-08, 03 (the suites kept passing) |
| 7 | p6-f04-07-version-validation-record | Keep with the version its full validation record; a failed attempt keeps which check each part failed; a template failure ends the attempt | implementer (medium) | m/generation | 05, 09 | f04 AC22, AC28, D10; map rule 6; §Validator interface (record); 09 AC |
| 7 | p6-f04-10-readability-calibration | Derive a level and language's readability limits from judged chapters, with AC30's stop and record | implementer (medium) | m/validator, package.json | 09 | f04 AC30, D9; ADR 0004 §Settings; cost-model §Text per book |
| 8 | p6-f04-12-passed-and-disclaimer-shown | See that the book passed, and be told why a disclaimer page was added | implementer (medium) | src/app, m/orders, m/notifications, m/languages, m/ui-kit | 07, f08-07 | f04 AC24, AC28; A10 `#s-success`; A18 F3.12 |
| 9 | p6-f04-11-characters-show | Fail a part holding a character its book cannot show: by the theme fonts' glyphs, plus never-shown classes, English and Hindi | implementer (medium) | m/validator, m/languages, package.json | 10, 07, f05-11 | f04 AC15; f12 KI m5; map `languages`; ADR 0003 D2, D3 |
| 10 | p6-f04-13-validator-e2e | End to end on fakes: ticked, judged sensitive, confirmed not; a failing check regenerated; the record kept | e2e-tester (medium) | tests/f04-e2e | 11, f03-05a | f04 §AC; SPEC N7 |

Test-first pair: 03 → 04 (its group G1) and 05 (group G2); each passes only its own group, and every group's code is
in that card or before it. Every other implementer card writes its own failing tests first.

## Validator interface

This plan's shapes (map §Modules names the calls; Risk 8 asks the coordinator to copy them into the map). `Kind` is
`'medical' | 'legal' | 'financial'`; `at` is an ISO 8601 date-time string, as `Profile.orderedAt`; `partRef` as
`book-model` names parts (`p6-f03-01`), plus `disclaimerPage` and `page:<n>` (1-based page of the screen PDF).

| Call, record or payload | Shape and rule |
|---|---|
| `validator.freeChecks(content, pageCounts, overflows, ctx)` | f03's call with a required 4th argument `ctx: {costRef?, judgedKinds?: Kind[], files?: {screen?: Uint8Array}, createdAt: string}` (`createdAt` required; missing or malformed, `schema` fails, never `not-checked`: module map row `validator`, A24, `p6-f02-map-sync-2`). Returns `{passed, failures: [{partRef, check, detail}], results: [{check, result: 'passed' \| 'failed' \| 'not-checked', detail?}]}`, or `{passed: false, unavailable: true, reason, failures: [], results}` when a check cannot run (f04 AC21). `check` ∈ `schema`, `page-count`, `overflow`, `image-missing` (f03-06), `counts`, `sections`, `answers` (06), `disclaimer` (04), `readability` (08), `template` (09), `characters` (11). A check missing its input is `not-checked`, never `passed` (`readability` for a pair with no limits, f04 AC11; `template` with no `files.screen`, with bytes that do not parse as a PDF, or with a PDF holding no text on any page, `detail.reason` `no-file`, `not-a-pdf`, `no-text`, never `failed` or `unavailable`, so the `render` fake's bytes are `not-checked`: Risk 12). One `results` row per check per call; `failures` as f03 |
| disclaimer rule (04) | `K` = `profile.topicCheckKinds` ∪ `ctx.judgedKinds`. `confirmedNotSensitive` → no page. Else `sensitiveTick` → a page `addedBecause: 'tick'`, kinds `K`, or all three when `K` is empty. Else `K` not empty → a page `addedBecause: 'ai-judge'`, kinds `K`. Else no page. Each wording equals `content-policy.disclaimer(kind, profile.language, profile.orderedAt)` in `wordingRef`, `heading` and `paragraphs`. Any difference fails `partRef: 'disclaimerPage'`, `detail` one of `{missing}`, `{unexpected}`, `{kinds: {expected, found}}`, `{wording: kind}` |
| `content-policy.disclaimer(kind, lang, at)` | `{wordingRef, heading, paragraphs}` of the newest row with `effectiveFrom ≤ at`; `{error: 'no-wording'}` if none, never another language's (01) |
| `content-policy.setDisclaimer(kind, lang, {heading, paragraphs}, effectiveFrom)` | adds a row and returns `{wordingRef}`; never updates or deletes one (f04 D2); text refused unless it is book-schema `Text` (01) |
| `languages.badChars(text, covers)` | `[{index, codePoint, char}]`, `index` in code points, `codePoint` as `U+XXXX`: one rule for every code point, no class refused on its own. (a) A code point with Unicode `Default_Ignorable_Code_Point` (U+200C, U+200D, U+FE00-U+FE0F, U+00AD, U+2060 and the like) is never named and needs no glyph: the shaper hides it (`p6-f12-04` AC2-AC3 prove it on a real Typst render; 11 AC5 tests the rule on its list: f12 plan Risk 5). (b) Any other code point is named exactly when `covers(codePoint)` is false. Holds no list of characters (11) |
| `characters` (11) | `covers` = the union of the character maps of the font files `layout.compose(content, 'screen')`'s `RenderInput` names (ADR 0003 D2 font files by path, D3 only the theme's fonts, so no colour emoji font; Typst falls back across the given fonts, https://typst.app/docs/reference/text/text/#parameters-fallback). A part fails when `badChars` names any code point of its text, `detail` listing each `{index, codePoint, char}`. So ₹ % × ° ± © ™ ✔ ♥ ♈ ⭐ ➕ ☕ pass when a theme font maps them; ♥ U+FE0F, क् U+200D (any position) and Malayalam chillu sequences pass; U+1F600 fails (feature-12 AC23: an emoji cannot show); keycap 1 U+FE0F U+20E3 fails naming U+20E3. A script the book's fonts do not draw fails; another script the fonts do draw (Tamil in a Hindi book whose fonts map Tamil) is feature 12's `language` check (`p6-f12-02`, `plans/feature-12-languages.md` §Languages interface, Risk 1), not `characters`. `partRef` the part; an unreadable font file → `unavailable` |
| `validator.calibrate({level, lang}, {spend, maxPerKind: 20, target: 5}, costRef)` | `{pair, estimate: {calls, inrPeak}, written: {atLevel, harder}, hits: {atLevel, harder}, limits: {maxWordsPerSentence, maxLettersPerWord} \| null, reason}`; `spend: false` makes no provider call; a run row in `validator_calibrations`; limits, when kept, a row in `validator_readability_limits` `{level, lang, maxWordsPerSentence, maxLettersPerWord, calibrationId}` (10). Command `npm run calibrate:readability -- --lang <en\|hi> --level <level> [--spend]` |
| `ValidationRecord` (07) | the version's check record passed to `library.addVersion`: `{passed: true, attempt, at, checks: [{check, result}], chapters: [{partRef, scores: {simplicity, accuracy, repetition, topicFit}, kinds}], images: [{placeRef, result}], regenerations: [{partRef, used}], kinds: Kind[], disclaimer: null \| {addedBecause, kinds}, confirmedNotFindings: Kind[]}`; read back by `library.version(id)` |
| failed attempt (07) | `generation_attempts` keeps the attempt's last `failures` `[{partRef, check, detail}]` (f04 AC22) |
| notice (12) | `notifications.notify(userId, 'disclaimer-added', {title, kinds, link}, {key: '<orderId>:disclaimer'})`, only for `disclaimer.addedBecause: 'ai-judge'` |

## Module exclusivity map

| Module key | Cards that touch it | Phases | Collision? |
|---|---|---|---|
| m/content-policy | f02-02, 01 | —, 1 | No — 01 depends on f02-02 (the only other card on it) |
| m/layout | f03-04, 02, f05-02, -04, -06, -07, f12-04 | —, 1, (f05) | No — 02 depends on f03-05, which depends on f03-04; `p5-04`'s f05-02 depends on 02, and -04, -06, -07 follow it; f12-04 on f05-07. 02 is B's: every B type card draws or tests its page (`p5-reorder-milestones-b-to-e` round 2) |
| tests/f04-disclaimer | 03 | 2 | No — single card |
| m/validator | f03-06, f03-07, 04, 06, 08, 09, 10, 11 | —, 3, 4, 5, 6, 7, 8 | No — chain 11 → 10 → 09 → 08 → 06 → 04 → f03-07 → f03-06 |
| m/generation | f03-10, f05-09, f03-11, f03-12, 05, 07 | —, (f05), —, 4, 7 | No — B's f05-09 first; f03-11 → f05-09; 05 → f03-12 → f03-11; 07 → 05 (`p5-reorder-milestones-b-to-e` round 2) |
| ebook-app/package.json | f02-01, f02-02, f02-07, f03-03, f01-02, 09, 10, 11, f12-04 | —, 6, 7, 9, — | No — 11 → 10 → 09 → f01-02; f12-04 → 11 (`p5-reorder-milestones-b-to-e` round 2) |
| m/languages | B's cards; the f02, f03, f01, f09 cards, f08-07; 12; f05-11; 11; then the f12 and f11 cards | —, 8, —, 9, — | No — C's chain follows B's; 12 depends on f08-07, which depends on f09-10 (`.f2-f08-07-needs-notifications`); f05-11 on 12; 11 on f05-11; f12-05 on 11 (`p5-reorder-milestones-b-to-e` round 2) |
| src/app, m/orders, m/ui-kit, m/notifications | B's cards; the f02, f03, f01, f09 cards, f08-07 (not `orders`, `ui-kit`); 12; f05-11; then the f12, f11 cards | —, 8, — | No — 12 depends on f08-07, the card before it on `src/app`, `notifications` and `languages`, and through it on f09-10, C's tail on `orders`, `ui-kit` (`.f2-f08-07-needs-notifications`); f05-11 follows 12; D's and E's cards follow f05-11 through 11 (`p5-reorder-milestones-b-to-e` round 2) |
| tests/f04-e2e | 13 | 10 | No — single card |

Checked by script over every card in `todo/`, `in-progress/` and `review/` (100 with this plan and `p5-09`'s ten
`p6-f11-…` cards, at `e97d19c8`, 2026-12-29), counting a parent path and its child as one module and any `depends_on` chain as ordering: no unordered
pair with a `p6-` card, no cycle, no dependency missing from the board. The remaining pairs are among factory and
planning cards (Risk 11). The script's method is in the card's Pre-flight. Cards 04-11 call `layout`, `content-policy`,
`ai-text`, `book-model` and `db`, and 05 calls `content-policy`, `validator`, `render` and `library`, editing none of them.

## Feature criteria covered

| AC | Card | Notes |
|---|---|---|
| AC1 | f03-11 (free checks then the judge before the save) | 05 passes `ctx`; 13 AC1 runs it end to end |
| AC2, AC3, AC4, AC5 | later | rewrite, fix, own edit, check with AI: F7's and F10's plans (map §Core-first `validator`: "F7: judging only a rewritten part"); their spec edits made here (f1.m3, f1.f1.m2, D1/D4/D5 notes) |
| AC6, AC7 | later | free previews: the later previews plan (map §Core-first `orders`, `generation`) |
| AC8, AC9, AC10 | 06 (named results; D6) | schema-level counts and section order are `book-model.validate`'s (f03-06 AC1); 06 reports each under its own name |
| AC9a | f03-06 AC4, f03-10 AC3 | added by this card (known-issues-f04 m3); no card counts T (feature-03 D7) |
| AC11 | 08 (limits per pair; none → not checked) | limits come from 10's run (Risk 5) |
| AC12, AC26 | 04 (check), 05 (put in), 01 (wording) | D2, D7 |
| AC13 | f03-06 AC2 (screen PDF) | print interior, EPUBs: feature 08's later slice |
| AC14 | 09 (screen PDF; a fake's bytes `not-checked`, Risk 12) | print and EPUB pages later with their files; D10 in 07 AC3 |
| AC15 | 11 (English, Hindi: the theme fonts' glyphs, plus never-shown classes) | the other seven with their launch (feature 12) |
| AC16, AC17 | f03-07 | 13 AC2 checks the kinds reach the page |
| AC18, AC19 | f03-10, f03-11 | 05 AC3 re-fits after the page, 05 AC5 rebuilds a failing page, 07 AC3 ends the attempt on a template failure |
| AC20, AC21 | f03-11, f03-12 | 06 AC4: a throwing check makes the call `unavailable` |
| AC22 | 07 AC3 (the failed attempt's record), f03-11 AC5 (nothing in the library) | |
| AC23, AC24 | 05 (page), 12 (told why), 13 | AC24's "the version tells": the book page A12 is `p5-06`'s (Risk 6) |
| AC25 | 05 AC4 (no page, finding kept), 07 (in the record) | the admin's findings list (B19): feature 11's later slice (Risk 6) |
| AC27 | later | only version 1 exists in the core; once later versions exist, `library.addVersion`'s rule 6 and `disclaimerOf` (`p5-06`, F7) keep the page |
| AC28 | 07 (record), 12 (progress page) | "in the library": the book page A12, `p5-06` (Risk 6) |
| AC29 | later | the admin's book view (B15): feature 11's later slice (`p5-09` plans prices, refunds, the order view) |
| AC30 | 10 (the runner and its record) | the run for English and Hindi is the owner's spend before launch (Risk 5) |
| card AC1: judge ≠ writer | f03-07 AC2 (`judge` its own routing purpose) | a different model is part of ADR 0004's bar before any paying tier (Risk 9) |

## Known-issues accounting

`find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` re-run 2026-12-29: 18 lists, as seeded;
`known-issues-rule.sh` passes. Modules scheduled: `content-policy`, `layout`, `validator`, `generation`, `languages`,
`orders`, `notifications`, `ui-kit`, `app` (and `package.json`, two test suites). Step 3 applied literally.

| List | Loaded (step 4) |
|---|---|
| specs/features/known-issues-f04.md | whole (the feature planned) |
| specs/known-issues-spec.md | whole (header: read at every Phase 5 planning card) |
| adr/known-issues-adr.md | whole (§1-§6: each tagged `validator` or `generation`) |
| prototypes/ai-cost/known-issues-ai-cost.md | whole (header: when the generation module is planned) |
| specs/features/known-issues-f03.md | whole (header names `generation`) |
| specs/features/known-issues-f02.md | whole (header names `order`, so `orders`; §2, §4 tagged `orders`) |
| specs/features/known-issues-f12.md | whole (header names `languages`) |
| architecture/known-issues-architecture.md | §5, §7 (tagged none, INDEX names no module), §6 (`layout`); §1-§4, §8 skipped: names only features and modules this plan does not touch (`billing`, `metering`, `catalog`) |
| specs/features/known-issues-f01.md | §4 (`app`), §5 (`app`, `orders`); §1-§3 skipped: names only features and modules this plan does not touch (feature 01) |
| specs/features/known-issues-f09.md | §4 (`orders`, `notifications`), §5 (`languages`, `app`); §1-§3 skipped: names only features and modules this plan does not touch (feature 09) |
| prototypes/print-files/…, prototypes/renderer-bench/… | skipped: names only features and modules this plan does not touch (`prototypes/print-files`, `render`) |
| specs/features/known-issues-f05, f06, f07, f08, f10, f11 | skipped: names only features and modules this plan does not touch (headers: book types, images, editor, `library`, fixes, admin; no tag) |

| Entry | Becomes |
|---|---|
| f04 f1.f1.m1 | spec edit: Q2, D3 and A8 say D5 limits "the paid book" to the order's version |
| f04 f1.m1 / f1.m3 / f1.f1.m2 | spec edits: AC15 names its exception to feature-12 AC21 / AC4 adds the unshowable character / AC19 names the one-chapter fix |
| f04 m1 / m2 | spec edits D6 / D7 (owner-delegated); criteria 06 AC2 / 04 AC3, 05 AC2, 03 AC3 (G2) |
| f04 m3 | spec edit AC9a; carried by f03-06 AC4, f03-10 AC3 |
| f04 §p5-03 round 1 f4-f13 | filed by this card's round 1 review (Mediums and Lows, `review-loop.md` §Follow-up cards), not fixed here; loaded by the cards their tags name: 03, 04, 06, 08-11 (whole), 05, 07, 12 (the section), and f03-06 (finding 6, a coordinator-delegated loading edit) |
| f04 §p5-03 round 2 f3-f6 | filed by this card's round 2 review (Mediums and Lows), not fixed here; loaded by 03, 04, 06, 08-11 (whole), 02, 05, 07, 12 (the section); Highs 1-2 went to the fix cards `p5-03-plan-f04-validator.f1-…`, `.f2-…` |
| f04 §.f1-suite-walk-upstream-only round 1 f1-f2 | filed by that fix card's review (Lows), not fixed there; loaded by 03, 04, 06, 08-11 (whole) and 12 (the section) |
| f04 §.f2-never-shown-not-pictographic round 1 f4-f5 | fixed by that card's round 1 fix: plan `badChars` rule (a), 11 AC2, AC5; kept in the list as the record |
| f04 f1.m2, m5 / m4 | dropped: rewrite and fix rules (F7, F10) / previews: outside the core; those plans load this list (they schedule `validator`) |
| spec p2-20.m2 / p2-20.m3 | spec edits: AC13 counts the print interior PDF / dated X5, X11 notes on D1, D4, D5 |
| spec p2-15.m2 (feature-04 D4's F5, N5's X11 link), p2-15.m5 | dropped: SPEC, ANSWERS and SIGN-OFF bookkeeping outside this card's modules; listed for the coordinator (Risk 8) |
| spec p2-15.m1, m3, m6; p2-20.m1, m4-m12; owner-answers.m1 | dropped: SPEC, SIGN-OFF, GLOSSARY, features 05-12 or done cards, outside this card's modules (m9 resolved) |
| adr §1 f3 | carried by f03-04 AC3, f03-10 AC1; §1 f4, f5, f6: dropped (local timing, ADR structure, a map pointer) |
| adr §2 f1, f2 | dropped: the production marker is `p4-07`'s; a stored mark is read only by `edits` (check with AI, F7); for the order, marks come from `make` (f03-10 AC1) |
| adr §3 f3-f9, r2 f2; §5 f1-f6 | dropped: queues, retention, host and closure; no card here changes a queue or the attempt loop (f03-12, f02-07 carry them) |
| adr §4 r1 f3 / r1 f4 / r2 f3 | carried by f02-02 AC5 (strict-mode schemas; 10 reuses the adapter) / f03-07 AC3 / f03-07 AC1 |
| adr §4 r1 f2, f5-f11; r2 f2, f4-f6; fix f1 | dropped: ADR structure, the bar's evidence, costs and N7 sample; no card opens a paying tier (Risk 9) |
| adr §6 f3 | criterion: 09 AC1 (expected values from `layout.compose`, the map's "template values, N5"); f03-05 AC1, f03-06 AC3 carry `overflows` |
| adr §6 f2, f4-f7; r2 f1, f2 | dropped: rejected alternatives, ADR structure, compile counts, a hash, the wrap cover (later); r2 f1 carried by f03-04 AC2 |
| arch §6 f1 | criterion: 05 AC3 (re-fit after the page, within f03-10's 6-render stop) |
| arch §5 f2-f9, §6 f2, §7 f1-f2 | dropped: gate-packet wording the owner answered (f3 honoured: every list found); a count; a done card's check |
| ai-cost f1-f4 | dropped: README wording; 10's estimate uses `cost-model.md`, not these lines |
| f03 Medium and Low (15 entries) | dropped: feature 03's, settled by `p5-02` (its spec edits) |
| f03 §4 f6 | dropped here: f03-07's `judge` signature; Risk 8 asks the coordinator for its `marks` argument |
| f03 §4 f9 | criterion: 01 AC2 (`at` is an ISO 8601 string, as `Profile.orderedAt`) |
| f03 §4 f4, f5, f7, f8; §5 f3-f7; §8 f2, f4-f6 | dropped: adapters, fixtures, files and records of f03 cards; nothing here writes files or timers |
| f03 §6 f3 | spec edit AC9a (no check counts T); §6 f2, f4; §7 f1-f3: dropped (cost, `p4-09`, p5-04's K per type, a record gap) |
| f02 m1, m2, m4, m7, m8 / m3, m6 / m5 / m9 | dropped: previews, credits / done by `p5-01` / feature 02's template / carried by f03-03 AC1 |
| f02 §4 f4, f5 | applied: no card here depends on a planning card; 03 writes its tests after 01 and f03-12 exist, to §Validator interface |
| f02 §4 f6, f7; r2 f1 | dropped: settled on `p5-01`; feature 02's cards |
| f01 §4 f4-f6; §5 f3-f6 | dropped: `accounts` queues, records and loads of feature 01's cards |
| f09 §4 f2-f10; §5 f11-f15 | dropped: `billing`, `catalog` and their alerts; lessons kept: 12 depends on `notifications` existing (f5), no card adds a start-up refusal (f13) |
| f12 m5 | criterion for generated text: 11 AC1 (a code point no theme font maps fails, whatever its script) and AC2 (any symbol, digit or punctuation a theme font maps passes); which characters an edit may hold (feature-12 AC23) and which script running text may use (AC22: Tamil in a Hindi book, Devanagari in an English book) stay `p5-08`'s, its `language` check (`p6-f12-02`, f12 plan Risk 1) |
| f12 m4, m6, m10, m11 | dropped: AI-written digits, shaping, set-apart English are feature 12's spec (`p5-08`); shaping cannot be read from text |
| f12 m7, m8, m9, m12, m13 | dropped: not a validator rule, or not in the core (Marathi, Urdu) |

## Cards produced

- `board/todo/p6-f04-01-dated-disclaimer-wording.md` · `p6-f04-02-disclaimer-page-drawn.md` · `p6-f04-03-disclaimer-tests.md`
- `board/todo/p6-f04-04-disclaimer-check.md` · `p6-f04-05-disclaimer-page-added.md` · `p6-f04-06-named-content-checks.md`
- `board/todo/p6-f04-07-version-validation-record.md` · `p6-f04-08-readability-check.md` · `p6-f04-09-template-check.md`
- `board/todo/p6-f04-10-readability-calibration.md` · `p6-f04-11-characters-show.md` · `p6-f04-12-passed-and-disclaimer-shown.md` · `p6-f04-13-validator-e2e.md`

## Risks and open questions

Each choice is owner-delegated 2026-12-28: recommended option (the owner's standing instruction), options weighed.

| # | Risk or choice | Affects | Mitigation / who decides |
|---|---|---|---|
| 1 | **Who draws the disclaimer page** (feature-05 AC8 is `layout`'s; `p5-04` plans `layout` now). (a) 02 draws it in the Course template, `p5-04` adds it to the other three — **recommended**: 05 and 13 can be tested; (b) leave it all to `p5-04` — 05 would depend on a card that does not exist (f02 KI §4 f4); (c) generation renders it itself — `layout` owns templates (map) | 02, 05 | owner-delegated: (a). **Coordinator:** order `p5-04`'s `layout` cards against 02 by `depends_on`, and drop any duplicate Course disclaimer card |
| 2 | **Other plans on `validator`, `languages`**: `p5-04` may add free checks for its types; `p5-08` adds the other languages' characters and readability | 04-11 | **Coordinator / those planners:** their `validator` cards depend on 11, their `languages` cards on 12 |
| 3 | **Template values** (AC14). (a) 09 reads them from `layout.compose`'s `RenderInput` — **recommended**: no `layout` change, the map's "template values" call; (b) a new `layout.templateValues` — edits `layout` while `p5-04` holds it; (c) read the theme files — breaks rule 2 | 09 | owner-delegated: (a) |
| 4 | **Characters** (AC15; round 1, High 3: a script whitelist refused ₹, %, ×, °, ±, so a personal-finance book failed all 4 attempts). What shows: (a) a whitelist per language, ₹ % × ° ± added — the next symbol a book uses fails again; (b) the theme fonts' glyphs alone — a Devanagari title in a Tamil book would pass wherever a theme font draws Devanagari, against f12 m5; (c) read missing glyphs from the PDF — depends on the renderer's internals and needs a real render; (d) the fonts decide, plus classes refused whatever the fonts draw — each class tried held characters that show: `Extended_Pictographic` refused © ® ™ ↔ ✔ ▶ ♥ ☎ (round 2, High 2); `Emoji_Presentation` refused ♈-♓ ⭐ ➕ ☕ ⌛; "a character before U+FE0F" refused ♥ in ♥️; "U+200D not between letters" refused क्‍ at a word's end and Malayalam chillus (`.f2-…` round 1, Highs 1-3); (e) **recommended**: one rule for every code point — a `Default_Ignorable_Code_Point` never fails and needs no glyph (the shaper hides it), any other fails only when no theme font maps it, and the failure names that code point. Emoji fail because the theme has no colour emoji font (ADR 0003 D3), so feature-12 AC23 holds; which script a language's running text may use is feature 12's (AC22, AC23 for edits, f12 m5: `p5-08`), its `language` free check (`p6-f12-02`, f12 plan Risk 1), not a character that cannot show. That Typst's shaper hides U+FE0F and the joiners is `UNVERIFIED`: `p6-f12-04` AC2-AC3 check it on a real render (f12 plan Risk 5; 11 AC5 narrowed to its own rule by `p5-10`). English and Hindi here, `p5-08` the other seven. That today's theme fonts map ₹ and the other symbols is `UNVERIFIED` (macOS fonts until Phase 4, ADR 0003 E24); 11 AC2 reports a gap | 11 | owner-delegated 2026-12-28: recommended option (e). **Coordinator:** the production fonts (Phase 4) must draw ₹ % × ° ± for every book language: a `layout` font test for `p5-04` / `p5-08` |
| 5 | **The calibration run** (AC30): 8 pairs (4 levels × en, hi), 10 to 40 chapters each, ≈ ₹116-464 at peak `UNVERIFIED` (cost-model's ₹0.6 en, ₹2.3 hi a chapter); DeepSeek balance $0.43. (a) build and test 10 on fakes; the run is the owner's spend before launch, until then AI judge only (AC30's fallback) — **recommended**; (b) run now — the balance stops it partway; (c) no calibration — AC11 never checks | 08, 10 | owner-delegated: (a). **Coordinator:** HANDOFF "Owner, not blocking": `npm run calibrate:readability … --spend` per pair when spend is allowed |
| 6 | **Screens other plans build**: A12 book page (AC24's "the version tells", AC28's "in the library") → `p5-06`, reading 07's record; B20 disclaimer wording (calls 01's `setDisclaimer`) → feature 11 later (`p5-09` plan Risk 14 leaves it later; until then the wording is 01's seed data); B19 findings (AC25) and B15 record (AC29) → feature 11 later | 07, 12 | **Coordinator:** `p5-06`'s book page depends on 07; feature 11's B20 card on 01 |
| 7 | **A ticked order fails every attempt until 05 is done** (schema `DisclaimerMatchesOrder` requires its page; f03-06 AC1 fails it). Nothing ships before the core is built | f03-16 | **Coordinator:** keep f03-16's orders unticked, or add 05 to its `depends_on` |
| 8 | **Edits outside this card's modules, for the coordinator**: module-map rows — `validator` (`freeChecks` 4th argument and `results`, `calibrate`, owns `validator_calibrations`), `content-policy` (`disclaimer`, `setDisclaimer` as §Validator interface), `languages` (`badChars(text, covers)` as §Validator interface, replacing `badChars(text, lang)`; its row's "allowed characters" reads "which characters show, by the fonts"), `notifications` (kind `disclaimer-added`); `account-deletion.md` rows for `validator_calibrations` and `policy_disclaimers` (no user data, kept); f03 plan §Generation interface's `freeChecks` row points here, and its `judge` row gains `marks: {[placeRef]: {standIn}}` (f03 KI §4 f6), with f03-07 and f03-11 loading §Validator interface; SIGN-OFF's delegated list gets f04 D6-D10; `specs/INDEX.md` row 04 (258 → 273 lines); ANSWERS / SPEC for spec p2-15.m2 (D4's F5, N5's X11) and SIGN-OFF X11 (p2-15.m5); feature-12 AC21 and AC23 to mirror f04 AC15 and AC4 (`p5-08`); HANDOFF owner items: approve the six drafted wordings, Hindi native reader on the Hindi ones | map, specs | coordinator |
| 9 | **Judge independence** (ADR 0004 D6): locally the judge is DeepSeek, as the writer; no card opens a paying tier, whose bar needs a different model | f03-07 | the bar stays a named gate before any paying tier |
| 10 | **Critical path**: `validator` cards run one at a time (04 → 11; 09 also waits for 05, 07 for 09, 11 for 07: a card that runs earlier cards' tests depends on each of them, fix card `.f1-suite-walk-upstream-only`), and 11, 12 wait for f11-09 because `languages` and `src/app` run in one chain (`p5-09`'s `p6-f11-01` … `-09` came in while this plan was written, after f09-10) | 11-13 | as written; 05 runs beside 06 and 08, 07 beside 10. **Coordinator:** if `p5-09`'s review renames or reorders f11-09, carry the id into 11's `depends_on` |
| 11 | The exclusivity script also reports pairs among open factory and planning cards (`p0f-…` with each other and `p0f-55…m1` with `p5-03`, `p5-04`, `p5-06`, `p5-08`, `p5-09`: 10 pairs), none with a `p6-` card | p0f, p5 | coordinator |
| 12 | **`template` on the fakes** (round 1, High 1): from 05 on, `generation` hands `render`'s bytes to `freeChecks`, and f03-08's suite and G2 render through a fake. (a) **recommended**: `template` checks only a PDF that holds text; no file, bytes that are not a PDF, or a PDF with no text are `not-checked` (never `failed` or `unavailable`), so every fake's bytes pass through and 09 AC5 runs every earlier suite unchanged; a real Typst render always holds text, and a broken one fails `render`'s page count first (f03-05); (b) a fake declares itself (`standIn` on `render`'s result) — changes f03-08's fake, an earlier card's test; (c) 09 adds a fake-aware path in `generation` — a second module for 09, and test code in the product. Walk: f03-08 suite and G2 at 09, 07, 10, 11, 12 (each reaches f03-12 and 05 through `depends_on`, checked by the closure script of `.f1-suite-walk-upstream-only`) → `template` `not-checked`, delivery cases unchanged; 13's record shows it `not-checked` beside `readability` | 09, 07, 13 | owner-delegated 2026-12-29: recommended option (a). **Coordinator:** if `p6-f03-08`'s render fake returns a PDF with text that is not a render of the content (it is unwritten), 09 AC5 fails: f03-08's fake should return non-PDF or text-free bytes |
| 13 | **Criteria on later checks** (round 1, High 2): 07 AC4 tested `readability` and `template` rows, and 05 AC5 a `page:<n>` failure, before 08 and 09 built them. (a) **recommended**: 07 depends on 09 (phase 7, beside 10) and takes the `page:<n>` clause as AC3; 05 AC5 keeps only the page rebuild — ids kept, `p5-04`'s f05-09 (→ 07) and f05-04 (→ 12) only start later; (b) move the clauses to 08 and 09 — puts `generation` on two `validator` cards; (c) a generic "unknown `partRef` ends the attempt" in 05 — no real input triggers it before 09 | 05, 07, 12, f05-09 | owner-delegated 2026-12-29: recommended option (a) |
