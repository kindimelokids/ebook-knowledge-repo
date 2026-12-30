---
id: bug-split-sh-reviewer-field.m1-docs-three-places
title: "review-loop.md and fix-card.md name the reviewer: field that split.sh now writes on a new card"
phase: 0
agent: implementer
reviewer: reviewer-spec
status: review
modules: [factory/standards/review-loop.md, factory/templates/fix-card.md]
depends_on: [bug-split-sh-reviewer-field]
milestone: side
repo: knowledge-repo
severity: Low
source: bug-split-sh-reviewer-field, 2026-12-31 (docs outside its modules)
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-77b1158a
claimed_at: 2026-12-31T01:36:57+0530
branch: 
review_round: 1
review_lines: 1
---

# bug-split-sh-reviewer-field.m1-docs-three-places — the docs name the new card's reviewer: field

## INDEX
1. [Why](#why)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Pre-flight](#pre-flight)
5. [Review](#review)
6. [Handoff log](#handoff-log)

## Why

Since `bug-split-sh-reviewer-field`, `split.sh` copies the parent's frontmatter `reviewer:` into a `reviewer:` field
of each new fix or risk card, besides the Pre-flight line and `Reviewer agent:`, and its printed steps say to name
the right reviewer "in all three places". `review-loop.md` §The split ("in both places of the new card: the
Pre-flight line and `Reviewer agent:`") and `templates/fix-card.md` (its intro, and the frontmatter of its template)
still name two places, so an author can fix two and leave the field wrong.

## Acceptance criteria

- [ ] AC1 — `review-loop.md` §The split names all three places: the `reviewer:` field, the Pre-flight line and
  `Reviewer agent:`; it says the script copies the parent's `reviewer:` field.
- [ ] AC2 — `templates/fix-card.md` says the same, and its template's frontmatter has `reviewer:`, as `split.sh` writes it.
- [ ] AC3 — Both stay at most 300 lines with an exact INDEX; every file in `factory/scripts/tests/` exits 0 under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/review-loop.md` §The split | says two places |
| `factory/templates/fix-card.md` | says two places; its frontmatter |
| `factory/scripts/split.sh` (the two card heredocs, `next_steps`) | what the script writes and prints |

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-31, 0 items fixed.
- AC1 met: `review-loop.md` §The split names the `reviewer:` field, the Pre-flight line and `Reviewer agent:`, and says the script copies the parent's `reviewer:` field. File stays 300 lines, INDEX unchanged.
- AC2 met: `fix-card.md` intro says the same; its template frontmatter has `reviewer:` after `agent:`, as `split.sh` writes it.
- AC3 met: `any-tool.sh`, `fold-scope.sh`, `known-issues-rule.sh`, `pre-review.sh` (the four self-tests that grep these words) exit 0 under /bin/bash 3.2. `board-scripts.sh` not run (does not grep these docs).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer of bug-split-sh-reviewer-field): filed. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: released to review/ (round 1). 
