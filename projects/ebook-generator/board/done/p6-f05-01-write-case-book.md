---
id: p6-f05-01-write-case-book
title: "Write a reference / case book as valid content: chapters by category, one-page cases in their heading set, English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/book-model, ebook-app/src/modules/writer, ebook-app/test/writer-case.test.ts]
depends_on: [p6-f03-01-write-course-book, p6-f03-book-model-version-time]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-30T22:34:59+0530
branch: card/p6-f05-01-write-case-book
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f05-01-write-case-book — Write a reference / case book as valid content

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

From a reference / case book's profile (English or Hindi, N pages, tier, reader level, extras, and its heading set),
`writer.outline(spec)` and `writer.writePart(spec, partRef, feedback?)` produce the book's content through `ai-text`
(a fake in tests), valid against schema 1.1's `CaseBody`: chapters by category, each case one page's worth of a title,
a photo description and seven parts in the heading set's slots, and each chapter's extras. It adds the case type to
`book-model` (`sectionsOf`) and `writer` (its prompts), which `p6-f03-01` created for Course. A surface split
(`task-sizing.md` §Splitting, 3): verified at `writer`'s interface; generation calls it in `p6-f05-09`.

## Why these dependencies

`p6-f03-01-write-course-book` creates `book-model` and `writer` and is the only other card on them.

## Acceptance criteria

- [ ] AC1 — Given a case profile in English and one in Hindi, each with `caseHeadingSet` `medical` and `general`, and
  `ai-text`'s fake, when `outline` and then `writePart` for every case and every chapter's extras run and the parts are
  assembled, then `book-model.validate` accepts the content (`CaseBody`), its chapters are categories each holding
  their cases, each case has a title, a photo description and seven parts written for the set's slots in order
  (medical: Complaints … Complications; general: Situation … What can go wrong; feature-05 AC12, AC13), and the Hindi
  book's running text is in Devanagari.
- [ ] AC2 — Given N = 24, 50 and 300 with no extras and with every extra, when `outline` runs, then it plans one case per
  page left after the front matter, each chapter's extras and the answer key, by page-fit's counts (a case 1 page,
  all five extras 2 pages a chapter), aiming at N+1; the chapter cap K bounds its chapters, never its cases
  (plan Risk 5; `known-issues-f03.md` §p5-02…f1-image-count-per-chapter round 2, finding 2); and
  `writePart(spec, {kind: 'case', chapter, case})` with `case` equal to the chapter's case count returns one more case
  whose title is not used elsewhere in the book (plan §Type interface).
- [ ] AC3 — Given extras ordered, when a chapter's extras are written, then it holds exactly the ordered ones in
  feature-05 AC18's order and AC19's numbers (3 tips, 1 worksheet, 5 MCQs, 3 QnA, 4 checklist statements), each MCQ
  with its one answer and explanation and each QnA with its model answer, kept for the answer key (AC20).
- [ ] AC4 — Given `feedback.targetWords` for a case part, when `writePart` rewrites the case, then the part comes back
  with its words counted in code (ADR 0004 B3); given an answer that is not valid JSON or fails the check, the retries
  of `p6-f03-01` AC4 apply (best valid answer kept); `sectionsOf('reference-case-book')` returns the order in plan
  §Type interface.
- [ ] AC5 — Given the case parts' schema, when `writer` asks for a part, then it goes through `ai-text`'s strict or JSON
  mode as `p6-f03-01` AC3 built it, the answer is checked against the full `book-model` schema, and
  `book-schema.json` is not loosened (`known-issues-adr.md` §ADR 0004 round 1, finding 3); usage is recorded by
  `metering` against `costRef`, no key appears in any log or test output, and the tests run on the fake, no network.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks rows 5, 7 | the outline shape, `partRef`, K |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §A. Parts and page order, every type, §C. Reference / case book, §F. Extras and the answer key | the case template |
