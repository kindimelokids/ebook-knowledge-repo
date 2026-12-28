---
id: p4-04-renderer-bench.m1-gathered
title: "Renderer bench: Typst cost floor, heading and Devanagari font gaps, README clarity"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/prototypes/renderer-bench]
depends_on: []
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-27
---

# p4-04-renderer-bench.m1-gathered — Renderer bench: Typst cost floor, heading and Devanagari font gaps, README clarity

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-04-renderer-bench` round 1 findings 1-5 (verbatim on its done card). Run
before the renderer ADR quotes the bench's cost or fidelity, or near the Phase 4 gate.

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium): Typst's cost lower bound uses the measured CPU-seconds (runs.csv), consistent with README:25.
- [ ] AC2 — Finding 2 (Medium): the weight-800 heading face (Typst) and the Kohinoor-vs-Sangam Devanagari face (Chrome) are each traced to renderer or port, and the Answers row states the gap.
- [ ] AC3 — Findings 3-5 (Low): react-pdf's different layout is stated beside its time; the Answers table names WeasyPrint as untested; the p4-04 card's misdated log line gets a correcting line below it (never rewritten).
- [ ] AC4 — Every changed file ≤300 lines with an exact INDEX; every changed number re-run from the raw results.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/board/done/p4-04-renderer-bench.md` | §Review, the findings |
| `projects/ebook-generator/prototypes/renderer-bench/README.md` | §Answers, §Cost, §Not tested |

## Out of scope

- Re-running the bench, installing renderers, the ADR itself.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture` (scoped follow-up review)
- Round 1: pending

## Review — outcome: FOLDED into projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md

Folded, not reviewed: its content is in projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md.

## Handoff log

- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: filed from `p4-04-renderer-bench` round 1 (PASS) findings.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to done/ as folded into projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md. folded into known-issues-renderer-bench.md (owner D9, Phase 4 gate 2026-12-29)
