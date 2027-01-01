---
id: p6-f12-03-writer-keeps-the-book-language
title: "Write the book in its book language whatever the topic's, with terms in its script and digits 0-9"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer-language.test.ts]
depends_on: [p6-f05-05-write-picture-book, p6-f05-12-app-on-book-schema-2]
milestone: D
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T11:23:26+0530
branch: card/p6-f12-03-writer-keeps-the-book-language
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f12-03-writer-keeps-the-book-language — The writer's language rules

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

A user who types the topic in English and orders a Hindi book gets a Hindi book (feature-12 AC13): every prompt of
`writer` names the book language, never the topic's. A Hindi book writes each technical term in Devanagari with its
English form after it in brackets (AC15), and puts code, formulas, titles and English shown as its subject inside “ ”
or a table, which `p6-f12-02`'s check counts as set apart (AC22a). Digits the AI writes in a script's own form become 0-9 before any
check sees them (AC9, as `p5-08` edited it), so no part is regenerated for them. The rules are
`plans/feature-12-languages.md` §Languages interface row "writer rules", for all four types.

## Why these dependencies

`p6-f05-05-write-picture-book` is the last open card on `writer` (`p6-f03-01` → `p6-f05-01` → `-03` → `-05`); after it all
four types' prompts exist, and every suite AC5 names is upstream.

## Acceptance criteria

- [ ] AC1 — Given a profile with `language` `hi` and a topic typed in English (and one typed in Devanagari with
  `language` `en`), when `outline` and `writePart` run on `ai-text`'s fake for each of the four types, then every prompt
  the fake receives names the book language (code and English name) as the language to write in, and none asks for
  the topic's language.
- [ ] AC2 — Given a Hindi profile, then each part prompt states that a technical term is written in Devanagari with
  its English form after it in brackets in English letters, and that code, commands, formulas, titles and English shown
  as the subject go inside “ ” (U+201C, U+201D), never straight quotes, or in a table; given an English profile,
  neither line is in any prompt (plan Risk 21).
- [ ] AC3 — Given the fake answering a part with "अध्याय ३", "२०२६" and "٣" (Arabic-Indic) in its Texts, when the
  answer passes the schema check, then the content holds "अध्याय 3", "2026" and "3"; an answer holding only 0-9 comes
  back unchanged byte for byte, and `profile` is never changed (known-issues-f12 m4, plan Risk 3).
- [ ] AC4 — Given an English and a Hindi Course book on the fake whose answers all pass, then `metering` records one
  `outline` call and one `write` call per part, as `p6-f03-01`'s tests count them: the rules and the digit step add no
  `ai-text` call (plan Risk 15).
- [ ] AC5 — Given the earlier suites, then the tests `p6-f03-01`, `p6-f05-01`, `p6-f05-03` and `p6-f05-05` wrote pass
  with no edit; each is in this card's `depends_on` closure.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-12-languages.md` §Languages interface (rows writer rules, `language`), §Risks (rows 2, 3, 15, 21) | the rules and the options weighed |
