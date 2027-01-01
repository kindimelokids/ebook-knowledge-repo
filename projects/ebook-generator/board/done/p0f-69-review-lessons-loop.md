---
id: p0f-69-review-lessons-loop
title: "Review lessons loop: implementers self-review against recurring findings, and every High feeds the list"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/standards/review-lessons.md, factory/standards/INDEX.md, factory/agents/implementer.md, factory/agents/reviewer-code.md, factory/scripts/pre-review.sh, factory/scripts/tests/pre-review.sh]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-31T10:30:12+0530
branch: 
created: 2026-12-31
review_round: 1
review_lines: 1
---

# p0f-69-review-lessons-loop — Review lessons loop: implementers self-review against recurring findings, and every High feeds the list

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Owner question, 2026-12-31: "How can the review comments be addressed in implementation itself? Is there any feedback
in loop, so the same review comment doesn't come again?" Today there is no such loop. Findings stay on each card,
and the next implementer never sees them. About 1 in 5 first rounds failed on 2026-12-31, mostly on recurring
classes:
- a test that does not assert what its name says (mutants survive);
- a shape or URL that clashes with the module map or a later card's ACs;
- figures measured against a stale theme;
- layout checked by text present rather than position or overflow;
- Devanagari letter-spacing.

The coordinator put a 7-point self-review into the agents' start brief the same day (owner-delegated 2026-12-31:
recommended option). This card makes it durable and self-updating.

## Acceptance criteria

- [x] AC1 — `factory/standards/review-lessons.md` (≤300 lines, exact INDEX) lists the recurring finding classes. Each
  class carries a one-line self-check, an example card id and a count. It starts with the seven classes above, plus
  "count everything the card names". Its counts come from the review verdicts on done/ cards. The search used to get
  them is named on this card.
- [x] AC2 — `implementer.md` gains a self-review step before release, pointing to review-lessons.md. It includes
  self-run mutants, listed in the Pre-flight with the test that killed each.
- [x] AC3 — `reviewer-code.md`: when a round finds a Critical or High, the reviewer names the review-lessons class it
  belongs to, or proposes a new class in the verdict notes. The closer adds new classes and bumps the counts.
- [x] AC4 — `pre-review.sh --write` writes a "Self-review" block into the Pre-flight, one unticked line per class. It
  warns, but does not fail, when a code card's Pre-flight lists no mutants. Self-test in `tests/pre-review.sh`.
- [x] AC5 — All `factory/scripts/tests/*.sh` pass under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role and the step to extend |
| `factory/agents/reviewer-code.md` | the verdict notes |
| `factory/standards/review-loop.md` | §Pre-flight; do not grow it past 300 lines (point to the new file) |
| `/private/tmp/claude-501/s/911132847170/scratchpad/start-brief.md` | the self-review the coordinator added |

## Out of scope

- Changing what blocks a review (the severity rubric stays).
- A mutation-testing tool in CI. That is a possible later card, once the self-run mutants show their cost.

## Pre-flight

- [x] Checked against the acceptance criteria and `factory/agents/reviewer-code.md` (Pre-flight item, §Factory script
  card), 2026-12-31. Fixes it caught: the closer sentence was split over two lines (self-test red), `implementer.md`
  named `pre-review.sh` after the first `release.sh` line (the existing "puts it before release.sh" self-test red),
  a missing blank line before `BLOCKED =` in `reviewer-code.md`.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `factory/standards/review-lessons.md` (98 lines; INDEX :6-10 = its four `##` sections; §The classes :12-35, 12 rows: the seven start-brief classes 1-7, "Count everything the card names" is 7, plus 8-12 from the data; each with a self-check, an example card id and a count). Counts: §How the counts were made :64-98, the search named below. Self-tests `p0f-69 AC1 ...` in `factory/scripts/tests/pre-review.sh` (INDEX exact, ≤300, rows, the seven words, the search named, standards/INDEX.md row) | yes |
| AC2 | `factory/agents/implementer.md:64-69` (step 6, Self-review before release, pointing to review-lessons.md, self-run mutants listed as `- Mutant: ... killed by ...`), `:100-101` (Done); self-tests `p0f-69 AC2 ...` | yes |
| AC3 | `factory/agents/reviewer-code.md:30` (the Lessons line in the verdict shape), `:35-39` (class or proposed class per Critical/High; the closer adds classes and bumps counts); `review-lessons.md` §Keeping it current :54-62; self-tests `p0f-69 AC3 ...` | yes |
| AC4 | `factory/scripts/pre-review.sh:234-246` ((m) warning, (s) class rows), `:381-395` (the Self-review block, written once, ticks kept), header :8-14, :31-34; self-tests `== p0f-69 AC4 ...` in `factory/scripts/tests/pre-review.sh` (24 checks; AC1-AC3: 18 more) | yes |
| AC5 | every `factory/scripts/tests/*.sh` under `/bin/bash` 3.2.57, logs `scratchpad/p0f-69-suite-<name>.log`, at `173ba28e`: any-tool 158 ok, board-scripts 1025, chain 230, fold-scope 69, gate-records 1, known-issues-rule 24, merge-card 405, pending-rule 35, pre-review 615, session-identity 67, worktree-base 26 (2655 ok, 0 FAIL), dry-run "0 unexpected step(s)" | yes |