| `projects/ebook-generator/architecture/book-schema.md` §How to read the schema, §Field trace (rows `Profile.caseHeadingSet`, `CaseBody.chapters`, `Extras.*`), §What the schema does not check | what valid content is |
| `projects/ebook-generator/architecture/book-schema.json` lines 1-936 (`$defs` `Profile`, `CaseBody`, `Extras`) | the schema |
| `projects/ebook-generator/prototypes/page-fit/README.md` §AC1: words per page and pages per extra, §AC3: long case pages | the counts the outline plans from |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision, §Settings, §The release bar, and what must change to clear it (B2, B3) | routing, retries, length |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `book-model`, `writer`, `ai-text`), §Allowed calls (row `writer`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f05.md` whole | the feature's list; accounted in the plan |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0004 round 1, findings 2-11, and round 2, findings 2-6 | by the rule (`writer`, `book-model`); AC5 is round 1, finding 3 |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation.f1-image-count-per-chapter round 2, findings 1-3 | by the rule (`writer`); AC2 is finding 2 |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `writer`, `book-model`); not fixed by the plan |

Known-issues lists by the rule for `book-model`, `writer` (re-run 2026-12-29): `known-issues-adr.md` §4,
`known-issues-f03.md` §4 (`book-model`; its entries are f03's, accounted in the plan) and §7, and the feature's
`known-issues-f05.md`.

## Out of scope

- How-to and picture books → `p6-f05-03`, `-05`. Laying the case out → `p6-f05-04`. The whole-page fit → `p6-f05-09`.
- Recording the heading set with the order → `p6-f02-14` (plan Risk 7, the coordinator's edit). The counts' check →
  `p5-03`'s cards. `ai-text`'s strict-mode conversion stays `p6-f03-01`'s: a change there is a new card, not this one.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 1 item fixed (a test's extras ref named a chapter its outline lacked).

Branch `card/p6-f05-01-write-case-book`, head `85dbfc0`, on app master `36dbfc2`; pushed, not merged. Not a chain card; not on a
`tests/PENDING` line. Commits: `061bbd7` failing tests only (run first: `book-model` has no export `casePartsOf`), `85dbfc0` the
code, plus one test-only fix and one more test (named in its message). Full suite: GitHub Actions run
https://github.com/kindimelokids/ebook-app/actions/runs/52800976567 (tsc, `npm test`, build) on `85dbfc0`: Success (run 86). Locally: `writer-case`
33 pass; `writer`, `book-model`, `validator`, `layout`, `tsx-modules`, `book-schema-copy` 231 pass, 0 fail; `tsc --noEmit` clean.
Course unchanged: every Course prompt and schema (outline, chapter, back cover; en and hi; with and without extras and a target)
dumped before the change and after it, byte-identical. No paid call (fake adapter, or a fake `fetch` for the two DeepSeek-format
tests; every `ai-text` in the file has a `fetch` that throws); no key or `.env.local` read. `node_modules` APFS-cloned from a
worktree with the same `package-lock.json`.

`pre-review.sh` output:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit (061bbd7) precedes the first commit that touches src/ (85dbfc0)
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
TESTS (t) 14 test file(s) are this card's: test/ai-text-strict-schema.test.ts test/ai-text.test.ts test/book-model.test.ts test/book-schema-copy.test.ts test/generation-one-attempt.test.ts test/generation.test.ts test/languages.test.ts test/layout.test.ts test/render.test.ts test/schema-check.test.ts test/validator.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer.test.ts
REVIEW full (effort high): 445 changed source lines, over 200
OK pre-review p6-f05-01-write-case-book: all checks passed
```

| AC | Evidence | Met |
|---|---|---|
| AC1 | `writer/index.ts` `caseOutline`, `writeCase`, `writeExtras`; `test/writer-case.test.ts` "AC1: a {en, hi} case book with the {medical, general} heading set ..." (4 tests: outline, every case, every chapter's extras and the back cover, assembled as `p6-f05-09` will, then `book-model.validate` accepts `CaseBody`; chapters are the outline's categories holding its cases; each case a title, a photo description and 7 parts; the fake answers the slots in reverse, and part k starts with slot k's label, so the writer puts them in the set's order: Complaints … Complications, Situation … What can go wrong; each case prompt names the seven headings in order; calls = 1 + cases + chapters + 1; the Hindi book's case titles and parts are > 50% Devanagari letters and every prompt names Hindi). Refusals: an English case for a Hindi book (running text), an English case title, an English outline, case titles alone in English (`case titles`), each asked again; no heading set, a Course `chapter` ref, a chapter or case outside the outline, no outline, an outline with no cases: `unsupported` before any call | Met |
| AC2 | `writer/case-plan.ts` `casePlan` (page-fit §AC1, §AC3 in hundredths: a case 1 page; extras ceil(sum) pages a chapter, all five 1.49 → 2; key 0.14 a chapter; contents 0.03 a line; cover, title, copyright, back cover; the disclaimer page when ticked); chapters max(3, round(N/8)) capped by K. Tests "AC2: {24, 50, 300} pages with {no extras, every extra}" (6 tests × both sets: the test counts the pages itself from page-fit's numbers, N+1, or N where the contents page would push one more case over, and one more case would not fit within N+1); "all five extras take 2 pages a chapter, one extra 1 ..."; "the chapter cap K bounds the chapters, never the cases" (K 2 at 300 pages: 2 chapters, ≥ 280 cases, within 2 of K 45's); "a disclaimer page from the tick takes a page from the cases"; an outline off the plan (a chapter or case short, a case over, a title twice in another case) asked again, over K after 3 calls `too-many-chapters`; "a case index equal to its chapter's case count writes one more case, titled anew" (the prompt lists every title as taken; a title used elsewhere, differing only in case and a space, refused with "already"); an existing case keeps its own title and may not take another's | Met |
| AC3 | `writer/schemas.ts` `extrasSchema` (the ordered extras only, each required, MCQ answer an integer and `explanation` required); `writeExtras` returns them in AC18's order. Tests: every extra in order tips, worksheet, MCQs, QnA, checklist with 3 / 1 / 5 / 3 / 4, each MCQ answered within its options and explained, each QnA with its model answer (en and hi); only those ordered, none ordered is `{part: {}, words: 0}` with no call; four MCQs, `answer: null`, no explanation or an extra not ordered refused and asked again; Hindi extras in English refused naming `extras.<name>`; a Hindi book's extras prompt asks for ⟦ ⟧ and the part comes back unmarked | Met |
| AC4 | `book-model` `sectionsOf('reference-case-book')` = `[titleBar, cases, extras]` (Course's unchanged), `casePartsOf(set)`, `caseSectionsOf(set)` = `[title, photo, …7]`; test "AC4: sectionsOf(reference-case-book) …". `ask` (f03-01's retries) for every case call: "a case carries its words counted in code; given a target …" (words = the part's, title and parts, photo description not counted; 3 calls, the re-ask names the counted words, the nearer valid answer kept); "not JSON or fails the schema … 3 bad answers are a typed failure" (re-asks carry "was not valid JSON" and the missing `whenToReview`; `invalid-answer` after 3, all 3 metered); the prompt's line budget 4, 2, 3, 5, 4, 2, 3 (page-fit §AC3) | Met |
| AC5 | Tests: strict mode (a case with an empty part, and extras with 4 MCQs, pass strict mode but not the full schema, so each is asked again; the tool schemas hold only strict keywords, every object lists all its keys as required; the beta address); JSON mode (the case schema rides in the prompt, no `photo` or `Image`); `bookSchema` byte-equal after; outline on the outline row, case, extras and back cover on the write row, `deepseek-flash`, the profile's tier; every call metered against `costRef`; the key in no error, stack, log line or prompt; the topic escaped as data | Met |

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/case-plan.ts:160-163 (and the card's Handoff log, residual risks) | The answer key is planned at 0.14 pages a chapter whenever MCQs or QnA are ordered. Page-fit measured that figure only with both ordered. The card says the error is "a page over at most", but it goes the other way: planning too many key pages leaves fewer case pages, so the book comes out short. | N=300, K=45, MCQs only: 38 chapters, so ceil(5.32) = 6 key pages are planned. If an MCQ-only key takes ≤0.10 a chapter (≤4 pages, not measured), the plan ends at N-1, which is below N to N+2, until p6-f05-09's fit adds cases. |
| 2 | Medium | src/modules/writer/index.ts:157-160, 168-170 | When an existing case is rewritten, the writer only refuses a title that belongs to another case in the outline. It does not hold the case to its own title. "One more case" is also checked against the outline's titles, not the titles actually written. | Outline [Case 1.1, Case 1.2]. The model retitles case 0 as "Zebra", which is accepted. Then `{kind:'case', chapter:0, case:2}` returns "Zebra", also accepted. The book now has two cases with the same title, against AC2's "not used elsewhere in the book", unless generation passes the written titles back in `spec.outline`. |
| 3 | Medium | src/modules/writer/checks.ts:195-198 | All seven parts of a case are judged as one 'running text' group at ≥50% Devanagari. This is the same rule as Course's running text, so one part written fully in English passes. | Hindi medical case, Treatment part an English dose table of about 40 of 150 words (27% Latin): accepted, and a whole part prints in English in a Hindi book. |
| 4 | Low | src/modules/writer/schemas.ts:639 | `photoDescription` is `Text`, which may be empty, and nothing checks it. | The model returns `photoDescription: ""`: accepted, and p6-f05-09 asks `images` for a case photo with no description. |
| 5 | Low | src/modules/generation/attempt.ts:26, 179 (outside this card's modules; note for p6-f05-09) | Since `PartRef` now includes `case` and `extras`, generation's two-way checks still type-check (`ref.kind === 'chapter' ? … : 'the back cover'`; `leftOf`), but they name every non-chapter ref wrongly. | Once p6-f05-09 passes a `{kind:'case'}` ref, a failure report calls it "the back cover"; `tsc` will not flag it. |

Notes:
- AC1-AC5 Met. Diff only `book-model`, `writer`, `test/writer-case.test.ts`; tests 061bbd7 before code 85dbfc0.
- At 85dbfc0: `tsc` clean; writer-case 33/33, writer 96/96, book-model 27/27. Trial merge with origin/master f8c2f1e clean. CI run 52800976567: Success.
- Course unchanged: every prompt, schema and adapter request at base 36dbfc2 and head is byte-identical (836,530 bytes).
- `casePlan` over 797,760 inputs: never null, never over K, no empty chapter, always N or N+1 by page-fit's counts. Unmeasured constants listed (contents 0.03 a line; MCQ-only or QnA-only key; Hindi case page; general set's budgets).
- Language checks reuse the merged code; `photoDescription` cannot reach a printed page. Retries bounded, every call metered, no key leaked. Six mutants killed.
````

Round 1 follow-ups (coordinator 2026-12-30): Low 4 folded (coordinator exception to rule 6): an empty or blank `photoDescription` is refused and asked again, test first (`e6df70b` test, `a6351e9` fix). Mediums 1-3 filed verbatim as `todo/p6-f05-01-write-case-book.m1-key-pages-by-kind`, `.m2-case-titles-held`, `.m3-per-part-language`. Low 5 noted on `todo/p6-f05-09-attempt-makes-every-type.md`.

- Closure: Passed (round 1 `VERDICT: PASS`, three Mediums, two Lows), 2026-12-30. Low 4 folded (coordinator exception to rule 6); Mediums 1-3 filed as follow-up cards; Low 5 noted on `p6-f05-09`. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `63f1493` on the app's master, branch head `746b531`. coordinator 2026-12-30: narrow merge suite (`npx tsc --noEmit` and `test/writer-case.test.ts`, `test/writer.test.ts`, `test/book-model.test.ts`, 157 of 157); full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52804272900 (`746b531`, Success).

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-c8968afb (architect, `p6-f02-map-sync-2` round 2 finding 4, coordinator-sanctioned): now depends on `p6-f03-book-model-version-time`, which also holds `ebook-app/src/modules/book-model`, so the small `versionTime` card goes first and the f03 chain (`p6-f03-10`) is not held behind this one (claim-protocol §Module exclusivity). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: `modules:` gains `ebook-app/test/writer-case.test.ts`, the one test file this card creates (module-map §Files no module owns, ADR 0010 Decision 9; claim.sh's scope warning). A new file: no card in `in-progress/` or `review/` holds it or `ebook-app/test` whole (checked). No existing test file is edited. Owner-delegated 2026-12-30: recommended option.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: implemented test-first on `card/p6-f05-01-write-case-book` (head `85dbfc0`); Pre-flight above. Choices, each owner-delegated 2026-12-30: recommended option: (1) English and Hindi both built and tested, as AC1 names both: the writer already writes Hindi, and every test runs on fakes, so Hindi costs nothing (A is English-only at the form, `f02-16`, not in `writer`). (2) `BookType` stays `'course'`: `layout`'s `Record<BookType, …>` (`imagePlaces`) would need a case entry, which is `p6-f05-04`'s; `sectionsOf` takes the new `SectionsType` (`BookType | 'reference-case-book'`). (3) `sectionsOf('reference-case-book')` is a case chapter's order `[titleBar, cases, extras]`; a case's is `caseSectionsOf(set)` = `[title, photo, …7]`, its slots `casePartsOf(set)` (medical `complaints … complications`, general `situation … whatCanGoWrong`). (4) The case outline also carries the book's `title`, as Course's does (the cover needs it). (5) A case's `Written` holds `part: {title, parts}` (no `photo`: `images` makes it) and `photoDescription`, one English sentence, not printed, not counted, not language-checked. (6) The model writes the seven parts by slot name; the writer puts them in the set's order. (7) The plan (`writer/case-plan.ts`): page-fit's counts in hundredths; the disclaimer page counted only on a tick (one the AI judge adds takes the book to N+2); where the contents would need one more page for the last case the plan is N, not N+2. (8) The outline judge holds the chapter count and the total of cases exactly; how the cases spread over chapters is the model's (each at least 1, by the schema); case titles are compared without case or extra spaces. (9) Case extras require each MCQ's `explanation` (AC3, for the answer key); Course's chapter schema is unchanged. (10) No extras ordered: `writePart` returns `{part: {}, words: 0}` with no call. (11) The back cover of a case book is written with the Course call, its prompt naming "a reference / case book".
  **For the coordinator (map sync, not edited: `architecture/` is outside this card's modules):** module-map `book-model` row gains `casePartsOf(set)`, `caseSectionsOf(set)`, types `CaseHeadingSet`, `SectionsType`, and "`BookType` gains the case type with `p6-f05-04`"; `writer` row: the case outline is `{title, chapters: [{title, cases: [{title}]}]}` (with `title`), a case's `Written` carries `photoDescription`, an `extras` part with none ordered is `{}` with no call. `p6-f05-04` must widen `BookType` and add the case's places to `layout`'s `PLACES`; `p6-f05-09` reads `photoDescription` for the case photo and adds `photo`, as the test's `assemble` does.
  **Residual risks:** whether DeepSeek keeps the exact chapter and case counts, the line budgets and the photo sentence in English is unverified (a paid call; ADR 0004 B1-B4, G3); page-fit measured the English case page only, so the Hindi case page's room and the contents' 0.03 a line are carried over unmeasured; an answer key for MCQs alone or QnA alone is planned at the measured 0.14 a chapter for both (a page over at most, still within N to N+2). Paid calls: none. Keys: none read.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 1). implemented test-first; branch card/p6-f05-01-write-case-book head 85dbfc0; CI run 52800976567 Success
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to done/. round 1 PASS; Low 4 folded
