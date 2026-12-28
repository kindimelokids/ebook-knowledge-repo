---
id: p2-03-feature-02-order.m8-reset-message-and-ac20-trace
title: "Feature 02: AC19's reset message with a preview still running; AC20's trace"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-03-feature-02-order]
repo: knowledge-repo
severity: Low
source: review of p2-03-feature-02-order round 2, 2026-12-23 (finding 2, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p2-03-feature-02-order.m8-reset-message-and-ac20-trace — Feature 02: AC19's reset message with a preview still running; AC20's trace

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC19 tells a user with 3 previews counted that previews reset on the 1st of next month, but under D2 a counted preview still being made that fails is given back sooner (AC21). AC20's traceability row cites N2 and Q3 only, while its "stays counted" rests on D2.

## Acceptance criteria

- [ ] AC1 — AC19's message is correct when one of the 3 counted previews is still being made (the owner chooses the wording's promise if it is a choice), and AC20's traceability row cites D2.
- [ ] AC2 — Any answer is recorded on this card for `p2-15` to carry into SPEC.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-02-order.md` | the file to change |
| `specs/SPEC.md` F2 | the flow |
| `specs/TRACEABILITY.md` | the requirements |

## Out of scope

- Anything else in `p2-03`'s reviews; each finding has its own card. SPEC.md itself (`p2-15` carries answers in).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f02.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f02.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-81d7f14d: filed from `p2-03` round 2 (finding 2). No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f02.md. folded into known-issues-f02.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
