---
id: p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.m1-gathered
title: "Writer language check follow-ups: Hindi plus code-word English, runs of #/_/. tokens, ALL-CAPS product names"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: [p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads, p6-f05-12-app-on-book-schema-2]
milestone: D
repo: ebook-app
source: review of p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english round 2, 2026-12-30
created: 2026-12-30
claimed_by:
claimed_at:
branch:
---

# p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.m1-gathered — Writer language check follow-ups: Hindi plus code-word English, runs of #/_/. tokens, ALL-CAPS product names

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english` round 2 (FAIL, 2026-12-30): its Mediums 2-4, each row verbatim as the reviewer wrote it (the verdict is on that card's `## Review`). Its High 1 split into `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only`, which this card waits on: both edit `checks.ts` and `writer.test.ts`.

This is a follow-up card (`.m<n>`), so it is not a member of the split-code chain (`split-code-cards.md` §The chain and its tip). Its branch starts from main once the chain has merged.

## Acceptance criteria

- [ ] AC1 — Finding 2 (Medium), `src/modules/writer/checks.ts:64-65; code-words.ts`: "Hindi plus English made of words that are also function names or keys is still judged on its Hindi letters alone. Here the author's same-shape conflict is real: `अध्याय 4: FIND AND REPLACE` has the shape of the accepted `IF AND OR फ़ंक्शन`. So the orchestrator should decide this one, not the author." Concrete failure: "`एक्सेल: DATE AND TIME`, `अध्याय 4: FIND AND REPLACE`, `अध्याय 5: INSERT, DELETE AND SORT`, and the outline `अध्याय 1: ROWS AND COLUMNS` ... `अध्याय 4: DATE AND TIME` as a chapter-titles group are all accepted. Round 0 and master refuse them." **Coordinator decision, 2026-12-30: leave as recorded.** These texts have the same shape as the accepted `IF AND OR फ़ंक्शन` (a little Hindi beside ALL-CAPS words that are all function names), and refusing them would refuse real Excel content too. Done when: the handoff log records this decision, and a test pins the current behaviour, so that a later change to it is a deliberate one: `अध्याय 4: FIND AND REPLACE` accepted, alongside `IF AND OR फ़ंक्शन`.
- [ ] AC2 — Finding 3 (Medium), `checks.ts:56 (#[A-Z0-9/!?]+), :65 (a digit, . or _ makes a word code)`: "The handoff log says no English sentence fits in a `#` token. A run of tokens does fit, and a text made wholly of them counts for nothing. The same holds for words joined by underscores or dots. No realistic model output was found, hence Medium." Concrete failure: "`#EXCEL #MADE #EASY #FOR #BEGINNERS`, `EXCEL_MADE_EASY_FOR_BEGINNERS`, `EXCEL.MADE.EASY` and `STEP1 STEP2 STEP3` are accepted as a title. Round 0 refused all of them except the `#` one, which it also accepted." Done when: each of the four is refused as a book title and as a chapter title for a Hindi book, while `#N/A`, `#DIV/0!`, `A1`, `F4`, `STDEV.S` and `NETWORKDAYS.INTL` beside Hindi stay accepted (for example: only a known error is an error token; a dotted or underscored word is code only when its parts are not all English words).
- [ ] AC3 — Finding 4 (Medium), `checks.ts:64-65`: "New false refusals of realistic Hindi Excel titles that contain an ALL-CAPS product name or UI term. These are not function names and not covered by residual (b), which names SQL keywords and missing functions. Master refuses them too. Round 0 and the parent accepted them. Each refusal costs a paid retry, and a repeat ends in a `WriterError`." Concrete failure: "`MS EXCEL सीखें` and `एक्सेल में PIVOT TABLE` are refused. `GST बिल बनाना`, `VBA और मैक्रो` and `PDF और CSV में सेव करें` still pass." Done when: `MS EXCEL सीखें` and `एक्सेल में PIVOT TABLE` are accepted for a Hindi book, the three that pass still pass, and `एक्सेल MADE EASY` and the other refusals of the `.f1-all-caps-code-only` card stay refused.
- [ ] AC4 — Every new test fails first on the head it starts from, and the full `npm test`, `tsc --noEmit` and `npm run build` pass.
- [ ] AC5 — From `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only` round 1, Medium 2, verbatim: `src/modules/writer/checks.ts:59-60, :92 (`withoutCodeShapes` does not treat `+`-joined keys as code by form); handoff log, class decision (3)`: "The class decision says a code-shaped token alone counts for nothing. A key combination joined by `+` is code by its form, but it is now counted as English letters. No test covers it." Concrete failure: "Section headings `ऐरे फ़ॉर्मूला` / `CTRL+SHIFT+ENTER` / `उदाहरण` for a Hindi book: refused at 7d4acf6, accepted at 3ed7475. A lone `CTRL+SHIFT+ENTER` title: refused at 7d4acf6, accepted at 3ed7475. (`CTRL+C` and `$A$1` were already refused at 3ed7475 because of their one-letter parts. That is not this diff.)" Done when: a `+`-joined key combination is code by its form, so the section headings above and a lone `CTRL+SHIFT+ENTER` title are accepted for a Hindi book, with a test for each.
- [ ] AC6 — From `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only` round 2, Medium 1, verbatim: `src/modules/writer/checks.ts:116-117 (the fallback runs only when the whole group has no counted letters)`: "The trade-off the author states holds as written. In a chapter-titles group that mixes code-only titles with Hindi ones, the code-only titles count for nothing. That is narrower than a literal reading of AC1 ("a text ... whose letters are ALL `CODE_WORDS` ... is counted whole"). It is not High: every case AC1 lists (chapter title, book title, an outline whose titles are all code words) is refused, and the next step catches the mixed case. `chapterGroups` checks each chapter's `title` as a group of one, so `SORT AND FILTER` is refused there." Concrete failure: "Take a Hindi outline with the chapter titles `ROWS AND COLUMNS / SORT AND FILTER / FIND AND REPLACE / DATE AND TIME / INDEX AND MATCH / TRUE OR FALSE / एक्सेल परिचय / चार्ट`. It is accepted at 841a18a and at 3ed7475; master refuses it. Then `chapterPrompt` tells each of the six chapters it is "titled SORT AND FILTER" (and so on), and that chapter's own title check refuses the answer. The cost is at least one extra paid call per such chapter instead of one re-ask on the outline, and if the model keeps the dictated title three times, `WriterError invalid-answer`. English titles do not ship through this path." Done when: that outline is refused once, naming its chapter titles, while the Hindi MCQs with bare function-name options (`test/writer.test.ts`, the `.f1-all-caps-code-only` MCQ test) stay accepted in 1 call.
- [ ] AC7 — From `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only` round 2, Low 2, verbatim: `src/modules/writer/checks.ts:117`: "The group rule also applies to section headings and extras. A group made only of bare function names is now refused, unlike at 3ed7475. Master also refuses it, so this is not a regression against main, and a re-ask can fix it by adding a Hindi word. This matches the author's class decision (4)." Concrete failure: "The section headings `VLOOKUP / HLOOKUP / XLOOKUP / INDEX MATCH` in a Hindi chapter cost one more call (accepted at 3ed7475, refused at 841a18a and on master). `VLOOKUP() / HLOOKUP()` are still accepted, as code by their form." Done when: the behaviour for a group of only bare function names other than a title is decided and recorded in the handoff log (refused as now, or accepted), and a test pins it.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/writer/checks.ts` | the rules |
| `ebook-app/src/modules/writer/code-words.ts` | the names left out |
| `ebook-app/test/writer.test.ts` | the tests to extend |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.md` | the round-2 verdict, its handoff log and residuals |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only.md` | its round-1 and round-2 verdicts (AC5-AC7) and class decisions |

## Out of scope

- High 1 of the same verdict: `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only`.
- The bracket exclusion (`एक्सेल (Excel made easy for all the beginners and experts)` accepted): left to the orchestrator by both reviews, not a finding.
- `p6-f03-01-write-course-book.m1-gathered`'s other fix cards (`.f2-code-in-extras`, `.f3-masking-test`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: created from `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english` round 2, Mediums 2-4 verbatim (`review-loop.md` §Follow-up cards). Medium 2 left as recorded by the coordinator's decision: it has the same shape as the accepted `IF AND OR फ़ंक्शन`.
- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4 (coordinator's direction, owner-delegated 2026-12-30: recommended option): AC5 added, Medium 2 of `.f1-all-caps-code-only` round 1, verbatim (rule 6: a Medium is not fixed in that card). At `.f1-all-caps-code-only`'s 841a18a (the fallback moved to the group level) the section-headings example is accepted again, since its group has Hindi letters; a lone `CTRL+SHIFT+ENTER` title is still refused.
- 2026-12-30 s-Prashants-MacBook-Pro-443ddbb4 (coordinator's direction, owner-delegated 2026-12-30: recommended option): AC6 and AC7 added, Medium 1 and Low 2 of `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only` round 2 (PASS), verbatim (rule 6, code card). Files to load gains that card's done path, for its verdicts.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: depends_on re-pointed from the closed chain card `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only` to the chain's open card `p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras.f1-colon-lines-and-property-reads` (split-code-cards.md §The held scope, step 2).
- 2026-12-31 planner: `depends_on` + `p6-f05-12-app-on-book-schema-2` (B), which shares `writer`/`book-model` with this card: the pair is ordered B first, not by a B card waiting on a later milestone (`plans/milestones.md` §Dependency conflicts). No criterion changed.
