---
id: p0f-45-inputs-of-a-calculation
title: What a calculation may rest on, and which findings are Critical
phase: 0
agent: spec-writer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-43 round 2, 2026-12-20 (findings 1 to 6)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T19:05:23+0530
branch: 
created: 2026-12-20
---

# p0f-45 — What a calculation may rest on, and which findings are Critical

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What round 2 of `p0f-43` left over. Do it before `p1-07`: it decides which numbers the spec may use.

## Acceptance criteria

- [ ] AC1 — For every number in a calculation the research skill says who checks it and which verdict it counts as: another claim, a number from a cited page, a stated example, an estimate of ours. Two sessions give `payments-india` C2.7, `ai-cost` C4.4, C5.4, C5.5 and `pdf-rendering` C5.6, C5.7 the same verdict.
- [ ] AC2 — The skill, the verifier's file, the gate, `reviewer-research` and AC5 of `p1-07` say the same about which finding is Critical, also for a claim that is tagged `UNVERIFIED`, and where the tag may stand.
- [ ] AC3 — The list on `p1-07` has all 23 claims marked `Calc` and says which `pdf-rendering` claims rest on C7.3.
- [ ] AC4 — `KICKOFF.md` §3 is in the load lists of whoever needs it for `ai-cost` C4.1.

## Files to load

| Path | Why |
|---|---|
| `factory/skills/research-with-verification/SKILL.md` | §Pass 2 |
| `factory/agents/research-verifier.md`, `factory/agents/reviewer-research.md` | method, verdicts, checklist, load list |
| `factory/standards/definition-of-done.md` | the gate of the verification card |
| `projects/ebook-generator/board/todo/p1-07-verification-pass.md` | AC5, the list, the load list |
| `projects/ebook-generator/research/`: the claims named above | to walk the rules |

## Out of scope

- The research itself stays as it is; `p1-07` judges it.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from round 2 of `p0f-43`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
