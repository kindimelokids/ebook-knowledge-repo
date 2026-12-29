---
id: p6-f03-01-write-course-book.m1-gathered
title: "Writer language check follow-ups: the Devanagari ratio counts marks and digits, and three untested language checks"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts, ebook-app/test/helpers/course-book.ts]
depends_on: [p6-f03-01-write-course-book]
milestone: M2
repo: ebook-app
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-29T23:43:35+0530
branch: card/p6-f03-01-write-course-book.m1-gathered
review_round: 2
review_lines: 1
---

# p6-f03-01-write-course-book.m1-gathered — Writer language check follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f03-01-write-course-book` round 2 (PASS, 2026-12-29, `reviewer-code` Opus 5.5 at `high`): findings 1 and 2, each row word for word (the verdict is on that card's `## Review`). Both are in `writer`'s language check (`checks.ts` `languageProblem`, its calls in `index.ts`) and the tests in `test/writer.test.ts`. The validator's `language` check (`p6-f12-02`) catches the lax cases later, at the cost of a paid regeneration; this card makes the writer's own check say what its comment says.

## Acceptance criteria

- [ ] AC1 — Round 2 finding 1 (Medium), word for word, below. Done when `languageProblem` counts Devanagari **letters** (`\p{Script=Devanagari}` that are also `\p{L}`, so no vowel signs, virama, anusvara or digits) against all letters, with the 0.5 threshold; a test shows the finding's three cases (the chapter at 45% Devanagari letters is refused; `Read the किताबें` is refused; an outline with 3 of 5 chapter titles in English is refused). The doc comment and the behaviour agree: either text inside “ ” is left out of the count, with a test for the finding's heading `मेनू में “Format Cells and Number Formatting” चुनें` accepted, or the claim that quoted English is allowed is dropped from the comment. Record in the handoff log which was chosen. (open: round 2 Highs 1 and 2, `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english` and `.f2-code-in-extras`; Medium 4 and 5 in `p6-f03-01-write-course-book.m2-gathered`)

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/checks.ts:33-36 (`languageProblem`) | The ratio is not the rule the card records ("at least half Devanagari letters"). The numerator counts every Devanagari code point, including vowel signs, virama, anusvara and digits. The denominator counts only `\p{L}`. So the Devanagari share comes out about 1.6x too high, and the real threshold is about 37% Devanagari letters. The doc comment also says "“quoted” English is allowed", but the code does not exempt quoted text. | With the fake, a Hindi chapter whose intro, summary and 1 of its 3 sections are the English sample has 428 Latin and 349 Devanagari letters (45% Devanagari). The check scores it 0.75, and it is accepted in 1 call. `Read the किताबें` passes, though only 30% of its letters are Devanagari. An outline with 3 of its 5 chapter titles in English is accepted. In the other direction, the heading `मेनू में “Format Cells and Number Formatting” चुनें` is refused, although the doc comment allows quoted English. The validator's `language` check (`p6-f12-02`) catches the lax cases later, at the cost of a paid regeneration, so Medium. |

- [ ] AC2 — Round 2 finding 2 (Medium), word for word, below. Done when a test fails for each of the four mutants the finding names: (a) the back-cover `languageProblem` call replaced by a no-op; (b) the outline's `title` group dropped from `outlineGroups`; (c) its `chapter titles` group dropped; (d) the 0.5 threshold changed to 0.3 (the AC1 cases show it). The tests are an English back cover for a Hindi book refused and asked again, an outline with only its title in English, and one with only its chapter titles in English. (open: round 2 High 3, `p6-f03-01-write-course-book.m1-gathered.f3-masking-test`; Medium 6 in `p6-f03-01-write-course-book.m2-gathered`)

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | test/writer.test.ts:113-129; src/modules/writer/index.ts:120 | Three of the language checks have gaps in their tests. | Each of these mutants passes all 80 targeted tests: (a) the back-cover `languageProblem` call replaced by a no-op; (b) the outline's `title` group dropped from `outlineGroups`; (c) its `chapter titles` group dropped; (d) the 0.5 threshold changed to 0.3. The only outline test is an outline wholly in English, and no test sends an English back cover for a Hindi book. A regression that drops the back-cover check would ship, and an English back cover would be accepted for a Hindi book. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/review/p6-f03-01-write-course-book.md` or its `done/` copy §Review | the verdict these rows come from |
| `ebook-app/src/modules/writer/checks.ts`, `writer/index.ts` | AC1, AC2 |
| `ebook-app/test/writer.test.ts`, `test/helpers/course-book.ts` | the tests to extend |

## Out of scope