**The search behind AC1's counts** (run 2026-12-31 from `projects/ebook-generator/board/`, on the 695 cards of `done/`):
- Findings: `awk '/^## /{r=/^## Review/} r && /^[[:space:]]*\| *[0-9]+ *\| *(Critical|High)[ ,|]/' done/*.md` keeps the
  verdict-table rows of each `## Review` whose severity starts Critical or High: 457 rows (10 Critical, 447 High) on 202
  cards. Then `grep -ciE '<pattern>'` per class, the patterns in review-lessons.md §How the counts were made.
- Cross-check: the same rows come out of reading only FAIL rounds (each `- Round N:` entry up to the next one; verdict =
  the word after `VERDICT:`, else the first PASS/FAIL; entries "pending" / "not needed" skipped): also 457 rows.
  Round 1: 202 FAIL, 333 PASS, 5 unreadable; round 2: 69 FAIL, 135 PASS.
- Top classes by rows: 7 count everything the card names 102; 3 module map / later card 85; 8 two texts disagree 84;
  1 surviving mutant 57; 6 non-Latin text 54; 9 half-fixed 38. 143 rows match no class.

**Self-run mutants** (each on a scratch copy of `factory/`, run against the p0f-69 sections of the self-test; all killed):
- Mutant: `factory/scripts/pre-review.sh:236` the src/ condition to `true`, killed by `p0f-69 AC4 a card that changes no src/ file (test-first): no warning`
- Mutant: `factory/scripts/pre-review.sh:237` `! awk` to `awk` (detection inverted), killed by `... it warns that the Pre-flight lists no mutant`, `... and no warning`, 2 more
- Mutant: `factory/scripts/pre-review.sh:237` Pre-flight section to the whole card, killed by `a mutant line outside the Pre-flight does not count: warns`
- Mutant: `factory/scripts/pre-review.sh:244` `- [ ]` to `- [x]`, killed by `... one unticked line per class`, `... no line ticked`, 2 more
- Mutant: `factory/scripts/pre-review.sh:244` class and self-check swapped, killed by `... each line names its class, in the table's order`, `... with the class's self-check`
- Mutant: `factory/scripts/pre-review.sh:383` the written-once guard dropped, killed by `a second --write: one Self-review block`, `... and the others stay unticked`
- Mutant: `factory/scripts/pre-review.sh:246` WARN (s) not said, killed by `... says so`
- Mutant: `factory/scripts/pre-review.sh:238` the (m) warning made a `flag` (a failure), killed by `--write, a code card, no mutant listed: still exits 0` and 2 more
- Mutant: `factory/scripts/pre-review.sh:391` the block put at the card's end, not the Pre-flight's, killed by `... a Self-review block is in the Pre-flight` and 6 more

Failing first: `60b9fe72` (self-tests only) ran red before the implementation: 12 failures, all p0f-69 checks or the
existing "implementer.md puts it before release.sh" check (the docs checks read the live files, already being written).

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/review-lessons.md:56-57 vs factory/agents/reviewer-code.md:36 | The two documents give different shapes for the Lessons line. review-lessons.md says the Notes name the class, with the example `Lessons: 1 High 2 → class 3`, which is garbled. reviewer-code.md defines a separate `Lessons:` line, with the example `Lessons: 1 → class 3; 2 → class 1`. | A reviewer following review-lessons.md writes `Lessons: 1 High 2 → class 3`. A closer then cannot tell which finding maps to which class, and the count is bumped wrongly or skipped. |
| 2 | Medium | factory/standards/review-lessons.md:12-35 ("Count" column), :64-98 | The counts are keyword proxies over all done/ cards, product documents included. The class names describe code findings. In my spot-check of 12 matched rows, about 4 did not fit the class. Class 1 matched a spec row ("N6 ... cannot fail"). Class 6 matched a Tamil disclaimer wording row in a spec. Class 7 matched a research UNVERIFIED row, which belongs to class 11. The AC-not-met row matched class 12. The file admits that a count is "a size, not an exact tally". | The counts overstate classes 1, 6 and 7 and give a misleading priority order. The file says "a count is a size" and does not flag the mixing of document and code cards. |
| 3 | Medium | factory/scripts/pre-review.sh:237, tests/pre-review.sh:860-888 | My mutant `^[[:space:]]*- Mutant:` changed to `Mutant:` in check (m) survives all p0f-69 tests. No test runs `--write` twice on a code card that has no mutant. With the mutant, the Self-review block's own text line "... `- Mutant: <file:line> ...`" counts as a mutant line, so after the first `--write` the warning never fires again. | A code card runs `--write` once (warns), then again after the fix commit. With the mutant, the second run prints no WARN (m) while no real mutant is listed. The correct script is not affected. This is a missing test, not a live defect. |
| 4 | Low | factory/scripts/pre-review.sh:231-246 | WARN (m) only fires for a diff that touches `src/`. review-lessons.md:45 says a factory script card is also a "code card" that should list mutants. | A factory script card lists no mutants and gets no warning. The doc text is not wrong, but the warning does not back it. |
| 5 | Low | factory/standards/review-loop.md, definition-of-done.md §Closing order | Nothing in the closer's own documents or in release.sh tells the closer to bump the counts. The instruction lives only in reviewer-code.md:37-39 and review-lessons.md §Keeping it current. The card's handoff log records the pointer from review-loop.md as deferred, because it is at 300 lines. | A closer who reads only definition-of-done.md never updates review-lessons.md, so the loop does not feed itself until a follow-up card adds the pointer. |

