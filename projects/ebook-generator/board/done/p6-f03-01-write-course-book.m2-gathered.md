---
id: p6-f03-01-write-course-book.m2-gathered
title: "Writer language check follow-ups from round 2: quoted English beside one Hindi word, Latin brand names in Hindi titles, six untested exclusion mutants"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: [p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads, p6-f05-12-app-on-book-schema-2]
milestone: D
repo: ebook-app
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2027-01-02T01:27:22+0530
branch: card/p6-f03-01-write-course-book.m2-gathered
review_round: 2
review_lines: 1
---

# p6-f03-01-write-course-book.m2-gathered — Writer language check follow-ups from round 2

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f03-01-write-course-book.m1-gathered` round 2 (FAIL, 2026-12-30, `reviewer-code` Opus 5.5 at `high`): findings 4, 5 and 6, each row word for word (the verdict is on that card's `## Review`). The three Highs of that round are in the fix cards `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english`, `.f2-code-in-extras` and `.f3-masking-test`; this card runs after the last of them. It is a follow-up card, a chain of its own, so it starts from main once that chain has merged.

## Acceptance criteria

- [x] AC1 (met by the chain: fix card `p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english`, merged as `1360e01`) — Round 2 finding 4 (Medium), word for word, below. Done when quoted English is not hidden by one Devanagari word outside the quotes: a text whose quoted letters are most of its letters is not accepted for the words outside, and the finding's three cases are refused, while the round 1 heading `मेनू में “Format Cells and Number Formatting” चुनें` stays accepted (the rule needs a measure that tells the two apart, and a note of what it is in the doc comment). The planned validator masks quotes the same way: record in the handoff log whether `p6-f12-02` needs the same change.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | src/modules/writer/checks.ts:46-49 (`counted`, whole-quote fallback only) | Quoted English counts only when it is the whole text. One Devanagari word outside the quotes hides any length of quoted English. This follows from AC1's chosen option and the documented rule, so it is Medium: a follow-up card. | Each of these is accepted: the title `“Excel Made Easy for Beginners” गाइड`; a back cover of three `“<English testimonial sentence>” — राम` paragraphs; and `“<English paragraph about Excel>” यह किताब।`. The planned validator masks quotes the same way. |

- [ ] AC2 — Round 2 finding 5 (Medium), word for word, below. This is a coordinator note: a brand name in a Hindi title costs one paid call and does not lose the part. Grade it with the data the three fix cards produce (how often a Hindi book's titles keep a Latin brand name, and what a re-ask does to them). Done when it is either fixed, so that the listed titles pass without letting an English title through (the listed titles and a plainly English one both tested), or closed with the evidence for leaving it and the line added to the doc comment.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | src/modules/writer/checks.ts:59-66 (AC1 letter share, 0.5) | Correct Hindi titles and headings that keep one Latin brand name fall below half Devanagari letters. Master accepted them. This is AC1's own rule at work, the prompt asks for every word in Devanagari, and a re-ask can transliterate. So it costs one paid call and does not lose the part: Medium, for the coordinator to judge against "a paid regeneration on correct Hindi is a High". | Refused, where master accepted: `Microsoft Excel की बुनियादी बातें`, `JavaScript की मूल बातें` (5 of 15 letters), `Google Sheets और Excel में सूत्र`, `Word, Excel और PowerPoint सीखें`, and the heading group `Tally Prime में कंपनी बनाना / Ledger और Group / Voucher Entry / GST Reports देखना`. Accepted: bracketed terms, Excel MCQs, accounting tips/Q&A, and URL tips. |

- [ ] AC3 — Round 2 finding 6 (Medium), word for word, below. Done when a test fails for each of the six mutants: (a) to (f), each by its own test.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Medium | test/writer.test.ts (round 1 tests) vs checks.ts:36-39, 49, 65 | Six mutants of the new exclusions pass all 58 writer tests. | (a) The `|=\S+` alternative dropped: a call-free formula such as `=Sheet2!B3*Rate` is counted, unnoticed. (b) The fallback counts the raw text instead of `withoutTerms(text)`: a wholly quoted option `“VLOOKUP”` becomes 7 English letters. (c) Devanagari allowed inside the bracket: a Hindi aside in brackets after Hindi drops out of the count. (d) `< 0.5` changed to `<= 0.5`: nothing tests a share of exactly half ("at least half"). (e) `#\S+`. (f) Single capital letters removed. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f03-01-write-course-book.m1-gathered.md` §Review | the verdict these rows come from |
| `ebook-app/src/modules/writer/checks.ts` | AC1 to AC3 |
| `ebook-app/test/writer.test.ts` | the tests to extend |

## Out of scope

- The three Highs: the fix cards `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english`, `.f2-code-in-extras`, `.f3-masking-test`.
- Counting Devanagari marks in the share (round 2 confirmed leaving them out is right for AC1).
- The other seven languages (feature 12) and the validator's `language` check (`p6-f12-02`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on 2027-01-02, 2 items fixed (two surviving mutants of the new measure, m5 and m6 below, got tests in `2054813`); again for round 2 on 2027-01-02, 15 items fixed: the 12 title-group mutants and the back-cover mutant got `test/writer.test.ts:1507` and `:1363`, and round 1's first-quote and per-quote mutants got `:1493` and `:1499`.

<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [x] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants))
- [x] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome
- [x] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend
- [x] 4. Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card
- [x] 5. (cannot apply: no layout or render change; the card changes the writer's language check only) Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently
- [x] 6. (no text is set or rendered; the Hindi in the tests is natural Hindi: titles, headings, a translation line) Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample
- [x] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one
- [x] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope
- [x] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break
- [x] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves
- [x] 11. (no external source cited; every figure is measured by the tests on `cb63c4d`+) A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED`
- [x] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a)
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
<!-- self-review: end -->

