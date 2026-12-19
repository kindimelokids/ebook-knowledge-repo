---
id: p0f-22-gate-naming-drift
title: janitor
phase: 0
agent: Low
status: todo
modules: []
depends_on: []
repo: knowledge-repo
severity: review of p0h-02 round 2, 2026-12-19 (findings 4 and 5)
source: Naming drift after the gate split. `implementer.md` and `ui-designer.md` still cite `definition-of-done.md` "§Code" and "§Design", but no section carries either name any more — the gates are `Code — a test-first card` / `Code — an implementation card` and `Design — an app screen card` / `Design — a themed document card`. Separately, the standard's INDEX and its Research note say "read **the gate rule** first" and "see the gate rule above", but the file defines Rule 1, Rule 2 and Rule 3 and nothing named "the gate rule"; the section is still headed "Per-**artifact** gates" while its first line says grade by card kind; and `review/SKILL.md` still says "Check the artifact's gate".
created: 2026-12-19
claimed_by:
claimed_at:
branch:
---

# p0f-22-gate-naming-drift — janitor

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

- [ ] AC1 — Every cross-reference to a definition-of-done section names a section that exists; verified by grepping every `§` reference against the headings.
- [ ] AC2 — "The gate rule" either names a defined thing or is replaced by the rule numbers.
- [ ] AC3 — The section heading and its own first line agree on whether gates are per artifact or per card kind.
- [ ] AC4 — A `ui-designer` loading the gate for `design/book-themes/` is told which of the two Design gates governs.

## Acceptance criteria

| `factory/standards/definition-of-done.md` | the headings and rule names |
| `factory/agents/implementer.md`, `ui-designer.md` | the stale §references |
| `factory/skills/review/SKILL.md` | "the artifact's gate" |

## Files to load

| Path | Why |
|---|---|
- Renaming the gates themselves.

## Out of scope

reviewer-spec

## Pre-flight

- [ ] Checked against `factory/agents/.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: ``
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 sess-p0h02: filed from a review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
