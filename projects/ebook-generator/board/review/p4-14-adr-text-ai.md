---
id: p4-14-adr-text-ai
title: "ADR: the text AI provider and the model for each tier"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr/0004-text-ai.md]
depends_on: [p4-08-ai-cost]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-29T00:30:06+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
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

- [x] AC1 — `adr/0004-text-ai.md` follows `factory/templates/adr.md` and decides the text ai provider and the model for each tier, citing measured evidence from the cards it depends on or a sourced claim (URL and date) for each fact.
- [x] AC2 — Each tier's model is named with its measured cost per book and quality result from `p4-08`, against N1 and the owner's price points.
- [x] AC3 — The decision names the port's module from the module map, keeps every vendor type inside that module's adapter, records at least two rejected alternatives with why, and states what would make the team revisit it.
- [x] AC4 — `adr/INDEX.md` lists it with its exact line count.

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

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card) on 2026-12-29, 5 items fixed: a garbled length-check count (now 249 of 269), off-peak Basic books within ≈ ₹3.5 (5 of 8, not 4), the served-model id hedged to "where it reports one", the SPEC section name (§Left to Phase 4), and ADR 0005 Decision 7's need for a vision-capable judge stated. Every number re-checked against `prototypes/ai-cost/` (`calls.csv` stage sums 1,779,551 output and 1,107,707 input tokens; Haiku ≈ $1.0, Sonnet ≈ $20 by arithmetic; wall times from `calls.csv`); only corrected figures from `known-issues-ai-cost.md` are quoted. The prototype needs a paid key: no rerun; no paid call made. Module map unchanged (its Ports row already names `p4-14`, ADR 0004).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `adr/0004-text-ai.md` follows `factory/templates/adr.md` (frontmatter, INDEX, Decision, Alternatives, Consequences, Context, Evidence E1–E15, Revisit); Decision 1 and 5: DeepSeek `deepseek-flash` for every purpose and tier, local, provisional; production model per tier only after the bar | Yes: provider decided for local use; per-tier production models deferred by the owner's rule (keys) |
| AC2 | `adr/0004-text-ai.md` §Each tier, measured: Basic and Premium cost per book and full-pass rates from `p4-08`, against N1 and ₹20; Standard not measured (length not set) | Yes |
| AC3 | `adr/0004-text-ai.md` Decision 2–4 (module `ai-text`, vendor types only in its adapters), §Alternatives rejected (6 rows with triggers), §Revisit when | Yes |
| AC4 | `adr/INDEX.md` row 0004, 185 lines (`wc -l`) | Yes |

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
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: wrote `adr/0004-text-ai.md` (proposed): local routing to `deepseek-flash`, provider by setting, schema through the port, release bar for paying tiers with B1–B8 and their costs; no paid calls (DeepSeek balance $0.43).
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 1). 
