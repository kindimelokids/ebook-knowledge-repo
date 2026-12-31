---
id: p6-f05-05-write-picture-book.m1-sentence-counter-edges
title: "Picture-book sentence counter: the abbreviations it still overcounts and the sentence ends it now misses"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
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
review_round: 1
review_lines: 1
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

- [x] AC1 — Finding 1: each overcount it lists counts right: Hindi "डॉ." in a Devanagari book ("डॉ. उल्लू ने चाँद देखा। वह मुस्कुराया। फिर
  वह सो गया।" is 3), "Capt.", "Mt.", "a.m."/"p.m." and "MR."/"mr." (each listed page counts as the number of sentences it has),
  with a test per case in `test/writer-picture.test.ts`.
- [x] AC2 — Finding 2: each undercount it lists counts right: "This is the letter A. It is red. B is blue. C is green." is 4, "Pip
  walked down Main St. He saw a dog. It barked. He ran." is 4, "Who is it? It is I. Pip smiled." is 3, "Meet Jr. He is small." is 2.
  The rule that tells an abbreviation's full stop from a sentence end (for example: a single capital letter or "St."/"Jr."/"Sr." ends a
  sentence when the next word starts a capitalised sentence and is not a name the abbreviation introduces) is chosen, stated in
  `sentencesIn`'s comment, and every case of AC1, of round 1's High 1 test and of this AC passes under it.
- [x] AC3 — Finding 3: the two round-2 survivors are killed: a test that a "|" does not end a sentence in a Latin-script book, and a
  test that a "!" or "?" after an honorific still ends a sentence.
- [x] AC4 — Every test of `test/writer-picture.test.ts` passes, and the tests of AC1-AC3 were committed failing before the code.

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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 1 item fixed (a duplicated assertion in the AC2 test).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-05-write-picture-book.m1-sentence-counter-edges at `26e495a` (base `426a91a`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 44 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 21 file(s), 21 pass, 0 fail: `test/book-schema-2.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer-picture.test.ts:291` AC1 (m1 finding 1): other abbreviations do not end a sentence: Hindi "डॉ.", "Capt.", "Mt.", "a.m."/"p.m.", "MR."/"mr." (pass, 81a01cd) | yes |
  | AC2 | `test/writer-picture.test.ts:303` AC2 (m1 finding 2): a single capital letter, "St.", "Jr." or "Sr." at a real sentence end ends it; as an initial or a title it does not (pass, 81a01cd) | yes |
  | AC3 | `test/writer-picture.test.ts:313` AC3 (m1 finding 3): a "\|" does not end a sentence in a Latin-script book; a "!" or "?" after an honorific still does (pass, 81a01cd) | yes |
  | AC4 | `node --test test/writer-picture.test.ts`: 42 pass, 0 fail at `26e495a`; the AC1 and AC2 tests failed first (commit 81a01cd, 2 fail), CI run 271 Success: https://github.com/kindimelokids/ebook-app/actions/runs/52904551041. AC3's two tests pin behaviour that already held, so they cannot fail first; each kills its mutant instead (checked by hand: all-script `\|` pattern and no `.`-only guard each fail 1 test). | yes |

  ```
  pre-review p6-f05-05-write-picture-book.m1-sentence-counter-edges: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-36/p6-f05-05-write-picture-book.m1-sentence-counter-edges
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (81a01cd) precedes the first commit that touches src/ (26e495a)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 21 test file(s) are this card's: test/book-schema-2.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-picture.test.ts test/writer.test.ts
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
  PASS (t) test/writer-picture.test.ts
  PASS (t) test/writer.test.ts
  REVIEW light (effort medium): 44 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-05-write-picture-book.m1-sentence-counter-edges: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/checks.ts:262-273 (`STARTERS`), :294-299 | The closed starter list is narrow. After a single capital letter, St, Jr, Sr or a dotted abbreviation, any next word outside the list (a name, "Everyone", "Mom", "Yum") reads as a name the abbreviation introduces, so the sentence is not ended. The error is always an undercount. An undercount never refuses a valid page. It can let an over-long page through, but only when the page really has 4 or more sentences and the count drops to 3 or fewer. The card accepts this one case in its own comment ("the letter A. Pip ran."). | "Pip lives on Elm St. Pip likes it. Bo too. Cat too." has 4 sentences and counts 3, so it is accepted. "Pip ate Vitamin C. Yum! Pip grew. Pip ran." has 4 and counts 3. "Pip got up at 7 a.m. Everyone cheered. Bo ate. Cat ran." has 4 and counts 3. "Pip said A. Bo said B. Cat said C." has 3 and counts 1, which is harmless. The validator's sentence check (feature-04 AC14) would catch these later. |
| 2 | Low | test/writer-picture.test.ts; checks.ts:269-273 | Several mutants survive the card's tests. Removing "dr" or "mrs" from `TITLES` leaves 0 failures. Dropping `next[2] === '.' &&` from the initial check leaves 0 failures. Removing any starter other than "it" or "he" leaves 0 failures. The behaviour is correct today. Nothing pins "Dr." or "Mrs." in the changed code. | If a later edit drops "dr" from `TITLES`, "Pip met Dr. Owl. Owl waved." counts 3 instead of 2 and every suite stays green. |
| 3 | Low | checks.ts:272 | Hindi titles other than "डॉ" are not in `TITLES`. This is not in the card's scope. | In a Deva book, "श्री. राम आए। वह हँसे।" counts 3 for 2 sentences, so the page is refused. |

Notes:
- Light tier; writer-picture.test.ts 42/42 at 26e495a.
- ~36 realistic English and Hindi pages: no new English overcount; misses are undercounts after an ambiguous abbreviation (finding 1); the only overcount is the out-of-scope Hindi title (finding 3).
- ~80 mutants; survivors listed in finding 2.
````

- Round 1 follow-up: L2 folded (tests only, commit after `26e495a`: "Dr.", "Mrs.", the next-initial `.` guard and every starter pinned; mutants drop-dr, drop-mrs, drop-next-stop-guard and drop-the/with/some/who/yes/soon each fail 1 test). M1 and L3 filed as `p6-f05-05-write-picture-book.m1-sentence-counter-edges.m1-undercount-and-hindi-titles`.

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: filed from `p6-f05-05-write-picture-book` round 2, findings 1-3 (coordinator instruction). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: pre-review at `26e495a`: OK, all checks passed; the card's tests 21 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: rule chosen (stated in `sentencesIn`'s comment): titles (Mr, Mrs, Ms, Dr, Prof, Capt, Mt, डॉ; any case) never end a sentence; an ambiguous abbreviation (single capital, St, Jr, Sr, dotted such as a.m.) ends one only when the next word is a capitalised sentence starter; "I" ends one unless an initial follows. Accepted undercount: "the letter A. Pip ran." (a name after an ambiguous stop). CI run 271 Success at `26e495a`. Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: round 1 PASS (1 Medium, 2 Lows). L2 folded (tests only, head `c24fe1f`, CI run 275 Success). M1 and L3 filed as `p6-f05-05-write-picture-book.m1-sentence-counter-edges.m1-undercount-and-hindi-titles`. Merged into app master as `b8a2bf0` (merge commit CI: https://github.com/kindimelokids/ebook-app/actions/runs/52909916478).
- coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52909916478
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 1 PASS; L2 folded; 1 follow-up
