---
id: p0f-08-app-repo-skills-symlink
title: Give the app repo access to the skills its own standards require
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: both
severity: Medium
source: factory review round 1, 2026-12-19 (findings 15)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:47:35+0530
branch: card/p0f-08-app-repo-skills-symlink
---

# p0f-08-app-repo-skills-symlink — Give the app repo access to the skills its own standards require

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`ebook-app/.claude/` has an `agents` symlink and `settings.json` but no `skills` symlink. A session started inside `ebook-app` — which `ebook-app/CLAUDE.md` and `implementer.md` both treat as the working location — cannot invoke the `cleanup` skill that `definition-of-done.md` makes mandatory.

## Acceptance criteria

- [ ] AC1 — A session whose working directory is `ebook-app` can invoke all six factory skills by name.
- [ ] AC2 — The mechanism matches how agents are already shared, so there is one pattern rather than two.
- [ ] AC3 — The knowledge repo's own skills continue to resolve.
- [ ] AC4 — `board/dry-run-report.md`'s statement about what is readable from each repo matches reality after the change.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/.claude/` | the missing link |
| `knowledge-repo/.claude/skills` | the existing pattern |
| `projects/ebook-generator/board/dry-run-report.md` | the gate evidence to keep accurate |

## Out of scope

- Changing where skills are authored.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