- Round 2 (after round 1 FAIL): base `cb63c4d`, head `4676941`. Round 2 commits: `abfa63c`, then `e2ec66f` (tests, each failing on `0cd1958`), then `4676941` (src).
- Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/53197535078 on `4676941` (tsc, `npm test`, build): Success. Round 1's run https://github.com/kindimelokids/ebook-app/actions/runs/53192847080 on `0cd1958`: Success.
- Local, one file at a time: `test/writer.test.ts` 110/110, `writer-language` 23/23, `writer-case` 66/66, `writer-how-to` 40/40, `writer-picture` 43/43, `book-schema-2` 16/16. `npx tsc --noEmit` is clean.
- AC1. The measure is words, not letters. It is the doc comment of `mostlyQuotedEnglish`, `checks.ts:36-48`: a text whose words with a Latin letter inside “ ”, summed over all its quotes, are more than two thirds of its words. By letters the two texts cannot be told apart: the round 1 heading is 30 quoted of 35 letters (86%), and `“Excel Made Easy for Beginners” गाइड` is 25 of 28 (89%). By words they are 5 of 8 (62%) and 5 of 6 (83%).
  - Round 2, coordinator decision (owner-delegated 2027-01-02): f12 AC22a wins. Such a text counts whole, quotes included, only in a title group (`Titles`, `checks.ts:130-134`): the book, chapter, section, step, case and part titles and headings, and the back cover (`index.ts:371`). In running text, tips, Q&A, a case part, a story page and the list of what you need, set-apart English stays masked, as on base.
  - Finding 4's title and back-cover cases are refused: `test/writer.test.ts:1363`, with the title as book and chapter title, the three `“…” — राम` testimonials and the quoted Excel paragraph as back cover, and that paragraph as a title. Every title group of every book type is refused the same way, and the needs list and a case part are not (`:1507`).
  - Finding 4's paragraph case (`“<English paragraph about Excel>” यह किताब।`) is accepted in running text under f12 AC22a (`:1477`, last assertion). It is English set apart in “ ”, the form the Hindi prompt asks for and AC22a lets pass. The paragraph is still refused wherever it cannot be teaching: as a title, and as the back cover (`:1363`).
  - Round 1's three refused-at-head cases are accepted in 1 call (`:1477`): the Q&A `हम कहेंगे: “…”`, the tips `कहिए: “How are you?”` ×3, and running text of dialogue paragraphs (`दुकान पर बातचीत: “Excuse me, …” “…” …`).
  - Several quotes in one text are added up (`:1493`): `“Excel Made Easy” “for Beginners” गाइड` and a back cover of `“Clear, simple and practical.” “The best guide …” — राम` are refused. A quote's Hindi words are not quoted English (`:1499`): `“Excel Formulas और Functions” गाइड`, 3 of 5, is accepted.
  - The round 1 heading stays accepted (`:165`, `:251`, `:1375`). The boundaries are covered by `:1375`: exactly two thirds is accepted, 3 of 4 is refused, a dash is no word, quoted Hindi is no quoted English, and a quoted sentence with its Hindi meaning is accepted. Code is still left out of a text counted whole (`:1395`). The `p6-f12-02` record is in the handoff log.
