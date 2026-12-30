---
id: bug-split-sh-reviewer-field
title: split.sh writes the parent's effort level as the new fix card's reviewer
phase: 8
agent: implementer
reviewer: reviewer-code
milestone: side
status: in-progress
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

- [ ] `split.sh` copies the parent's `reviewer:` agent into all three places: the `reviewer:` field, the Pre-flight line and `Reviewer agent:`.
- [ ] A self-test with a parent card that has both an effort field and a reviewer field fails first on the old script (test committed before the fix).
- [ ] The scripts test suite exits 0.
- [ ] The root cause is named in the handoff log.

## Files to load

| Path | Why |
|---|---|
| factory/scripts/split.sh | line 47, suspected cause |
| factory/scripts/tests/board-scripts.sh | where the regression test goes |

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-30 session-p4-32: filed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
