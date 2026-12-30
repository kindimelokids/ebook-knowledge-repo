---
id: p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest.m1-gathered
title: "known-issues-rule.sh: a malformed only: pattern must fail, the board exclusion gets a self-test, the anchoring comment is exact"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/tests/known-issues-rule.sh]
depends_on: [p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-30T15:13:58+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest.m1-gathered — known-issues-rule.sh follow-ups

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

Gathered follow-ups on a script card (one card for one coherent cluster, `review-loop.md` §Follow-up cards). Source:
review of `p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest` round 2 (2026-12-29, fresh `reviewer-code`, high, PASS), findings 1-3, copied unchanged below.

## Findings, verbatim

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/tests/known-issues-rule.sh:90 (`expect`, `only:` branch) | `only:` was added in this card's round-1 diff, not in `57bd829f`. If the ERE is malformed, `grep -v -E` exits 2, and `! … && ok=yes` turns that into a pass. A self-test with a broken pattern then prints `ok` whatever `defects()` printed. No current self-test is affected: each one goes red when its check is disabled, which a malformed pattern could not do. Checked: `printf 'anything\n' \| grep -q -v -E -- 'abc('` gives grep exit 2 and `ok=yes` under the same expression. | Someone later adds or edits a self-test, for example a pattern with an unbalanced `(` from an unescaped path segment. Every run prints `ok` for it; only a `grep: parentheses not balanced` line on stderr shows. The check it targets can then be disabled with the suite still green. That is round-1 High 1's shape again, by a different route. |
| 2 | Low | factory/scripts/tests/known-issues-rule.sh:64 (board exclusion) | Present before this card, in the parent's scope; not one of the 11 checks. No self-test covers the `*/board/*) continue` exclusion. `mk` writes `board/done/c.md`, and that file name does not match `-iname '*known*issues*'`, so the exclusion never runs. Changing it to `*/board-NEVER/*)` leaves all 17 self-tests and the real repo `ok`, exit 0. | A board card whose file name contains `known-issues` would be reported as a list ("not named known-issues-*.md"), and the suite would go red with a false positive. The suite fails loudly, so this is not a silent miss. |
| 3 | Low | factory/scripts/tests/known-issues-rule.sh:124-125 vs :137, :140, :143 | The comment says every `only:` pattern is "anchored at both ends". The c1, c2 and c3 patterns are not anchored at the start (`only:/factory/standards/review-loop\.md: …$`), because `$std` is an absolute path. No neighbouring message can match them: the only other `missing` message names a planning file. | No failure today. The comment overstates the guarantee to whoever copies the pattern next. |

## Acceptance criteria

- [x] AC1 — Finding 1 (Medium): given a self-test whose `only:` ERE is malformed (e.g. `abc(`), when the script runs,
      then that self-test prints `FAIL` and the script exits non-zero; a self-test of `expect` itself shows it.
- [x] AC2 — Finding 2 (Low): a self-test plants a board card whose name contains `known-issues` and expects no defect;
      disabling the `*/board/*) continue` exclusion turns it red.
- [x] AC3 — Finding 3 (Low): the c1-c3 patterns are anchored at the start too, or the comment says exactly which
      patterns are anchored and why.
- [x] AC4 — The disable-each-check table of `p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest` still holds (each check turns only its own self-test red);
      `known-issues-rule.sh`, `any-tool.sh` and `board-scripts.sh` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/tests/known-issues-rule.sh` | the script |
| `board/done/p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest.md` | §Review round 2: the findings; §Round 1 High 1 fix: the disable harness |

## Out of scope

- Anything else in `known-issues-rule.sh`.

## Pre-flight

Test first: commit `0314fff2` added the AC1 self-test (red: "expect did not fail a malformed pattern") and the AC2 self-test; commit `d686e73f` is the fix.
`pre-review.sh` is for an app worktree and does not apply to a knowledge-repo script card.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `expect` probes the `only:` ERE first (`printf '' \| grep -q -E`): exit 2 prints `FAIL <label>: malformed only: pattern` and sets `fail=1`. Two new self-tests run `expect` in a subshell: `only:abc(` must print FAIL and leave `fail=1`; `only:^a$` on `a` must stay ok. Red before the fix, green after. | yes |
| AC2 | New self-test `j` plants `board/done/p0f-x.known-issues-gathered.md` and wants `none`. Disabling the `*/board/*) continue` exclusion (`*/board-NEVER/*`) turns only that self-test red. | yes |
| AC3 | c1, c2, c3 patterns now start `^$RT/cN/factory/...`, where `RT` is the scratch dir escaped by a new `re()` helper; the comment says the c1-c3 messages start with the absolute path. Every `only:` pattern is now anchored at both ends; no `\|` alternative remains. | yes |
| AC4 | Disable-each-check harness (the parent's `disable.sh`, plus the exclusion and the new guard): C1-C11 each turn only their own self-test(s) red, as in the parent's table; C12 (exclusion) turns `a board card named like a list is not a list` red; C13 (malformed-pattern guard removed) turns `expect fails a malformed only: pattern` red. `known-issues-rule.sh` 21 ok (20 self-tests, the real repo), exit 0; `any-tool.sh` exit 0; `board-scripts.sh` 0 failures, 886 ok, exit 0 (clean tree; an earlier run with the card file edited and uncommitted showed 6 failures in the claim tests, which refuse a dirty tree). | yes |

- [x] Checked against `factory/agents/reviewer-code.md`'s §Factory script card on 2026-12-30, 0 items fixed beyond the findings.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: `reviewer-code`, fresh agent, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | projects/ebook-generator/board/review/p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest.m1-gathered.md §Pre-flight and §Handoff log | The card cites commits `41c28a20` and `51c07d84`. Neither exists in the repo (`git cat-file` says "Not a valid object name"). The real commits are 0314fff2 (test) and d686e73f (fix), probably rewritten by a rebase. | A later reader who follows the cited hashes finds no commit and cannot check the "red first" claim. The claim itself is true: I checked it at 0314fff2. |
| 2 | Low | factory/scripts/tests/known-issues-rule.sh:140, 143, 146 (c1-c3 patterns) | The `^` before `$RT` is not enforced by any self-test. With `^` removed from all three patterns, or from c1 alone, the suite stays at 21 ok and exits 0. | No wrong result today. The unanchored pattern is equivalent on the messages that exist, because they all start with the scratch path. AC3 asked for the anchors, and the anchors are in place. If someone later drops one, nothing turns red. |

Notes:
- Scope: the diff 0314fff2..910dbef8 changes `factory/scripts/tests/known-issues-rule.sh` and the card file only.
- `known-issues-rule.sh` gives 21 ok, 0 FAIL, exit 0.
- AC1 red first: as of 0314fff2 it exits 1 with `FAIL self-test: expect fails a malformed only: pattern`; d686e73f turns it green. The `[ $? -ne 2 ]` guard separates no-match from a malformed pattern correctly.
- Mutants: the guard removed and the exclusion broken each turn exactly one self-test red. The `^$RT` anchors dropped turns none red (finding 2).
- AC4: the disable-each-check table was not rerun in full; board-scripts.sh and any-tool.sh were not run.
- Test-first order is confirmed in git history.
````

Closure: Passed. Both Lows folded here as cheap folds, a coordinator exception to rule 6: L1 hashes corrected to 0314fff2 and d686e73f; L2 three self-tests (`the cN pattern is anchored at the start of the path`) feed each c1-c3 pattern a message with a prefix before the scratch path. With `^` removed from the patterns all three go red (exit 1); with `^` in place the suite is 24 ok, exit 0. `known-issues-rule.sh` and `any-tool.sh` exit 0; `board-scripts.sh` not rerun (not touched).
- Round 2: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: gathered from `p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest` round 2 findings 1-3.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: findings 1-3 fixed in `factory/scripts/tests/known-issues-rule.sh` (commits 0314fff2, d686e73f); released to review/.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 1). findings 1-3 fixed
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: round 1 PASS; Lows folded (hashes corrected; anchor self-tests added). Closing as passed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to done/. round 1 PASS; Lows folded
