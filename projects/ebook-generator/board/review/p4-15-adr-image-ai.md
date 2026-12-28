---
id: p4-15-adr-image-ai
title: "ADR: the image AI provider"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr/0005-image-ai.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T00:03:16+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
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

**Reading of AC1 and AC2 under the owner's 2026-12-28 decisions** (HANDOFF §Decisions; handoff log below): the image AI
provider cannot be measured or chosen before `p4-09`, which the owner deferred until before launch. So AC1's "decides"
is met by deciding placeholder pictures behind the `images` port, with the provider recorded as deferred; AC2 is
**deferred to the provider ADR that follows `p4-09`**, and ADR 0005 lists the questions `p4-09` must settle. Not a
change to the criteria: a record of how the owner's decisions apply to them, for the reviewer and the `p4-12` gate.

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

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card; the module-map items n/a: no map change) on 2026-12-29, 5 items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `adr/0005-image-ai.md` follows `factory/templates/adr.md` (Decision :30, Consequences :122, Alternatives rejected :111, Context :151, Evidence :162, Revisit when :194); decides placeholder pictures behind `images` (:32–:50, spec :52–:74, settings :76–:91); every fact E1–E22 has a URL or committed path and date (:162–:192) | yes, as read above |
| AC2 | Provider and model deferred to `p4-09` by the owner (E2, :167); questions it must settle Q1–Q10 (:93–:109); provider ADR as a follow-up (:141–:142) | deferred (owner 2026-12-28) |
| AC3 | Module `images` named (:32–:35, :79); vendor types inside its adapter only (:131–:132); six rejected alternatives, each with a trigger (:113–:120); Revisit when (:194–:202) | yes |
| AC4 | `adr/INDEX.md` line 10, 202 lines; `wc -l projects/ebook-generator/adr/0005-image-ai.md` → 202 | yes |

Numbers re-run on 2026-12-29: frame pixels and ppi (`python3`, the ADR's §Arithmetic: 2067, 2130, 2001 × 600, 297.3,
288.5 ppi, aspects 1.667, 2.107, 1.543, 3.335); `p4-04`'s `images.py` re-run (E22: 126 files, 45,556,536 bytes,
265,626–735,380, 129.44 s); `summary.json` 45,556,553 ÷ 126 = 361,560; DeepSeek price page read (E19).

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
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: wrote `adr/0005-image-ai.md` (202 lines, proposed): placeholder pictures behind the `images` port, chosen by `IMAGE_PROVIDER`, refused in production; provider deferred to `p4-09` with Q1–Q10; author's choices owner-delegated 2026-12-28: recommended option. Found `p4-09`'s card text emptied by `ba64af6` (only its last log line left): to restore before it runs. Ready for review.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 1). ADR 0005 (202 lines, proposed): placeholder pictures behind the images port, chosen by IMAGE_PROVIDER, refused in production; provider deferred to p4-09 with Q1-Q10; AC2 deferred by the owner 2026-12-28
