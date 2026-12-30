---
id: p4-premium-attempt-time-measured
title: "Measure a whole Premium attempt's time, after the render speed fix, and say whether N2 holds"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
severity: Medium
modules: [projects/ebook-generator/prototypes/render-time]
depends_on: [p4-render-speed-theme-dict]
milestone: A
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-30T22:40:24+0530
branch: 
created: 2026-12-30
---

# p4-premium-attempt-time-measured — A whole Premium attempt's time, measured

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p4-render-time-remeasured` (coordinator, 2026-12-30). That card measured the render alone: at the fit loop's 6
renders a 300-page Premium book spends 10.6-13.1 min of N2's 30 rendering, and the attempt also writes its chapters and
makes its pictures one after another, which nobody has timed in the app. Once `p4-render-speed-theme-dict` has made the
render faster, planners need the whole attempt's time and a yes or no on N2.

## Acceptance criteria

- [ ] AC1 — Given app master with `p4-render-speed-theme-dict` merged, when a whole Premium attempt of a 300-page Course book
  (up to 45 chapters, 1 + n pictures) runs through `generation`'s attempt with the fake text and image adapters (AI keys
  empty, no paid call), then its time is recorded per stage (outline, chapters, pictures, each render, checks) under
  `prototypes/render-time/`, with the Mac's load average for every run and the number of renders the attempt made.
- [ ] AC2 — Then the fake adapters' own time is stated apart, and the real adapters' time per call is added from committed
  sources (`prototypes/ai-cost/calls.csv`, ADR 0005), each tagged as measured or `UNVERIFIED`.
- [ ] AC3 — Then the card states whether N2's 30 minutes holds for a 300-page Premium book that passes on its first attempt
  (1 to 6 fit renders, and with one check round), with the arithmetic, and records it in `prototypes/render-time/README.md`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/prototypes/render-time/README.md` §Renders per attempt, §Does a Premium book fit N2? | the render-only figures and the fit loop's count |
| `projects/ebook-generator/specs/SPEC.md` N2 | the 30-minute bound |
| `projects/ebook-generator/prototypes/ai-cost/README.md` §Results | per-call text times |

## Out of scope

- Making writing or pictures faster, or running them in parallel → a follow-up card, once measured.
- A server or 2-vCPU host (`p4-07`, deferred).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: filed from `p4-render-time-remeasured` on the coordinator's instruction. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
