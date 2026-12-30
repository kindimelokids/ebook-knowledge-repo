---
id: bug-split-sh-reviewer-field.m2-anchor-fallback-grep
title: "split.sh's reviewer fallback reads only the '- Reviewer agent:' line in '## Review', not a quoted one in the body"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/split.sh, factory/scripts/tests/board-scripts.sh]
depends_on: [bug-split-sh-reviewer-field]
milestone: side
repo: knowledge-repo
severity: Low
source: review of bug-split-sh-reviewer-field round 1, finding 1 (Low), 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-31T03:27:52+0530
branch: 
review_round: 1
review_lines: 1
---

# bug-split-sh-reviewer-field.m2-anchor-fallback-grep — the reviewer fallback reads only the Review section's line

## INDEX
1. [Finding](#finding)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Pre-flight](#pre-flight)
5. [Review](#review)
6. [Handoff log](#handoff-log)

## Finding

Source: review of `bug-split-sh-reviewer-field` round 1, finding 1 (Low), word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/scripts/split.sh:54 | The fallback uses `grep -m1 'Reviewer agent:'` with no anchor, so it takes the first line anywhere in the card that contains the phrase, not the `- Reviewer agent:` line in `## Review`. This only matters when a card has no valid frontmatter `reviewer:`. | If such a card's body quoted the line, as this bug card's own Reproduction section does (``` ``- Reviewer agent: `reviewer-code`... ``` ```), the first backtick pair would be empty. The script would then quietly fall back to `reviewer-code` instead of using the card's real reviewer. On today's board this changes nothing: every one of the 279 cards without a `reviewer:` field resolves the same way, and none hits this case. |

## Acceptance criteria

- [x] AC1 — When the parent has no valid frontmatter `reviewer:`, `split.sh`'s fallback reads only the
  `- Reviewer agent:` line in the card's `## Review` section, never a line that quotes it elsewhere in the body.
- [x] AC2 — A self-test in `board-scripts.sh` covers a parent with no `reviewer:` field whose body quotes a
  `Reviewer agent:` line above its `## Review` section; the new card gets the Review section's agent in all three
  places. It fails on the current script (committed before the fix).
- [x] AC3 — Every file in `factory/scripts/tests/` exits 0 under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/split.sh` (the reviewer lookup, near line 54) | the defect |
| `factory/scripts/tests/board-scripts.sh` (`rv_card`, the `bug-split-sh-reviewer-field` checks) | where the test goes |

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card) on 2026-12-31, 1 item fixed
  (the fallback's section end: `## Reviewers` must not count as `## Review`, so the heading match is `^## Review([^A-Za-z]|$)`).

| AC | Evidence | Met |
|---|---|---|
| AC1 | `split.sh` `review_agent_line`: awk reads the first `- Reviewer agent:` line inside the `## Review` section only | yes |
| AC2 | `rv-quoted` in `board-scripts.sh`; test commit before the fix commit. On the old script the lookup gave `reviewer-design` (the quoted line), not `reviewer-plan`; after the fix both new checks are `ok` | yes |
| AC3 | `/bin/bash` 3.2: board-scripts 951 ok, 0 failure(s); any-tool 158; chain 216; fold-scope 34; gate-records 1 (796 files agree); known-issues-rule 24; merge-card 281; pending-rule 35; pre-review 502; session-identity 67; worktree-base 26; dry-run 0 unexpected step(s); sandbox exit 0 (prints nothing). All exit 0 | yes |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/tests/board-scripts.sh:133-136 | `rv-quoted` kills only the "drop the section bound" mutant. The mutant that takes the last agent line instead of the first survives, and so does the one that loosens the heading regex to `^## Review`. The card's own Pre-flight says `## Reviewers` was fixed, but no test covers it. | Change the regex to `/^## Review/` in `split.sh`. A parent with a `## Reviewers` section holding `- Reviewer agent: \`reviewer-bad\`` above the real `## Review` would then get `reviewer-bad`, and the suite stays green. Replacing "first" with "last" also stays green, because `rv-quoted` has only one line inside `## Review`. |
| 2 | Low | factory/scripts/split.sh:55 | A `- Reviewer agent:` line inside a code fence under `## Review` is taken if it comes before the real line. The awk does not track fences. | A `## Review` that starts with a fenced example `- Reviewer agent: \`reviewer-fake\`` gives `reviewer-fake`. Realistic cards put the real line first, so this is unlikely. |

Notes:
- Fail-first: old `grep -m1` gave `reviewer-design`, new awk `reviewer-plan`; 27a8c439 test, ffaf07fa fix.
- Edge cases right: no `## Review` (default reviewer-code); `## Review` with no agent line; last section; `## Reviews` excluded; `## Review round 1` included; two lines, first taken; `###` subheading.
- Mutants: section bound killed; last-line and loosened heading survive (finding 1).
- 774 board lines start with `- Reviewer agent:`; placement not checked.
- Full board-scripts.sh not rerun; author's 951 ok taken from the Pre-flight.
````

- Closure: Passed (round 1, `VERDICT: PASS`), 2026-12-31. Its Medium (the tests did not kill "last line" or the loosened
  heading) and Low (a fenced example line) were folded here as a coordinator exception to rule 6 (2026-12-31): tests first
  (d1ec08fd), then the awk skips fenced lines. No follow-up cards.
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer of `bug-split-sh-reviewer-field`, at its round-1 PASS; on the
  coordinator's word): filed from the round-1 Low. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4 (implementer): self-test first (rv-quoted), then the fix: the fallback is an
  awk over the `## Review` section. Released to review.
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). self-test first, fallback anchored to the Review section
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: round 1 PASS, Medium and Low folded test-first; released to done/.
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: released to done/. round 1 PASS; findings folded