Notes:
- Counting search reproducible (460 rows on 699 done/ cards; differences only from new cards); ~4 of 12 spot-checked rows out of class (finding 2).
- Write-once guard works; block lands inside the Pre-flight.
- WARN (m) and (s) never raise fails.
- No breakage: release.sh and lib.sh read only the VERDICT and Checked-against lines.
- Docs within 300 lines; INDEX exact.
- All factory/scripts/tests/*.sh pass under /bin/bash 3.2 (pending-rule needs FACTORY_APP_ROOT in a scratch copy).
- Own mutants: 4 killed, 1 survived (finding 3).
````

- Folded by the implementer, as a coordinator exception to rule 6 (2027-01-01), test-first (self-tests `34597dc6`,
  red on L4 and M1; fixes `e3b5a3ed`):
  - **M1:** one Lessons-line shape, `Lessons: <finding #> → class <n>; ...`, in `review-lessons.md` §Keeping it current
    and `reviewer-code.md` §Lessons line; the garbled `Lessons: 1 High 2 → class 3` is gone. Self-test `p0f-69 r1 M1`.
  - **M3:** self-test `p0f-69 r1 M3`: a second `--write` on a code card with no mutant still says `WARN (m)`. The
    reviewer's mutant (`^[[:space:]]*- Mutant:` to `Mutant:`) now fails it (1 failure, on a scratch copy).
  - **L4:** `WARN (m)` also fires for a diff under `factory/scripts/` (`pre-review.sh` (m), header, review-lessons.md
    §Self-run mutants). Self-tests `p0f-69 r1 L4` (a factory script warns; a factory document alone does not).
  - **L5:** not folded: `definition-of-done.md` is at 300 lines (the limit) and outside this card's modules. Filed with
    M2 in `p0f-69-review-lessons-loop.m1-count-by-card-kind`.
- Follow-up: M2 and L5 → `todo/p0f-69-review-lessons-loop.m1-count-by-card-kind`.
- Closure: Passed (round 1 `VERDICT: PASS`; M1, M3, L4 folded; 1 follow-up), 2027-01-01. Suites after the folds,
  one at a time under /bin/bash 3.2, at `e3b5a3ed`: every script exits 0; pre-review 619 ok, any-tool 158,
  board-scripts 1025, chain 230, fold-scope 69, gate-records 1, known-issues-rule 24, merge-card 405, pending-rule 35,
  session-identity 67, worktree-base 26 (2659 ok, 0 FAIL), dry-run "0 unexpected step(s)".

## Handoff log

- 2026-12-31 coordinator: filed from the owner's question; the start-brief self-review is in force for every new agent now.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: self-tests first (`60b9fe72`, red: 12 failures), then the implementation
  (`4903e9c4`). Not done, outside this card's modules: `review-loop.md` §Pre-flight and `templates/task-card.md` do not
  yet point to review-lessons.md (review-loop.md is at 300 lines; a one-line pointer there is a follow-up card's).
  Line shift for a later card: the header of `pre-review.sh` grew by 7 lines, so todo card
  `p0f-67-faster-card-cycle.m11-merge-up-during-review`'s references to `pre-review.sh:91-97` / `:92-97` (the
  `chain.sh --tip` call) are now `:98-104` / `:99-104`; `p0f-67-faster-card-cycle.m13-reach-docs-and-warn` shares
  three of this card's modules and edits the same header. The counts are keyword proxies, stated as such in the file.
- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb: released to review/ (round 1). 
- 2027-01-01 s-Prashants-MacBook-Pro-8ed7bbeb: round 1 PASS recorded; M1, M3, L4 folded test-first; M2 and L5 filed as
  `p0f-69-review-lessons-loop.m1-count-by-card-kind` (its modules add `definition-of-done.md`, which L5 needs).
- 2027-01-02 s-Prashants-MacBook-Pro-8ed7bbeb: released to done/. round 1 PASS; M1 M3 L4 L5 folded; 1 follow-up
