---
id: p3-05-direction-1-money-admin-screens.m4-sample-coverage
title: "Direction 1: the sample sheet covers every screen, and the agreement script is committed"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: todo
modules: [projects/ebook-generator/design/app/direction-1]
depends_on: []
milestone: E
repo: knowledge-repo
claimed_by: 
claimed_at: 
branch: 
created: 2026-12-23
---

# p3-05-direction-1-money-admin-screens.m4-sample-coverage — Direction 1: the sample sheet covers every screen, and the agreement script is committed

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The card `p3-05-direction-1-money-admin-screens.m3-sample-sheet` passed with 8 Medium and 5 Low findings (quoted on its done card, Round 1): its sheet does not reach A05, A06, A08, A11's note, A18, B15's chooser, B17's attempts or B08/B09's fix history. Rule 6 makes each one a card. Run it only if direction 1 is the owner's pick at the Phase 3 gate (owner's speed-up decision, HANDOFF 2026-12-23).

## Acceptance criteria

- [ ] AC1 — Each of the thirteen findings of `p3-05-direction-1-money-admin-screens.m3-sample-sheet`'s round-1 verdict is closed on the screen it names, checked by rendering it.
- [ ] AC2 — The agreement script reads every screen that shows a sample figure, including A05, A06, A08, A11, A18, B15's return chooser, B17's attempts and B08/B09's fix history, and passes; it is committed beside the sheet with relative paths, so anyone can re-run it.
- [ ] AC3 — Tokens clean; INDEX line counts exact; acts.py 184/184.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p3-05-direction-1-money-admin-screens.m3-sample-sheet.md` | the findings, verbatim |
| `projects/ebook-generator/design/app/direction-1/sample.md` | the sheet |

## Out of scope

- Other directions' screens.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-design.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p3-05-direction-1-money-admin-screens.m3-sample-sheet`'s round-1 PASS (8 Medium, 5 Low).
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: not run: direction 2 was picked 2026-12-24 (coordinator)
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to todo/. not run: direction 2 was picked 2026-12-24 (coordinator)
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-6ecbcbef: released to todo/. not run: direction 2 was picked 2026-12-24 (HANDOFF decisions); card says run only if direction 1 is picked. owner-delegated 2026-12-30: recommended option
