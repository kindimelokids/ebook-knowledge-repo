---
id: p4-render-speed-theme-dict
title: "Render a 300-page book in well under a minute: pass Typst's element functions a small theme dict, not the whole book"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
severity: High
modules: [ebook-app/src/modules/render, ebook-app/test/render.test.ts]
depends_on: []
milestone: A
repo: ebook-app
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-30T21:19:07+0530
branch: card/p4-render-speed-theme-dict
review_round: 0
review_lines: 1
---

# p4-render-speed-theme-dict — Render a 300-page book in well under a minute

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p4-render-time-remeasured` (in review), its cause 1 and 2; the owner asked on 2026-12-30 to apply the fix.
A 302-page Course book takes 83-147 s to render on this Mac (ADR 0003 measured 1.35 s on its own bench book). Over 99%
is Typst. The app's `book.typ` passes the whole `RenderInput` (697 KB at 302 pages) to every element function; all but
the contents need only a few theme values. The prototype's ablation passed a small theme dict instead: every PDF
byte-identical, compile time down 80-92%, growth about linear in pages instead of quadratic. Each render also runs Typst
twice (`typst compile`, then `typst eval` for the overflow marks). Until this lands, a Premium book whose fit loop needs
several renders can miss N2's 30 minutes.

## Acceptance criteria

- [ ] AC1 — Given every book `test/render.test.ts` renders today, then each PDF is byte-identical before and after
  (compare sha256; at least the sample, the Hindi sample, the 24-page every-extra book and the 302-page `longCourse`).
- [ ] AC2 — Given the 302-page `longCourse` book on this Mac, then the whole render (both Typst runs) is at most 30% of
  its time at the parent commit, measured back to back with `uptime` recorded for each run, and recorded on this card.
- [ ] AC3 — Given a test, then no element function in `book.typ` other than the contents takes the whole input: a
  source-reading test in `test/render.test.ts` fails if one does (so CI, which has no Typst, guards it).
- [ ] AC4 — Given the second Typst run (`typst eval` for overflow marks), then either it is removed with the marks read
  another way and AC1 still holds, or the card records why it stays and its measured share after the fix.
- [ ] AC5 — Given `render`'s port, then it is unchanged: `src/modules/render/index.ts` exports the same names and types.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `projects/ebook-generator/prototypes/render-time/README.md` | the measurement, the cause and the ablation |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0003 time per book, re-measured | the numbers this card corrects |
| `ebook-app/src/modules/render/adapters/typst/book.typ` | the template to change |

## Out of scope

The fit loop's render count (`generation`), the per-step limit (ADR 0002), layout's `compose`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist.

## Review

- Round 1: pending

## Handoff log

- 2026-12-30 coordinator: filed from `p4-render-time-remeasured` on the owner's instruction ("yes, apply the fix"). Milestone A, High.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
