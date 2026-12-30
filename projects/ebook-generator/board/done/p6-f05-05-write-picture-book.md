---
id: p6-f05-05-write-picture-book
title: "Write a children's picture book as valid content: titled parts, 1 to 3 sentences a page, its extras once at the end"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/book-model, ebook-app/src/modules/writer, ebook-app/test/writer-picture.test.ts]
depends_on: [p6-f05-03-write-how-to-book]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-31T02:22:01+0530
branch: card/p6-f05-05-write-picture-book
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p6-f05-05-write-picture-book — Write a children's picture book as valid content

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

From a picture-book profile (English or Hindi, N pages, tier, reader level child by default, extras without the
checklist), `writer.outline(spec)` and `writer.writePart(spec, partRef, feedback?)` produce content valid against
schema 1.1's `PictureBody`: short titled parts, each content page 1 to 3 short sentences with a description of its one
picture, and, only when extras are ordered, one "Let's talk and play" section after the last part. It adds the picture
type to `book-model` (`sectionsOf`) and `writer`. A surface split (`task-sizing.md` §Splitting, 3), verified at
`writer`'s interface; `p6-f05-09` calls it in an attempt.

## Why these dependencies

`p6-f05-03-write-how-to-book` is the card before this one on `book-model` and `writer`.

## Acceptance criteria

