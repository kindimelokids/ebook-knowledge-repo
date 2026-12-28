---
id: p0f-55-lean-review.m1-gathered
title: "Lean review: one meaning of 'document card', SIGN-OFF and KICKOFF pointers, entry fate, prototype lists"
phase: 0
agent: spec-writer
reviewer: reviewer-spec
status: todo
modules: [factory/standards/review-loop.md, factory/standards/definition-of-done.md, factory/agents/reviewer-spec.md, projects/ebook-generator/specs, projects/ebook-generator/board/HANDOFF.md]
depends_on: [p0f-55-lean-review]
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p0f-55-lean-review.m1-gathered — Lean review: one meaning of 'document card', SIGN-OFF and KICKOFF pointers, entry fate, prototype lists

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p0f-55-lean-review` round 1, findings 3-9, verbatim on its card. Runs after
`p0f-55` closes (same files); run with `p0f-54-cost-levers.m1-gathered` if convenient.

## Acceptance criteria

- [ ] AC1 — Finding 3 (Medium): "document card" has one meaning across review-loop, definition-of-done, reviewer-spec,
  severity-rubric, AGENTS.md rule 6 and the review skill; factory document cards are placed explicitly.
- [ ] AC2 — Finding 4 (Medium): SIGN-OFF §4 gets a dated note pointing to the 2026-12-28 fold (never a rewrite of the
  signed text); HANDOFF:133-134 agrees.
- [ ] AC3 — Finding 5 (Medium): one rule for where a known-issues entry ends up (code criterion, spec edit by the planning
  card, or dropped with a reason), the same in review-loop and all 13 lists.
- [ ] AC4 — Findings 6-9: p0f-55's AC5 records agree (if p0f-55 has not fixed it); KICKOFF §5 step 4 gets a supersession
  pointer in review-loop's note; prototypes have a stated list location and p4-04's findings one fixed place; HANDOFF's
  p0f-55 line and board snapshot match the board.
- [ ] AC5 — Every changed document ≤300 lines with an exact INDEX; `any-tool.sh` and `board-scripts.sh` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `board/done/p0f-55-lean-review.md` | §Review round 1, findings 3-9 |
| `factory/standards/review-loop.md` | §Follow-up cards |

## Out of scope

- Findings 1-2 (fixed on `p0f-55` itself).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: filed from `p0f-55-lean-review` round 1 findings 3-9.
