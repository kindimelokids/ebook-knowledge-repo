---
id: p6-f05-01-write-case-book.m3-per-part-language
title: "A case's seven parts are language-checked as one group, so one part wholly in English passes"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer-case.test.ts]
depends_on: [p6-f05-01-write-case-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-31T05:00:28+0530
branch: card/p6-f05-01-write-case-book.m3-per-part-language
created: 2026-12-30
milestone: B
review_round: 1
review_lines: 1
---

# p6-f05-01-write-case-book.m3-per-part-language — A case's seven parts are language-checked as one group, so one part wholly in English passes

Implementer effort: Sonnet medium. Reviewer: reviewer-code, Opus high.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f05-01-write-case-book` round 1, 2026-12-30, Medium 3, verbatim from the reviewer:

| 3 | Medium | src/modules/writer/checks.ts:195-198 | All seven parts of a case are judged as one 'running text' group at ≥50% Devanagari. This is the same rule as Course's running text, so one part written fully in English passes. | Hindi medical case, Treatment part an English dose table of about 40 of 150 words (27% Latin): accepted, and a whole part prints in English in a Hindi book. |

## Acceptance criteria

- [x] AC1 — Given a case of a Devanagari book, when its answer is checked, then each of its seven parts is judged on its own (named by its slot in the re-ask), as well as its title.
- [x] AC2 — The reviewer's case is refused and asked again: a Hindi medical case whose Treatment part is an English dose table of about 40 of its 150 words (27% Latin); a test in `test/writer-case.test.ts`. A Hindi part with a dose table whose drug names are Latin among Hindi text stays accepted (the rule for code-like tokens and short bracketed Latin, as Course's).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/checks.ts` `caseGroups`, `languageProblem` | the groups and the rule |
| `ebook-app/src/modules/writer/index.ts` `writeCase` | where the check runs |
| `ebook-app/test/writer-case.test.ts` | the case writer's tests, where this card's go |
| `board/done/p6-f05-01-write-case-book.md` | §Review round 1, the finding; §Handoff log, the choices |

## Out of scope

- Course's running text rule (one group) is unchanged.
- Any module but `writer`: a change there is a re-cut.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-31, 0 items fixed.
- Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/52862859302 on head `3aa57c5`: Success (tsc, `npm test`, build). Not run locally (coordinator rule).
- `npx tsc --noEmit` clean at `3aa57c5`; `test/writer-case.test.ts` 54/54 locally, AI keys emptied, no paid call, no key read.
- Known local failure, not this card's: `test/book-schema-copy.test.ts` fails on this Mac (fixed by `p6-f05-12`); not in this card's test set, not touched.
- One existing test of `p6-f05-01-write-case-book` is edited, in this card's module `test/writer-case.test.ts`: `test/writer-case.test.ts:229` asked for "running text is not in Hindi", the group this card removes; it now asks for "the complaints part is not in Hindi" (the first part, judged alone). The card is on no `tests/PENDING` line.
- `caseGroups(written, slots)` gains its `slots` argument; it is internal to `writer` (`checks.ts`, not re-exported by `index.ts`), so no public interface changes. Course's `chapterGroups` running text is unchanged.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-01-write-case-book.m3-per-part-language at `3aa57c5` (base `7e45251`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 11 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 6 file(s), 6 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer-case.test.ts:229` AC1: an English case for a Hindi book is refused naming its first part, and asked again (pass, f5ea35a); `test/writer-case.test.ts:279` m3 AC1: a Hindi ${set} case with any one part wholly in English is refused naming that part by its slot, and asked again (pass, f5ea35a); `test/writer-case.test.ts:292` m3 AC1: a case's title is still judged on its own: one more case titled in English is refused naming its title (pass, f5ea35a) | yes |
  | AC2 | `test/writer-case.test.ts:300` m3 AC2: the reviewer's case, a Hindi medical case whose Treatment is an English dose table (about 40 of 150 words), is refused and asked again (pass, f5ea35a); `test/writer-case.test.ts:325` m3 AC2: a Hindi Treatment whose dose table names its drugs in Latin among Hindi text is accepted in one call (pass, f5ea35a) | yes |

  ```
  pre-review p6-f05-01-write-case-book.m3-per-part-language: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-33/p6-f05-01-write-case-book.m3-per-part-language
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (f5ea35a) precedes the first commit that touches src/ (3aa57c5)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 6 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-picture.test.ts test/writer.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer-picture.test.ts
  PASS (t) test/writer.test.ts
  REVIEW light (effort medium): 11 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-01-write-case-book.m3-per-part-language: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/checks.ts:206-209 | The author's open risk, measured. A short part is now judged alone. A Devanagari "letter" excludes vowel signs, so a Hindi word counts about 2-3 letters while one Latin drug name counts about 22. A short Hindi part that names a drug or a test without brackets now gets refused. | Refused: followUp `सात दिन बाद दोबारा दिखाएँ; Amoxicillin-clavulanate का कोर्स पूरा करें।` (20 Devanagari letters against about 22 Latin). Refused: followUp `तीन महीने बाद HbA1c और Lipid profile दोबारा कराएँ।`. Refused: diagnosis `निदान: Type 2 Diabetes Mellitus, Metformin पर नियंत्रित नहीं।`. Refused: investigations `CBC, ESR, CRP और छाती का X-ray; ...` (unknown ALL-CAPS words count as English). Refused: a Treatment table of three bare drug names with short Hindi cells (42 of 91 letters). Accepted: the same drug in a follow-up that is 13 or more Hindi words, or fills both lines (32/54 and 61/83), and any drug in brackets after Devanagari. Before this change all of these passed as one case group. Each refusal costs one metered re-ask, and the re-ask ("write all of it in the Devanagari script") pushes the model to transliterate drug and test names. A case fails only if 3 answers in a row are refused. Nothing shows that happening: the code has no live Hindi case output, and the re-ask states the fix plainly. So this is extra cost and forced transliteration, not a lost case. If live runs show models keeping bare Latin names after the re-ask, raise this to High. |

Notes:
- Light tier; diff 7e45251..3aa57c5; card's 6 test files 343 pass, 0 fail, 83 skipped; writer-case 54/54.
- Mutants killed: merged group (4 fail); title group dropped (2); wrong slot names (4).
- The :229 edit is legitimate: same claim, only the removed group's name changed; in the tests-first commit.
- English book path unchanged (languageProblem returns null for non-Deva).
- Tests first (f5ea35a before 3aa57c5); declared modules only; CI run taken from the card's record.
````

Round 1 follow-up (coordinator 2026-12-31): Medium 1 filed verbatim as `todo/p6-f05-01-write-case-book.m4-latin-terms-in-short-parts`.

- Closure: Passed (round 1 `VERDICT: PASS`, one Medium), 2026-12-31. Medium 1 filed as a follow-up card. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `5349072` on the app's master, branch head `fb9682c`. coordinator 2026-12-31: narrow merge suite (`test/writer-case.test.ts`, 54 of 54); full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52865137005 (`fb9682c`, Success).

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: filed from Medium 3 of `p6-f05-01-write-case-book` round 1 (coordinator instruction; rule 6 follow-up card).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: pre-review at `3aa57c5`: OK, all checks passed; the card's tests 6 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: implemented test-first on `card/p6-f05-01-write-case-book.m3-per-part-language` (tests `f5ea35a`, code `3aa57c5`). `caseGroups` judges the title and each of the seven parts as its own group, `<slot> part`, so the re-ask reads "the treatment part is not in Hindi: write all of it in the Devanagari script"; the slot names are those the case prompt already uses. The per-text rules (code-like tokens, short bracketed Latin after Devanagari, quotes) are Course's, unchanged. Residual risks: a part that is short (Diagnosis or Follow-up, 2 lines) is now judged alone, so a short Hindi part holding a long Latin drug name not in brackets could be refused where it passed before; each re-ask is metered and bounded (3 answers). Paid calls: none. Keys: none read. CI run 52862859302 Success.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 1). implemented test-first; branch card/p6-f05-01-write-case-book.m3-per-part-language head 3aa57c5; CI run 52862859302 Success
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to done/. round 1 PASS; 1 follow-up
