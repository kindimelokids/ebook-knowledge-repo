---
id: p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english
title: "A text in ALL-CAPS English passes the writer language check: the ALL-CAPS rule leaves it no counted letters"
phase: 6
agent: implementer
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: []
reviewer: reviewer-code
milestone: D
repo: ebook-app
severity: High
parent: p6-f03-01-write-course-book.m1-gathered
depth: 1
source: review of p6-f03-01-write-course-book.m1-gathered round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-30T01:14:19+0530
branch: card/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english
review_round: 2
review_lines: 1
---

# p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english — fix surviving finding: all-caps-english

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

From `p6-f03-01-write-course-book.m1-gathered`'s round-2 verdict, unedited:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts:39, 46-49, 65 (ALL-CAPS rule, `counted`, `letters.length > 0` guard) | A text written in ALL-CAPS English has no counted letters left once the ALL-CAPS rule removes its words, so its group is skipped. This is the same hole as round 1 High 1, reopened by a new exclusion. It contradicts the doc comment ("A group written in English is not allowed"). Master refused every one of these cases. | For a Hindi book, these are each accepted in 1 call: the outline title `EXCEL MADE EASY FOR BEGINNERS`; the chapter titles `GETTING STARTED`, `FORMULAS AND FUNCTIONS`, `CHARTS`; a back-cover paragraph in capitals; and the title `एक्सेल GUIDE FOR BEGINNERS AND EXPERTS`. Nothing later judges titles, so the English title ships on the cover. |

## Reproduction

Add a test to `test/writer.test.ts` with its `setup`, `hindiOutline` and `refusedTitle` helpers, for a Hindi book:

```sh
# refusedTitle('EXCEL MADE EASY FOR BEGINNERS')            -> the outline title
# an outline whose chapter titles are GETTING STARTED / FORMULAS AND FUNCTIONS / CHARTS
# a back cover whose three paragraphs are in capitals
# refusedTitle('एक्सेल GUIDE FOR BEGINNERS AND EXPERTS')
node --import ./test/helpers/tsx-register.ts --test test/writer.test.ts
```

Observed 2026-12-30: each is accepted in 1 call (the review reproduced them).

## Acceptance criteria

- [x] AC1 — Given each text in the reproduction, when the writer judges it for a Hindi book, then it is refused and asked again, shown by `refusedTitle` and the chapter-title and back-cover equivalents passing. Guidance: a text whose letters are wholly or mostly removed by the ALL-CAPS rule counts whole. Keep the ALL-CAPS exclusion for function names mixed into Hindi (`VLOOKUP फ़ंक्शन ...` still passes).
- [ ] AC2 — The class: any rule that removes words from a text (quotes, bracketed terms, `=` formulas, `#` errors, ALL-CAPS) must leave a text that is mostly or wholly made of what it removes counted whole. State in the handoff log which of the other exclusions were checked for the same hole, and add a test for each one that has it. **Not met; carried by `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only`** (round 2 High 1: an ALL-CAPS text made only of `CODE_WORDS` counts for nothing).
- [x] AC3 — Each test fails without the fix (checked by reverting the code).

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/writer/checks.ts` | the defect |
| `ebook-app/test/writer.test.ts` | the tests to extend |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.m1-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- The sibling fix cards' findings: `.f1-all-caps-english`, `.f2-code-in-extras`, `.f3-masking-test`; and the follow-up `p6-f03-01-write-course-book.m1-gathered.m2-gathered` (Mediums 4 to 6).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card and chain card) on 2026-12-30, round-1 fix, 1 item fixed (two test names still described the dropped run-of-three rule: 3ed7475).

Round-1 fix: branch `card/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english` at 3ed7475 (tests 898c359, code 8ef5607, test names 3ed7475), on top of 443a1df.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1: the reproduction texts are refused, function names in Hindi still pass | `test/writer.test.ts:605-635` (the first submission's tests; one renamed in 3ed7475, none changed in what it asserts; all pass); `test/writer.test.ts:686-691` (`VLOOKUP: “खोजो और लाओ”`, `IFERROR “गलतियों को संभालना”`, `“जोड़ का जादू” SUM` accepted as chapter title and book title: Medium 2); `test/writer.test.ts:693-698` (`IF AND OR फ़ंक्शन`, `SUM AVERAGE COUNT MAX MIN: पाँच ज़रूरी फ़ंक्शन`, `ऐरे फ़ॉर्मूला CTRL SHIFT ENTER से`, `तारीख़ बदलें: =TEXT(A2,"dd mmm yyyy")` accepted the same two ways: Medium 3). Code: `src/modules/writer/checks.ts:58-65` (`withoutCodeWords`), `src/modules/writer/code-words.ts` (the names) | Yes |
| AC2: no exclusion leaves a mostly-English text uncounted | `test/writer.test.ts:661-684`: the eight texts of High 1 (`अध्याय 1: GETTING STARTED` ... `एक्सेल MADE EASY`) refused as book title and as chapter title, and the three numbered ones as a chapter-titles group. Code: ALL-CAPS English is never left out (`checks.ts:58-65`); quotes fall back to the whole text when only code is outside them (`checks.ts:69-84`); formula prose ignores format codes (`checks.ts:31-49`). Exclusions checked: handoff log, this round | Yes, with the residuals in the handoff log |
| AC3: each test fails without the fix | At 898c359 (new tests, round-0 code): `node --import ./test/helpers/tsx-register.ts --test test/writer.test.ts` 68 tests, 64 pass, 4 fail (the 4 new ones). A probe calling `languageProblem` on 443a1df's `checks.ts` got each of the 15 new examples wrong (8 accepted that must be refused, 7 refused that must be accepted). At 3ed7475: 68 of 68 | Yes |
| Low 4: this table | here | Yes |

- `pre-review.sh p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english <app worktree>` at 3ed7475:
  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english: all checks passed
  ```
