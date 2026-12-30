---
id: p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only
title: "An ALL-CAPS text made only of CODE_WORDS (SORT AND FILTER) passes the writer language check: it has no counted letters left"
phase: 6
agent: implementer
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: []
reviewer: reviewer-code
milestone: D
repo: ebook-app
severity: High
parent: p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english
depth: 2
source: review of p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-443ddbb4
claimed_at: 2026-12-30T16:53:33+0530
branch: card/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only
review_round: 2
review_lines: 1
---

# p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only — fix surviving finding: all-caps-code-only

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

From `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english`'s round-2 verdict, unedited:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts:64-65 (`withoutCodeWords`), :77-84 (`counted` returns `''` when no letters are left), :97-99 (`letters.length > 0` guard); src/modules/writer/code-words.ts:18-37 (AND, OR, NOT, TRUE, FALSE, FIND, REPLACE, DATE, TIME, SORT, FILTER, ROWS, COLUMNS, INDEX, MATCH, TEXT, VALUE, LEFT, RIGHT, HOME, INSERT, DELETE ...) | AC2 is not met for the ALL-CAPS rule. AC2 says a text "wholly made of what it removes" must be counted whole. Under the new rule, an ALL-CAPS text made only of `CODE_WORDS` has no counted letters, so its group is skipped. That is the card's own hole: ALL-CAPS English accepted for a Hindi book. The round-1 fix brought it back. Round 0 (443a1df) and master both refuse every example in the next column. The author's conflict argument (`IF AND OR फ़ंक्शन` and `एक्सेल MADE EASY` have the same shape) does not apply here: these texts contain no Hindi letters to protect. No test covers a text made wholly of code words. The handoff log records this as residual (a). It is still graded as a finding: it contradicts the card's own AC2, and the fix round created it. | Calling `languageProblem` for a Hindi book on the branch at 3ed7475 accepts these chapter titles, each a standard Excel chapter name: `SORT AND FILTER`, `FIND AND REPLACE`, `DATE AND TIME`, `ROWS AND COLUMNS`, `INDEX AND MATCH`, `INSERT AND DELETE`, `TRUE OR FALSE`, `COUNT, SUM AND AVERAGE`, `LEFT, RIGHT AND MID`, `HOME`. The chapter `title` group holds one text, so a chapter with any of these titles passes in 1 call. An outline whose chapter titles are `ROWS AND COLUMNS` / `SORT AND FILTER` / `FIND AND REPLACE` / `DATE AND TIME` also passes `outlineGroups`, so every chapter title is English. Round 0 and master refuse all of these. Nothing later judges titles, so the English titles ship. |

## Reproduction

Start from the chain tip (`factory/scripts/chain.sh --tip p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only`; `split-code-cards.md` §Starting a chain card), which holds 3ed7475. Add tests to `test/writer.test.ts`, using its `refusedTitle`, `acceptedTitle`, `refusedChapterTitle`, `acceptedChapterTitle` and `hindiOutline` helpers, for a Hindi book:

```sh
# each of these as a chapter title (writePart, the chapter's own `title` group) and as the book title:
#   SORT AND FILTER / FIND AND REPLACE / DATE AND TIME / ROWS AND COLUMNS / INDEX AND MATCH /
#   INSERT AND DELETE / TRUE OR FALSE / COUNT, SUM AND AVERAGE / LEFT, RIGHT AND MID / HOME
# an outline whose chapter titles are ROWS AND COLUMNS / SORT AND FILTER / FIND AND REPLACE / DATE AND TIME
node --import ./test/helpers/tsx-register.ts --test test/writer.test.ts
```

Observed 2026-12-30 (round-2 review, at 3ed7475): each is accepted in 1 call.

## Acceptance criteria

Coordinator direction, owner-delegated 2026-12-30 (recommended option):