- AC2. Closed with evidence, not fixed. The doc comment line is added in `checks.ts`, `languageProblem` ("A Latin name kept bare in a Hindi title or heading ...").
  1. Since `p6-f12-03` (`cb63c4d`), every Hindi prompt asks for each technical term in Devanagari with its English form in brackets. The outline prompt is included: `prompts/outline.ts` uses `bookFacts`, which carries `SET_APART_LINES.hi`. Written that way, each listed title and the Tally heading group is accepted in 1 call (`test/writer.test.ts:1416`).
  2. The bare form costs exactly one re-ask, naming "write all of it in the Devanagari script", and the part is kept on the second answer. A plainly English title is still refused. Both are in the same test.
  3. No count or list tells them apart. `Word, Excel और PowerPoint सीखें` has 3 Latin words to 2 Hindi, and the Tally group has 8 to 5. Some of the names are plain English words: Ledger, Group, Entry, Reports.
  4. The fix cards ran on fakes only, so how often a real title keeps a bare brand name is UNVERIFIED.
- AC3. Each of the six mutants is killed by its own test, `test/writer.test.ts:1433` to `:1456`, named (a) to (f). All six survived the 96 writer tests on `cb63c4d`.
- Mutant: `src/modules/writer/checks.ts:66` `|=\S+` dropped (finding 6 a), killed by `test/writer.test.ts:1433` (1 fail)
- Mutant: `src/modules/writer/checks.ts:110` a text counted whole uses the raw text (finding 6 b), killed by `test/writer.test.ts:1437`, also `:746`, `:796`, `:1395` (4 fail)
- Mutant: `src/modules/writer/checks.ts:75` `[^()\p{Script=Devanagari}]` to `[^()]` (finding 6 c), killed by `test/writer.test.ts:1443` (1 fail)
- Mutant: `src/modules/writer/checks.ts:181` `< 0.5` to `<= 0.5` (finding 6 d), killed by `test/writer.test.ts:1447` (1 fail)
- Mutant: `src/modules/writer/checks.ts:75` `#[A-Z0-9/!?]+` to `#\S+` (finding 6 e), killed by `test/writer.test.ts:1452` (1 fail)
- Mutant: `src/modules/writer/checks.ts:87` every one-letter capital left out (finding 6 f, the effect of `+` to `*` on the round 2 code), killed by `test/writer.test.ts:1456` (1 fail)
- Mutant: `src/modules/writer/checks.ts:79` `[A-Z0-9_.]+` to `[A-Z0-9_.]*` survives. Today it leaves out only a one-letter capital glued to a bracket (`F(x)`, one letter fewer); round 1 finding 4 (Low) found no realistic verdict it flips. Accepted, not tested.
- Mutant: `src/modules/writer/checks.ts:46` only the first quote of a text counted (`.slice(0, 1)`, round 1 High 2), killed by `test/writer.test.ts:1493` (1 fail)
- Mutant: `src/modules/writer/checks.ts:46` Latin tested per quote, not per word (round 1 Medium 3), killed by `test/writer.test.ts:1499` (1 fail)
- Mutant: `src/modules/writer/checks.ts:109` `title &&` dropped, so whole counting applies everywhere (round 1 Critical 1, the round 1 code), killed by `test/writer.test.ts:1477`, `:1507` (2 fail)
- Mutant: `src/modules/writer/checks.ts:109` `title &&` to `false &&`, killed by `test/writer.test.ts:1363`, `:1375`, `:1493`, `:1507` (4 fail)
- Mutant: `src/modules/writer/checks.ts:179` a `Titles` group read with `title` false, killed by `test/writer.test.ts:1363`, `:1375`, `:1493`, `:1507` (4 fail)
- Mutant: `src/modules/writer/checks.ts:207`, `:208`, `:219`, `:220`, `:240`, `:278`, `:279`, `:280`, `:288`, `:289`, `:349`, `:350`: each title group in turn given as a plain list (chapter title, section headings, how-to title, step titles, case title, case-outline title, chapter and case titles, outline title and chapter titles, picture title and part titles). Each one is killed by `test/writer.test.ts:1507` (1 fail each; the chapter title and the outline title by 4)
- Mutant: `src/modules/writer/index.ts:371` the back cover given as a plain list, killed by `test/writer.test.ts:1363`, `:1493` (2 fail)
- Mutant: `src/modules/writer/checks.ts:47` `>` to `>=`, killed by `test/writer.test.ts:1375` (1 fail)
- Mutant: `src/modules/writer/checks.ts:47` two thirds to 0.6, killed by `test/writer.test.ts:165`, `:251`, `:1375` (3 fail)
- Mutant: `src/modules/writer/checks.ts:47` two thirds to 0.75, killed by `test/writer.test.ts:1375` (1 fail)
- Mutant: `src/modules/writer/checks.ts:47` letters instead of words, killed by `test/writer.test.ts:165`, `:251`, `:1375`, `:1499` (4 fail)
- Mutant: `src/modules/writer/checks.ts:46` every quoted word counted, not only those with a Latin letter, killed by `test/writer.test.ts:1375`, `:1499` (2 fail)
- Mutant: `src/modules/writer/checks.ts:34` a word with no letter (a dash) counted as a word, killed by `test/writer.test.ts:1375` (1 fail)
- Residual risk: a Hindi title, heading or back-cover paragraph that is mostly quoted English (a long quoted menu path or song title) is refused once; round 1's notes found such cases. Running text and the extras are as on base.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-01-write-course-book.m2-gathered at `4676941` (base `ede3326`), 2027-01-02: OK, all checks passed. Review tier: full (effort xhigh): money or deletion: the title.
  The card's tests (`pre-review.sh --tests`): 23 file(s), 23 pass, 0 fail: `test/book-schema-2.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-language.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer.test.ts:1363` AC1 (m2): one Hindi word outside the quotes does not hide quoted English: the title, the quoted testimonials and the quoted paragraph are refused (pass, b8e5f82); `test/writer.test.ts:1375` AC1 (m2): quoted English is left out while it is at most two thirds of its text's words; beyond that the text counts whole (pass, b8e5f82); `test/writer.test.ts:1395` AC1 (m2): a text counted whole still leaves its code out: a quoted formula with one Hindi word is judged by the Hindi (pass, b8e5f82); `test/writer.test.ts:1477` AC1 (m2 round 1 Critical 1): set-apart English after a short Hindi lead-in is masked where teaching goes: a spoken-English qna, tips and dialogue are accepted in 1 call (pass, abfa63c); `test/writer.test.ts:1493` AC1 (m2 round 1 High 2): every quote of a text is added up: two English quotes beside one Hindi word are refused as a title and as a back cover (pass, abfa63c); `test/writer.test.ts:1499` AC1 (m2 round 1 Medium 3): a quote's Hindi words are no quoted English: “Excel Formulas और Functions” गाइड (3 of 5) is accepted (pass, abfa63c); `test/writer.test.ts:1507` AC1 (m2 round 1 Critical 1): every title, heading and cover group of every book type counts a mostly quoted English text whole (pass, e2ec66f) | no: round 2 finding 1, fix card `p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english` |
  | AC2 | `test/writer.test.ts:1416` AC2 (m2): a Hindi title that keeps a Latin brand name costs one re-ask naming the Devanagari script, and the title written as the prompt asks is accepted (pass, b8e5f82) | yes |
  | AC3 | `test/writer.test.ts:1433` AC3 (m2) (a): a formula with no call is left out whole: "=Sheet2!B3*Rate" beside Hindi is not counted (pass, b8e5f82); `test/writer.test.ts:1437` AC3 (m2) (b): a wholly quoted function name counted whole still leaves the name out: “VLOOKUP” and “HLOOKUP” beside a Hindi heading are accepted (pass, b8e5f82); `test/writer.test.ts:1443` AC3 (m2) (c): a bracket after Hindi is left out only when it holds no Devanagari: a Hindi aside in brackets is counted (pass, b8e5f82); `test/writer.test.ts:1447` AC3 (m2) (d): a group of exactly half Devanagari letters is accepted: at least half (pass, b8e5f82); `test/writer.test.ts:1452` AC3 (m2) (e): only an error value is left out after #: an English hashtag is counted (pass, b8e5f82); `test/writer.test.ts:1456` AC3 (m2) (f): a one-letter capital is a letter of English, counted: "A Guide to एक्सेल सीखना" is refused (pass, b8e5f82) | yes |

  ```
  pre-review p6-f03-01-write-course-book.m2-gathered: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-36/p6-f03-01-write-course-book.m2-gathered
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (b8e5f82) precedes the first commit that touches src/ (0cd1958)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 23 test file(s) are this card's: test/book-schema-2.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-being-made.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-language.test.ts test/writer-picture.test.ts test/writer.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/book-schema-2.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/library-being-made.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-order-words.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer-language.test.ts
  PASS (t) test/writer-picture.test.ts
  PASS (t) test/writer.test.ts
  REVIEW full (effort xhigh): money or deletion: the title
  OK pre-review p6-f03-01-write-course-book.m2-gathered: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (round 1 ran at `high`, as the coordinator directed; pre-review's full/xhigh tier is a false positive, "quoted" matching the money word "quote": round 1 finding 5). Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: FAIL (fresh `reviewer-code`, Opus 5.5 at `high`, 2027-01-02).

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Critical | src/modules/writer/checks.ts:44-47, 105 (`mostlyQuotedEnglish`, used in `counted`) | The two-thirds word rule also counts legitimate set-apart English as a whole text. This is the English that the Hindi prompt (`prompts/shared.ts:34`) asks to be put inside “ ”, and that f12 AC22a says passes. It happens whenever the Hindi lead-in is short, such as `कहिए:`, `हम कहेंगे:` or `उदाहरण:`, which is the usual way such text is written. On base `cb63c4d` these texts were masked. In small groups (qna, tips) or dialogue-heavy running text, this refuses a correct Hindi spoken-English chapter, and the re-ask then says "write all of it in the Devanagari script", which contradicts AC22a's "stays in English letters". So the handoff-log claim "a mostly quoted paragraph among Hindi paragraphs still passes both" does not hold. | I ran the writer with the fake adapter on `chapterAnswer('hi',0)`. Its qna has Hindi questions and model answers such as `हम कहेंगे: “Could you please help me with this?”`. At head it is refused 3 times and then throws WriterError `the extras.qna is not in Hindi: write all of it in the Devanagari script`. On base the same chapter is accepted in 1 call. Tips of AC22a's own form, `कहिए: “How are you?”` ×3, give an `extras.tips` refusal at head and are accepted on base. Running text made of 1 Hindi intro, 4 paragraphs like `दुकान पर बातचीत: “Excuse me, how much is this shirt?” “It is five hundred rupees.” …` and a callout: refused at head, accepted on base. In a full 21-text chapter with 7 such paragraphs, the Devanagari share falls from 1.00 to 0.51. |
| 2 | High | test/writer.test.ts:1362-1400 vs checks.ts:45 | A mutant survives: keep only the first quote of a text (`[...text.matchAll(QUOTE)].slice(0, 1)`). It passes writer.test.ts (106/106) and writer-language.test.ts (23/23). Adding up quoted words across several quotes in one text is part of the new measure, and no test pins it. Every refused case in the tests has one English quote per text. | At head, `“Clear, simple and practical.” “The best guide for any beginner who fears formulas.” — राम` as back cover, and `“Excel Made Easy” “for Beginners” गाइड`, are both refused. Under the mutant both are accepted, and no test fails. |
| 3 | Medium | checks.ts:45 | A second mutant survives: test Latin per quote instead of per word (a quote with any Latin letter counts all its words). No test has a quote that mixes Hindi and English words. | `“Excel Formulas और Functions” गाइड` is 3 of 5 at head, so it is masked and accepted. Under the mutant it is 4 of 5, counted whole and refused, and no test notices. |
| 4 | Low | checks.ts:78 (the ALL-CAPS mutant `+`→`*` that the card lists) | The mutant is not strictly equivalent. It leaves out one capital letter glued to a bracket, such as `F(x)`, which is one Latin letter fewer. `CODE_WORDS` has no one-letter entries, so nothing else changes. No realistic verdict flips on it. It is a gap only at an exact 50% knife-edge. | `F(x)` counts 1 Latin letter at head and 0 under the mutant. I found no realistic text whose verdict changes. |
| 5 | Low | card §Review, "Reviewer agent … at `medium`" | The effort recorded on the card does not match the tier. pre-review says full/xhigh, a false positive: "quoted" in the title matches the money word "quote". This review ran at high, as the coordinator directed. | The record says the review ran at medium, below both the script's tier and the effort actually used. This does not affect the grade. |

Lessons: 1 → class 9; 2 → class 1

Notes:
- Diff cb63c4d..0cd1958: checks.ts plus 113 test lines; tests first; pre-review a-e PASS.
- writer 106/106, writer-language 23/23, writer-case 66/66, writer-how-to 40/40, writer-picture 43/43; tsc clean.
- Realistic texts: Python and Tally chapters accepted; a long Excel menu path and a song title are counted whole and refused as titles or single-text groups.
- The f12-03 bracket form does not conflict. MCQs and worksheets are untouched.
- Closing AC2 with evidence is acceptable under its own wording; the frequency data is honestly tagged UNVERIFIED.
- Own mutants: unquoted-only denominator killed; first quote only and Latin per quote survive (findings 2, 3); split on " " equivalent.
````

- Round 2: FAIL (fresh `reviewer-code`, 2027-01-02).

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts:109, 130-134 (the `Titles` doc comment says "No English is taught there"), 207-208 (`chapterGroups` title and section headings) | The round 1 Critical is fixed for running text, tips, Q&A and callouts. The same class of defect survives in titles and headings, on the book type AC22a itself names. In a Hindi spoken-English book, a heading or title names the English being taught. The prompt (`prompts/shared.ts:34`) asks for that English to go inside “ ” while the title itself stays unquoted. So "no English is taught there" is false for this kind of book. Devanagari letters are undercounted because vowel signs are left out. As a result, one heading that is mostly quoted English outweighs the other Hindi headings, and the whole headings group is refused. The re-ask asks for "all of it in the Devanagari script". That contradicts f12 AC15's last sentence and AC22a: English shown as the subject stays in English letters. AC22 does not count headings at all. So the card's residual-risk line, "a title, heading … is refused once (a long quoted menu path or song title)", understates what happens. | I ran the fake writer on `chapterAnswer('hi',0)`, with the fake returning the same answer every call. I used the section headings `“How are you?” का सही जवाब` (masked), `“Thank you” और “Welcome”` (3 of 4 words, so counted whole) and `“Excuse me” कब कहें` (masked). At head this takes 3 calls and then throws `the section headings is not in Hindi: write all of it in the Devanagari script`. On base `cb63c4d` it is accepted in 1 call. The same happens with the grammar headings `“I am” और “I was”` / `“He is” और “He was”` / `अभ्यास`, and with the chapter title `“What is your name?” पूछना`: 3 calls and a throw at head, 1 call on base. A real model either writes the subject English in Devanagari (`“थैंक यू” और “वेलकम”` in a spoken-English book, against AC15) or keeps it, and then the chapter fails. |
| 2 | Medium | test/writer.test.ts:1477, :1507 vs checks.ts:223 (`howToGroups` running text), :354 (`storyGroups`) | The card claims that set-apart English stays masked in a story page and in running text. Two over-marking mutants of that claim survive every suite. | If the how-to `'running text'` is turned into `{ titles: [...] }`, writer 110/110 and writer-how-to 40/40 still pass. If the story pages are turned into `{ titles: [p.text] }`, writer 110/110 and writer-picture 43/43 still pass. A later change that wrongly marks either group would refuse a quoted English dialogue there (the round 1 Critical again), and no test would catch it. |

Lessons: 1 → class 9

Notes:
- The round 1 Critical is fixed for running text, tips, Q&A and callouts, including forms beyond the tests.
- The round 1 High is fixed (first-quote-only and per-quote Latin mutants killed).
- Tests came first: at e2ec66f, writer.test.ts fails 2 tests against the 0cd1958 source.
- All title groups are marked; a missed group only loses whole-text counting.
- Other writer suites behave as before: writer 110/110, writer-language 23/23, writer-case 66/66, writer-how-to 40/40, writer-picture 43/43, book-schema-2 16/16.
- Own mutants killed: whole-text everywhere; chapter running text, plain extras and case part as titles. Two survive (finding 2).
- pre-review a-e PASS; not a chain card.
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: written from `p6-f03-01-write-course-book.m1-gathered` round 2 FAIL, findings 4 to 6. Not claimed. `depends_on` the last fix card, so its tests and `checks.ts` are the base.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: depends_on re-pointed from the closed chain card `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras` to the chain's open card `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads` (split-code-cards.md §The held scope, step 2).
- 2026-12-31 planner: `depends_on` + `p6-f05-12-app-on-book-schema-2` (B), which shares `writer`/`book-model` with this card: the pair is ordered B first, not by a B card waiting on a later milestone (`plans/milestones.md` §Dependency conflicts). No criterion changed.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: pre-review at `0cd1958`: OK, all checks passed; the card's tests 23 pass, 0 fail; review tier full (effort xhigh).
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: `p6-f12-02` (validator `language`) does not need the same change. Its AC2 requires an English sentence set apart in “ ” to pass (feature-12 AC22a), and it judges sentences of running text, never titles or headings; the writer now refuses a text more than two thirds quoted English at write time, so the titles and back covers of finding 4 no longer reach it. A mostly quoted paragraph among Hindi paragraphs still passes both, as AC22a asks; refusing it would be a change to feature-12 AC22a, not to `p6-f12-02`.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: AC2 closed with evidence (Pre-flight), not fixed; grade for the coordinator: Medium stands, as the prompt since `p6-f12-03` asks for the bracketed form the check accepts. Branch `card/p6-f03-01-write-course-book.m2-gathered` at `0cd1958`, CI Success; released to review/.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). 
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: round 1 FAIL (1 Critical, 1 High, 1 Medium, 2 Lows) recorded; back to in-progress for round 2. Coordinator decision, owner-delegated 2027-01-02 (recommended option, reversible, on the owner's gate list): f12 AC22a wins; set-apart English in running text, qna, tips and the other extras stays masked as on base; whole-text counting of mostly quoted English applies only to titles, headings and the cover and back-cover texts.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: released to in-progress/. 
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: round 2 fix at `4676941`. Mostly quoted English counts whole only in titles, headings and the back cover. Set-apart English in running text and the extras stays masked, as on base and as f12 AC22a asks. So round 1's objection to my `p6-f12-02` line no longer applies: a mostly quoted paragraph among Hindi paragraphs passes the writer again, and `p6-f12-02` still needs no change. Finding 4's paragraph case is accepted in running text under AC22a and refused as a title or back cover (Pre-flight, AC1). Round 1 Low 4 is accepted as recorded (the `+`→`*` mutant line). Low 5 is fixed: the reviewer line now says `high`.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: pre-review at `4676941`: OK, all checks passed; the card's tests 23 pass, 0 fail; review tier full (effort xhigh).
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 2). 

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| title-groups-keep-subject-english | `p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english` |

See standards/review-loop.md#the-split.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: round 2 split. Finding 1 (High) goes to the fix card `p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english`. Finding 2 (Medium) is folded into that card word for word, as a coordinator exception to rule 6 (2027-01-02), so no follow-up card was filed. The card has no dependents to re-point (no card outside done/ names it in depends_on). The chain line is added to HANDOFF Known gaps. `card/p6-f03-01-write-course-book.m2-gathered` at `4676941` is pushed and not merged: rule 1, because the fix card is open. The merge item stays unticked until the chain's last card passes.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 2 split into 1 fix card(s)
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: the chain merged as `1360e01` on the app's master. The fix card `p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english` passed round 1 and merged the chain under rule 3; merge commit CI https://github.com/kindimelokids/ebook-app/actions/runs/53208552592, Success. AC1 is met by the chain. This card's branch `4676941` is in master.
