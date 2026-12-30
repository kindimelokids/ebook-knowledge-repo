---
id: p4-premium-attempt-time-measured
title: "Measure a whole Premium attempt's time, after the render speed fix, and say whether N2 holds"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
severity: Medium
modules: [projects/ebook-generator/prototypes/render-time]
depends_on: [p4-render-speed-theme-dict]
milestone: A
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-30T22:40:24+0530
branch: 
created: 2026-12-30
review_round: 1
review_lines: 1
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

- [x] AC1 — Given app master with `p4-render-speed-theme-dict` merged, when a whole Premium attempt of a 300-page Course book
  (up to 45 chapters, 1 + n pictures) runs through `generation`'s attempt with the fake text and image adapters (AI keys
  empty, no paid call), then its time is recorded per stage (outline, chapters, pictures, each render, checks) under
  `prototypes/render-time/`, with the Mac's load average for every run and the number of renders the attempt made.
  Met: `attempt-time.ts` (committed `297a0726` before the runs) ran 18 attempts of a 300-page, 45-chapter, 46-picture Premium Course book
  through `generation`'s queue handler on app master `c036cb06`; `attempt-runs.csv` (stage times, renders and pages per render,
  `uptime` before and after) and `attempt-events.csv` (every call, with its load); README §A whole Premium attempt.
- [x] AC2 — Then the fake adapters' own time is stated apart, and the real adapters' time per call is added from committed
  sources (`prototypes/ai-cost/calls.csv`, ADR 0005), each tagged as measured or `UNVERIFIED`.
  Met: `*_adapter_s` columns are the fake adapters' own time; the real text per call is calls.csv (measured, 2026-12-28); a real picture
  has no committed measurement (ADR 0005 Q5/E7 "up to 2 min": `UNVERIFIED`), so it is a break-even; `attempt-summary.md` shows the arithmetic.
- [x] AC3 — Then the card states whether N2's 30 minutes holds for a 300-page Premium book that passes on its first attempt
  (1 to 6 fit renders, and with one check round), with the arithmetic, and records it in `prototypes/render-time/README.md`.
  Met: answer **no, not as the attempt is built**: the render fits (6 renders at most 4.2 min), but the real text's writing alone is
  17.4 min, one call after another, so 46 pictures have 15 s each at best (1 render, no rewrite) and none past 31 rewrites; README
  §Does N2 hold?, `attempt-summary.md`.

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

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (prototype or investigation card) on 2026-12-30, 1 item fixed (the re-run command appended to the committed rows: it now writes to a scratch folder). The question (the card) and the script were committed before the runs (`297a0726`); the answer follows from the committed rows; no decision is taken here.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: filed from `p4-render-time-remeasured` on the coordinator's instruction. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: done to review. `attempt-time.ts`, `attempt-runs.csv`, `attempt-events.csv`, `attempt-summary.py` and `.md`, README §A whole Premium attempt. Owner-delegated 2026-12-30: recommended option for each choice: the app copy at `c036cb06` (not later master), the existing Typst and its two fonts, the bias-chosen fake text to give 1 to 6 renders, English only, the real-adapter time as call counts times calls.csv's per-call times, pictures as a break-even. Findings to file if wanted: writing and pictures run one after another (a card to run them several at a time, and `p4-09` for a real picture's time); a check cannot repair a part the fit used up (`bias1-check`); the fit's first plan misses the fake text by 100 pages (`bias1`: 410 for 300), the real writer's `UNVERIFIED`. Scratch copy, trial rows and the app copy are in the session scratchpad, not in either repo.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). whole attempt measured; N2 does not hold as built
