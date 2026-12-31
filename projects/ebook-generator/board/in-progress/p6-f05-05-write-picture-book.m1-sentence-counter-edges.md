---
id: p6-f05-05-write-picture-book.m1-sentence-counter-edges
title: "Picture-book sentence counter: the abbreviations it still overcounts and the sentence ends it now misses"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/writer/checks.ts, ebook-app/test/writer-picture.test.ts]
depends_on: [p6-f05-05-write-picture-book]
milestone: side
repo: ebook-app
severity: Medium
source: review of p6-f05-05-write-picture-book round 2, 2026-12-31 (findings 1-3)
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T10:20:59+0530
branch: card/p6-f05-05-write-picture-book.m1-sentence-counter-edges
created: 2026-12-31
---

# p6-f05-05-write-picture-book.m1-sentence-counter-edges — Picture-book sentence counter: overcounts and undercounts left after round 2

## INDEX
1. [Goal](#goal)
2. [Findings, verbatim](#findings-verbatim)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Gathered: the three findings of `p6-f05-05-write-picture-book` round 2 (PASS), filed as one follow-up card under
`review-loop.md` §Follow-up cards. `writer`'s `sentencesIn` (`src/modules/writer/checks.ts`) counts a picture-book page's sentences
(feature-05 AC15: 1 to 3). After round 1's fix it still overcounts some abbreviations and now undercounts some real sentence ends.
Test-first: commit the failing tests before the code.

## Findings, verbatim

Round 2 verdict of `p6-f05-05-write-picture-book` (in its §Review), rows copied word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/checks.ts:233 (`ABBREVIATION`), used at :234 `sentencesIn` | High 1 is fixed only for the eight Latin-script titles it lists, and those match only in title case. Other abbreviations of the same kind still count as a sentence end: Hindi "डॉ.", "Capt.", "Mt.", "a.m."/"p.m.", and "MR."/"mr.". | "डॉ. उल्लू ने चाँद देखा। वह मुस्कुराया। फिर वह सो गया।" (3 sentences) counts as 4 in a Deva book, so it is refused and asked again, and after 3 calls it ends in `invalid-answer`. Also counted as 4 though each has 3: "Capt. Crab waved. Pip waved. They smiled.", "Mt. Fuji was tall. Pip climbed. He rested.", "At 7 a.m. the bus came. Pip got on. He sat.". "MR. FOX RAN. HE HID." counts as 3 though it has 2. This is not High, because the titles a children's story usually gives a character (Mr., Mrs., Ms., Dr.) are now handled in English, and these cases are rarer. The orchestrator may weigh the Hindi "डॉ." case more heavily. |
| 2 | Medium | src/modules/writer/checks.ts:233 (`\p{Lu}` initial, `St`/`Jr`/`Sr`) | New undercounts introduced by the fix. A single capital letter, a street "St.", or a "Jr."/"Sr." at the real end of a sentence no longer ends the sentence, so a page of 4 sentences gets through the writer. | "This is the letter A. It is red. B is blue. C is green." counts 3 and is accepted. Alphabet picture books are a realistic case. "Pip walked down Main St. He saw a dog. It barked. He ran." counts 3. "Who is it? It is I. Pip smiled." counts 2. "Meet Jr. He is small." counts 1. This is the same class as round 1's Medium 2: the validator's sentence check (feature-04 AC14, out of scope here) would catch it later, at the cost of rewriting the part. |
| 3 | Low | test/writer-picture.test.ts:284-289; checks.ts:234 | Two mutants survive, and no realistic failure was identified for either. (a) Using the Devanagari pattern for every script, so a "\|" also ends a sentence in an English book. (b) Dropping the `end[0] === '.'` guard, so a mark such as "!" after an honorific is also skipped. No test pins that "\|" does not count in a Latin-script book. | English text with " \| " between sentences is not a realistic model answer, so there is no concrete failure today. |

## Acceptance criteria

- [ ] AC1 — Finding 1: each overcount it lists counts right: Hindi "डॉ." in a Devanagari book ("डॉ. उल्लू ने चाँद देखा। वह मुस्कुराया। फिर
  वह सो गया।" is 3), "Capt.", "Mt.", "a.m."/"p.m." and "MR."/"mr." (each listed page counts as the number of sentences it has),
  with a test per case in `test/writer-picture.test.ts`.
- [ ] AC2 — Finding 2: each undercount it lists counts right: "This is the letter A. It is red. B is blue. C is green." is 4, "Pip
  walked down Main St. He saw a dog. It barked. He ran." is 4, "Who is it? It is I. Pip smiled." is 3, "Meet Jr. He is small." is 2.
  The rule that tells an abbreviation's full stop from a sentence end (for example: a single capital letter or "St."/"Jr."/"Sr." ends a
  sentence when the next word starts a capitalised sentence and is not a name the abbreviation introduces) is chosen, stated in
  `sentencesIn`'s comment, and every case of AC1, of round 1's High 1 test and of this AC passes under it.
- [ ] AC3 — Finding 3: the two round-2 survivors are killed: a test that a "|" does not end a sentence in a Latin-script book, and a
  test that a "!" or "?" after an honorific still ends a sentence.
- [ ] AC4 — Every test of `test/writer-picture.test.ts` passes, and the tests of AC1-AC3 were committed failing before the code.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f05-05-write-picture-book.md` §Review | the round 1 and round 2 verdicts |
| `ebook-app/src/modules/writer/checks.ts` (`SENTENCE_ENDS`, `ABBREVIATION`, `sentencesIn`) | the code |
| `ebook-app/test/writer-picture.test.ts` (the sentence tests) | its tests |

## Out of scope

- The validator's own sentence check (feature-04 AC14) → `p5-03`'s cards. Languages other than English and Hindi → feature 12.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: filed from `p6-f05-05-write-picture-book` round 2, findings 1-3 (coordinator instruction). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
