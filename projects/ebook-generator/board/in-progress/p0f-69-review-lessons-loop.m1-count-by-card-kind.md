---
id: p0f-69-review-lessons-loop.m1-count-by-card-kind
title: "Review lessons: count code and document findings apart, recount with a hand check, and point the closer at the counts"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/standards/review-lessons.md, factory/standards/definition-of-done.md]
depends_on: [p0f-69-review-lessons-loop]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2027-01-02T01:28:07+0530
branch: 
created: 2027-01-01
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

- [ ] Checked against the checklist on <date>, <n> items fixed.

## Review

- Round 1: pending

## Handoff log

- 2027-01-01 s-Prashants-MacBook-Pro-8ed7bbeb: filed from round 1 of `p0f-69-review-lessons-loop` (M2 and L5), on the
  coordinator's instruction.
- 2027-01-02 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
