---
id: p0f-05-undeclared-directories
title: Declare the directories agents write to, and settle design/book-themes naming
phase: 0
agent: janitor
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 1, 2026-12-19 (findings 12)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:39:39+0530
branch: card/p0f-05-undeclared-directories
review_round: 1
---

# p0f-05-undeclared-directories — Declare the directories agents write to, and settle design/book-themes naming

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Agents write to and load from `projects/<project>/plans/`, `e2e/`, `prototypes/` and `design/themes/`, none of which appear in `projects/ebook-generator/INDEX.md` or KICKOFF section 4's structure. KICKOFF section 7 names `design/book-themes/`, while `ui-designer.md` writes `design/themes/`. A session orienting from indexes alone — the stated resumability mechanism — never finds a plan the planner wrote, and `cleanup.sh`'s drift check only inspects directories that already contain an `INDEX.md`.

## Acceptance criteria

- [x] AC1 — Every directory any agent file writes to or loads from has a row in `projects/ebook-generator/INDEX.md` with a "read it when" clause.
- [x] AC2 — `design/book-themes/` versus `design/themes/` is settled to one spelling, matching KICKOFF section 7, and `ui-designer.md` uses it.
- [x] AC3 — A grep for directory paths across `factory/agents/*.md` finds no path absent from the project index.
- [x] AC4 — The index-drift check reports a directory that exists but has no `INDEX.md`, not just files missing from an existing one.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/INDEX.md` | the index to extend |
| `factory/agents/planner.md`, `e2e-tester.md`, `ui-designer.md`, `reviewer-architecture.md` | the paths they name |
| `factory/scripts/cleanup.sh` | section 6, the drift check |

## Out of scope

- Creating the directories' contents. Only their declaration is in scope.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `prototypes/`, `plans/` and `e2e/` have rows in the project INDEX; `design/` names `design/app/` and `design/book-themes/` | Read |
| 2 | `ui-designer.md` writes `design/book-themes/`, as KICKOFF §7 says | Search for `design/themes`: none left outside this card |
| 3 | — | Script over every path in `factory/agents/*.md`: research, specs, design, adr, architecture, prototypes, plans, e2e, board. All nine are in the index |
| 4 | `cleanup.sh` reports a directory that its parent index does not name, and a project directory that holds documents but has no `INDEX.md`. An empty directory, or one the parent index lists file by file, is not reported | `tests/board-scripts.sh` "05 AC4" |

- Reviewer agent: `reviewer-plan`
- Round 1: 2026-12-20, independent `reviewer-plan` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | cleanup.sh:178-181; project INDEX.md:19-20 | The missing-index check sees only `*.md` directly inside a directory; the index promises more | Reproduced: prototypes/<slug>/README.md, specs/features/, design/app/, architecture/book-schema.json, none reported |
| 2 | Low | cleanup.sh:159 | A file counts as listed if its name is part of a listed name | Reproduced: design.md hidden by book-design.md |
```

- Round 2: pending

Medium and Low findings are carried by `p0f-32-cleanup-false-and-missed-reports`.

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Next: independent review by `reviewer-plan`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
