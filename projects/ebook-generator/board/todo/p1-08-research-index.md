---
id: p1-08-research-index
title: Assemble research/INDEX.md and close the Phase 1 gate
phase: 1
agent: researcher
status: todo
modules: []
depends_on: [p1-07-verification-pass]
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-19
---

# p1-08-research-index — Assemble research/INDEX.md and close the Phase 1 gate

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Give Phase 2 a single priority-sorted entry point into the research, and state
plainly which of the KICKOFF §9 risks the research settled, which it narrowed,
and which still need a Phase 4 prototype.

## Acceptance criteria

- [ ] AC1 — `research/INDEX.md` lists every domain file with a "read it when" clause and a line count, sorted by how likely a spec session is to need it.
- [ ] AC2 — A cluster map gives, per domain, its cluster ids and the verdict counts from `verification-log.md`.
- [ ] AC3 — A table maps each KICKOFF §9 risk to `settled` / `narrowed` / `still open`, with the claim ids that justify the label.
- [ ] AC4 — Every claim a spec may rely on is listed as `CONFIRMED` or `PARTIAL`; `PARTIAL` entries state the weakened form that is safe to cite.
- [ ] AC5 — Anything needing a measurement is listed with the Phase 4 prototype that would settle it, as a card suggestion.
- [ ] AC6 — `board/HANDOFF.md` is updated with the Phase 1 gate result and the next action.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/standards/index-first.md` | index shape |
| `research/verification-log.md` | the verdicts |
| `research/*.md` | headings and line counts only |
| `KICKOFF.md` §9 | the risk list to grade |

## Out of scope

- Writing any new research. If a gap appears, file a card for it.
- Recommendations or decisions — those are Phase 4.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-research.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: card created.
