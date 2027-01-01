---
id: p6-f03-01-write-course-book.m2-gathered
title: "Writer language check follow-ups from round 2: quoted English beside one Hindi word, Latin brand names in Hindi titles, six untested exclusion mutants"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: [p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads, p6-f05-12-app-on-book-schema-2]
milestone: D
repo: ebook-app
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2027-01-02T01:27:22+0530
branch: card/p6-f03-01-write-course-book.m2-gathered
review_round: 1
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

- [ ] AC1 — Round 2 finding 4 (Medium), word for word, below. Done when quoted English is not hidden by one Devanagari word outside the quotes: a text whose quoted letters are most of its letters is not accepted for the words outside, and the finding's three cases are refused, while the round 1 heading `मेनू में “Format Cells and Number Formatting” चुनें` stays accepted (the rule needs a measure that tells the two apart, and a note of what it is in the doc comment). The planned validator masks quotes the same way: record in the handoff log whether `p6-f12-02` needs the same change.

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on 2027-01-02, 2 items fixed (two surviving mutants of the new measure, m5 and m6 below, got tests in `2054813`).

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

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-01-write-course-book.m2-gathered at `0cd1958` (base `cb63c4d`), 2027-01-02: OK, all checks passed. Review tier: full (effort xhigh): money or deletion: the title.
  The card's tests (`pre-review.sh --tests`): 23 file(s), 23 pass, 0 fail: `test/book-schema-2.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-language.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer.test.ts:1362` AC1 (m2): one Hindi word outside the quotes does not hide quoted English: the title, the quoted testimonials and the quoted paragraph are refused (pass, b8e5f82); `test/writer.test.ts:1374` AC1 (m2): quoted English is left out while it is at most two thirds of its text's words; beyond that the text counts whole (pass, b8e5f82); `test/writer.test.ts:1394` AC1 (m2): a text counted whole still leaves its code out: a quoted formula with one Hindi word is judged by the Hindi (pass, b8e5f82) | yes |
  | AC2 | `test/writer.test.ts:1415` AC2 (m2): a Hindi title that keeps a Latin brand name costs one re-ask naming the Devanagari script, and the title written as the prompt asks is accepted (pass, b8e5f82) | yes |
  | AC3 | `test/writer.test.ts:1432` AC3 (m2) (a): a formula with no call is left out whole: "=Sheet2!B3*Rate" beside Hindi is not counted (pass, b8e5f82); `test/writer.test.ts:1436` AC3 (m2) (b): a wholly quoted function name counted whole still leaves the name out: “VLOOKUP” and “HLOOKUP” beside a Hindi heading are accepted (pass, b8e5f82); `test/writer.test.ts:1442` AC3 (m2) (c): a bracket after Hindi is left out only when it holds no Devanagari: a Hindi aside in brackets is counted (pass, b8e5f82); `test/writer.test.ts:1446` AC3 (m2) (d): a group of exactly half Devanagari letters is accepted: at least half (pass, b8e5f82); `test/writer.test.ts:1451` AC3 (m2) (e): only an error value is left out after #: an English hashtag is counted (pass, b8e5f82); `test/writer.test.ts:1455` AC3 (m2) (f): a one-letter capital is a letter of English, counted: "A Guide to एक्सेल सीखना" is refused (pass, b8e5f82) | yes |

  ```
  pre-review p6-f03-01-write-course-book.m2-gathered: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-36/p6-f03-01-write-course-book.m2-gathered
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (b8e5f82) precedes the first commit that touches src/ (0cd1958)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  WARN (m) the card changes code (src/ or factory/scripts/) and its Pre-flight lists no mutant: break your own code, then list each as '- Mutant: <file:line> <change>, killed by <test>' (factory/standards/review-lessons.md, Self-run mutants)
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

- Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/53192847080 on `0cd1958` (tsc, `npm test`, build): Success.
- Local: `test/writer.test.ts` 106/106, `writer-language` 23/23, `writer-case` 66/66, `writer-how-to` 40/40, `writer-picture` 43/43, `book-schema-2` 16/16, one file at a time; `npx tsc --noEmit` clean.
- AC1: the measure is words, not letters (doc comment of `mostlyQuotedEnglish`, `checks.ts:36-47`): a text whose words with a Latin letter inside “ ” are more than two thirds of its words counts whole, quotes included. By letters the two texts cannot be told apart (round 1 heading 30 quoted of 35 letters, 86%; `“Excel Made Easy for Beginners” गाइड` 25 of 28, 89%); by words they stand at 5 of 8 (62%) and 5 of 6 (83%). Finding 4's three cases are refused (`test/writer.test.ts:1362`: the title as book and chapter title, the back cover of three `“…” — राम` testimonials, the quoted Excel paragraph with `यह किताब।` as back cover and as title); the round 1 heading stays accepted (`:164`, `:250`, `:1374`). Boundaries (`:1374`): exactly two thirds (`“Good morning” — सुप्रभात`) accepted, 3 of 4 refused, a dash is no word, quoted Hindi is no quoted English, a quoted English sentence with its Hindi meaning (5 of 10) accepted. Code is still left out of a text counted whole (`:1394`). `p6-f12-02`: recorded in the handoff log.
- AC2: closed with evidence, not fixed. Doc comment line added (`checks.ts`, `languageProblem`, "A Latin name kept bare in a Hindi title or heading ..."). Evidence: (1) since `p6-f12-03` (`cb63c4d`) every Hindi prompt, the outline's included (`prompts/outline.ts` uses `bookFacts`, which carries `SET_APART_LINES.hi`), asks for each technical term in Devanagari with its English form in brackets; each listed title and the Tally heading group written that way is accepted in 1 call (`test/writer.test.ts:1415`), because the bracket after Devanagari is left out. (2) The bare form costs exactly one re-ask, whose prompt says "write all of it in the Devanagari script", and the part is kept on the second answer (same test, 2 calls each, the Tally headings as section headings too); a plainly English title is still refused (same test). (3) No rule tells them apart: `Word, Excel और PowerPoint सीखें` has 3 Latin words to 2 Hindi, the Tally group 8 to 5, the same counts as an English title with two Hindi words, and `Ledger`, `Group`, `Entry`, `Reports` are ordinary English words, so neither a count nor a name list accepts them without letting English through. (4) Data: the three fix cards ran on fakes only (no paid calls are allowed), so how often a real Hindi title keeps a bare brand name, and what a real re-ask returns, is UNVERIFIED; the grade rests on the prompt asking for the bracketed form.
- AC3: each of the six mutants is killed by its own test, `test/writer.test.ts:1432` to `:1455`, named (a) to (f); all six survived the 96 writer tests on `cb63c4d` (run before the tests were written).
- Mutant: `src/modules/writer/checks.ts:65` `|=\S+` dropped (finding 6 a), killed by `test/writer.test.ts:1432` (1 fail)
- Mutant: `src/modules/writer/checks.ts:106` a text counted whole uses the raw text, not `withoutCodeWords(withoutCode(text))` (finding 6 b), killed by `test/writer.test.ts:1436`, also `:745`, `:795`, `:1394` (4 fail)
- Mutant: `src/modules/writer/checks.ts:74` `[^()\p{Script=Devanagari}]` to `[^()]` in the bracket (finding 6 c), killed by `test/writer.test.ts:1442` (1 fail)
- Mutant: `src/modules/writer/checks.ts:171` `< 0.5` to `<= 0.5` (finding 6 d), killed by `test/writer.test.ts:1446` (1 fail)
- Mutant: `src/modules/writer/checks.ts:74` `#[A-Z0-9/!?]+` to `#\S+` (finding 6 e), killed by `test/writer.test.ts:1451` (1 fail)
- Mutant: `src/modules/writer/checks.ts:86` every one-letter capital left out (`text.replace(/\b[A-Z]\b/gu, ' ')` before the ALL-CAPS rule; finding 6 f, the effect `+` to `*` had on the round 2 code), killed by `test/writer.test.ts:1455` (1 fail)
- Mutant: `src/modules/writer/checks.ts:78` `[A-Z0-9_.]+` to `[A-Z0-9_.]*` survives on today's code: the ALL-CAPS rule now leaves a word out only when it is named code or code by shape, so the change only leaves out a one-letter capital glued to a bracket (`F(x)`), which is code by the same shape rule as `SUM(`. Not a defect; listed so the reviewer need not re-run it.
- Mutant: `src/modules/writer/checks.ts:105` `|| mostlyQuotedEnglish(text)` dropped, killed by `test/writer.test.ts:1362`, `:1374` (2 fail)
- Mutant: `src/modules/writer/checks.ts:46` `>` to `>=`, killed by `test/writer.test.ts:1374` (1 fail)
- Mutant: `src/modules/writer/checks.ts:46` two thirds to 0.6, killed by `test/writer.test.ts:164`, `:250`, `:1374` (3 fail)
- Mutant: `src/modules/writer/checks.ts:46` two thirds to 0.75, killed by `test/writer.test.ts:1374` (1 fail)
- Mutant: `src/modules/writer/checks.ts:46` letters instead of words (quoted letters more than half), killed by `test/writer.test.ts:164`, `:250`, `:1374` (3 fail)
- Mutant: `src/modules/writer/checks.ts:45` every quoted word counted, not only those with a Latin letter, killed by `test/writer.test.ts:1374` (1 fail; survived before `2054813`)
- Mutant: `src/modules/writer/checks.ts:34` a word without a letter (a dash) counted as a word, killed by `test/writer.test.ts:1374` (1 fail; survived before `2054813`)
- Residual risk: a Hindi text that is mostly quoted English by words is now counted whole. A Hindi programming chapter whose running text has many paragraphs of only `“<line of code>” <one Hindi verb>` could fall below half as a group and cost a re-ask; running text is judged as a group, so Hindi paragraphs around it dilute it, and code in a Hindi chapter is asked for in ⟦ ⟧, which running text already counts. Not measured on real answers (no paid calls).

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
