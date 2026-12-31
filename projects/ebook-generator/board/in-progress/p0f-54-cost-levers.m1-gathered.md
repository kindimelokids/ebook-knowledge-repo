---
id: p0f-54-cost-levers.m1-gathered
title: "Cost levers: enforce the evidence table, align reviewer files, follow-up ids, effort for any tool"
phase: 0
agent: spec-writer
reviewer: reviewer-spec
status: in-progress
modules: [factory/standards/review-loop.md, factory/templates, factory/agents, factory/skills/review/SKILL.md, factory/INDEX.md, factory/scripts/release.sh, factory/scripts/split.sh]
depends_on: [p0f-55-lean-review]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T07:25:13+0530
branch: 
created: 2026-12-28
---

# p0f-54-cost-levers.m1-gathered — Cost levers: enforce the evidence table, align reviewer files, follow-up ids, effort for any tool

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p0f-54-cost-levers` round 1 (PASS), findings 1-7, verbatim on its done card. Runs
after `p0f-55-lean-review`, which edits the same files; drop any finding `p0f-55` makes moot, and say so.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium): the card skeletons (`task-card.md`, `fix-card.md`, `bug-card.md`, `split.sh`'s cards)
  carry the AC-to-evidence table, and `release.sh` (or the reviewer's checklist) checks it is there.
- [ ] AC2 — Finding 2 (Medium): every `reviewer-*.md` "What you load" and `skills/review/SKILL.md` state the scoped
  follow-up review.
- [ ] AC3 — Finding 3 (Medium): the follow-up ids the scoped rule covers are defined (`.fN`, `.mN`, `.lN`, gathered cards).
- [ ] AC4 — Finding 4 (Medium): `factory/INDEX.md` (or the agent headings) gives each agent's effort level to tools that
  ignore front matter.
- [ ] AC5 — Findings 5-7: the search used to check citing files is named on this card; the "adds, removes or reorders
  sections" exception is either sourced from an owner decision or removed; `orchestrator.md`'s exception list matches
  HANDOFF's model and effort table, or only points to it.
- [ ] AC6 — Every changed document ≤300 lines with an exact INDEX; `any-tool.sh` and `board-scripts.sh` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `board/done/p0f-54-cost-levers.md` | §Review: the seven findings |
| `factory/standards/review-loop.md` | §Pre-flight, §Reviewer constraints |

## Out of scope

- Anything `p0f-55` already decided.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending

## Handoff log

- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: filed from `p0f-54-cost-levers` round 1 findings 1-7.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
