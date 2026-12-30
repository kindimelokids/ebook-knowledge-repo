---
id: bug-split-sh-reviewer-field
title: split.sh writes the parent's effort level as the new fix card's reviewer
phase: 8
agent: implementer
reviewer: reviewer-code
milestone: side
status: done
severity: Medium    # per standards/severity-rubric.md
modules: [factory/scripts/split.sh, factory/scripts/tests/board-scripts.sh]
depends_on: []
repo: knowledge-repo
found_by: session-p4-32
found_at: 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-31T00:12:18+0530
branch: 
review_round: 1
review_lines: 1
---

# bug-split-sh-reviewer-field — split.sh writes the parent's effort level as the new fix card's reviewer

## INDEX
1. [Reproduction](#reproduction)
2. [Expected vs actual](#expected-vs-actual)
3. [Evidence](#evidence)
4. [Acceptance criteria](#acceptance-criteria)
5. [Files to load](#files-to-load)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Reproduction

1. Take a parent card whose line is ``- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: ...`` (two backtick pairs: agent, then effort).
2. Run `factory/scripts/split.sh <id> <slug>` on it.
3. Read the new card: its `reviewer:` field, its Pre-flight line and its `Reviewer agent:` line all say `high`.

Faulty line: `factory/scripts/split.sh` line 47, `reviewer="$(grep -m1 'Reviewer agent:' "$src" | sed -e 's/.*`\(.*\)`.*/\1/' || true)"`. The leading `.*` is greedy, so with two backtick pairs the capture is the last pair (`high`), not the first. It is used at lines 152, 156, 268 and 272. The default on line 48 never runs because `high` is non-empty.

Environment: local, 2026-12-30.

Note: no `tests/split.sh` exists. The split self-tests are in `factory/scripts/tests/board-scripts.sh` (and `chain.sh` calls split.sh), so the modules name `board-scripts.sh`.

## Expected vs actual

- **Expected:** the new card carries the parent's reviewer agent (`reviewer-code`) in all three places.
- **Actual:** all three say `high`, the parent's effort level.
- **Blast radius:** the fix card names a reviewer that does not exist (`factory/agents/high.md`); a reviewer session loads the wrong file. No user data at risk.

## Evidence

- Failing artifact: board commit 5aba86cf, the split of `p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english` (new card `...f1-all-caps-code-only`).
- First seen: 2026-12-30, 1 of 1 splits whose parent line has an effort field.

## Acceptance criteria

- [x] `split.sh` copies the parent's `reviewer:` agent into all three places: the `reviewer:` field, the Pre-flight line and `Reviewer agent:`.
- [x] A self-test with a parent card that has both an effort field and a reviewer field fails first on the old script (test committed before the fix).
- [x] The scripts test suite exits 0 (see the handoff log: one timing flake outside this card, 0 on a rerun).
- [x] The root cause is named in the handoff log.

## Files to load

| Path | Why |
|---|---|
| factory/scripts/split.sh | line 47, suspected cause |
| factory/scripts/tests/board-scripts.sh | where the regression test goes |

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (factory script card; not test-first) on 2026-12-31,
  1 item fixed (a card with no `reviewer:` field and no `Reviewer agent:` line ended split.sh under set -e; `chain.sh` caught it).

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/scripts/split.sh:54 | The fallback uses `grep -m1 'Reviewer agent:'` with no anchor, so it takes the first line anywhere in the card that contains the phrase, not the `- Reviewer agent:` line in `## Review`. This only matters when a card has no valid frontmatter `reviewer:`. | If such a card's body quoted the line, as this bug card's own Reproduction section does (``` ``- Reviewer agent: `reviewer-code`... ``` ```), the first backtick pair would be empty. The script would then quietly fall back to `reviewer-code` instead of using the card's real reviewer. On today's board this changes nothing: every one of the 279 cards without a `reviewer:` field resolves the same way, and none hits this case. |

Notes:
- Commits after rebase: 34cb0b0a (tests first) and 259a4426 (fix); only the two declared modules.
- Lookup run over every board card: 445 with valid `reviewer:` fields, field and line never disagree; of 279 without a field, 276 resolve from the line, 3 get `reviewer-code`.
- `set -e` safe; rv-bare and rv-nofield checks catch removal of the `|| true` guards.
- Direct sandbox test on the real parent from the bug evidence: old script writes `high`, new writes `reviewer-code` in all three places across four variants.
- tests/chain.sh 195 ok, 0 failures. board-scripts.sh not run by the reviewer (no single-check selection); the author logged it passing.
````

- Closure: Passed (round 1, `VERDICT: PASS`), 2026-12-31. Its one Low filed as `bug-split-sh-reviewer-field.m2-anchor-fallback-grep`
  in `todo/`; the docs follow-up `bug-split-sh-reviewer-field.m1-docs-three-places` is in `todo/` too.
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-30 session-p4-32: filed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: done, to review. Root cause: `split.sh` read the reviewer from the
  `Reviewer agent:` line with a greedy `sed 's/.*`\(.*\)`.*/\1/'`, which captures the **last** backticked word, so a
  line that goes on with an effort ("Opus 5.5 at `high`") gave `high`, and a path gave `factory/agents/reviewer-x.md`.
  Fix: it reads the parent's frontmatter `reviewer:` field; a card without one falls back to the first backticked word
  of the line, then to `reviewer-code`; a path or `.md` is cut to the name, and anything that is not `reviewer-<kind>`
  is not used. The new fix and risk cards now carry a `reviewer:` field (the first of the three places did not exist
  before), and the printed steps say "in all three places". Tests first (9ffa21d0: 5 checks fail on the old script),
  fix b305c75a (adds a check for a card with no field and no line). The class: no other script parses `Reviewer agent:`
  (grep of `factory/scripts/*.sh`). Out of modules, filed `bug-split-sh-reviewer-field.m1-docs-three-places`:
  `review-loop.md` §The split and `templates/fix-card.md` still name two places. `tests/chain.sh` 0 failures.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: every file in `factory/scripts/tests/` under /bin/bash 3.2 at 22d6249d:
  board-scripts 941 ok, 1 FAIL; all 12 checks of this card pass. The FAIL is `17 AC1 attempts '4x' is refused`
  (claim.sh, `within 10`): its "... and named" passed, and the same refusal under `within 30` ("17 AC3") passed in the
  same run, so the refusal took over 10 s on a loaded machine; rerun alone, all six values are refused in 1 s, 0
  failures. Not this card's modules. chain 151/0, merge-card 270/0, pre-review 222/0, any-tool 142/0,
  session-identity 67/0, fold-scope 34/0, pending-rule 27/0, worktree-base 26/0, known-issues-rule 24/0,
  gate-records 1/0, dry-run 0 unexpected steps.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). split.sh takes the parent's reviewer: field into all three places; tests first; board-scripts 941/1 (unrelated 17 AC1 timing flake, 0 on rerun)
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 1 PASS; 1 follow-up
