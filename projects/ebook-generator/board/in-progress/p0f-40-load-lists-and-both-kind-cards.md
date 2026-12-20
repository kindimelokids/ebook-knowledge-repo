---
id: p0f-40-load-lists-and-both-kind-cards
title: Load lists that miss a file, and cards of two kinds
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-37 round 1, 2026-12-20 (findings 1 to 7, 10, 11)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T14:53:53+0530
branch: 
created: 2026-12-20
---

# p0f-40 — Load lists that miss a file, and cards of two kinds

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What the review of `p0f-37` left over. The second criterion should be met before `p1-07` goes to review.

## Acceptance criteria

- [ ] AC1 — A card with any part that can be run, not only a factory script, names a reviewer with a shell, and the pre-flight line names every checklist that was walked.
- [ ] AC2 — Every item in the checklists of `reviewer-research`, `reviewer-spec`, `reviewer-code` (document part) and `reviewer-architecture` can be checked with the files in its load list.
- [ ] AC3 — `board/INDEX.md` says what a card needs to leave `review/`, and the cleanup skill asks for the names of what was removed.
- [ ] AC4 — The kind table on `p0f-18` is right for `p0f-01`, `06`, `23` and `30`.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | §Which gate applies |
| `factory/agents/reviewer-*.md` | load lists against checklists |
| `projects/ebook-generator/board/INDEX.md` | the moves |
| `factory/skills/cleanup/SKILL.md` | §Report |
| `projects/ebook-generator/board/done/p0f-18-*.md` | the kind table |

## Out of scope

- Cards that are closed: their pre-flight lines stay as they are.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
