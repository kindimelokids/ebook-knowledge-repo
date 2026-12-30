---
id: p6-f05-01-write-case-book.m2-case-titles-held
title: "A rewritten case can take a new title, and one more case is checked against the outline's titles, not the written ones"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer-case.test.ts]
depends_on: [p6-f05-01-write-case-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-31T00:22:22+0530
branch: card/p6-f05-01-write-case-book.m2-case-titles-held
created: 2026-12-30
milestone: B
review_round: 1
review_lines: 1
---

# p6-f05-01-write-case-book.m2-case-titles-held — A rewritten case can take a new title, and one more case is checked against the outline's titles, not the written ones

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

Source: review of `p6-f05-01-write-case-book` round 1, 2026-12-30, Medium 2, verbatim from the reviewer:

| 2 | Medium | src/modules/writer/index.ts:157-160, 168-170 | When an existing case is rewritten, the writer only refuses a title that belongs to another case in the outline. It does not hold the case to its own title. "One more case" is also checked against the outline's titles, not the titles actually written. | Outline [Case 1.1, Case 1.2]. The model retitles case 0 as "Zebra", which is accepted. Then `{kind:'case', chapter:0, case:2}` returns "Zebra", also accepted. The book now has two cases with the same title, against AC2's "not used elsewhere in the book", unless generation passes the written titles back in `spec.outline`. |

## Acceptance criteria

- [ ] AC1 — Given an existing case (`case` below the chapter's case count), when `writePart` writes it, then the case comes back with its own title from the outline; an answer with another title is refused and asked again, or set to the outline's title (the card says which, and why).
- [ ] AC2 — Given one more case (`case` equal to the chapter's case count), when it is written, then its title is checked against every title actually written in the book, not only the outline's; the reviewer's sequence (outline [Case 1.1, Case 1.2], case 0 answered "Zebra", then one more case answered "Zebra") ends with no two cases sharing a title, in a test in `test/writer-case.test.ts`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/index.ts` `writeCase` | the title checks |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Type interface | the `partRef` rule |
| `ebook-app/test/writer-case.test.ts` | the case writer's tests, where this card's go |
| `board/done/p6-f05-01-write-case-book.md` | §Review round 1, the finding; §Handoff log, the choices |

## Out of scope

- Where generation keeps the written titles (`p6-f05-09`): if AC2 needs `spec` to carry them, the card names the shape for `p6-f05-09`, and changes no `generation` code.
- Any module but `writer`: a change there is a re-cut.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card) on 2026-12-31, 0 items fixed.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-01-write-case-book.m2-case-titles-held at `ce264a2` (base `dc41b31`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 16 changed source lines (at most 200), no payment, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 5 file(s), 5 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer-case.test.ts:430` m2 AC1: an existing case answered with a new title comes back with its outline title, in one call, its words counted with that title (pass, 4d55961); `test/writer-case.test.ts:442` m2 AC1: a Hindi case answered with an English title comes back with its Hindi outline title, not refused (pass, 4d55961) | yes |
  | AC2 | `test/writer-case.test.ts:451` m2 AC2: the reviewer's sequence (case 0 answered "Zebra", then one more case answered "Zebra") ends with no two cases sharing a title (pass, 4d55961); `test/writer-case.test.ts:464` m2 AC2: one more case is checked against the cases written before it, once each is added to the outline, in any chapter (pass, 4d55961) | yes |

  ```
  pre-review p6-f05-01-write-case-book.m2-case-titles-held: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-33/p6-f05-01-write-case-book.m2-case-titles-held
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (4d55961) precedes the first commit that touches src/ (ce264a2)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 5 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer.test.ts
  REVIEW light (effort medium): 16 changed source lines (at most 200), no payment, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-01-write-case-book.m2-case-titles-held: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/board/todo/p6-f05-09-attempt-makes-every-type.md (AC3, Files to load, Handoff log); architecture/module-map.md:50 (`writer` row); ebook-app src/modules/writer/index.ts:172-179 (JSDoc) | AC2 is only met if `generation` adds each new case's written title to `spec.outline.chapters[c].cases` before it writes the next part. That requirement is written down in two places only: `writeCase`'s JSDoc and this card's Handoff log. Neither p6-f05-09's card, nor p6-f05-08's card, nor the module-map `writer` row mentions it. p6-f05-09's Files to load does not include `writer/index.ts`. The parent's Low 5 was noted on p6-f05-09. This requirement has not been. | p6-f05-09's fit (its AC3) adds two cases to chapter 0 by calling `writePart({kind:'case', chapter:0, case: count})` twice and never adds the first one to the outline. Both prompts are the same and list the same taken titles, so the model can answer "Zebra" both times. The writer accepts both, because it has no state, and the book prints two cases called "Zebra". This is not a defect in this card's code, and the card's Out of scope allows it to describe the expected shape instead of building it. The fix is a note on p6-f05-09 (and the map row) when this card closes. |
| 2 | Low | ebook-app src/modules/writer/index.ts:192 | No test checks that the length check (`lengthVerdict`) uses the outline's title rather than the title in the model's answer. A mutant that passes the answer's title to the length check survives all 38 writer-case tests. | An existing case comes back right at the edge of its word target. With the mutant, the length check counts the answer's title while the returned `words` count the outline's title, so the verdict and the returned count disagree by the difference in title length. Small and only at the boundary. |

Notes:
- Light tier (16 changed source lines). Answers parent round 1 Medium 2; that round had no High.
- AC1 design is sound; both changed tests are legitimate, with no lost coverage.
- Tests at ce264a2: tsc clean; writer-case 38/38, writer 96/96, writer-how-to 39/39, generation-one-attempt 36/36. At 4d55961 the new tests fail on behaviour. Mutants M1-M7 killed, M8 survived (finding 2).
- CI run 52817926557 success on ce264a2; origin/master 5 files ahead with no writer change; diff within declared modules.
````

Round 1 follow-ups (coordinator 2026-12-31): Medium 1 is a coordinator exception to rule 6, board-only: `todo/p6-f05-09-attempt-makes-every-type` gains AC6 (generation appends each new case's `{title}` to `spec.outline.chapters[c].cases` before the next part; a test shows two added cases in one chapter get distinct titles), `writer/index.ts` (`writeCase` JSDoc) in its Files to load, and a handoff line citing this verdict. Low 2 filed verbatim as `todo/p6-f05-01-write-case-book.m4-length-check-title-test`.

- Closure: Passed (round 1 `VERDICT: PASS`, one Medium, one Low), 2026-12-31. Medium 1 moved to `p6-f05-09` as AC6 (coordinator exception to rule 6, board-only); Low 2 filed as `p6-f05-01-write-case-book.m4-length-check-title-test`. Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--tested fc98a3c`) as `2282d2b` on the app's master, branch head `fc98a3c` (`ce264a2` merged with origin/master). coordinator 2026-12-31: narrow merge suite (`npx tsc --noEmit` and `test/writer-case.test.ts`, `test/writer.test.ts`, `test/writer-how-to.test.ts`, 173 of 173); full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52821024152 (`fc98a3c`, Success).

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: filed from Medium 2 of `p6-f05-01-write-case-book` round 1 (coordinator instruction; rule 6 follow-up card).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: pre-review at `ce264a2`: OK, all checks passed; the card's tests 5 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: implemented test-first on `card/p6-f05-01-write-case-book.m2-case-titles-held` (tests `4d55961`, code `ce264a2`). Choices, each owner-delegated 2026-12-30: recommended option: (1) AC1: an existing case's answer title is **set to the outline's title**, not refused: the outline judge already held that title to the book's language and to no other case's; the prompt names it ("Write the case titled ..."), so a different answer title is a cosmetic slip, and refusing it would spend up to two more paid calls and could fail a case whose seven parts are valid. The words are counted with the outline title. (2) AC2: with (1), every existing case's written title is its outline title, so the outline is the book's written titles once generation keeps one more case in it. **Shape for `p6-f05-09`:** after writing one more case (`case` equal to the chapter's count), generation pushes `{title: written.part.title}` onto `spec.outline.chapters[chapter].cases` before writing the next part; that case is then an existing one, held to its title by (1). No `generation` code changed; the contract is in `writeCase`'s JSDoc. (3) Two existing tests change with (1): "an existing case ... may not take another case's" now expects the outline title in one call, not a second call; "a case title in English for a Hindi book is refused" now writes one more case (`case: 2`), where the answer's title is still language-checked. Residual risk: if `p6-f05-09` does not add one more case to the outline, two one-more cases could share a title (the writer is stateless). Paid calls: none. Keys: none read.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: full suite on GitHub: https://github.com/kindimelokids/ebook-app/actions/runs/52817926557 (`ce264a2`, Success). Locally: `npx tsc --noEmit` clean; writer-case 38/38; with writer and book-model 161/161.
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 1). implemented test-first; branch card/p6-f05-01-write-case-book.m2-case-titles-held head ce264a2; CI run 52817926557 Success
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: released to done/. round 1 PASS; 1 follow-up