- [x] AC1 — Given each text in the reproduction, when the writer judges it for a Hindi book, then it is refused and asked again. The rule: a text, or a chapter-titles group, whose letters are ALL `CODE_WORDS` (no Hindi letters and no other counted letters) is counted whole, as English, so `SORT AND FILTER` and `ROWS AND COLUMNS` are refused, as a chapter title, as the book title, and as an outline's chapter-titles group.
- [x] AC2 — A lone function name with Hindi elsewhere in the same text stays accepted: `VLOOKUP फ़ंक्शन`, `VLOOKUP: “खोजो और लाओ”`, `IF AND OR फ़ंक्शन`, `SUM AVERAGE COUNT MAX MIN: पाँच ज़रूरी फ़ंक्शन`, `ऐरे फ़ॉर्मूला CTRL SHIFT ENTER से`, `प्रश्नपत्र VLOOKUP IFERROR`, and every other test already in `test/writer.test.ts` still pass. The class: state in the handoff log what else leaves a text with no counted letters (a formula alone, `#N/A` alone, a code-shaped token alone) and whether each is real content or the same hole; add a test for each one decided.
- [x] AC3 — The new tests are committed first and fail on 3ed7475 (the parent's head), and pass with the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/writer/checks.ts` | the defect |
| `ebook-app/src/modules/writer/code-words.ts` | the names left out |
| `ebook-app/test/writer.test.ts` | the tests to extend |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- The parent's round-2 Mediums 2-4 (Hindi plus code-word English, `#`/`_`/`.` token runs, ALL-CAPS product names): `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.m1-gathered`.
- The sibling fix cards `.f2-code-in-extras` and `.f3-masking-test` of `p6-f03-01-write-course-book.m1-gathered`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, round 2: 0 items fixed (round 1: 1, a helper declared after its first use).

Branch `card/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only`, made at the chain tip `origin/card/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english` (3ed7475). Commits: tests 8f5f135, fix 7d4acf6 (round 1), round-1 test 5006dd2, fix 841a18a (head, pushed, **not merged**: the chain stays open).

Round 1 High 1 fixed at the group level (coordinator's direction, owner-delegated 2026-12-30: recommended option): `counted` is back to 3ed7475's per-text rule, and `languageProblem` counts a group again with only code by its form removed (`namesCounted`) only when the whole group has no counted letters.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `test/writer.test.ts:715` (the ten reproduction texts, each as a chapter title and as the book title), `:722` (outline chapter titles `ROWS AND COLUMNS / SORT AND FILTER / FIND AND REPLACE / DATE AND TIME`, prompt names "the chapter titles"), `:731` (the same wholly quoted). Fix: `src/modules/writer/checks.ts:116-117` (a group with no counted letters is counted again with `namesCounted`, `:99`; `withoutCodeShapes` `:71`, shared `withoutAllCaps` `:59`) | yes |
| AC2 | `test/writer.test.ts:736` (the six titles AC2 names, as chapter title and book title, accepted in 1 call); `:743` (the class: a formula alone, `#N/A` / `#VALUE!` alone, `A1` / `F4` / `STDEV.S` / `LOG10` / `SUM(A1:A10)` alone accepted; a formula and `#N/A` as section headings among Hindi headings accepted); `:755` (round 1 High 1: five Hindi MCQs whose options are bare function names, the reviewer's set, accepted in 1 call). Every older test passes: 74/74 | yes |
| AC3 | AC1 tests (8f5f135) on 3ed7475's code: tests 73, pass 70, fail 3, the three AC1 tests. Round-1 test (5006dd2): at 7d4acf6 tests 74, pass 73, fail 1 (`:755`); with 3ed7475's `checks.ts` it passes (74: pass 71, fail 3, the AC1 tests only). At 841a18a: tests 74, pass 74, fail 0. The AC2 tests at `:736`, `:743` guard behaviour that must not change, so they pass before and after by design | yes |

Commands run, all with `DEEPSEEK_API_KEY= AI_API_KEY= AI_LIVE=`, at 841a18a: `npx tsc --noEmit` exit 0; `node --import ./test/helpers/tsx-register.ts --test test/writer.test.ts` 74/74. **The full `npm test` was not run**, on the coordinator's direction: the host's load average is about 900 and Postgres cannot start. The change is inside `src/modules/writer/checks.ts`, whose only users are `src/modules/writer/index.ts` and the writer tests. `chain.sh --check-base` from the worktree: `ok: HEAD holds every closed card of chain 'p6-f03-01-write-course-book.m1-gathered'`, exit 0. No `tests/PENDING` line names this card.

`factory/scripts/pre-review.sh` final output, at 841a18a:

```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only: all checks passed
```

## Review

- Reviewer agent: `reviewer-code`
- Round 1: FAIL, 2026-12-30 (`reviewer-code`), verdict verbatim:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts:92-93 (new fallback in `counted`), :107 (a group's letters are added up text by text); test/writer.test.ts:715-753 (no test has a code-only text inside a Hindi group) | The rule now counts **every** text made only of function names or keys as English, in every group, even when the other texts in that group are Hindi. AC1 only asks this for "a text, or a chapter-titles group" whose letters are all code words. The author records MCQs whose options are bare function names as residual risk, says such a group is refused "as master counts every ALL-CAPS word", and calls the cost "one more call". The probe shows that reasoning is wrong. Main counts every Devanagari character, vowel signs included, so main accepts this MCQ set at 0.77. At the parent's head 3ed7475 it is also accepted. Only this diff refuses it. This is a new regression on realistic content, of the same kind as the High in sibling `.f2-code-in-extras`. That card's acceptance criteria test only Python and JS code, so nothing later in the chain catches this case. | Take a Hindi Excel chapter whose `extras.mcqs` has 5 ordinary questions. Examples: "निम्न में से कौन सा लुकअप फ़ंक्शन नहीं है?", "किसी रेंज का कुल योग निकालने के लिए कौन सा फ़ंक्शन है?", and so on. Give them function-name options such as `VLOOKUP/HLOOKUP/XLOOKUP/SUMPRODUCT`, `SUM/SUMIF/SUMIFS/SUMPRODUCT`, `COUNT/COUNTA/COUNTIF/COUNTBLANK`, `TODAY/NOW/DATE/DATEVALUE`, `MAX/MAXA/MAXIFS/LARGE`. At 7d4acf6 `languageProblem` returns "the extras.mcqs is not in Hindi" (0.45 Devanagari letters). At 3ed7475 and on main it is accepted. With shorter questions, 3 of 5 MCQs with function-name options are already enough to be refused. The re-ask asks for Devanagari, but Excel function names cannot be written in Devanagari. Each refusal is a paid call, and 3 refusals end the chapter with `WriterError invalid-answer` (index.ts:31, :82). |
| 2 | Medium | src/modules/writer/checks.ts:59-60, :92 (`withoutCodeShapes` does not treat `+`-joined keys as code by form); handoff log, class decision (3) | The class decision says a code-shaped token alone counts for nothing. A key combination joined by `+` is code by its form, but it is now counted as English letters. No test covers it. | Section headings `ऐरे फ़ॉर्मूला` / `CTRL+SHIFT+ENTER` / `उदाहरण` for a Hindi book: refused at 7d4acf6, accepted at 3ed7475. A lone `CTRL+SHIFT+ENTER` title: refused at 7d4acf6, accepted at 3ed7475. (`CTRL+C` and `$A$1` were already refused at 3ed7475 because of their one-letter parts. That is not this diff.) |

Notes:
- Scope: AC1-AC3 against the diff 3ed7475..7d4acf6, which changes only `src/modules/writer/checks.ts` and `test/writer.test.ts`.
- Tests: `tsc --noEmit` exits 0 at both commits. At 8f5f135, 73 tests, 70 pass, 3 fail (the AC1 tests). At 7d4acf6, 73/73. AC3 is met.
- Probe 1 (whole-English ALL-CAPS from code words): all refused at 7d4acf6. AC1 is met.
- Probe 2 (lone function name with Hindi, a formula alone, an error value alone, a code-shaped token alone): all still accepted. AC2 is met as written.
- Probe 3 (MCQ options that are only function names): graded High, as finding 1.
- `chain.sh --check-base` exit 0. `chain.sh --may-merge` exit 2 (.f2 and .f3 open): closes unmerged, not a finding.
````

- Round 2: PASS, 2026-12-30 (`reviewer-code`, fresh), verdict verbatim:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/checks.ts:116-117 (the fallback runs only when the whole group has no counted letters) | The trade-off the author states holds as written. In a chapter-titles group that mixes code-only titles with Hindi ones, the code-only titles count for nothing. That is narrower than a literal reading of AC1 ("a text ... whose letters are ALL `CODE_WORDS` ... is counted whole"). It is not High: every case AC1 lists (chapter title, book title, an outline whose titles are all code words) is refused, and the next step catches the mixed case. `chapterGroups` checks each chapter's `title` as a group of one, so `SORT AND FILTER` is refused there. | Take a Hindi outline with the chapter titles `ROWS AND COLUMNS / SORT AND FILTER / FIND AND REPLACE / DATE AND TIME / INDEX AND MATCH / TRUE OR FALSE / एक्सेल परिचय / चार्ट`. It is accepted at 841a18a and at 3ed7475; master refuses it. Then `chapterPrompt` tells each of the six chapters it is "titled SORT AND FILTER" (and so on), and that chapter's own title check refuses the answer. The cost is at least one extra paid call per such chapter instead of one re-ask on the outline, and if the model keeps the dictated title three times, `WriterError invalid-answer`. English titles do not ship through this path. |
| 2 | Low | src/modules/writer/checks.ts:117 | The group rule also applies to section headings and extras. A group made only of bare function names is now refused, unlike at 3ed7475. Master also refuses it, so this is not a regression against main, and a re-ask can fix it by adding a Hindi word. This matches the author's class decision (4). | The section headings `VLOOKUP / HLOOKUP / XLOOKUP / INDEX MATCH` in a Hindi chapter cost one more call (accepted at 3ed7475, refused at 841a18a and on master). `VLOOKUP() / HLOOKUP()` are still accepted, as code by their form. |

Notes:
- Scope: 7d4acf6..841a18a and 3ed7475..841a18a change only the two declared modules. Tests come before code.
- `tsc --noEmit` exits 0 at 5006dd2 and 841a18a. `test/writer.test.ts`: at 5006dd2, 74 tests, 73 pass, 1 fail (the new MCQ test); at 841a18a, 74/74.
- Round-1 High 1 is fixed: the reviewer's MCQ set is accepted at 841a18a.
- AC1: every reproduction text and the all-code outline group are refused. AC2: all accepted cases still pass.
- No new Critical or High found.
- `chain.sh --check-base` exit 0. `--may-merge` exit 2 (.f2 and .f3 open): closes unmerged, not a finding.
````

**Closure:** Passed; closed unmerged per `split-code-cards.md` §Closing a chain card (`chain.sh --may-merge` exit 2: `.f2-code-in-extras` and `.f3-masking-test` open). The branch head is 841a18a; the branch is kept, since the chain tip needs it.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: created by split.sh from p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english round 2 (depth 2).
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: filled in. Finding verbatim; AC from the coordinator's direction (owner-delegated 2026-12-30: recommended option). Depth 2: a round-2 failure here is accepted and recorded (`split.sh --accept`), not split. Start from `factory/scripts/chain.sh --tip` (`split-code-cards.md` §Starting a chain card). Close unmerged unless `chain.sh --may-merge` exits 0. split.sh copied the reviewer as `high` (the parent's effort level, not its agent); corrected to `reviewer-code`.
- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4: claimed.

- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4: claimed; branch made at the chain tip (3ed7475) per `split-code-cards.md` §Starting a chain card. Finding confirmed real: on 3ed7475 each reproduction text is accepted in 1 call (the three AC1 tests fail there). Fix: in `counted`, when nothing counted is left after code is removed (and the quotes fallback is spent), the text is counted again with only code by its form removed (formulas, `#` errors, bracketed Latin after Hindi, and ALL-CAPS words with a digit, dot, underscore or a bracket after them); if letters remain, they were all function names and keys, and the text is counted whole. Hindi beside function names is untouched, since that path returns before the new step.
- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4: the class, what else leaves a text with no counted letters, decided: (1) a formula alone (`=SUM(A1:A10)`, `=VLOOKUP(A2,B:C,2,FALSE)`): real content, a table cell or a worksheet answer; counts for nothing, tested (`test/writer.test.ts:743`). (2) `#N/A` or `#VALUE!` alone: real content, an error value in a table; counts for nothing, tested (`:743`). (3) a code-shaped token alone (`A1`, `F4`, `STDEV.S`, `LOG10`, `SUM(A1:A10)` with no `=`): real content, a cell, a key or a call; counts for nothing, tested (`:743`). (4) a lone function name or key (`VLOOKUP`, `HOME`, `CTRL`): the same hole as `SORT AND FILTER`, since `HOME` the key and `HOME` the word cannot be told apart; counted whole, so refused as a group of one (`HOME` in `:715`).
- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4: residual, not a finding of this card: a text of only function names inside a Hindi group (an MCQ whose options are `VLOOKUP` / `HLOOKUP` / `XLOOKUP`, a table cell `SUM`) now has its letters counted in that group, as master counts every ALL-CAPS word. A group where those letters outweigh the Hindi is refused and asked again (one more call), never shipped in English. Full `npm test` not run (load about 900, Postgres cannot start; coordinator's direction). Not merged: the chain stays open; `chain.sh --may-merge` is the closer's step.
- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4: released to review/ (round 1). tests 8f5f135 fail 3 on 3ed7475; fix 7d4acf6, writer tests 73/73, tsc 0, check-base 0; full suite skipped (load ~900, no Postgres); not merged
- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4: released to in-progress/. round 1 FAIL: High 1 (code-only fallback per text) to fix; Medium 2 to the m1-gathered card
- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4: round 1 FAIL (High 1: the code-only fallback was per text, so Hindi MCQs with bare function-name options were refused; Medium 2: `+`-joined keys). Fixed High 1 test first (5006dd2 fails at 7d4acf6, passes on 3ed7475's code), then 841a18a: the fallback is per group, as the coordinator directed (owner-delegated 2026-12-30: recommended option). Medium 2 not fixed here (rule 6): added verbatim as AC5 of `todo/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.m1-gathered.md`. The group rule partly covers it: `CTRL+SHIFT+ENTER` among Hindi section headings is accepted again; a lone `CTRL+SHIFT+ENTER` title is still refused.
- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4: what the group rule changes against round 1. A code-only text inside a group that has other counted letters counts for nothing again, as at 3ed7475, which supersedes the round-1 residual about MCQ options. The cost, stated: an outline whose chapter titles mix code-only titles with Hindi ones (`ROWS AND COLUMNS` / `SORT AND FILTER` / `हिंदी अध्याय`) is judged on the Hindi titles alone and accepted, as at 3ed7475; AC1's chapter-titles case, where every title is code-only, is refused. The class decisions (1)-(4) above stand, with (4) now meaning "a group of only such names".
- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4: released to review/ (round 2). round 2: High 1 fixed at the group level, 841a18a; writer tests 74/74, tsc 0, check-base 0; full suite skipped (load ~900, no Postgres); not merged
- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4: round 2 PASS. Medium 1 and Low 2 (rule 6, code card) added verbatim as AC6 and AC7 of `todo/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.m1-gathered.md`, the follow-up that already gathers this card's round-1 Medium 2 and depends on this card. Closed unmerged; branch `card/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only` kept at 841a18a for the chain.
- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4: released to done/. round 2 PASS; closed unmerged (chain open)