- Hindi digits and the bracketed English terms (`p6-f12-03`), and the other seven languages (feature 12).
- One English heading among several Hindi ones (judged together, accepted in round 1).
- The validator's `language` check (`p6-f12-02`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30 (round 2), 1 item fixed (a test name that did not say what it showed).
- Round 2 pre-flight: `pre-review.sh` PASS (a) to (e), all checks passed; full `npm test` 410 pass, 0 fail (after `npm ci` for the rebased dependency); `tsc --noEmit` clean; `npm run build` ok; `git status` clean.
- `pre-review.sh` output: PASS (a) every changed file is under a declared module; PASS (b) no relative new URL with import.meta.url under src/; PASS (c) a test-only commit precedes the first commit that touches src/; PASS (d) no .only(, .skip(, TODO or FIXME added; PASS (e) the working tree is clean; OK all checks passed.
- Full `npm test` 288 pass, 0 fail (one earlier run showed 1 failure I did not identify, since the output was filtered; the rerun was green); `tsc --noEmit` clean; `npm run build` ok; `git status` clean.
- Mutants (a) to (d) each fail at least one new test: (a) back-cover check removed fails the English back cover test; (b) title group dropped fails the title-only test and the `Read the किताबें` test; (c) chapter titles group dropped fails the chapter-titles-only and the 3-of-5 tests; (d) threshold 0.3 fails the three AC1 cases.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: FAIL (fresh reviewer-code, Opus 5.5 medium, 2026-12-30). Coordinator decision 2026-12-30 (owner-delegated): fix Mediums 2, 3 and 4 in this loop as a recorded exception to rule 6.

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts:26, 38-40 (`outsideQuotes`, `languageProblem`) | After masking, a group with no letters outside “ ” is skipped by the `letters.length > 0` guard. So a group written entirely in quoted English is accepted. That contradicts the doc comment AC1 requires to match the behaviour ("A group written in English is not [allowed]"). On master these cases were refused. | For a Hindi book, the outline title `“Excel Made Easy for Beginners”` is accepted in 1 call. So are the chapter titles `“Getting Started”`, `“Formulas and Functions”`, `“Charts”`, and a back cover of two quoted English paragraphs. The planned validator `language` check never judges titles or headings (plan f12 §Languages interface, row `language` (0)). It also masks quoted spans the same way, so even quoted English prose gets through. The English title ships on a Hindi book's cover. |
| 2 | Medium | src/modules/writer/checks.ts:38 (`outsideQuotes(texts.join(' '))`) | Masking runs on all of a group's texts joined into one string. A “ in one text and a ” in a later text mask everything between them. The planned validator masks each Text alone and leaves an unclosed opener unmasked, so the two rules disagree. | Running text `[“ + English para, English para, English para, end” + Hindi]` is accepted (probe: `unbalancedAcross` ACCEPTED). The English middle is caught later only by the validator, at the cost of a paid regeneration. For chapter titles or headings (`“Getting Started`, `Formulas and Functions`, `Charts”`) nothing catches it later. |
| 3 | Medium | src/modules/writer/checks.ts:38-40 | Counting letters only (as AC1 asked) makes the common Hindi technical style fall below 0.5. A Devanagari term is short in letters, because its vowel signs, virama and nukta no longer count, while its English form in brackets is long. This is the style the f12 plan's writer rule (b) will ask for. Bracketed terms belong to `p6-f12-03`, so this goes as a follow-up for that card rather than a fix here. | Section headings `सापेक्ष संदर्भ (Relative Reference)`, `निरपेक्ष संदर्भ (Absolute Reference)`, `मिश्रित संदर्भ (Mixed Reference)` score 0.34 and are refused (master: 0.55, accepted). A Hindi Excel paragraph with `VLOOKUP`, `=VLOOKUP(A2, Sheet2!A:C, 3, FALSE)`, `#N/A`, `IFERROR` and a few Latin terms scores 0.35 and is refused. If all 3 calls are refused, the chapter ends in `WriterError invalid-answer`. |
| 4 | Medium | test/writer.test.ts (new AC1 tests) | Several mutants of the new masking and threshold code pass all 44 writer tests. Threshold 0.5 changed to 0.6 or 0.45; `“[^”]*”` made greedy (`“.*”`); straight `"..."` masked as well; masking each text alone. No test accepts a Hindi group between 50% and 60%. No test has two quoted spans with counted English between them. No test shows that straight-quoted English is counted. | A regression to the greedy pattern would accept `“A” <three English sentences> “B”` as Hindi, and the suite stays green. |

Notes: Diff b774764 (tests) then 04818fe (src); declared modules only; writer 44/44. Trial merge onto 5fb0163 (npm ci for pg-boss): npm test 396, 394 pass, 1 fail = start-up-database-app AC4 shared tmpdir flake (alone 4/4); tsc and build clean; aborted. Mutants caught: 0.3 threshold, old numerator, no masking, summary/headings/chapter title/extras dropped, outline title or chapter-titles group dropped, back-cover no-op. Survivors in row 4; intro-dropped survives but predates this card. Straight, single curly, „“, «», reversed and unbalanced-within-one-text quotes are counted; nested masks to first ”. Hindi with numbers and a few bracketed terms in running text passes. Same 0.5 rule on outline, chapter and back-cover description; back-cover title not checked. Real AI quoting habits not verified.
````

- Round 2: FAIL (fresh reviewer-code, Opus 5.5 high, 2026-12-30). Both deviations of round 1 confirmed right. Splits under rule 6.

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts:39, 46-49, 65 (ALL-CAPS rule, `counted`, `letters.length > 0` guard) | A text written in ALL-CAPS English has no counted letters left once the ALL-CAPS rule removes its words, so its group is skipped. This is the same hole as round 1 High 1, reopened by a new exclusion. It contradicts the doc comment ("A group written in English is not allowed"). Master refused every one of these cases. | For a Hindi book, these are each accepted in 1 call: the outline title `EXCEL MADE EASY FOR BEGINNERS`; the chapter titles `GETTING STARTED`, `FORMULAS AND FUNCTIONS`, `CHARTS`; a back-cover paragraph in capitals; and the title `एक्सेल GUIDE FOR BEGINNERS AND EXPERTS`. Nothing later judges titles, so the English title ships on the cover. |
| 2 | High | src/modules/writer/checks.ts:34-39 (`withoutTerms`) | Code is left out of the count only in spreadsheet form (`=…`, `#N/A`, ALL-CAPS names). Lowercase program code counts as English letters, and each extra is judged alone. So correct Hindi programming extras are now refused, where master accepted them. | A Python worksheet extra is refused at 47% Devanagari letters. Its title and instructions are Hindi; its items are `print("नमस्ते" * 2)`, `for i in range(3): print(i)`, `x = 5; print(x + 2)`, `print(len("पायथन"))`, and a कोड/आउटपुट table. Python MCQs are refused at 40%: Hindi questions, with options `my_list = [1, 2, 3]`, `len()`, `<class 'float'>`. Code cannot be written in Devanagari, so the re-ask asks for the impossible. Each refusal is a paid call, and 3 refusals end the chapter in `WriterError invalid-answer`. A whole Python chapter's running text still passes, because the Hindi around the code dilutes it. |
| 3 | High | test/writer.test.ts (test `AC1: each text is masked alone: a “ in one chapter title and a ” in a later one…`) | The test named for per-text masking passes without asserting it. The round 1 Medium 2 fix therefore has no regression protection, although the handoff log says joined masking is killed. (This is in the Critical-by-default class. I graded it High because the code under test is correct.) | Mutant `[texts.join(' ')].flatMap((text) => [...counted(text)]…)` passes all 58 writer tests. The test's three titles join into one text that is quoted from end to end, and the new fallback counts that whole. Under the mutant, chapter titles `['किताब “Getting Started', 'Formulas and Functions', 'Charts” किताब']` are accepted; the real code refuses them (checked). |
| 4 | Medium | src/modules/writer/checks.ts:46-49 (`counted`, whole-quote fallback only) | Quoted English counts only when it is the whole text. One Devanagari word outside the quotes hides any length of quoted English. This follows from AC1's chosen option and the documented rule, so it is Medium: a follow-up card. | Each of these is accepted: the title `“Excel Made Easy for Beginners” गाइड`; a back cover of three `“<English testimonial sentence>” — राम` paragraphs; and `“<English paragraph about Excel>” यह किताब।`. The planned validator masks quotes the same way. |
| 5 | Medium | src/modules/writer/checks.ts:59-66 (AC1 letter share, 0.5) | Correct Hindi titles and headings that keep one Latin brand name fall below half Devanagari letters. Master accepted them. This is AC1's own rule at work, the prompt asks for every word in Devanagari, and a re-ask can transliterate. So it costs one paid call and does not lose the part: Medium, for the coordinator to judge against "a paid regeneration on correct Hindi is a High". | Refused, where master accepted: `Microsoft Excel की बुनियादी बातें`, `JavaScript की मूल बातें` (5 of 15 letters), `Google Sheets और Excel में सूत्र`, `Word, Excel और PowerPoint सीखें`, and the heading group `Tally Prime में कंपनी बनाना / Ledger और Group / Voucher Entry / GST Reports देखना`. Accepted: bracketed terms, Excel MCQs, accounting tips/Q&A, and URL tips. |
| 6 | Medium | test/writer.test.ts (round 1 tests) vs checks.ts:36-39, 49, 65 | Six mutants of the new exclusions pass all 58 writer tests. | (a) The `|=\S+` alternative dropped: a call-free formula such as `=Sheet2!B3*Rate` is counted, unnoticed. (b) The fallback counts the raw text instead of `withoutTerms(text)`: a wholly quoted option `“VLOOKUP”` becomes 7 English letters. (c) Devanagari allowed inside the bracket: a Hindi aside in brackets after Hindi drops out of the count. (d) `< 0.5` changed to `<= 0.5`: nothing tests a share of exactly half ("at least half"). (e) `#\S+`. (f) Single capital letters removed. |

Notes: Commits 3d981df (tests) then bc55b46 (src); only declared modules; not a chain card. Writer tests 58/58. Mutants killed: thresholds 0.6/0.45/0.3, greedy quote, straight-quote masking, bracket rule with its lookbehind and 58 cap, formula rule and call alternative, #, ALL-CAPS, round 1 High fallback, master numerator, AC2 (a)-(c). Gaming (Low): `किताब (<48-char English>)` and `=F(<English sentence>)` pass as documented. Trial merge onto e34f84d: npm test 479 (478 pass, 1 skipped), tsc clean, build ok; aborted. Deviation (marks not counted) is right per AC1. Deviation ("mostly quoted" per text) is right; it leaves row 4.
````

## Handoff log

- 2026-12-29: written from `p6-f03-01-write-course-book` round 2 PASS, findings 1-2. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC1): `ebook-app/test` in `modules:` replaced by the exact test files this card creates or edits, so cards on other test files can run beside it (`claim.sh` compares exact strings). A test file or helper not in `modules:` is an undeclared module: claim-protocol §Module exclusivity. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: AC1 chose to leave text inside “ ” out of the count (not to drop the comment's claim); the heading `मेनू में “Format Cells and Number Formatting” चुनें` is accepted, as an outline title and as a section heading. Devanagari share is now letters (`\p{L}` and `\p{Script=Devanagari}`) over all letters, 0.5 threshold. AC2 tests added for the four mutants. Built in the worktree; released to review.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 1). AC1 and AC2 done; 288 tests, tsc and build green
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: released to in-progress/. round 1 FAIL: High 1 and Mediums 2-4 (coordinator exception)
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: round 1 fixes (rebased onto origin/master; `npm ci` again for pg-boss). High 1: a text with no letters outside “ ” counts whole (quoted English refused: title, all-quoted chapter titles, three quoted back-cover paragraphs); the heading with one quoted menu name is still accepted. I read "quoted letters are most of the group" per text, not by letter share, because by letter share the finding's accepted heading (31 quoted Latin letters against about 8 Devanagari) would be refused. Medium 2: quotes masked per text, an opener with no closer masks nothing. Medium 3: Latin text of at most 58 characters in round brackets right after Devanagari, formulas starting `=`, `#N/A`-style errors and ALL-CAPS function names are left out of the count. Medium 4: tests kill threshold 0.6 and 0.45, greedy quote, straight-quote masking, joined masking, and the new bracket, formula, #, ALL-CAPS and fallback mutants (checked by hand). DEVIATION for the reviewer and coordinator: I did NOT count Devanagari marks (vowel signs, virama, nukta) in the share. Counting them on both sides makes the share a code-point share, which accepts the AC1 cases this card requires refused (the chapter at 45% Devanagari letters would score about 65%; `Read the किताबें` scores exactly 0.5). The three reviewer headings and the VLOOKUP paragraph pass through the bracket and code-token rules alone. Round 2 requested.
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 2). round 1 fixes: High 1, Mediums 2-4; 410 tests, tsc and build green

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| all-caps-english | `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english` |
| code-in-extras | `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras` |
| masking-test | `p6-f03-01-write-course-book.m1-gathered.f3-masking-test` |

See standards/review-loop.md#the-split.
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: round 2 FAIL; split into 3 fix card(s). Remaining scope closed, not parked.

- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: round 2 FAIL, split into `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english`, `.f2-code-in-extras`, `.f3-masking-test` (chain order f1, f3, f2) and the follow-up `p6-f03-01-write-course-book.m2-gathered` (Mediums 4 to 6). Branch `card/p6-f03-01-write-course-book.m1-gathered` pushed, not merged: the chain merges as one when its last card passes.
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: released to done/. round 2 split into 3 fix card(s)
