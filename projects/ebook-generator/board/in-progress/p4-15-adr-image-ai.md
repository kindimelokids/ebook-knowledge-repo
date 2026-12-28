---
id: p4-15-adr-image-ai
title: "ADR: the image AI provider"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0005-image-ai.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T00:03:16+0530
branch: 
created: 2026-12-23
---

# p4-15-adr-image-ai — ADR: the image AI provider

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The module map's `images` port has no deciding card. `p4-09` measures consistency and cost; this decides.

## Acceptance criteria

- [ ] AC1 — `adr/0005-image-ai.md` follows `factory/templates/adr.md` and decides the image ai provider, citing measured evidence from the cards it depends on or a sourced claim (URL and date) for each fact.
- [ ] AC2 — It names the provider and model with `p4-09`'s measured consistency result and cost per image.
- [ ] AC3 — The decision names the port's module from the module map, keeps every vendor type inside that module's adapter, records at least two rejected alternatives with why, and states what would make the team revisit it.
- [ ] AC4 — `adr/INDEX.md` lists it with its exact line count.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/architecture/module-map.md` | §Ports the map does not decide, and the module that holds this port |

## Out of scope

- Writing app code.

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
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Decide placeholder pictures for local use behind the `images` port; the provider choice waits for `p4-09`.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: removed the deferred `p4-07`/`p4-09` from `depends_on`, per the owner's 2026-12-28 decision that the gate passes with them deferred (HANDOFF §Decisions); the deferred card is recorded as an open input, not a prerequisite.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
