---
id: p4-01-module-map
title: "The module map: every feature's modules, their boundaries, and the core-first slice"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T22:30:33+0530
branch: 
created: 2026-12-23
---

# p4-01-module-map — The module map: every feature's modules, their boundaries, and the core-first slice

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Phase 5 splits work into cards that never touch the same files. That needs a module map first: which module owns which behaviour and data, and which calls are allowed between them.

## Acceptance criteria

- [ ] AC1 — `architecture/module-map.md` maps every flow F1-F12 of SPEC.md to the modules that carry it; each module has one owner of its data, and no file, table or job queue belongs to two modules.
- [ ] AC2 — Allowed calls between modules are listed, and no cycle exists (a table or diagram that shows it).
- [ ] AC3 — The core-first slice (owner 2026-12-23: order, pay, download the PDF, in English and Hindi) is marked: the modules it needs, and what each later feature adds.
- [ ] AC4 — Choices that wait for an ADR (hosting, jobs, renderer, payment provider, AI provider) are named as ports the map does not decide, each with the card that decides it.
- [ ] AC5 — `architecture/INDEX.md` lists every document in the folder with exact line counts.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/specs/SPEC.md` | flows F1-F12, roles, NFRs |
| `projects/ebook-generator/specs/GLOSSARY.md` | terms |

## Out of scope

- Picking any vendor or library (ADR cards do).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
