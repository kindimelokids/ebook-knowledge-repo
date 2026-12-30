---
id: p4-render-time-remeasured
title: "Re-measure the real render time of 100- to 300-page Course books, find why it is about 100x ADR 0003's, and say whether a Premium book fits N2"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
severity: High
modules: [projects/ebook-generator/prototypes/render-time, projects/ebook-generator/adr/known-issues-adr.md]
depends_on: []
milestone: A
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-30T19:23:01+0530
branch: 
created: 2026-12-30
---

# p4-render-time-remeasured — The real render time, re-measured

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f05-02-shared-front-pages` round 1 (PASS), Medium 2, verbatim from the reviewer. The coordinator raised it
to High on 2026-12-30: a Premium book may not fit N2's 30 minutes. ADR 0003 records a 301-page render at 1.35 s, but
the real Course template renders 300 pages in about 127-140 s. Planners need the real number and its cause.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | card §Residual risks, first bullet; `adr/0003-render-engine.md:79` | The 300-page render time is recorded only on this card, which goes to `done/`. ADR 0003 still says "301 pages: 1.35 s … Met with a wide margin", and nothing a planner reads carries the new measurement. This is not caused by this card: `render` is unchanged and the compose input is byte-identical. | In my run (load 5-7) the AC1 test took 287 s for its two renders, about 140 s each; the author measured 127 s. The fit loop is up to 6 renders (known-issues-adr §ADR 0003 r1 #5), so a 300-page Premium attempt spends about 13-14 min rendering. Up to 4 attempts would not fit N2's 30 min. Generation's planners keep building on the 1.35 s premise. |

## Acceptance criteria

- [ ] AC1 — Given Course books of 100, 200 and 300 pages, each with and without pictures, when each is rendered by the
  app's `render` with the Typst 0.15.1 already in the session scratchpad (pinned sha256 checked; never downloaded), then
  the render time of each is recorded under `prototypes/render-time/`, with the Mac's load average at the time.
- [ ] AC2 — Then the cause of the gap to ADR 0003's 1.35 s for 301 pages (about 100x) is found, and stated with the
  measurement that shows it (for example the contents' page references, measured layouts, or convergence passes).
- [ ] AC3 — Then the finding is recorded where planners read it: an entry in `adr/known-issues-adr.md` §ADR 0003, or a
  draft ADR that supersedes ADR 0003's performance claim.
- [ ] AC4 — Then the card states whether milestone A's Premium books fit N2's 30 minutes (up to 300 pages, the fit
  loop's up to 6 renders, up to 4 attempts), with the arithmetic.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/adr/0003-render-engine.md` §The numbers it must meet | the 1.35 s claim |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0003 | finding 5 (up to 6 renders) |
| `projects/ebook-generator/board/done/p6-f05-02-shared-front-pages.md` §Pre-flight (Residual risks), §Review | the 127 s and 140 s measurements |
| `projects/ebook-generator/specs/SPEC.md` N2 | the 30-minute bound |

## Out of scope

- Making the render faster → a follow-up card, once the cause is known.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: filed from `p6-f05-02-shared-front-pages` round 1, Medium 2 (coordinator's instruction, severity High). `modules:` is the prototype folder the coordinator named. If the card writes AC3's `adr/known-issues-adr.md` or a new ADR file, that file must be added to `modules:` before the card is claimed. Not claimed.
- 2026-12-30 coordinator: `modules:` widened with `adr/known-issues-adr.md` for AC3 (owner-delegated 2026-12-30: recommended option). A superseding ADR, if needed, is filed as a draft card, not written here.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