| `projects/ebook-generator/specs/features/feature-12-languages.md` §Acceptance criteria (AC9, AC13, AC15, AC22a) | the behaviour |
| `projects/ebook-generator/adr/0004-text-ai.md` §Decision | prompts, the schema check, the routing |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.md` §Acceptance criteria | `outline`, `writePart`, the fake |
| `projects/ebook-generator/board/done/p6-f05-05-write-picture-book.md` §Acceptance criteria | the last type's prompts |
| `projects/ebook-generator/architecture/module-map.md` §Modules (row `writer`), §Allowed calls (row `writer`) | interfaces |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule (the feature planned); m4 is AC3; its §p5-08-plan-f12-languages round 1, findings 3, 6-9, 12-13 included, finding 3 (`writer`): open, accounted in the plan; its §p5-08-plan-f12-languages round 2, findings 1-7 (tagged `writer`) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/adr/known-issues-adr.md` §4 | by the rule (tagged `writer`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §7 | by the rule (tagged `writer`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §4 | by the rule (tagged `writer`); accounted in the plan |

Known-issues lists by the rule for `writer` (re-run 2026-12-29): the four above.

## Out of scope

- Judging what the AI wrote → `p6-f12-02` (`language`), `p6-f04-11` (characters), `p6-f03-07` (simplicity in the book's language).
- Rewrites and fixes (F7, F10) → their plans, which reuse these prompts. The other seven languages → their launches.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-02, 0 items fixed (the self-review's 11 mutants were all killed by the first test set: nothing to add).

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f12-03-writer-keeps-the-book-language at `51f795d` (base `6053688`), 2027-01-02: OK, all checks passed. Review tier: light (effort medium): 50 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 22 file(s), 22 pass, 0 fail: `test/book-schema-2.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-language.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer-language.test.ts:94` AC1: a ${type} book in Hindi on a topic typed in English: every outline and part prompt asks for Hindi (hi), never the topic's English (pass, 6ee5c35); `test/writer-language.test.ts:104` AC1: a ${type} book in English on a topic typed in Devanagari: every outline and part prompt asks for English (en), never Hindi or Devanagari (pass, 6ee5c35) | yes |
  | AC2 | `test/writer-language.test.ts:123` AC2: every part prompt of a Hindi ${type} book states the technical-term line and the “ ” line; no prompt of an English one holds either (pass, 6ee5c35); `test/writer-language.test.ts:140` AC2: the “ ” line asks the writer not to quote the titles it writes itself (known-issues-f12 round 2, finding 6) (pass, 6ee5c35) | yes |
  | AC3 | `test/writer-language.test.ts:170` AC3: a Hindi chapter answered with "अध्याय ३", "२०२६" and "٣" comes back with "अध्याय 3", "2026" and "3", in one call (pass, 6ee5c35); `test/writer-language.test.ts:178` AC3: an answer holding only 0-9 comes back unchanged byte for byte (pass, 6ee5c35); `test/writer-language.test.ts:184` AC3: the outline's titles, the back cover and a story page are Texts the AI wrote: their own digits become 0-9 too (pass, 6ee5c35); `test/writer-language.test.ts:203` AC3: every decimal digit set Unicode has (each numbering system Intl knows, 76 of them) becomes 0-9 by its value (pass, 6ee5c35); `test/writer-language.test.ts:217` AC3: the digits become 0-9 before the checks: a new case titled "मामला १.१" is refused as the title of case "मामला 1.1", and asked again (pass, 6ee5c35); `test/writer-language.test.ts:233` AC3: the profile is never changed: the user's own digits in the topic stay as typed, in the profile and in every prompt (pass, 6ee5c35) | yes |
  | AC4 | `test/writer-language.test.ts:261` AC4: a ${lang} Course book of 3 chapters whose answers all pass is metered as one outline call and one write call per part (pass, 6ee5c35) | yes |
  | AC5 | `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 test/writer.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-picture.test.ts` on `51f795d`: 245 tests, 245 pass, 0 fail (the suites of `p6-f03-01`, `p6-f05-01`, `p6-f05-03`, `p6-f05-05`; `git diff b8a2bf0..51f795d -- test/writer.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-picture.test.ts` is empty); also in pre-review's run above | yes |

  ```
  pre-review p6-f12-03-writer-keeps-the-book-language: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-36/p6-f12-03-writer-keeps-the-book-language
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (6ee5c35) precedes the first commit that touches src/ (51f795d)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 22 test file(s) are this card's: test/book-schema-2.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-language.test.ts test/writer-picture.test.ts test/writer.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/book-schema-2.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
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
  REVIEW light (effort medium): 50 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f12-03-writer-keeps-the-book-language: all checks passed
  ```
<!-- pre-review.sh: end -->

- Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/53032585527 on `51f795d` (tsc, `npm test`, build): Success.
  Locally only the card's files, `npx tsc --noEmit` (exit 0) and pre-review's 22 files.
- Failing first: `6ee5c35` (tests only) run with the code stashed: 21 tests, 3 pass, 18 fail. The 3 that passed before the code
  are the byte-for-byte 0-9 answer, the unchanged profile and the English metering: guards that the rules change nothing they must not.
- Self-review mutants (each applied to src alone, `test/writer-language.test.ts` run, src restored; all killed; round 1 L5: as lines):
- Mutant: `src/modules/writer/prompts/shared.ts:21` `languageName(profile)` to `"English"`, killed by `test/writer-language.test.ts:94` (4 fail)
- Mutant: `src/modules/writer/prompts/shared.ts:53` `SET_APART_LINES[profile.language.code]` to `SET_APART_LINES.hi`, killed by `test/writer-language.test.ts:104`, `:123` (8 fail)
- Mutant: `src/modules/writer/prompts/shared.ts:53` the Hindi lines' spread dropped, killed by `test/writer-language.test.ts:123`, `:140` (5 fail)
- Mutant: `src/modules/writer/index.ts:89` `asciiDigits(answer.json)` to `answer.json`, killed by `test/writer-language.test.ts:170`, `:203`, `:236`, `:280` (5 fail)
- Mutant: `src/modules/writer/index.ts:89` digits turned only at `return` (after the checks), killed by `test/writer-language.test.ts:236` (1 fail)
- Mutant: `src/modules/writer/digits.ts:18` `(code - first) % 10` to `code - first`, killed by `test/writer-language.test.ts:203` (1 fail)
- Mutant: `src/modules/writer/digits.ts:11` `/gu` to `/u` (first digit only), killed by `test/writer-language.test.ts:170`, `:203`, `:236` (5 fail)
- Mutant: `src/modules/writer/digits.ts:26` arrays returned unwalked, killed by `test/writer-language.test.ts:170`, `:184`, `:203` (4 fail)
- Mutant: `src/modules/writer/digits.ts:27` objects returned unwalked, killed by `test/writer-language.test.ts:170` and the rest of AC3 (5 fail)
- Mutant: `src/modules/writer/prompts/shared.ts:22` ", whatever language or script the topic is written in" dropped, killed by `test/writer-language.test.ts:94`, `:104` (8 fail)
- Mutant: `src/modules/writer/prompts/shared.ts:34` ", never inside straight quotes \" or '" dropped, killed by `test/writer-language.test.ts:123` (4 fail)
- Mutant: `src/modules/writer/index.ts:89` digits turned only when `spec.profile.language.code === "hi"` (round 1 Medium 3, reviewer's survivor (a)), killed by `test/writer-language.test.ts:217` (1 fail; added in `8e9de64`)
- Mutant: `src/modules/writer/digits.ts:26` arrays inside arrays (table rows) left unwalked (round 1 Medium 3, reviewer's survivor (b)), killed by `test/writer-language.test.ts:225` (1 fail; added in `8e9de64`)

- Round 1 folds (coordinator exception to rule 6, 2027-01-02: Medium 3 and Low 5 fixed on this card after a PASS):

  | Finding | Reproduced? | Change | Verified by |
  |---|---|---|---|
  | M3 | yes: both reviewer survivors passed all 21 tests at `4b48b70`'s parent `51f795d` | tests only, `8e9de64`: an English book's outline title `Class १० basics` comes back `Class 10 basics` (`test/writer-language.test.ts:217`); a worksheet table cell `१० मिनट` comes back `10 मिनट` (`:225`) | the two `- Mutant:` lines above marked round 1 Medium 3: each now fails 1 test; `test/writer-language.test.ts` 23/23 on `8e9de64` |
  | L5 | yes: pre-review printed WARN (m) | the mutant table rewritten as `- Mutant:` lines | this Pre-flight |

  Mediums 1, 2 and 4 are follow-up cards in `todo/` (`.m1-digits-as-subject`, `.m2-writer-check-quoted-english`, `.m3-own-titles-unquoted`).

- Choices a reviewer should see: (1) the digit step sits in `ask`, right after `ai.complete` returns (past the schema check) and
  before the writer's own checks, so a retry, the kept best answer, outline titles, picture, photo and figure descriptions all get it;
  (2) it is `writer/digits.ts`, not `languages.digitsToAscii`: that lists 8 zeros for what a user types, and the plan's rule is every
  `\p{Nd}` (Gujarati, Gurmukhi, Odia, full-width ... included), proved against all 76 digit sets `Intl` knows; `languages` is not this
  card's module to widen; (3) the two Hindi lines are in `bookFacts`, so the outline prompts carry them too, and the “ ” line says
  "titles of books, songs or programs" and "Leave the chapter, section and part titles you write unquoted" (known-issues-f12 round 2,
  finding 6); (4) the language line now reads "Write all the book's text in ..." (was "every word"), since a Hindi book's bracketed
  English terms and set-apart English are words not in Hindi.
- Residual: the marked-code line (⟦ ⟧, Hindi chapters, how-tos and extras) and the new “ ” line both speak of code; a model may write
  “⟦code⟧”, which `unmarked` turns into “code”, set apart as `p6-f12-02` reads it. Not proved on a real model (no paid call).

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (not payment, refund or deletion code: HANDOFF §Decisions 2026-12-28). Author: `implementer`, Sonnet 5.5 at `medium` (app code, HANDOFF §Decisions 2026-12-27, 2026-12-28).
- Round 1: PASS, 2027-01-02

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/digits.ts:11-29 (the rule itself is spec AC9 and f12 plan writer rule (c)) | Every `\p{Nd}` digit in every Text becomes 0-9. That includes digits shown as the subject, digits inside “ ” and digits inside marked code. The code does what the plan says. The gap is in AC9, which makes no exception for digits that are the subject. | I checked this on the fake. A Hindi counting book's paragraph `हिंदी अंक “१” को एक और “२” को दो पढ़ते हैं।` comes back as `“1” को एक … “2” को दो`. The MCQ "दो का हिंदी अंक कौन-सा है?" gets options `1,2,3,4`, so its answer is meaningless. Marked code `⟦int("४२")⟧` becomes `int("42")`, although the marking line says to write code exactly. So no Hindi or English book can ever show a Devanagari numeral. Only the owner can change this: it needs an AC9 or known-issues-f12 entry. |
| 2 | Medium | src/modules/writer/checks.ts:122-132, 85-93 (placedLetters, counted; existing code, not in this diff) | The new line tells a Hindi book to put taught English inside “ ”. The writer's own `languageProblem` refuses exactly that in MCQs and worksheets: it masks only ⟦ ⟧ there. It also counts a text that is entirely inside “ ” as a whole. The f12 plan never mentions the writer's own check, only p6-f12-02's. | I checked this on the fake. A Hindi spoken-English chapter with MCQ options `“How are you?”`, `“Good morning”` and so on is refused 3 times, then throws `invalid-answer` ("the extras.mcqs is not in Hindi"). Code written only in “ ” in MCQ options, with no ⟦ ⟧, fails the same way. Master already behaved like this before the card, so it is not a regression. But it means AC22a cannot be met for MCQs and worksheets. |
| 3 | Medium | test/writer-language.test.ts (AC3 block) | Two of my mutants survive: (a) converting digits only when `language.code === 'hi'`; (b) not walking nested arrays, which are table rows. The code is correct today: I checked that an English book's title `Class १० basics` becomes `Class 10 basics` and a Hindi worksheet table cell `१० मिनट` becomes `10 मिनट`. But no test pins either path. In this module `unmarked` is already gated on `marksCode(profile)`, so a later refactor could easily gate the digit step the same way. | If someone gates `asciiDigits` by language or script, an English book on a Devanagari topic, such as "कक्षा १० गणित", ships `Class १०`, and every test stays green. |
| 4 | Medium | src/modules/writer/prompts/shared.ts:34 | The line puts "titles of books, songs or programs" inside “ ”. It exempts only "the chapter, section and part titles you write". The book's own title, case titles and how-to step titles are not exempted (known-issues-f12 round 2, finding 6, is only partly covered). I have not tested this on a real model. | A Hindi outline could come back with title `“पायथन की शुरुआत”`. The cover would then print the quotes, since the assembled cover title is `outline.title`. No check catches it. |
| 5 | Low | card Pre-flight | The self-review mutants are in a table, not in the `- Mutant: <file:line> …, killed by …` lines that review-lessons asks for. | `pre-review.sh` prints WARN (m) for this card. |

Notes:
- Full review at high effort; only writer and the declared test file changed; not a chain card.
- writer-language 21/21 (3 pass, 18 fail on the test-only commit); the four earlier writer suites 245 pass unedited; tsc clean.
- English prompt wording change pins nothing; “⟦code⟧” traced end to end with nothing marked twice.
- All 770 \p{Nd} code points match Python's unicodedata.decimal; the order (after schema, before checks) is right.
- origin/master 6053688 applies with no conflict.
- Mutants: 9 run, 7 killed; survivors in finding 3.
- For the owner: finding 1 is a spec decision. Finding 2 needs a planner to schedule the writer's check against AC22a.
````

- Closure: Passed (round 1 `VERDICT: PASS`, four Mediums, one Low), 2027-01-02. Medium 3 and Low 5 folded on the card (coordinator exception to rule 6); Mediums 1, 2 and 4 filed as `todo/p6-f12-03-writer-keeps-the-book-language.m1-digits-as-subject.md`, `.m2-writer-check-quoted-english.md`, `.m3-own-titles-unquoted.md`. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--ci`) as `cb63c4d` on the app's master, branch head `ac79196` (head CI https://github.com/kindimelokids/ebook-app/actions/runs/53186553409, Success); merge commit CI https://github.com/kindimelokids/ebook-app/actions/runs/53189675318, Success (one lost race, re-merged). coordinator 2027-01-02: narrow merge suite (`test/writer-language.test.ts`); full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53189675318.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: written by `p5-08-plan-f12-languages` (plan `plans/feature-12-languages.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: coordinator-delegated loading edit after `p5-08-plan-f12-languages` round 2 (PASS): Files to load now names known-issues-f12 §p5-08-plan-f12-languages round 2, findings 1-7 in its whole-list row.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names these 2 upstream cards in `board/done/`, not `board/todo/` (`p6-f03-01`, `p6-f05-05`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-31 planner: `depends_on` + `p6-f05-12-app-on-book-schema-2` (B), which shares `writer`/`book-model` with this card: the pair is ordered B first, not by a B card waiting on a later milestone (`plans/milestones.md` §Dependency conflicts). No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: `modules:` gains `ebook-app/test/writer-language.test.ts`, the one test file this card creates (module-map §Files no module owns, ADR 0010 Decision 9; as `p6-f05-01`, `-03` and `-05` did). A new file: no card in `in-progress/` or `review/` holds it or `ebook-app/test` whole (checked). No existing test file is edited. Owner-delegated 2026-12-30: recommended option.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: pre-review at `51f795d`: OK, all checks passed; the card's tests 22 pass, 0 fail; review tier light (effort medium).
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: implemented on `card/p6-f12-03-writer-keeps-the-book-language`, head `51f795d` (tests `6ee5c35` first, failing 18 of 21), base `b8a2bf0`; origin/master since at `6053688` touches only `generation`. CI Success: https://github.com/kindimelokids/ebook-app/actions/runs/53032585527. Pre-flight filled, 11 self-review mutants killed. No paid AI call; AI keys empty throughout. Released to review.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). implemented, CI Success on 51f795d
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: round 1 PASS recorded; M3 (tests `8e9de64`) and L5 folded as the coordinator's exception to rule 6; M1, M2, M4 filed as `.m1-digits-as-subject` (with the owner-delegated decision, also in known-issues-f12 §p6-f12-03 round 1, finding 1), `.m2-writer-check-quoted-english`, `.m3-own-titles-unquoted`. origin/master merged into the branch (`4b48b70`).
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: merged as `cb63c4d` (merge-card.sh attempt 2 of 4: attempt 1 refused, the head lacked master; origin/master merged in as `ac79196`, CI Success run 53186553409; merge commit CI run https://github.com/kindimelokids/ebook-app/actions/runs/53189675318 Success). Released to done.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 1 PASS; M3 L5 folded; 3 follow-ups