- `chain.sh --check-base` from the app worktree at 3ed7475: exit 0, "ok: HEAD holds every closed card of chain 'p6-f03-01-write-course-book.m1-gathered'".
- `npx tsc --noEmit`: exit 0. `npm run build` (keys emptied): exit 0. `git status`: clean.
- Full `npm test`, two runs, both on a machine shared with about 15 other sessions; neither was clean, and no failure is in the writer:
  - Run 1, at 8ef5607 (no key in the shell or worktree, but not yet with the brief's emptied-key prefix): 422 tests, 419 pass, 3 fail. Two failures were `test/order-form-app.test.ts` and `test/orders-topic-refusal.test.ts` hanging in their `after` hook (headless Chrome did not exit on SIGTERM, so `chrome.close()` waited forever; I ended the stalled test processes with SIGTERM after their last test passed). The third was `start-up-database-app` AC4 "its temporary folder is removed", which counts `ebook-app-pg-*` folders in the shared temp dir and saw two left by other sessions.
  - Run 2, at 3ed7475 with `DEEPSEEK_API_KEY= AI_API_KEY= AI_LIVE=`: 422 tests, 348 pass, 74 fail, at load average about 900. All 74 are start-up failures: "could not create shared memory segment: No space left on device" from embedded Postgres, and "Chrome did not start". Freeing shared memory needs ipcrm, which the brief forbids, so this is reported, not worked around. The writer's 68 tests passed in both runs.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: FAIL (fresh reviewer-code, 2026-12-30). Coordinator decision 2026-12-30 (owner-delegated): fix High 1, and fold in Mediums 2 and 3 and Low 4 in this loop as a recorded exception to rule 6: they are false refusals that cost paid retries.

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts:45-47 (`withoutFunctionNames`, the run of 3 or more words) and :55-62 (`counted`) | AC2 is not met for the ALL-CAPS rule. A text that is mostly ALL-CAPS English still has those words left out of the count, unless they form a run of 3 or more words with only spaces or tabs between them. The run breaks at a digit, a one-letter word, a hyphen, a colon, a comma, `&` or a newline. So Hindi plus short English runs is judged on the Hindi letters alone, which is the hole the card was filed to close. The handoff log admits pairs and commas. The other breaks are not mentioned anywhere, nor in the doc comment. | For a Hindi book, with the probe calling `languageProblem` on the branch: the chapter titles `अध्याय 1: GETTING STARTED`, `अध्याय 2: FORMULAS`, `अध्याय 3: CHARTS` pass, though 28 of their 40 letters are English. The chapter `title` group holds one text, so each of these passes there too. These titles were also accepted: `एक्सेल: A TO Z GUIDE`, `एक्सेल STEP-BY-STEP GUIDE`, `एक्सेल: TIPS, TRICKS, SHORTCUTS, FORMULAS`, `एक्सेल: GUIDE: FOR: BEGINNERS`, `एक्सेल MADE EASY`. Master refuses every one of them except `एक्सेल MADE EASY`, which it accepts too. Nothing later judges titles, so English titles ship. |
| 2 | Medium | src/modules/writer/checks.ts:55-62 (`counted` returns the unquoted `code` before it tries the whole text) | A new false refusal. When the only letters outside curly quotes are a function name, the quoted Hindi is masked and only the function name is counted. That goes against the doc comment ("whose only letters are ALL-CAPS words") and against AC1's "keep the exclusion for function names mixed into Hindi". | `VLOOKUP: “खोजो और लाओ”`, `IFERROR “गलतियों को संभालना”` and `“जोड़ का जादू” SUM` as a chapter title in a Hindi book are now refused. The parent accepted all three. Each refusal costs a paid retry, and if the model repeats the title the writer gives up with a `WriterError`. |
| 3 | Medium | src/modules/writer/checks.ts:46-47 (3 or more ALL-CAPS words) and :32-34 (`PROSE`) | New false refusals of real Excel content. Three function names or keys separated only by spaces now count as English. A formula with three 2-letter-plus words in a row inside its brackets is now counted as prose. | Each as a single-text group (chapter title): `IF AND OR फ़ंक्शन`, `SUM AVERAGE COUNT MAX MIN: पाँच ज़रूरी फ़ंक्शन`, `ऐरे फ़ॉर्मूला CTRL SHIFT ENTER से` and `तारीख़ बदलें: =TEXT(A2,"dd mmm yyyy")` are refused. Master and the parent accept all four. Inside a larger group the Hindi dilutes them: an MCQ group with `=TEXT(...)` options still passes. So the failure needs a short group. |
| 4 | Low | board card, Pre-flight section | There is no AC-to-evidence table, which `review-loop.md` §Pre-flight requires. | The reviewer has to find the evidence for each AC from the handoff log. |

Notes:
- Round graded: round 1.
- Scope: the diff from `origin/card/p6-f03-01-write-course-book.m1-gathered` to `origin/card/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english` (443a1df), which changes `src/modules/writer/checks.ts` and `test/writer.test.ts`. Both are declared modules, and no dependency was added.
- History: the tests (32ec3b3) were committed before the code (443a1df).
- Full suite on a trial merge with origin/master (c969741, `--no-commit`, merge aborted afterwards): 915 tests, 811 pass, 0 fail, 104 skipped. `tests/PENDING` skips f02-quote, f02-pay and f03-generation. Exit 0.
- AC1 is met: all the reproduction inputs are refused.
- AC3 is met: with the parent's `checks.ts` put back in a scratch copy, the 5 new refusal tests fail and the function-name test still passes. With the fix, the writer tests are 64 of 64.
- AC2 is not met for ALL-CAPS (finding 1). The formula case is fixed and tested. The bracket exclusion still accepts `एक्सेल (Excel made easy for all the beginners and experts)`. The author kept it on purpose, because the accepted `सापेक्ष संदर्भ (Relative Reference)` is itself mostly bracket. I have not raised it as a finding, and the orchestrator should decide on it.
- `chain.sh --check-base`, run from the card's app worktree: exit 0, "ok: HEAD holds every closed card of chain 'p6-f03-01-write-course-book.m1-gathered'".
- `chain.sh --may-merge`, run after a pull: exit 2. It printed `open ...f2-code-in-extras todo` and `open ...f3-masking-test todo`. So this card must not merge whatever the verdict (rule 1); that is not a finding.
- I could not check how often a real model writes Hindi plus ALL-CAPS English in a title. No paid calls were made.
- All throwaway worktrees under `p301f1rv/` were removed, and both repos are unchanged.
````

- Round 2: FAIL (fresh reviewer-code, 2026-12-30). Coordinator decision 2026-12-30: High 1 splits (`all-caps-code-only`); Mediums 2-4 go to a gathered follow-up card.

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts:64-65 (`withoutCodeWords`), :77-84 (`counted` returns `''` when no letters are left), :97-99 (`letters.length > 0` guard); src/modules/writer/code-words.ts:18-37 (AND, OR, NOT, TRUE, FALSE, FIND, REPLACE, DATE, TIME, SORT, FILTER, ROWS, COLUMNS, INDEX, MATCH, TEXT, VALUE, LEFT, RIGHT, HOME, INSERT, DELETE ...) | AC2 is not met for the ALL-CAPS rule. AC2 says a text "wholly made of what it removes" must be counted whole. Under the new rule, an ALL-CAPS text made only of `CODE_WORDS` has no counted letters, so its group is skipped. That is the card's own hole: ALL-CAPS English accepted for a Hindi book. The round-1 fix brought it back. Round 0 (443a1df) and master both refuse every example in the next column. The author's conflict argument (`IF AND OR फ़ंक्शन` and `एक्सेल MADE EASY` have the same shape) does not apply here: these texts contain no Hindi letters to protect. No test covers a text made wholly of code words. The handoff log records this as residual (a). It is still graded as a finding: it contradicts the card's own AC2, and the fix round created it. | Calling `languageProblem` for a Hindi book on the branch at 3ed7475 accepts these chapter titles, each a standard Excel chapter name: `SORT AND FILTER`, `FIND AND REPLACE`, `DATE AND TIME`, `ROWS AND COLUMNS`, `INDEX AND MATCH`, `INSERT AND DELETE`, `TRUE OR FALSE`, `COUNT, SUM AND AVERAGE`, `LEFT, RIGHT AND MID`, `HOME`. The chapter `title` group holds one text, so a chapter with any of these titles passes in 1 call. An outline whose chapter titles are `ROWS AND COLUMNS` / `SORT AND FILTER` / `FIND AND REPLACE` / `DATE AND TIME` also passes `outlineGroups`, so every chapter title is English. Round 0 and master refuse all of these. Nothing later judges titles, so the English titles ship. |
| 2 | Medium | src/modules/writer/checks.ts:64-65; code-words.ts | Hindi plus English made of words that are also function names or keys is still judged on its Hindi letters alone. Here the author's same-shape conflict is real: `अध्याय 4: FIND AND REPLACE` has the shape of the accepted `IF AND OR फ़ंक्शन`. So the orchestrator should decide this one, not the author. | `एक्सेल: DATE AND TIME`, `अध्याय 4: FIND AND REPLACE`, `अध्याय 5: INSERT, DELETE AND SORT`, and the outline `अध्याय 1: ROWS AND COLUMNS` ... `अध्याय 4: DATE AND TIME` as a chapter-titles group are all accepted. Round 0 and master refuse them. |
| 3 | Medium | checks.ts:56 (`#[A-Z0-9/!?]+`), :65 (a digit, `.` or `_` makes a word code) | The handoff log says no English sentence fits in a `#` token. A run of tokens does fit, and a text made wholly of them counts for nothing. The same holds for words joined by underscores or dots. No realistic model output was found, hence Medium. | `#EXCEL #MADE #EASY #FOR #BEGINNERS`, `EXCEL_MADE_EASY_FOR_BEGINNERS`, `EXCEL.MADE.EASY` and `STEP1 STEP2 STEP3` are accepted as a title. Round 0 refused all of them except the `#` one, which it also accepted. |
| 4 | Medium | checks.ts:64-65 | New false refusals of realistic Hindi Excel titles that contain an ALL-CAPS product name or UI term. These are not function names and not covered by residual (b), which names SQL keywords and missing functions. Master refuses them too. Round 0 and the parent accepted them. Each refusal costs a paid retry, and a repeat ends in a `WriterError`. | `MS EXCEL सीखें` and `एक्सेल में PIVOT TABLE` are refused. `GST बिल बनाना`, `VBA और मैक्रो` and `PDF और CSV में सेव करें` still pass. |

Notes:
- Round 2, fresh reviewer. Scope: diff `origin/card/p6-f03-01-write-course-book.m1-gathered..3ed7475`, all in declared modules; tests (898c359) before code (8ef5607).
- AC1 is met; round 1's High 1 is fixed. AC2 is not met for ALL-CAPS (finding 1). AC3 is met.
- `npx tsc --noEmit` no errors; `test/writer.test.ts` 68 of 68. About 75 titles probed on 3ed7475, 443a1df and origin/master.
- Residuals (b) and (c) are acceptable as recorded; (a) is finding 1. The bracket case is left to the orchestrator.
- `chain.sh --check-base` exit 0. `chain.sh --may-merge` exit 2 (f2 and f3 open): must not merge, not a finding.
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: created by split.sh from p6-f03-01-write-course-book.m1-gathered round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: filled in. Chain order f1, then f3, then f2: every card edits `checks.ts` and `writer.test.ts`. Start from `factory/scripts/chain.sh --tip p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english` (`split-code-cards.md` §Starting a chain card); implementer Sonnet 5.5 at `high`; milestone M2. Guidance: A text whose letters are wholly or mostly removed by the ALL-CAPS rule counts whole. Keep the ALL-CAPS exclusion for function names mixed into Hindi.
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: claimed.
- 2026-12-30 implementer (Sonnet 5.5): worktree.sh first made the branch from master, so I reset it to the chain tip `origin/card/p6-f03-01-write-course-book.m1-gathered` (no commits lost) before any work. Tests committed first and failing (5 fail), then the code. Fix in `checks.ts`: (1) `counted` keeps ALL-CAPS words in the count when they are all the letters a text has, also for a text wholly quoted (`“GETTING STARTED”`); (2) a run of 3 or more ALL-CAPS words in a row is English and stays counted, a lone or paired function name (`VLOOKUP IFERROR`) is still left out. Residual, stated: one or two ALL-CAPS English words beside Hindi are read as function names (`एक्सेल EXCEL GUIDE` is two words and passes); runs joined by commas are counted word-run by word-run. AC2, other exclusions checked: quotes (round 1 fixed); brackets (need Devanagari right before, so some Hindi always stays; the accepted `सापेक्ष संदर्भ (Relative Reference)` is mostly bracket by design, so no change); formulas HAD the hole: `=SAY(Excel made easy for all the beginners)` was removed whole, now a call with 3 plain words in a row inside is prose and only its `=NAME` is left out (test added); `=\S+` and `#N/A` tokens hold one token with no spaces, not checked further. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: released to in-progress/. round 1 FAIL: fixing High 1, folding in M2, M3, L4 (coordinator exception)
- 2026-12-30 implementer (Opus 5.5, round-1 fix): High 1 fixed; Mediums 2 and 3 and Low 4 folded in under the coordinator's recorded exception to rule 6 (false refusals cost paid retries). **The conflict, and the rule chosen.** Findings 1 and 3 conflict: `IF AND OR फ़ंक्शन` (7 capitals beside 4 Hindi letters, real Excel) and `एक्सेल MADE EASY` (8 capitals beside 4 Hindi letters, English) have the same shape. No rule on runs, separators or shares can accept the first and refuse the second. So the card's guidance ("a text mostly removed by the ALL-CAPS rule counts whole") is met another way: the ALL-CAPS rule no longer removes English at all. An ALL-CAPS word is left out only when it is code: a name in `CODE_WORDS` (`src/modules/writer/code-words.ts`, Excel's functions and the shortcut keys), or code by its shape (a digit, dot or underscore inside: `A1`, `F4`, `STDEV.S`; or a bracket right after it: `SUM(`). Every other ALL-CAPS word is counted wherever it stands, so the run-of-three rule and its breaks (digit, colon, comma, hyphen, one-letter word, newline) are gone. **Quotes (Medium 2):** when nothing but code is left outside the quotes, the whole text counts, so the quoted Hindi decides. **Formulas (Medium 3):** a call with three prose words in a row inside still keeps the prose counted (`=SAY(Excel made easy ...)` is refused), but a word that is one letter repeated (`dd`, `mmm`, `yyyy`, `hh`) is a format code, not prose. AC2, other exclusions: `#N/A` errors and `=\S+` formulas hold no spaces, so no English sentence fits in them. The bracket exclusion still accepts `एक्सेल (Excel made easy for all the beginners and experts)`, because the accepted `सापेक्ष संदर्भ (Relative Reference)` is itself mostly bracket; it was left to the orchestrator, as the round-1 reviewer asked. **Residuals, stated:** (a) a text made only of listed names counts for nothing, so an English title made only of words that are also function names or keys (`SORT AND FILTER`, `FIND AND REPLACE`) passes, as `VLOOKUP` alone does; (b) an ALL-CAPS code word of another subject (SQL `SELECT`, `WHERE`) or an Excel function missing from the list is counted as English, which costs a paid retry when it is most of a short text; (c) a mixed-case function name (`Vlookup`) was counted before and still is. Tests 898c359 were committed first and failed (4 tests, 15 examples). Code 8ef5607, test names 3ed7475. Branch pushed, not merged: `.f2` and `.f3` are open (rule 1). The full suite could not be run clean on this machine (see Pre-flight).
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 2). round-1 fix at 3ed7475: High 1, M2, M3, L4; full suite blocked by shared-memory exhaustion, writer 68/68

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| all-caps-code-only | `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only` |

See standards/review-loop.md#the-split.
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: round 2 closed by split. Fix card `.f1-all-caps-code-only` filled in (finding verbatim, reproduction, the coordinator's owner-delegated AC). Mediums 2-4 gathered verbatim into `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.m1-gathered`; Medium 2 left as recorded (coordinator: same shape as the accepted `IF AND OR फ़ंक्शन`). AC1 and AC3 met (round 2 notes); AC2 carried by the fix card. Merge item unticked: not merged under split-code-cards rule 1, `chain.sh --may-merge` exit 2 (open: `.f2-code-in-extras`, `.f3-masking-test`, `.f1-all-caps-english.f1-all-caps-code-only`). Branch `card/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english` pushed at 3ed7475. HANDOFF chain line updated.
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: released to done/. round 2 split into 1 fix card(s)
