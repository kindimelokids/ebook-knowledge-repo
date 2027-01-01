---
id: p0f-69-review-lessons-loop.m1-count-by-card-kind
title: "Review lessons: count code and document findings apart, recount with a hand check, and point the closer at the counts"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/standards/review-lessons.md, factory/standards/definition-of-done.md]
depends_on: [p0f-69-review-lessons-loop]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2027-01-02T01:28:07+0530
branch: 
created: 2027-01-01
review_round: 1
review_lines: 1
---

# p0f-69-review-lessons-loop.m1-count-by-card-kind — Review lessons: count code and document findings apart, recount with a hand check, and point the closer at the counts

## INDEX
1. [Goal](#goal)
2. [Findings](#findings)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Split the counts of `factory/standards/review-lessons.md` into code cards and document cards, and recount them with a
hand check, so the priority order the table gives is true. Also, finding 5 (Low): the closer's own document names the
count bump (filed here because `definition-of-done.md` was at its 300-line limit when the parent closed).

## Findings

Round 1 of `p0f-69-review-lessons-loop`, verbatim:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | factory/standards/review-lessons.md:12-35 ("Count" column), :64-98 | The counts are keyword proxies over all done/ cards, product documents included. The class names describe code findings. In my spot-check of 12 matched rows, about 4 did not fit the class. Class 1 matched a spec row ("N6 ... cannot fail"). Class 6 matched a Tamil disclaimer wording row in a spec. Class 7 matched a research UNVERIFIED row, which belongs to class 11. The AC-not-met row matched class 12. The file admits that a count is "a size, not an exact tally". | The counts overstate classes 1, 6 and 7 and give a misleading priority order. The file says "a count is a size" and does not flag the mixing of document and code cards. |
| 5 | Low | factory/standards/review-loop.md, definition-of-done.md §Closing order | Nothing in the closer's own documents or in release.sh tells the closer to bump the counts. The instruction lives only in reviewer-code.md:37-39 and review-lessons.md §Keeping it current. The card's handoff log records the pointer from review-loop.md as deferred, because it is at 300 lines. | A closer who reads only definition-of-done.md never updates review-lessons.md, so the loop does not feed itself until a follow-up card adds the pointer. |

## Acceptance criteria

- [ ] AC1 — Each class row of §The classes has two counts, code cards and document cards. The file says how a card's
  kind is decided (`definition-of-done.md` §Which gate applies, or its `agent:`), and the search in §How the counts
  were made gives both.
- [ ] AC2 — A hand check: at least 30 matched rows, spread over the classes, read and judged in or out of their class.
  The result (rows checked, rows out of class, per class) is recorded in the file, and a pattern that was out of class
  on more than a third of its checked rows is narrowed and recounted.
- [ ] AC3 — `definition-of-done.md` §Closing order names the step "bump review-lessons.md counts for each `Lessons:`
  line", and the file stays at or under 300 lines (shorten elsewhere in it if needed).
- [ ] AC4 — All `factory/scripts/tests/*.sh` pass under /bin/bash 3.2, run one at a time.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/review-lessons.md` | the counts and the search |
| `factory/standards/definition-of-done.md` | §Closing order, §Which gate applies |
| `factory/agents/reviewer-code.md` | §Lessons line (read only) |

## Out of scope

- Changing the classes' self-checks or the Self-review block `pre-review.sh` writes.

## Pre-flight

Tier: reviewer-code (standards documents plus a line-count rule); no src or script changed, so no mutants. Self-review
classes 1-12: none applies to a document edit, except 7 (every item the card names is done: two counts per class, the
hand check, the step in §Closing order, the findings 2 and 5) and 8 (`definition-of-done.md`, `review-lessons.md`,
`reviewer-code.md` and `standards/INDEX.md` agree: the Code and Doc columns, the closer's bump, the ~ line counts).

| AC | Evidence | Met |
|---|---|---|
| AC1 | `review-lessons.md` §The classes: columns Code and Doc on all 12 rows; the text says a card is code when its `reviewer:` is `reviewer-code`, or with none its `agent:` is `implementer` or `test-writer`; §How the counts were made runs the search once per kind (150 code rows on 70 cards, 310 document rows on 133). `pre-review.sh` test `p0f-69 AC1 each class: a self-check, an example card id and a count` still passes (column 6 is a number). | yes |
| AC2 | §The hand check: 110 rows read (Round A 55 on the first patterns, 21 out of class; Round B 55 on the narrowed ones, 4 out). Classes 3, 4, 5, 6, 7 and 11 were over a third out in round A and are narrowed and recounted (patterns in the table); class 6 went 54 to 6, 5 from 29 to 10, 7 from 103 to 36. Per-class checked/out figures are in the file. | yes |
| AC3 | `definition-of-done.md` §Closing order step 3 ends "bump review-lessons.md counts for each `Lessons:` line"; the file is 300 lines (an intro sentence and the cleanup paragraph of §Closing order were shortened). `review-lessons.md` is 105 lines, so the `~95` in `standards/INDEX.md` stays inside `cleanup.sh`'s 10% tolerance. | yes |
| AC4 | `factory/scripts/tests/*.sh` under /bin/bash 3.2, one at a time: any-tool, chain, dry-run, fold-scope, gate-records, known-issues-rule, merge-card, pending-rule, pre-review (rerun after a fix, 0 failures), sandbox, session-identity, worktree-base all exit 0; board-scripts failed once (`16 the shipped indexes have no drift`: review-lessons.md was 123 lines against the INDEX's `~95`), the file was cut to 105 lines, and the rerun gave 0 failures (1061 lines of output). | yes |

- [x] Checked against the checklist on 2027-01-02, 3 items fixed (a test wanted the literal `done/*.md`; review-lessons.md
  over the INDEX's 10% line-count tolerance, shortened; definition-of-done.md 301 lines, shortened).

## Review

- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/INDEX.md:16 vs factory/standards/review-lessons.md (105 lines) | INDEX says `~95`, and the file is 105 lines. cleanup.sh:279 accepts a `~N` count when abs(real-N)*10 <= real, so 105 passes (100 <= 105) and 106 fails (110 > 106). The file's own upkeep adds lines: §Keeping it current tells the closer to add each proposed class as a new row. So the author's note is a finding, but not a blocking one. | The first closer who adds a class row takes the file to 106 lines. `cleanup.sh` then reports `drift: review-lessons.md has 106 lines, not ~95`. board-scripts test 16 ("the shipped indexes have no drift") fails. That test failed once already during this card's own work (123 lines). Fix: INDEX `~105` or more, in a follow-up card, because INDEX.md is outside this card's modules. |
| 2 | Medium | review-lessons.md:18-21, :62-64, and factory/agents/reviewer-*.md | The Doc column has no feeder. Only reviewer-code.md defines a `Lessons:` line. Grep of agents/, review-loop.md and skills/review finds "Lessons" only there. The spec, research, plan, architecture and design reviewers never write one. Step 3 of DoD says "for each `Lessons:` line", so a document card's High adds to Doc only if its reviewer was told to write the line. | A Critical or High found by reviewer-spec or reviewer-plan gets no Lessons line, and the closer finds none. Doc stays at today's numbers while Code grows, so the priority order drifts back to the skew this card set out to remove. |
| 3 | Medium | review-lessons.md:20-21 | The kind rule is mechanical, `reviewer: reviewer-code` means a code card, and a closer can apply it. But a card's `reviewer:` does not always match its kind. This card itself has `reviewer: reviewer-code` while delivering a standards document, which DoD §Which gate applies assigns to `spec`. | This card's own High would be counted in Code. Any factory document card labelled reviewer-code inflates Code. Fix: say that `reviewer:` is corrected to the DoD row first, or that the DoD row wins. |
| 4 | Low | review-lessons.md:24-37 (class 3 Doc = 54) | The narrowed class 3 pattern still has `board/todo/p[0-9]`. It matches any plan-card row that cites a todo card in the File column. Of 5 rows I read, 3 are in class (p5-05-plan-f09-payments:152, p5-07-plan-f01-accounts.f1:147, p0f-67 m10.f1:43). 2 are arguable or out: p5-08-plan-f12-languages:170 is a wrong rule, and p5-11-planning-gate:129 is an AC2-not-met row. The file's round B reported 11 rows and 0 out. | Class 3 Doc is mildly overstated, and a count is a size. The hand check would have narrowed the pattern further had it caught these. |
| 5 | Low | review-lessons.md:26 (class 1 Doc = 11) | Class 1 was not narrowed (round A 5 checked, 1 out). Its Doc count still includes p2-01-spec:99 ("N6 ... it cannot fail"). The parent's round 1 gave that row as a false match. | The Doc column still contains the parent's own example of a false match. Its only effect is that the Doc column for class 1 is not read as a code-test class. |

Notes:
- ACs 1-3 are met; AC4 accepted from the Pre-flight evidence (the reviewer could not run git or scripts).
- Hand check: 110 rows; round A and B figures sum correctly.
- Counts sampled on p4-34's done/ for classes 12, 6, 4, 5, 3 and 7 match the stated figures within the noted exceptions.
- The DoD shortening dropped only explanation; no rule lost.
````

  Closer, 2027-01-02 (coordinator exception to rule 6): M1 folded (`standards/INDEX.md` now `~106`), M2 folded (the `Lessons:` line and its paragraph added to reviewer-spec, -plan, -architecture, -design and -research; all stay under 300 lines), M3 folded (the gate row decides the kind; `reviewer:` only when unclear). L4 and L5 filed as `p0f-69-review-lessons-loop.m1-count-by-card-kind.m1-narrow-class-1-and-3`.

## Handoff log

- 2027-01-01 s-Prashants-MacBook-Pro-8ed7bbeb: filed from round 1 of `p0f-69-review-lessons-loop` (M2 and L5), on the
  coordinator's instruction.
- 2027-01-02 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-ab3cb2d4: done. Counts recounted per card kind (Code/Doc columns), 110-row hand check, narrowed patterns 3-7 and 11, step added to definition-of-done.md §Closing order. Note for the reviewer: `standards/INDEX.md` was not edited (outside the modules); review-lessons.md was held to 105 lines so its `~95` stays within tolerance.
- 2027-01-02 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). 
- 2027-01-02 s-Prashants-MacBook-Pro-ab3cb2d4: released to done/. round 1 PASS; M1-M3 folded; L4-L5 follow-up
