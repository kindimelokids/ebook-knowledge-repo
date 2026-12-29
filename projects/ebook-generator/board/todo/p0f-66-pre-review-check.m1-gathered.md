---
id: p0f-66-pre-review-check.m1-gathered
title: "Pre-review check follow-ups: no index refresh, and paths git quotes or tabs"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
modules: [factory/scripts/pre-review.sh, factory/scripts/tests/pre-review.sh]
depends_on: [p0f-66-pre-review-check]
milestone: M1
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-30
---

# p0f-66-pre-review-check.m1-gathered — Pre-review check follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p0f-66-pre-review-check` round 1 (FAIL on two Highs, fixed on that card; the verdict is on its `## Review`): Lows 5 and 6, each row word for word. Mediums 3 and 4 were fixed on that card by the coordinator's decision of 2026-12-29 and are not here.

## Acceptance criteria

- [ ] AC1 — Round 1 finding 5 (Low), word for word, below. Done when `pre-review.sh` leaves the worktree's `.git/index` as it found it (for example `git status --porcelain` with `GIT_OPTIONAL_LOCKS=0`, or `--no-optional-locks`), a test shows the index file's mtime unchanged after a run on a touched file, and the header says what is true.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | factory/scripts/pre-review.sh:18, 104 | The header says "writes nothing", but `git status` refreshes the worktree's index. | After `touch src/mod/old.ts`, a run changed `.git/index`'s mtime (1798566773 to 1798566776). Only cached file metadata changes; no content or refs. |

- [ ] AC2 — Round 1 finding 6 (Low), word for word, below. Done when a file with a non-ASCII name and one with a space in it are read as their real names by checks (a), (b), (c) and (d) (for example `git -c core.quotepath=off`, `-z`, and a path read up to the line number), each with a test.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | factory/scripts/pre-review.sh:39, 62, 79, 92 | Git quotes non-ASCII paths in `--name-only` output, and adds a tab after a path containing a space on `+++` lines. | Adding `src/mod/café.ts` gives a false `FAIL (a) "src/mod/caf\303\251.ts"`, and (b) and (c) skip the file. A spaced file prints as `test/mod/my d.test.ts<TAB>:1:`. There are no such names in the app today. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/review/p0f-66-pre-review-check.md` or its `done/` copy §Review | the verdict these rows come from |
| `factory/scripts/pre-review.sh`, `factory/scripts/tests/pre-review.sh` | AC1, AC2 |

## Out of scope

- Any other check or the checks' forms: those were settled on the parent card.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: written from `p0f-66-pre-review-check` round 1, findings 5 and 6, on the coordinator's instruction. Not claimed.
