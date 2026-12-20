---
id: p0f-32-cleanup-false-and-missed-reports
title: cleanup.sh raises no false alarm and misses nothing it promises
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-01, p0f-03, p0f-05 and p0f-16 round 1, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T10:30:22+0530
branch: 
created: 2026-12-20
---

# p0f-32 — cleanup.sh raises no false alarm and misses nothing it promises

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Step 5 of the closing order is "stop only at `findings: 0`". The report can stay above 0 for reasons that have nothing to do with the card, and it misses some layouts that the project index promises it will report.

## Acceptance criteria

- [ ] AC1 — With `--card`, index drift does not count towards `findings`; the full report still shows it.
- [ ] AC2 — A git error is not reported as "worktrees that are gone".
- [ ] AC3 — Line counts are read only from a column headed `Lines`, wherever it stands, and belong to the document the row lists.
- [ ] AC4 — A project directory that holds any document without an `INDEX.md` is reported, also when the documents are in a subdirectory. A file is listed only if its whole name is.
- [ ] AC5 — Each has a check that fails without the fix, and one check covers a knowledge-repo card stamped with a branch earlier.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/cleanup.sh` | sections 2, 4 and 6 |
| `projects/ebook-generator/INDEX.md` | what it promises |
| `factory/standards/definition-of-done.md` | §Closing order |
| `factory/scripts/tests/board-scripts.sh` | the suite to extend |

## Out of scope

- New kinds of drift.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the round 1 reviews of the factory cards.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
