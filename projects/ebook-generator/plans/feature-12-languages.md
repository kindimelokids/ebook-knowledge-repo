# Plan — feature-12-languages (core-first slice: English and Hindi)

## INDEX
1. [Phase table](#phase-table) — the plan: which card, when, on which modules
2. [Languages interface](#languages-interface) — the calls, route, cookie, check and rules these cards build to
3. [Module exclusivity map](#module-exclusivity-map) — the collision check, against every open card
4. [Feature criteria covered](#feature-criteria-covered) — every AC of the feature file: a card, an earlier plan's card, a gate step, or later with its carrier
5. [Known-issues accounting](#known-issues-accounting) — every list found, and every entry loaded
6. [Cards produced](#cards-produced)
7. [Risks and open questions](#risks-and-open-questions) — owner-delegated choices, costs, the native reader, edits for the coordinator

Source spec: `specs/features/feature-12-languages.md` (AC1, AC9, AC18, AC20-AC24, AC27, out of scope, Open questions row 7 and
trace rows edited by this card: §Known-issues accounting)
Planned: 2026-12-29 by s-Prashants-MacBook-Pro-29c28627 (card `p5-08-plan-f12-languages`)
Slice: core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and Hindi), local stand-ins only
(2026-12-28): text AI by setting (a fake in tests), placeholder pictures, the fake payment provider, email to the local log,
real Typst where a PDF's text is read. Offered languages: English and Hindi (`p6-f02-01` AC1; f02 plan Risk 13).
Module keys as `plans/feature-02-order.md`: `m/<name>` = `ebook-app/src/modules/<name>`; `src/app` = route files; `src/worker` = the
worker entry and subscriptions (`p5-generation-interface-decisions` D1); `package.json` = `ebook-app/package.json`; `tests/<suite>` = `ebook-app/tests/<suite>`.
Ids short: `05` = `p6-f12-05-…`, `f08-10` = `p6-f08-10-…`. Much of feature 12's core is already carried by earlier plans'
cards (every screen's words through `languages`, Hindi layout, the validator's characters and readability): this plan
adds what none of them carries and names the rest in §Feature criteria covered.

## Phase table

All `repo: ebook-app`, `phase: 6`. Reviews (HANDOFF §Decisions 2026-12-27, 2026-12-28): `reviewer-code` at Opus 5.5 `high`
for every card (none is payment, refund, deletion or page-fit code); authors Sonnet 5.5 `medium`.

| Phase | Card id | Behaviour (one line) | Agent (author effort) | Modules touched | Depends on | Files to load (beyond the agent file) |
|---|---|---|---|---|---|---|
| 1 | p6-f12-01-language-check-tests | Failing tests: which sentences of generated text are in another script than the book's, and what counts as set apart | test-writer (medium) | tests/f12-language | f04-11 | f12 AC22, AC22a, AC15; §Languages interface `language`; f04 §Validator interface; schema `BookContent` |
| 1 | p6-f12-03-writer-keeps-the-book-language | The book is written in its book language whatever the topic's, with terms in its script and 0-9 digits | implementer (medium) | m/writer | f05-05 | f12 AC9, AC13, AC15; §Languages interface writer rules; ADR 0004; f03-01, f05-01/03/05 AC |
| 1 | p6-f12-04-theme-fonts-draw-every-character | Every theme's fonts draw English, Hindi and ₹ % × ° ±; Devanagari conjuncts join on a real render; bidi controls never reorder a page | implementer (medium) | m/layout, tests/f12-fonts, package.json | f05-07 | f12 AC18, AC19; ADR 0003 D2, D3, D6; f04 §Validator interface (`badChars`, `characters`); KI f04 §8 |
| 1 | p6-f12-05-public-pages-in-my-language | A visitor's public pages are in their browser's language or the one they pick, carried into sign-up | implementer (medium) | src/app, m/languages, m/ui-kit, m/accounts, m/orders, m/catalog | f08-07 | f12 AC1-AC3; A01, A02, A03; f01 plan §Accounts interface; f02-01, f01-06 AC |
| 2 | p6-f12-02-book-text-in-its-language | Fail a part whose running text holds a whole sentence in another script than the book's, unless set apart | implementer (medium) | m/validator | 01, f04-13 | f12 AC22, AC22a; §Languages interface `language`; f04 §Validator interface; 01's tests |
| 2 | p6-f12-06-change-app-language | A signed-in user changes the app language; every screen and message after is in it, books unchanged | implementer (medium) | src/app, m/accounts, m/languages, m/ui-kit | 05 | f12 AC4, AC6; A05; f01 plan §Accounts interface; f03-09 AC |
| 3 | p6-f12-07-titles-in-their-own-script | A Hindi title shows in Devanagari in an English app, on screens and in emails, and the other way round | implementer (medium) | src/app, m/ui-kit, m/messaging | 06 | f12 AC7; design tokens §Fonts; ADR 0008 D2 |
| 4 | p6-f12-08-every-word-in-english-and-hindi | Every screen, email and notice has its words in English and Hindi, none missing or in the other language; the Hindi reader's sheet | implementer (medium) | m/languages, src/app, tests/f12-catalogue, package.json | 07, 04 | f12 AC5, AC6, AC9, AC26a, AC27; ADR 0008 D2 |
| 5 | p6-f12-09-hindi-end-to-end | End to end in Hindi on the stand-ins: visitor to signed-in buyer to delivered Hindi PDF; language switch; earlier e2e suites unchanged | e2e-tester (medium) | tests/f12-e2e | 08, 02, 03, f08-11, f09-11 | f12 §AC; SPEC F12, N3 |

Test-first pair: 01 → 02 (its group G1, passed only by 02, and needing only 02's code and earlier cards'). Every other
implementer card writes its own failing tests first. No card adds a start-up refusal (f09 KI §5 finding 13).

## Languages interface

This plan's shapes (map §Modules names `LANGS`, `dir`, `badChars`, `t`, `sms`, `setAppLanguage`; Risk 17 asks the coordinator
to copy these rows into the map). `Lang` is `'en' | 'hi'` in the core: the codes `languages` marks offered.

| Call, route, rule | Shape and rule |
|---|---|
| `languages.pickLang({account?, chosen?, accept?}) → Lang` (05) | The first of: `account` if offered; `chosen` (the `lang` cookie's value) if offered; the first tag of `accept` (an `Accept-Language` header, by `q` from high to low, ties in written order, a tag matched by its primary subtag, `hi-IN` → `hi`) that is offered; else `'en'`. Every page's language is `pickLang({account: session?.lang, chosen: <cookie lang>, accept: <header>})`; `<html lang>` is it. `p6-f02-01` AC4's rule is the case with no `chosen` |
| cookie `lang` (05) | `lang=<code>; Path=/; Max-Age=31536000; SameSite=Lax; HttpOnly`; set only by `POST /api/lang` |
| `POST /api/lang` `{lang, back}` (05, 06) | a plain form post (no client code): `303` with `Location` = `back` when it is a same-site path, else `/`, and the cookie (round 1 finding 13); `400 {error: 'not-offered'}` and no cookie for any other code. From 06 on, with a session, it also calls `accounts.setAppLanguage(userId, lang)` in the same request |
| switcher (05) | a `ui-kit` control in the header of every public page (A01 `#s-loading`): lists each offered language in its own name (English, हिन्दी) and posts `/api/lang`; A02's and A03's picker (`p6-f01-06` AC1) posts the same route |
| `accounts.setAppLanguage(userId, lang) → {lang} \| {error: 'not-offered'}` (06) | writes the language column of `accounts_users` (`p6-f01-02` AC5); `session` and `profile` return it from the next call; no other table changes |
| `language` free check (02) | `validator.freeChecks` (f04 §Validator interface) gains check `language`: one `results` row per call. The rule (Risk 21; node checks in the card's Pre-flight): **(0) Elements.** Judged, the prose Texts only: each item of a `Paragraphs` (course `sections[].paragraphs` and `summary`; how-to `achieve`, `steps[].text`, `check`; `backCover.description`), course `intro`, a `kind: 'paragraph'` block's `text`, picture `pages[].text`, `Tip.text`, `Callout.text`, `Mcq.question` and `explanation`, `Qna.question` and `modelAnswer`, `Worksheet.instructions`. Never judged: `profile`, `cover`, `copyrightPage`, `disclaimerPage`, every title and heading, every `Lines` item (lists, `needs`, `mistakes`) and `checklist` item, table `columns` and `rows`, `Mcq.options`, worksheet item `label` and `options`, `Figure.caption`. **(1) Masking**, one left-to-right scan over the Text's code points with a stack. Pairs `(` `)`, `[` `]`, `“` `”`, `‘` `’`, `«` `»`: an opener is pushed (`‘` only at the start or after whitespace or an opening mark); a closer closes the nearest matching opener on the stack, dropping any opener above it, and the closed span, its marks included, is masked; a closer with no matching opener is literal (a lone `’` is an apostrophe). A straight `"` *can close* when it has a code point before it that is not whitespace and is followed by the end, whitespace, or one of `. , ; : ! ? । ॥ ) ] ” ’ » "`; it *can open* when it is at the start or after whitespace or one of `( [ “ ‘ « "`, and is followed by a code point that is not whitespace. If a straight `"` is open on the stack and this one can close, it closes it; else if none is open and it can open, it is pushed; else it is literal (an inch mark, a stray or an inner quote: straight quotes never nest). Openers left at the end mask nothing. Masking replaces each code point of a closed span with a space, so offsets are the original Text's. **(2) Sentences**: a sentence ends after a run of `.` `?` `!` `।` `॥` `…`, with or without a space after, unless the next code point is a digit (`3.14`); only sentences that end so are judged, and an unterminated tail is not. **(3) Counting words**: split the sentence at whitespace and strip each token's leading and trailing code points that are not `\p{L}`, `\p{M}` or `\p{Nd}`. A token counts only if it is letters and marks (joined at most by `'`, `’` or `-`), has 2 or more letters, does not directly follow a token that is a number (a unit: `10 kg`), and, in a script with case, has a lowercase letter (not an acronym) and is not capitalised unless it is the sentence's first counting word (not a name). Its script is the Unicode `Script` (ISO 15924) of its first letter. Single letters, digits, symbols and punctuation never count. **(4) Foreign**: a sentence with any letter of `content.profile.language.script` outside masked spans passes; otherwise it is foreign when 3 or more counting words share one script other than the book's. Each part with a foreign sentence fails: `{partRef, check: 'language', detail: {sentences: [{path, index, length, script, text}]}}` (`path` the Text's JSON Pointer within the part; `index` the code-point offset in the original Text of the sentence's first code point that is not whitespace, `length` in code points, `text` that slice of the original). `generation` regenerates such a part as any free-check failure (f03-11, f03-12; no `generation` change) |
| writer rules (03) | (a) every outline and part prompt, for all four types, names `spec.profile.language` (code and English name) as the language to write in, whatever the topic's script; (b) for `hi`, it asks each technical term in Devanagari with its English form after it in brackets in English letters, and code, commands, formulas, titles and English shown as subject matter inside “ ” (U+201C, U+201D: never straight quotes, which code holds) or in a table (02's set apart); for `en` neither line is added; (c) after the answer passes the schema check, every decimal digit (`\p{Nd}`) outside 0-9 in a Text the AI wrote becomes the 0-9 digit of the same value; `profile` is never changed |
| `layout.compose` text rule (04) | before any text enters the `RenderInput`, drop U+202A-U+202E and U+2066-U+2069 (embeddings, overrides, isolates); keep U+200E, U+200F, U+061C (marks Urdu needs); drop any other default-ignorable code point that 04's real render shows drawn as `.notdef`. Visible characters are never changed |
| font samples (04) | `tests/f12-fonts/samples/<code>.txt`, one per offered language: `en` U+0020-U+007E; `hi` U+0901-U+0903, U+0905-U+0939, U+093C-U+094D, U+0950, U+0958-U+0970; both add U+00A9, U+00B0, U+00B1, U+00D7, U+2013, U+2014, U+2018, U+2019, U+201C, U+201D, U+2022, U+2026, U+20B9. A language offered with no sample fails the test, so each later launch adds its script |
| `npm run strings:export -- --lang <code>` (08) | CSV on standard output, header `key,en,<code>,used_in`, one row per catalogue key; `used_in` = the route paths and email or notice kinds whose code names the key. A file inside `m/languages` run directly: no database, no adapter, no `src/app` entry (f04 KI §4 finding 9) |

## Module exclusivity map

| Module key | Cards that touch it | Phases | Collision? |
|---|---|---|---|
| tests/f12-language, tests/f12-catalogue, tests/f12-e2e | 01; 08; 09 | 1; 4; 5 | No — one card each |
| m/validator | f03-06, f03-07, f04-04, -06, -08, -09, -10, -11, 02 | —, 2 | No — 02 → f04-13 → f04-11, the chain's tail (f04-11 → f04-12) (`p5-reorder-milestones-b-to-e`) |
| m/writer | f03-01, f05-01, -03, -05, 03 | —, 1 | No — 03 → f05-05, the tail |
| m/layout | f03-04, f04-02, f05-02, -04, -06, -07, 04 | —, 1 | No — 04 → f05-07, the tail |
| package.json | f02-01, -02, -07, f03-03, f01-02, f04-09, -10, 04, f04-11, 08 | —, 1, 4 | No — 04 → f05-07 → … → f05-04 → f04-10 (→ f04-09 → … → f01-02); f04-11 → 04; 08 → 07 → … → f04-11 (`p5-reorder-milestones-b-to-e`) |
| tests/f12-fonts | 04 | 1 | No — single card |
| src/app, m/languages, m/ui-kit, m/accounts, m/orders, m/catalog, m/messaging | open f01, f02, f03, f04, f05, f09 cards, f11-01 … -08, f08-04 … -07; 05, 06, 07, 08; then f11-09, f08-09, f08-10 | —, 1-4, — | No — 05 → f08-07, the tail of every one of them before it; 06 → 05, 07 → 06, 08 → 07; f11-09 → 08, and f08-09, f08-10 after it (`p5-reorder-milestones-b-to-e`) |

Checked by script over every card in `todo/`, `in-progress/` and `review/` (126 with these 9, on 2026-12-29 after `p5-06` closed), counting a parent path and its
child as one module and a `depends_on` chain as ordering: no unordered pair with a `p6-` card, no cycle, no dependency
missing from the board; 6 pairs remain among factory and planning cards (Risk 18). Method and run in the card's Pre-flight.
02 calls `book-model`; 03 calls `ai-text`; 04 calls `render` and `languages` from its tests; 06 is read by `notifications`;
08's tests call `notifications`, `messaging` and `content-policy`; none of them edits those modules.

## Feature criteria covered

| AC | Card | Notes |
|---|---|---|
| AC1, AC2 | 05 (AC1, AC2, AC4) | `p6-f02-01` AC4 and `p6-f01-06` AC1 carry the browser rule on their screens; 05 adds the choice and the switcher |
| AC3 | 05 AC3 | `p6-f01-06` AC2: a new account's language is the screen's |
| AC4 | 06 (AC1, AC3); 09 AC3 | |
| AC5 | 08 AC1, AC2; each screen card's "every word from `languages`" | the admin's screens (F11) included in 08's walk |
| AC6 | `p6-f03-09` AC1, AC4 (language read at sending); 06 AC2; 08 AC3 | |
| AC7 | 07; 09 AC3 | Urdu and Tamil titles: with those languages' launch |
| AC8, AC17 | later | Urdu: feature 12's Urdu launch, with its native reader (owner 2026-12-23) |
| AC9 | `p6-f02-08` AC3 (typed digits), 03 AC3 (AI digits), 08 AC4 (screens), 09 AC1 (book) | spec edit (card AC8) |
| AC10 | `p6-f09-08`; 09 AC3 | |
| AC11 | `p6-f02-01` AC1, `p6-f02-09` AC2, `p6-f02-12` AC1 | the other seven: each language's launch |
| AC12 | `p6-f02-06`, `p6-f02-09` AC3; 09 AC4 | |
| AC13 | 03 AC1; 02 catches a book written in another script; 09 AC1, AC4 | |
| AC14 | `p6-f03-04` AC2, AC5, `p6-f05-04`/`-06`/`-07` (Hindi screen PDF); 09 AC1 | print interior, wrap cover, EPUB: feature 08's later slice |
| AC15 | 03 AC2 | 02 passes the bracketed English term |
| AC16 | `p6-f08-05` (no language control); 09 AC3 | |
| AC18 | `p6-f04-11` (characters by the fonts); 04 (fonts, shaping, real render) | spec edit m6 |
| AC19 | `p6-f04-09`; `p6-f03-04` AC2 (Hindi face) | |
| AC20 | `p6-f03-10`, `p6-f05-09`; 09 AC1 | |
| AC21 | `p6-f04-11` with `p6-f03-11`, `-12` | spec edit (mirrors f04 AC15) |
| AC22, AC22a | 01, 02 | spec edits (Risks 1, 2, 21) |
| AC23, AC24 | later | the editor: feature 07's plan; the save rule is `badChars` (`p6-f04-11`), the warning 02's check (spec edits m5, m10) |
| AC25 | later | AI translation of the admin's wording: feature 11's wording card (B20), after this plan |
| AC26 | `p6-f04-01` (wording per language), `p6-f04-04`, `-05` | |
| AC26a | 08 AC5 (six wordings present); Phase 7 launch checklist (Risk 9) | |
| AC27 | 08 (complete, in its language); Phase 7 launch checklist: the Hindi native speaker (Risk 14) | |
| AC28 | later: Phase 7 launch checklist, owner spend | measured per book by `p6-f11-08`; cost-model C already over ₹10 at peak for a Hindi Basic course (Risk 15) |
| AC29 | `p6-f03-07` AC4 | |

## Known-issues accounting

`find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` re-run 2026-12-29: 18 lists, as seeded;
`known-issues-rule.sh` passes; f04 now has §8 (`.f2-…` round 2). Modules scheduled: `validator`, `writer`, `layout`,
`languages`, `ui-kit`, `accounts`, `orders`, `catalog`, `messaging`, `app`, `package.json`, four test suites. Step 3 literally.

| List | Loaded (step 4) |
|---|---|
| specs/features/known-issues-f12.md | whole (the feature planned; §p5-08-plan-f12-languages round 1 added by this card's round 2) |
| specs/known-issues-spec.md | whole (header: read at every Phase 5 planning card) |
| specs/features/known-issues-f04.md | whole (header names `validator`; §5-§8 tagged `languages`, `layout`) |
| specs/features/known-issues-f01.md | whole (header names `accounts`) |
| specs/features/known-issues-f02.md | whole (header names `order`, so `orders`) |
| specs/features/known-issues-f03.md | §4 (`app`, `validator`), §5 (`orders`, `catalog`), §6 (`validator`), §7 (`writer`); §1-§3, §8, §9 skipped: names only features and modules this plan does not touch (feature 03, `generation`, `jobs`) |
| specs/features/known-issues-f05.md | §4 (`writer`, `layout`, `orders`, `catalog`), §5 (`app`, `orders`, `catalog`), §6 (`orders`, `catalog`); §1-§3 skipped: names only features and modules this plan does not touch (feature 05, by its header) |
| specs/features/known-issues-f09.md | §4 (`catalog`, `orders`), §5 (`languages`, `app`); §1-§3 skipped: names only features and modules this plan does not touch (feature 09) |
| specs/features/known-issues-f11.md | §4 (`orders`, `accounts`, `languages`); §1-§3 skipped: names only features and modules this plan does not touch (feature 11, `admin`) |
| adr/known-issues-adr.md | §1, §2 (`validator`), §4 (`writer`, `validator`, `catalog`), §5 (`messaging`), §6 (`layout`, `validator`); §3 skipped: names only features and modules this plan does not touch (`jobs`, `generation`, `account-closure`, `render`) |
| architecture/known-issues-architecture.md | §3, §4 (INDEX names `catalog`), §5, §7 (tagged none, INDEX names no module), §6 (`layout`); §1, §2, §8 skipped: names only features and modules this plan does not touch (`billing`) |
| specs/features/known-issues-f08.md | §4 (`languages`, `orders`, `app`, `tests`; added 2026-12-29 by `p5-06`'s review while this plan was written, found by the re-run find); Medium, Low skipped: names only features and modules this plan does not touch (feature 08, print files) |
| known-issues-f06, f07, f10 | skipped: names only features and modules this plan does not touch (headers: images, editor, fixes; no tag) |
| prototypes/ai-cost/…, print-files/…, renderer-bench/… | skipped: names only features and modules this plan does not touch (header `generation`; tag `prototypes/print-files`; tag `render`) |

| Entry | Becomes |
|---|---|
| f12 m7 / m4 | spec edits AC1 / AC9 (card AC8, f02 plan Risk 14 (a)); carried by `p6-f02-01` AC4, `p6-f01-06` AC1, 05 AC4 / `p6-f02-08` AC3, 03 AC3 (AI digits, Risk 3) |
| f12 m5 / m6 | spec edit AC23 (Risk 8) / spec edit AC18 (Risk 7) and criterion 04 AC2 |
| f12 m8 / m9 / m10 / m11 / m13 | spec edits: out-of-scope line (Risk 10) / AC27 and Open questions row 7 / AC24 (Risk 2) / AC22a and criteria 01 AC1, 02 AC2 (Risk 2) / AC22a trace |
| f12 round 1 findings 8 / 9 / 13 | criterion 08 AC1 / claim corrected in 02's Goal and Risk 1 (F7's handling is feature 07's) / the `POST /api/lang` row and 05 AC2 |
| f12 round 1 findings 3, 6, 7, 12 | dropped for this plan, each with its owner in the list's status line: 3 the first English book showing Devanagari as subject (feature 12's later slice), 6 the Urdu launch, 7 feature 01's deletion slice, 12 the coordinator |
| f12 m12 | dropped: Urdu is not in the core; the Urdu launch's plan takes it, with Urdu's native reader (owner 2026-12-23) |
| f04 §8 finding 1 (bidi controls) | criterion 04 AC4 (Risk 4) |
| f04 §8 finding 2 (other-script letters; plan :166) | spec edit AC22 (Risk 1) and criteria 01 AC1, 02 AC3; the f04 plan's row :166, Risk 4 and cards `p6-f04-11` AC1, `p6-f04-13` AC4: coordinator (Risk 17) |
| f04 §8 finding 3 (AC5's real render) | criteria 04 AC2, AC3, through `render` from `tests/f12-fonts` (Risk 5); `p6-f04-11` AC5 narrowed to its own code: coordinator (Risks 5, 17) |
| f04 §8 finding 4 / finding 5 | applied: this accounting names f11 §4 / dropped: Hangul fillers and private-use code points have no source in English or Hindi text, AI or typed; revisit with the production fonts (Risk 13) |
| f04 §6 findings 1, 2 | applied: the closure check handles f10+ ids, ranges and continuation lists (Pre-flight); 02 AC5 runs f03-06's tests |
| f04 §4 finding 9 | applied: 08's export needs no entry file (§Languages interface) |
| f04 §4 findings 4, 5-8, 10-13; §5 findings 3-6; §7 findings 4, 5 | dropped: f04's cards, settled or filed by `p5-03`; §5 finding 5's lesson applied (04 and 09 say real Typst) |
| f04 f1.m1, f1.m3 | spec edits AC21, AC23 mirror feature-04 AC15, AC4 (f04 plan Risk 8) |
| f04 f1.f1.m1, f1.m2, m1-m5, f1.f1.m2 | dropped: feature-04 wording settled by `p5-03` |
| spec p2-20.m2 / p2-20.m6 | spec edits AC20 (print interior) / AC14 trace (feature-08 Q1) |
| spec p2-15.m1-m3, m5, m6; p2-20.m1, m3-m5, m7-m12; owner-answers.m1 | dropped: SPEC, SIGN-OFF, ANSWERS, GLOSSARY, other features' text or done cards, outside this card's modules |
| f01 m7 | carried by `p6-f01-06` AC2, `p6-f02-01` AC4 (the screen's language) |
| f01 m1-m6, m8-m14 | dropped: deletion, sign-up and wording rules of feature 01 (`p5-07`, the deletion slice); m9's glossary term is `p5-07` Risk 12's coordinator edit |
| f01 §4-§7 (16 entries) | dropped: `accounts.events` and `accounts.links` queues and f01 card files; 06 uses no queue; lesson of §6 finding 1 applied: 05's and 06's visitor cases run as `p6-f02-01` AC3's (Risk 19) |
| f02 m1-m9 (Medium, Low) | dropped: previews, credits, templates, feature 02's text (`p5-01` settled them) |
| f02 §4 findings 4, 5 / 6, 7; r2 f1 | applied: no card depends on a planning card; 01 writes to §Languages interface / dropped: f02's cards; r2 f1 done by `p6-f01-02` AC5 |
| f03 §4 findings 4-7, 9 / 8; §5 findings 3-7; §6 findings 2-4; §7 findings 1-3 | dropped: adapters, the fence's file and clocks, the judge's marks, `Profile`, times, image counts and prices, K per type (f03's, f02's, f05's cards; 05 reads no tier and puts no file) / applied: parent and child paths count as shared (Pre-flight) |
| f05 §4 findings 3-10; §5 findings 2-5; §6 findings 1-2 | dropped: f05's costs, cards and payment depth; §5 finding 4's lesson applied: every walk names only upstream suites (Pre-flight) |
| f09 §4 findings 2-10; §5 findings 11, 12, 14, 15 / 13 | dropped: `billing`, `catalog` and alert rules / applied: no card adds a start-up refusal |
| f11 §4 findings 1, 3-7 / 2 | dropped: admin refunds and its notice / applied: Risk 19 (a visitor in tests) |
| adr §1 f3-f6; §2 f1, f2 | dropped: image sizes, timing, ADR structure, stand-in marks; no card here makes or judges pictures |
| adr §4 r1 f2-f11; r2 f2-f6; fix f1 | dropped: ADR structure, schemas, the bar, prices; r1 f7's Hindi words per page is `p6-f03-10`'s fit on real pages; r2 f4 (N6 in nine languages) goes with each language's launch |
| adr §5 f1-f6 | dropped: `jobs` deletes, retention and the reinsert guard; 07 changes no queue |
| adr §6 f2-f7; r2 f1, f2 | dropped: rejected alternatives, ADR structure, compile counts, the hash, the wrap cover; r2 f1 carried by `p6-f03-04` AC2 (book language in `RenderInput`), which 04 builds on |
| arch §3 f2-f7; §4 f1-f3 | dropped: cost-model wording; Risk 15 quotes §3's C as a planning figure, not a floor (§4 f1) |
| arch §5 f2-f9; §6 f1, f2; §7 f1, f2 | dropped: gate-packet wording and counts, a done card's check; §6 f1 (fit beyond ±25%) is `p6-f03-10`'s, unchanged by 03 |
| f08 §4 finding 14 / finding 1 | criterion 09 AC5: `tests/f03-e2e` is re-run without `p6-f03-16` AC2's paid real-clock DeepSeek run / applied: this accounting names every tagged section (re-run find, Pre-flight) |
| f08 §4 findings 2-13 | dropped: remake rounds, version records, links, measurements and module-map deadlines of f08's cards; findings 4 and 5 are `p5-06`'s coordinator items; no f12 card reads `library`, `blob-store` or `images` |

## Cards produced

- `board/todo/p6-f12-01-language-check-tests.md` · `p6-f12-02-book-text-in-its-language.md` · `p6-f12-03-writer-keeps-the-book-language.md`
- `board/todo/p6-f12-04-theme-fonts-draw-every-character.md` · `p6-f12-05-public-pages-in-my-language.md` · `p6-f12-06-change-app-language.md`
- `board/todo/p6-f12-07-titles-in-their-own-script.md` · `p6-f12-08-every-word-in-english-and-hindi.md` · `p6-f12-09-hindi-end-to-end.md`

## Risks and open questions

Each choice is owner-delegated 2026-12-29: recommended option (the owner's standing instruction, autopilot), options weighed.

| # | Risk or choice | Affects | Mitigation / who decides |
|---|---|---|---|
| 1 | **Script per language in generated text** (f04 §8 finding 2: under `badChars`' one rule a Tamil letter in a Hindi book passes wherever a theme font draws Tamil, and the f04 plan's :166 still says 11 refuses it). (a) refuse letters by script — refuses characters that show, the class refusal the f04 reviews failed twice; (b) **recommended**: a sentence-level check on prose elements — its shape is Risk 21 — so AC22's English rule also covers another script in any book; single words, names, terms, formulas, code and lists pass; the profile, the cover and the disclaimer page are never judged (body Texts are, whoever wrote them: known-issues-f12 §round 1 finding 9); (c) AC22 as written plus the fonts — a Tamil paragraph in a Hindi book is delivered | 01, 02, AC22, AC24 | owner-delegated 2026-12-29: (b), spec edit AC22 |
| 2 | **What "set apart" is in schema 1.1** (AC22a; f12 m10, m11): schema 1.1 has no code or quotation block. (a) **recommended**: quotation marks (also inside a sentence), brackets and table cells; a block added later counts too; the writer is asked to put code, formulas, titles and English as subject inside “ ” (03 AC2); (b) add code and quotation blocks now — schema 1.2 across `book-model`, `writer`, `layout` and `book-schema.md`, inside `p5-04`'s chain; (c) only whole blocks — `कहिए: "How are you?"` fails and refunds after retries. A user's set-apart English is not warned either (m10) | 01, 02, 03 | owner-delegated: (a); **coordinator**: a code block for "Python in Hindi" books goes to the schema's next version (feature 07's plan) |
| 3 | **Digits the AI writes** (f12 m4, second half). (a) **recommended**: the writer turns every `\p{Nd}` digit into 0-9 after the schema check — no regeneration, no class refusal; (b) a free check fails them — up to 2 regenerations at ₹2.31 a Hindi Basic chapter (Risk 15); (c) `layout` converts at compose — would change digits a person typed (AC14) | 03 | owner-delegated: (a) |
| 4 | **Bidi controls** (f04 §8 finding 1: U+202A-U+202E, U+2066-U+2069 are default-ignorable, so `badChars` passes them, and one U+202E reverses a paragraph). (a) **recommended**: `compose` drops embeddings, overrides and isolates, keeps the marks U+200E, U+200F, U+061C — nothing refused, visible text unchanged; (b) `badChars` names them — a typed title with U+202E fails every attempt and refunds; (c) leave them | 04 | owner-delegated: (a) |
| 5 | **Where the real render is proved** (f04 §8 finding 3: `validator` may not call `render`). (a) **recommended**: 04's suite composes and renders through `render` with the pinned Typst (`p6-f03-05`), reads the PDF, and `compose` drops any default-ignorable drawn as `.notdef`, so 04 cannot close with a box drawn; (b) `p6-f04-11`'s tests spawn Typst — engine strings in `validator` (ADR 0003 D2); (c) leave it to the native reader — a box ships first. 04 runs after `p6-f04-11` (through f05-07), so between the two a fault would show only on a real render, which no core book makes before 09 | 04 | owner-delegated: (a); **coordinator**: narrow `p6-f04-11` AC5 to what its own code proves (rule (a)'s list as a unit test), since 04 closes after it and a criterion may not wait on a later card (round 1 finding 11); 04 AC2, AC3 prove the real render |
| 6 | **How a visitor's choice is kept** (AC2). (a) **recommended**: a `lang` cookie for a year, set by `POST /api/lang`, ranked account > cookie > browser > English; (b) a `?lang=` query — lost on the next page; (c) browser storage — server-rendered pages cannot read it | 05 | owner-delegated: (a) |
| 7 | **Wrongly joined letters** (f12 m6). (a) **recommended**: 04's fixed sample per offered script on every font change, plus the native speaker before each language ships; (b) compare glyph runs on every page in `validator` — font internals in `validator`, a render per check; (c) the native reader only | 04, AC18 | owner-delegated: (a), spec edit AC18 |
| 8 | **Which characters an edit may hold** (f12 m5, AC23). (a) **recommended**: what the theme's fonts draw (`badChars`, feature-04 AC4), so a Latin name saves and an emoji does not; (b) a list per language — refuses ₹ and the next symbol; (c) anything — emoji print as boxes | AC23 (feature 07) | owner-delegated: (a), spec edit AC23 |
| 9 | **AC26a in the core** (each topic's wording approved in every offered language before users come). (a) **recommended**: 08 AC5 tests that the six seeded wordings exist, and the Phase 7 launch checklist holds the owner's approval and the Hindi reader's check; (b) a start-up refusal outside local mode — there is no other mode yet (`p4-07` deferred), and a refusal must never break local runs or the test runner; (c) nothing | 08 | owner-delegated: (a) |
| 10 | **Hindi and Marathi in one book** (f12 m8). (a) **recommended**: out of scope as written, marked owner-delegated: Marathi is not offered in the core and its launch may add a check; (b) a check now — no Marathi book exists to test | spec | owner-delegated: (a) |
| 11 | **`orders` and `catalog` on 05**: the refused-topics page (`p6-f02-05`) and B01 (`p6-f09-06`) are their screens. If each takes its language from the route, 05 edits neither; they are declared so the switcher can reach them either way (map rule: an undeclared module stops a card) | 05 | as written |
| 12 | **Chain position.** 05-08 follow f08-10, the tail of every open card on `src/app`, `languages`, `ui-kit`, `accounts`, `orders`, `catalog` and `messaging` (f08 plan Risk 14), and run one at a time; 01, 03, 04 start as soon as f04-11, f05-05 and f05-07 are done, and 02 after f04-13 | 05-08 | as written: `p5-06` closed on 2026-12-29 with `p6-f08-10` and `p6-f08-11` unrenamed |
| 13 | **Production fonts** (ADR 0003 Consequences: "not yet carded"; the themes hold macOS fonts, E24). (a) **recommended**: a pre-launch item like `p4-07`; 04's test runs on whatever files the theme folders hold, so a later swap is re-checked (₹ % × ° ±, each offered script, conjuncts), and a fallback font 04 adds is OFL; (b) card a swap now — changes the owner-approved theme look; (c) leave it uncarded | 04 | owner-delegated: (a); **coordinator**: HANDOFF "before launch": production fonts and licences for the themes and the app |
| 14 | **The Hindi native speaker** (AC27; owner 2026-12-23: Hindi before the core launch). The gate step: the **Phase 7 core-launch checklist** (KICKOFF §7) holds "Hindi native speaker: reads 08's `strings:export -- --lang hi` sheet, every Hindi email in 09's local log, the core screens in Hindi on this Mac, the six disclaimer wordings and the Hindi sample books among Phase 7's ten; fixes made first, then signs off", with ADR 0008's send to Gmail and Outlook | 08, 09 | **coordinator**: add the step to the Phase 7 checklist and HANDOFF's owner items |
| 15 | **Costs at real token counts** (cost-model §3, peak, ₹93.50/$; G5 prices Basic ₹23, Premium ₹122). The only spend this plan adds is regeneration after a `language` failure, which the round-2 rule (Risk 21) keeps to whole prose sentences, so a maths, science or computer chapter's formulas, units, acronyms and quoted code never cause one: one Hindi chapter costs ≈ ₹16.14 ÷ 7 = ₹2.31 at Basic 50 pages (₹1.15 off-peak) and ≈ ₹75.70 ÷ 43 = ₹1.76 at Premium 300 pages; its 2 regenerations ≈ ₹4.61 and ₹3.52. Standard has no maximum length yet (≈ ₹0.15-0.24 a page in Hindi, `UNVERIFIED`). 03's prompt lines add ≈ 100 input tokens a call, ≈ ₹0.04 a book. No translation call is in the core (AC25 is later; one wording into 8 languages ≈ 4,000 Hindi-rate output tokens ≈ ₹0.45). AC28 is not met at peak before this plan: a Hindi Basic course is C ₹16.14 > ₹10 (G3: ADR 0004's B1-B4 rerun first) | 02, 03 | the measurement in English and Hindi is the owner's spend before launch (Phase 7), read from `p6-f11-08` |
| 16 | **Earlier suites after this plan**: 02 adds a check to every `freeChecks` call, 03 changes the writer's answers, 04 the compose output. Fakes' Hindi text is Devanagari running text (`p6-f03-01` AC1), so `language` passes it; each card re-runs the suites it may break, each in its closure (02 AC5, 03 AC5, 04 AC5, 09 AC5) | 02-04, 09 | **coordinator**: `p6-f04-13` AC4's "Hindi chapter with a Tamil letter" should use a character no theme font maps (U+1F600), as fonts may draw Tamil |
| 17 | **Edits outside this card's modules, for the coordinator**: module-map rows — `languages` (`pickLang`, the `lang` cookie and `POST /api/lang` in `app`, `strings:export`), `accounts` (`setAppLanguage(userId, lang) → {lang} \| {error: 'not-offered'}`), `validator` (check `language`), `writer` (the language rules and 0-9 digits), `layout` (drops bidi controls; fallback font files), `ui-kit` (the switcher; `--font-hindi` in the UI stacks); f04 plan :59 ("a script the book's fonts do not draw fails"), :166 (f12 m5 row) and Risk 4 to say other scripts are this plan's `language` check; `p6-f04-11` AC1's other-script hedge and AC5 (Risk 5); `p6-f04-13` AC4 (Risk 16); `specs/INDEX.md` row 12 (257 → 283 lines); SIGN-OFF's delegated list gets Risks 1-10; HANDOFF items of Risks 13-15. **Deadlines** (f08 KI §4 finding 5): each module-map row before the f12 card that adds it is claimed (02 `validator`, 03 `writer`, 04 `layout`, 05 `languages` and `ui-kit`, 06 `accounts`); the f04 plan and `p6-f04-11` edits before `p6-f04-11` is claimed; `p6-f04-13` before it is claimed; `specs/INDEX.md`, SIGN-OFF and HANDOFF when this card closes | map, specs, f04 cards | coordinator |
| 18 | The exclusivity script also reports 6 pairs among open factory and planning cards (`p0f-53`, `-54…m1`, `-55…m1`, `-56…m1`, `-57…m1` with each other, and `p0f-55…m1` holding `projects/ebook-generator/specs` with this card), none with a `p6-` card | p0f, p5 | coordinator |
| 19 | **A visitor in tests** (f01 KI §6 finding 1, f11 KI §4 finding 2): in the test runner `session` with no database session answers `p6-f02-01`'s stand-in user. 05 and 06 make a visitor as `p6-f02-01` AC3's visitor case does; 09 runs in local development, where `p6-f01-06` AC5 has the stand-in off | 05, 06, 09 | as written |
| 20 | **Typst in the tests**: 04 and 09 render with the pinned real Typst (`p6-f03-05` AC5's binary), as `p6-f08-11` AC4 does; every other card here uses no render or the fake | 04, 09 | as written |
| 21 | **The `language` rule's shape** (round 1 Highs 1-2: 3 letter runs of one script failed formulas, acronyms, units, names and quoted code; span order was unspecified). (a) **recommended**: structural and deterministic, as §Languages interface row `language`: prose elements only (no heading, list item, table cell, answer option or caption); one masking scan with a stack and a straight-quote rule; only terminated sentences; counting words exclude single letters, tokens with digits or symbols, units after a number, acronyms and capitalised non-first words; N = 3 from the node checks (N = 2 fails `Clean Code by Robert Martin.` and `It is.`; N = 4 misses `राम घर जाता है।`); free, the same answer every run, testable on the fakes. Residual: a bare command or a title with lowercase words, ended with a full stop in a prose element (`pip install numpy pandas.`), fails, so 03 asks for them inside “ ”, and an English sentence inside a list item or heading is not caught; (b) flag, then the AI judge decides: one judge call per flagged part, ≈ 4,000 input and 100 output tokens ≈ $0.0013 ≈ ₹0.12 (≈ ₹0.86 if all 7 Basic chapters are flagged), but a different answer from run to run, nothing a fake-backed test can prove, and `p6-f03-07`'s prompt and marks change; (c) the round-1 rule: refunds for maths and computer books | 01, 02, 03, AC22 | owner-delegated 2026-12-29: recommended option (a); (b) is the fallback if Phase 7's sample books show false failures |