- [ ] AC1 — Given a picture-book profile in English and one in Hindi and `ai-text`'s fake, when `outline` and then
  `writePart` for each part (and "Let's talk and play") run and are assembled, then `book-model.validate` accepts the
  content (`PictureBody`), each part has its title and pages, each page 1 to 3 sentences (counted in code; a page of 4
  is refused and asked again within `p6-f03-01` AC4's retries) and a picture description, and the Hindi book's text is
  in Devanagari (feature-05 AC15).
- [ ] AC2 — Given N = 24, 50 and 300, with and without extras, when `outline` runs, then it plans its story pages as the
  pages left after the front matter, "Let's talk and play" and the answer key (page-fit's counts), aiming at N+1, in
  parts of about 4 pages; the chapter cap K does not apply to parts (plan Risk 5; `known-issues-f03.md`
  §p5-02…f1-image-count-per-chapter round 2, finding 2); and `writePart(spec, {kind: 'story-part', part, pages})` returns
  exactly `pages` pages (plan §Type interface).
- [ ] AC3 — Given extras ordered, then `letsTalkAndPlay` holds them once for the whole book in feature-05 AC19's numbers
  and AC18's order, never the checklist, with the MCQ answers and QnA model answers kept for the answer key; given
  none, it is null; no extras sit between parts (AC16, AC17; SIGN-OFF X8, `known-issues-f05.md` m1).
- [ ] AC4 — Given the default reader level, then the content is written for a child (R25) unless the profile names
  another level; `sectionsOf('picture-book')` returns plan §Type interface's order.
- [ ] AC5 — Given the picture parts' schema, then it goes through `ai-text`'s strict or JSON mode as `p6-f03-01` AC3
  built it, checked against the full schema, not loosened (`known-issues-adr.md` §ADR 0004 round 1, finding 3); usage is
  recorded by `metering` against `costRef`, no key appears in any output, and the tests run on the fake, no network.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks rows 5, 6 | the outline shape, `partRef`, K |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §Terms used here (Content page), §E. Children's picture book, §F. Extras and the answer key | the picture template |
| `projects/ebook-generator/architecture/book-schema.md` §How to read the schema, §Field trace (rows `PictureBody.parts`, `PictureBody.letsTalkAndPlay`, `Extras.*`) | what valid content is |
| `projects/ebook-generator/architecture/book-schema.json` lines 1-1395, the whole schema 2.0 (`$defs` `PictureBody`, `Extras`, `Worksheet`, `WorksheetTask`, `Profile`, and the root rules `CourseIntrosFrom11` and `WorksheetTasksFrom20`, :1371: a 2.0 Let's talk and play worksheet holds `tasks`, never `items`); samples after | the schema |
| `projects/ebook-generator/prototypes/page-fit/README.md` §AC1: words per page and pages per extra | story lines and pages per extra |
| `projects/ebook-generator/design/book-themes/picture-book/STYLE.md` §Story page, §Validator and spec checks | the page's limits |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision, §Settings, §The release bar, and what must change to clear it (B2, B3) | routing, retries, length |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `book-model`, `writer`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §Medium (m1, m9) | picture extras once; T for a type with no optional place |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1, findings 2-11, and round 2, findings 2-6 | by the rule (`writer`, `book-model`) |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation.f1-image-count-per-chapter round 2, findings 1-3 | by the rule (`writer`); AC2 is finding 2 |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `writer`, `book-model`); not fixed by the plan |

Known-issues lists by the rule for `book-model`, `writer` (re-run 2026-12-29): `known-issues-adr.md` §4,
`known-issues-f03.md` §4 (accounted in the plan) and §7.

## Out of scope

- Laying the picture book out → `p6-f05-07`. Its whole-page fit and pictures → `p6-f05-09`. The sentence-count check in
  the validator (feature-04 AC14) → `p5-03`'s cards. Urdu → feature 12's later launch.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed.
- Full suite: GitHub Actions run 161, https://github.com/kindimelokids/ebook-app/actions/runs/52844377354, on `bcf5039` (round 1 fixes, origin/master merged): Success. Round 1's head `e352cc2`: run 149, Success.
- The one `FAIL (t)` below, `test/book-schema-copy.test.ts`, is not this card's: it compares the app's copy
  `src/modules/book-model/book-schema.json` (schema 1.1, unchanged by this card) with the knowledge repo's
  `architecture/book-schema.json`, now 2.0 (2026-12-31); `todo/p6-f05-12-app-on-book-schema-2.md` brings the copy to 2.0. It fails the same on origin/master wherever a knowledge repo sits beside the
  app, and is skipped in CI, which has none. This card's ACs ask for schema 1.1's `PictureBody` (Goal), which 2.0 leaves unchanged,
  and the picture extras' 5 MCQs and 3 QnA are 1.1's fixed counts, so no 2.0 copy is needed here (coordinator's brief: no widening).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-05-write-picture-book at `bcf5039` (base `707454c`), 2026-12-31: FAIL, 1 problem(s). Review tier: full (effort high): 367 changed source lines, over 200.
  The card's tests (`pre-review.sh --tests`): 21 file(s), 20 pass, 1 fail: `test/ai-text-strict-schema.test.ts` pass, `test/ai-text.test.ts` pass, `test/book-model.test.ts` pass, `test/book-schema-copy.test.ts` fail, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/languages.test.ts` pass, `test/layout.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/render.test.ts` pass, `test/schema-check.test.ts` pass, `test/validator.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer-picture.test.ts:188` AC1: a ${lang} picture book, outline then every part then Let's talk and play, assembles into valid PictureBody content (pass, 71bbe45); `test/writer-picture.test.ts:210` AC1: the story prompt asks for exactly the pages, 1 to 3 short sentences each, and a picture description for each (pass, 71bbe45); `test/writer-picture.test.ts:221` AC1: sentences are counted in code: a page of 4 is refused and asked again; three such answers are a typed failure (pass, 71bbe45); `test/writer-picture.test.ts:237` AC1: what counts as a sentence: ! ? . and the danda end one; a quote, an ellipsis and a decimal do not add one; an empty page is refused (pass, 71bbe45); `test/writer-picture.test.ts:272` AC1 (round 1 High 1): a full stop after an honorific or an initial does not end a sentence: the reviewer's pages are 3, 1 and 1 (pass, 7080e81); `test/writer-picture.test.ts:284` AC1 (round 1 Medium 2): the ellipsis character ends a sentence as "..." does; in Hindi a "\|" typed for the danda ends one (pass, 7080e81); `test/writer-picture.test.ts:291` AC1 (round 1 Medium 3): a decimal does not end a sentence: a page of three sentences with 2.5 in it is 3 (pass, 7080e81); `test/writer-picture.test.ts:295` AC1 (round 1 Low 5): a story page keeps the book schema's Text rule: a page with a line break is refused and asked again (pass, 7080e81); `test/writer-picture.test.ts:306` AC1: an English page in a Hindi book is refused naming the page, and an empty picture description is refused; both asked again (pass, 71bbe45); `test/writer-picture.test.ts:320` AC1: the picture description is not book text: English for a Hindi book is kept, uncounted, and not in the part (pass, 71bbe45); `test/writer-picture.test.ts:328` AC1: a picture book asked for a part it has not, out of range, or with no outline is refused before any call; other types have no story part (pass, 71bbe45) | yes |
  | AC2 | `test/writer-picture.test.ts:378` AC2: ${n} pages with ${extras.join(', ') \|\| 'no extras'}: ${story} story pages in ${parts} parts of about 4 pages, the book at N+1 (pass, 7080e81); `test/writer-picture.test.ts:394` AC2: the chapter cap K does not apply to parts: 300 pages under K = 1 still plans 72 parts (pass, 71bbe45); `test/writer-picture.test.ts:400` AC2: a disclaimer page from the tick takes a story page (pass, 71bbe45); `test/writer-picture.test.ts:406` AC2: pages too few for a picture book are refused before any call; so is a picture book with the checklist (pass, 71bbe45); `test/writer-picture.test.ts:415` AC2: an outline off the planned part count or in English for a Hindi book is refused and asked again (pass, 71bbe45); `test/writer-picture.test.ts:427` AC2: writePart returns exactly the pages its ref asks for, whatever the outline planned; a wrong count is asked again (pass, 71bbe45) | yes |
  | AC3 | `test/writer-picture.test.ts:438` AC3: Let's talk and play holds every extra ordered once, in AC18's order and AC19's numbers: 3 tips, a worksheet, 5 MCQs, 3 QnA (pass, 71bbe45); `test/writer-picture.test.ts:458` AC3: only the extras ordered; none ordered is null in the book and no call, and no part carries extras (pass, 71bbe45); `test/writer-picture.test.ts:476` AC3: four MCQs, an MCQ of four options or with no explanation, or an extra not ordered is refused and asked again (pass, 71bbe45); `test/writer-picture.test.ts:497` AC3: a Hindi book's English extras are refused naming the extra, and asked again (pass, 71bbe45) | yes |
  | AC4 | `test/writer-picture.test.ts:506` AC4: sectionsOf(picture-book) is plan §Type interface's order, a part is its title then its pages; other types unchanged (pass, 71bbe45); `test/writer-picture.test.ts:514` AC4: the default reader level writes for a child in every call; a level the profile names is written for instead (pass, 71bbe45); `test/writer-picture.test.ts:525` AC4: a part carries its words counted in code (pass, 71bbe45) | yes |
  | AC5 | `test/writer-picture.test.ts:546` AC5: in strict mode a story part reaches DeepSeek with only strict keywords, and the answer is still checked against the full schema (pass, 71bbe45); `test/writer-picture.test.ts:568` AC5: in JSON mode the story schema rides in the prompt, with no picture place, and the book schema is never changed (pass, 71bbe45); `test/writer-picture.test.ts:585` AC5: outline goes to the outline row, parts, Let's talk and play and the back cover to the write row; every call is metered against costRef (pass, 71bbe45); `test/writer-picture.test.ts:600` AC5: the key is in no prompt, log line or error, and the topic reaches the model as data (pass, 71bbe45) | yes |

  ```
  pre-review p6-f05-05-write-picture-book: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-33/p6-f05-05-write-picture-book
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (71bbe45) precedes the first commit that touches src/ (ebb9c33)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 21 test file(s) are this card's: test/ai-text-strict-schema.test.ts test/ai-text.test.ts test/book-model.test.ts test/book-schema-copy.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/languages.test.ts test/layout.test.ts test/library-download-local.test.ts test/library.test.ts test/orders-local-make.test.ts test/render.test.ts test/schema-check.test.ts test/validator.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-picture.test.ts test/writer.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/ai-text-strict-schema.test.ts
  PASS (t) test/ai-text.test.ts
  PASS (t) test/book-model.test.ts
  FAIL (t) test/book-schema-copy.test.ts failed: run it alone with: node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/book-schema-copy.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/languages.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/render.test.ts
  PASS (t) test/schema-check.test.ts
  PASS (t) test/validator.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer-picture.test.ts
  PASS (t) test/writer.test.ts
  REVIEW full (effort high): 367 changed source lines, over 200
  FAIL pre-review p6-f05-05-write-picture-book: 1 problem(s)
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: FAIL, 2026-12-31

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts (`SENTENCE_END` / `sentencesIn`, added at the end of the file); used at src/modules/writer/index.ts `writeStoryPart` (`n < 1 \|\| n > 3`) | A full stop after an honorific (Mr., Mrs., Dr., St.) counts as the end of a sentence. So a correct 3-sentence page counts as 4 and is refused. | I ran it on the fake adapter with no network. Page text "Mr. Fox found a red kite. He held it tight. The wind pulled hard." counts as 4. Each retry prompt says "page 2 has 4 sentences: a page holds 1 to 3 short sentences". After 3 calls the writer throws `WriterError` `invalid-answer`. Also miscounted: "Mrs. Hen laid an egg." (2) and "Dr. Owl looked at the moon." (2). Titled characters such as "Mr. Fox" are common in children's books and appear on nearly every page. A model that keeps the character's name keeps getting refused, so it pays for extra calls and the part, and with it the attempt, can fail. This breaks AC1's "1 to 3 sentences". Not Critical: picture books are off sale (plan Risk 4/12), and a retry sometimes recovers by shortening the page. |
| 2 | Medium | src/modules/writer/checks.ts `SENTENCE_END` | The counter undercounts in two cases. The single ellipsis character "…" (U+2026) does not end a sentence, although the three-dot "..." does. In Hindi, a pipe "\|" typed in place of the danda "।" is not counted. | "Pip waited… Then the sun came. He smiled. He ran." has 4 sentences but counts 3, so it is accepted. A Hindi page of 4 sentences separated by "\|" counts 1. Either way a 4-sentence page gets through the writer, which goes against AC1. The validator's sentence count or the overflow check would probably catch it later, at the cost of regenerating the part. |
| 3 | Medium | test/writer-picture.test.ts:237 | The test named "...a quote, an ellipsis and a decimal do not add one" does not pin the decimal rule. Every page it accepts has headroom under 3, so an extra count changes nothing. | Mutant: remove the `(?=\s\|$)` lookahead. "2.5" then ends a sentence ("Pip ran 2.5 miles... and then he rested." counts 3), and all 30 tests still pass. In production, "Pip ran 2.5 miles. He rested. He ate." would then be refused. Not a defect in the code today. |
| 4 | Medium | test/writer-picture.test.ts:309-334 (`PLANS`) | The plan's arithmetic for each extra is tested only with all four extras ordered or none. | Three mutants survive: (a) `hasKey = ordered.length > 0`, (b) the "Let's talk and play" section always taking 3 pages, (c) the contents page leaving out its two extras lines. Under (b), a 24-page order with only tips is planned at 23 pages (N-1), outside N to N+2, and nothing catches it. The fit in p6-f05-09 would correct it by whole pages. |
| 5 | Low | src/modules/writer/schemas.ts `storyPartSchema` (`text: page.properties.text`) | No test pins that a story page's text keeps the book schema's `Text` rule (no line breaks). | Mutant: `text: {type: 'string'}` survives. A page text with a newline would pass the writer and fail only later, in `book-model.validate`, after the attempt has spent its calls. Correct today. |
| 6 | Low | src/modules/book-model/types.ts (`StoryRef`) vs architecture/module-map.md:39 | The module map lists `story-part` and `lets-talk-and-play` inside `PartRef`. The code puts them in a separate `StoryRef` type (deviation 1). | A caller written against the map that types a story ref as `PartRef` gets a type error. The reason is sound (`generation/attempt.ts` reads `ref.chapter`) and is recorded in the book-model README and the handoff log. Follow-up: `p6-f05-09` folds it in, and the map is then made true. |
| 7 | Low | src/modules/writer/picture-plan.ts `picturePlan` | When the contents page count rounds up past what it needs, the book lands at N rather than N+1. | I swept N from 24 to 300, every combination of extras, with and without the tick: 288 of 8,864 plans come to exactly N by the code's own page model (never below N; part sizes always 3 to 5). This is inside N to N+2 but leaves no margin below. |

Notes:
- Full tier, effort high; not a chain card; not in tests/PENDING.
- pre-review.sh --tests: 21/21 files pass; writer-picture.test.ts 30/30; tsc clean; CI 52839184675 success on e352cc2b; merges cleanly with origin/master 707454c.
- book-schema-copy failure is not caused by this card: it fails identically on origin/master 707454c beside a 2.0 knowledge repo.
- 35 mutants: survivors in findings 3-5; the rest killed or equivalent.
- Deviations 1-6 all acceptable (deviation 1 as Low #6).
- Tests committed before code (71bbe45 before ebb9c33); diff inside the declared modules; no new dependency.
````

- Round 2: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/checks.ts:233 (`ABBREVIATION`), used at :234 `sentencesIn` | High 1 is fixed only for the eight Latin-script titles it lists, and those match only in title case. Other abbreviations of the same kind still count as a sentence end: Hindi "डॉ.", "Capt.", "Mt.", "a.m."/"p.m.", and "MR."/"mr.". | "डॉ. उल्लू ने चाँद देखा। वह मुस्कुराया। फिर वह सो गया।" (3 sentences) counts as 4 in a Deva book, so it is refused and asked again, and after 3 calls it ends in `invalid-answer`. Also counted as 4 though each has 3: "Capt. Crab waved. Pip waved. They smiled.", "Mt. Fuji was tall. Pip climbed. He rested.", "At 7 a.m. the bus came. Pip got on. He sat.". "MR. FOX RAN. HE HID." counts as 3 though it has 2. This is not High, because the titles a children's story usually gives a character (Mr., Mrs., Ms., Dr.) are now handled in English, and these cases are rarer. The orchestrator may weigh the Hindi "डॉ." case more heavily. |
| 2 | Medium | src/modules/writer/checks.ts:233 (`\p{Lu}` initial, `St`/`Jr`/`Sr`) | New undercounts introduced by the fix. A single capital letter, a street "St.", or a "Jr."/"Sr." at the real end of a sentence no longer ends the sentence, so a page of 4 sentences gets through the writer. | "This is the letter A. It is red. B is blue. C is green." counts 3 and is accepted. Alphabet picture books are a realistic case. "Pip walked down Main St. He saw a dog. It barked. He ran." counts 3. "Who is it? It is I. Pip smiled." counts 2. "Meet Jr. He is small." counts 1. This is the same class as round 1's Medium 2: the validator's sentence check (feature-04 AC14, out of scope here) would catch it later, at the cost of rewriting the part. |
| 3 | Low | test/writer-picture.test.ts:284-289; checks.ts:234 | Two mutants survive, and no realistic failure was identified for either. (a) Using the Devanagari pattern for every script, so a "\|" also ends a sentence in an English book. (b) Dropping the `end[0] === '.'` guard, so a mark such as "!" after an honorific is also skipped. No test pins that "\|" does not count in a Latin-script book. | English text with " \| " between sentences is not a realistic model answer, so there is no concrete failure today. |

Notes:
- High 1 is gone: the round-1 page counts 3; "Mr. and Mrs. Hen sat down. They ate." 2; "I saw Dr. Owl." 1; "He met A. Fox. The end." 2; "St. Bernard barked. Pip ran. He hid." 3.
- 4-sentence pages with honorifics still count 4. "|" counts only in Devanagari books.
- Mutants: all five round-1 mutants killed, plus the abbreviation skip, initial rule, "…", Deva "|", and "Latn" script. Survivors in row 3.
- Tests first: at 7080e81 the High 1 and Medium 2 tests fail; they pass after df85e3a.
- pre-review.sh --tests at bcf5039: all 21 files pass. CI 52844377354 success on bcf5039.
````
- Closure: Passed (round 2 `VERDICT: PASS`, two Mediums, one Low), 2026-12-31. All three filed as one follow-up card, `todo/p6-f05-05-write-picture-book.m1-sentence-counter-edges.md`. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--ci`) as `ab55a0d` on the app's master, branch head `7ab0431`. coordinator 2026-12-31: narrow merge suite (`test/writer.test.ts`, `test/writer-case.test.ts`, `test/writer-how-to.test.ts`, `test/writer-picture.test.ts`, `test/book-model.test.ts`, 241 of 241); full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52848702319 (`7ab0431`, Success). `test/book-schema-copy.test.ts` is excluded locally: a known pre-existing failure (the app's 1.1 copy against the knowledge repo's 2.0), fixed by `p6-f05-12-app-on-book-schema-2`; CI, with no knowledge repo beside it, skips it.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: `modules:` gains `ebook-app/test/writer-picture.test.ts`, the one test file this card creates (module-map §Files no module owns, ADR 0010 Decision 9; as `p6-f05-01` and `p6-f05-03` did). A new file: no card in `in-progress/` or `review/` holds it or `ebook-app/test` whole (checked). No existing test file is edited. Owner-delegated 2026-12-30: recommended option.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: pre-review at `e352cc2`: FAIL, 1 problem(s); the card's tests 20 pass, 1 fail; review tier full (effort high).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: implemented on `card/p6-f05-05-write-picture-book`, head `e352cc2` (failing tests `71bbe45` first, code `ebb9c33`, README `e352cc2`); CI run 149 Success. Choices for the reviewer and for `p6-f05-09`:
  (1) `StoryRef` (`{kind: 'story-part', part, pages}`, `{kind: 'lets-talk-and-play'}`) is a `book-model` type beside `PartRef`, not in it, and `writePart` takes `PartRef | StoryRef`: `generation/attempt.ts:179,190` reads `ref.chapter` from every `PartRef` but the back cover, so widening `PartRef` breaks `generation`'s type check, outside this card's modules. `p6-f05-09` folds it into `PartRef` when it writes picture books.
  (2) A picture book's `Outline` is `{title, chapters: [], parts: [{title, pages}], letsTalkAndPlay}`: `chapters` stays required (generation reads it) and is empty; `title` is the cover's.
  (3) The plan (`writer/picture-plan.ts`) is page-fit's English picture counts (`ac1_extras.csv`): opener 0.10, tips 0.38, worksheet 0.41, MCQs 0.94, QnA 0.76, key 0.41, contents 0.13 a line; parts round(story/4). Hindi has no measured picture page and is planned as English. 24 pages with all four extras gives the theme sample's 4 parts of 4 pages.
  (4) Picture MCQs are asked with exactly 3 options (picture `STYLE.md` §Validator and spec checks), inside the schema's 2 to 4: a tightening, not a loosening.
  (5) A story part takes no `feedback.targetWords`: a story page is a fixed box, so its words move no page (page-fit: picture books fit by whole pages).
  (6) A picture-book profile with the checklist is refused `unsupported` (the schema's `Profile` refuses it, AC16); the two older tests that expect a picture book to be refused (`test/writer.test.ts:410`, `test/writer-how-to.test.ts:372`) use profiles with the checklist, so they pass unchanged.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 1). head e352cc2, CI run 149 Success; book-schema-copy fail is the 2.0 vs 1.1 copy, not this card's
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to in-progress/. round 1 FAIL
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: round 1 FAIL fixed test-first (tests `7080e81`, code `df85e3a`, origin/master merged `bcf5039`): High 1, honorifics (Mr., Mrs., Ms., Dr., St., Prof., Jr., Sr.) and initials ("A.") end no sentence, the reviewer's three pages as tests; folded under the coordinator's exception to rule 6 (2026-12-31): Medium 2 (the "…" character ends a sentence, a "|" in a Devanagari book counts as a danda), Medium 3 ("Pip ran 2.5 miles. He rested. He ate." accepted at 3), Medium 4 (PLANS rows for each extra alone and N = 32 with every extra, which kill the three mutants), Low 5 (a story page with a line break is refused and asked again). Low 6 (fold `StoryRef` into `PartRef`, make module-map.md:39 true) and Low 7 (the plan lands at exactly N in 288 of 8,864 plans; the fit must handle it): no code change here, both recorded on `todo/p6-f05-09-attempt-makes-every-type.md`'s handoff log.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: pre-review at `bcf5039`: FAIL, 1 problem(s); the card's tests 20 pass, 1 fail; review tier full (effort high).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 2). round 1 fixes: head bcf5039, CI run 161 Success
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to done/. round 2 PASS; 1 follow-up
