---
id: p4-14-adr-text-ai
title: "ADR: the text AI provider and the model for each tier"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0004-text-ai.md]
depends_on: [p4-08-ai-cost]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-29T00:30:06+0530
branch: 
created: 2026-12-23
---

# p4-14-adr-text-ai — ADR: the text AI provider and the model for each tier

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The module map's `ai-text` port has no deciding card. `p4-08` measures cost and quality; this decides the provider and the model per book tier.

## Acceptance criteria

- [ ] AC1 — `adr/0004-text-ai.md` follows `factory/templates/adr.md` and decides the text ai provider and the model for each tier, citing measured evidence from the cards it depends on or a sourced claim (URL and date) for each fact.
- [ ] AC2 — Each tier's model is named with its measured cost per book and quality result from `p4-08`, against N1 and the owner's price points.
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
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Decide DeepSeek for local use, provisional; the provider stays a setting (as the demo, `ebook-app/demo/src/ai-config.js`). The per-tier choice is revisited when other keys exist.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: claimed.
