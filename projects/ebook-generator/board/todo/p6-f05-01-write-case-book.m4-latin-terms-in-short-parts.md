---
id: p6-f05-01-write-case-book.m4-latin-terms-in-short-parts
title: "A short Hindi case part that names a drug or a test in Latin without brackets is refused, now each part is judged alone"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/writer/checks.ts, ebook-app/test/writer-case.test.ts]
depends_on: [p6-f05-01-write-case-book.m3-per-part-language]
milestone: side
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-31
---

# p6-f05-01-write-case-book.m4-latin-terms-in-short-parts — A short Hindi case part that names a drug or a test in Latin without brackets is refused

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

Source: review of `p6-f05-01-write-case-book.m3-per-part-language` round 1, 2026-12-31, Medium 1, verbatim from the reviewer:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/checks.ts:206-209 | The author's open risk, measured. A short part is now judged alone. A Devanagari "letter" excludes vowel signs, so a Hindi word counts about 2-3 letters while one Latin drug name counts about 22. A short Hindi part that names a drug or a test without brackets now gets refused. | Refused: followUp `सात दिन बाद दोबारा दिखाएँ; Amoxicillin-clavulanate का कोर्स पूरा करें।` (20 Devanagari letters against about 22 Latin). Refused: followUp `तीन महीने बाद HbA1c और Lipid profile दोबारा कराएँ।`. Refused: diagnosis `निदान: Type 2 Diabetes Mellitus, Metformin पर नियंत्रित नहीं।`. Refused: investigations `CBC, ESR, CRP और छाती का X-ray; ...` (unknown ALL-CAPS words count as English). Refused: a Treatment table of three bare drug names with short Hindi cells (42 of 91 letters). Accepted: the same drug in a follow-up that is 13 or more Hindi words, or fills both lines (32/54 and 61/83), and any drug in brackets after Devanagari. Before this change all of these passed as one case group. Each refusal costs one metered re-ask, and the re-ask ("write all of it in the Devanagari script") pushes the model to transliterate drug and test names. A case fails only if 3 answers in a row are refused. Nothing shows that happening: the code has no live Hindi case output, and the re-ask states the fix plainly. So this is extra cost and forced transliteration, not a lost case. If live runs show models keeping bare Latin names after the re-ask, raise this to High. |

Milestone `side`: Hindi is deferred; the product is English-only for now. Work on fakes only.

## Acceptance criteria

- [ ] AC1 — Each of the reviewer's refused examples above (the followUp with `Amoxicillin-clavulanate`, the followUp with `HbA1c और Lipid profile`, the diagnosis `Type 2 Diabetes Mellitus, Metformin`, the investigations `CBC, ESR, CRP और छाती का X-ray`, and a Treatment table of three bare drug names with short Hindi cells) is accepted, or is accepted after a stated rule (for example, discounting known drug and test tokens, or weighting Devanagari by syllable). The rule chosen is stated in the code's comment and in the handoff log; a test in `test/writer-case.test.ts` for each example.
- [ ] AC2 — A part wholly in English is still refused, named by its slot (as `m3` AC1); a test in `test/writer-case.test.ts`.
- [ ] Test-first: the tests are committed, and fail, before the code.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/checks.ts` `caseGroups`, `languageProblem`, `counted` | the groups and the rule |
| `ebook-app/test/writer-case.test.ts` | the case writer's tests, where this card's go |
| `board/done/p6-f05-01-write-case-book.m3-per-part-language.md` | §Review round 1, the finding |

## Out of scope

- Course's running text rule is unchanged, unless the stated rule applies to every group alike and Course's tests pass unchanged.
- Any file but the two in `modules:`: a change elsewhere is a re-cut.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: filed from Medium 1 of `p6-f05-01-write-case-book.m3-per-part-language` round 1 (coordinator instruction; rule 6 follow-up card).
