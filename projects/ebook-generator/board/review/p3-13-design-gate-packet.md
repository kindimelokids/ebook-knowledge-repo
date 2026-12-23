---
id: p3-13-design-gate-packet
title: "Put the three directions and four themes in front of the owner"
phase: 3
agent: ui-designer
reviewer: reviewer-design
status: review
modules: [projects/ebook-generator/design/INDEX.md, projects/ebook-generator/design/compare.md, projects/ebook-generator/design/compare]
depends_on: [p3-05-direction-1-money-admin-screens, p3-06-direction-2-money-admin-screens, p3-07-direction-3-money-admin-screens, p3-09-theme-reference-case-book, p3-10-theme-how-to-guide, p3-12-indian-language-samples]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T21:15:20+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p3-13-design-gate-packet — Put the three directions and four themes in front of the owner

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The Phase 3 gate is a review and the owner's pick (KICKOFF §7). This card makes the pick easy: one page that shows the three directions side by side on the same key screens, and the four book themes, with what each direction is good and weak at, so the owner can choose without opening every file.

## Acceptance criteria

- [x] AC1 — `design/compare.md` shows, for each direction, its two-sentence idea and images of the same four screens (order, progress, library, editor), rendered from the committed mockups with headless Chrome into `design/compare/`.
- [x] AC2 — It shows the first pages of each of the four theme samples and the Hindi and Urdu samples, each linked to its PDFs.
- [x] AC3 — For each direction it states, from the mockups, what it handles well and less well (for example dense admin tables, small phones, Urdu), as facts the owner can check, with no recommendation passed off as the owner's.
- [x] AC4 — `design/INDEX.md` lists every document and directory in `design/` with line counts, and `cleanup.sh` reports no drift.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/ui-designer.md` | role |
| `factory/agents/reviewer-design.md` | the checklist |
| `projects/ebook-generator/design/` | every direction and theme this card summarises |
| `KICKOFF.md` | §7: the Phase 3 gate |

## Out of scope

- Choosing for the owner: the owner picks (AskUserQuestion after this card closes).
- Changing any mockup or theme (file a card on it instead).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-design.md`'s checklist on 2026-12-23, 4 items fixed (direction 1 admin part-link count; an unsupported direction 3 B12 claim removed; A11 descriptions rewritten after viewing; A14 Success caveat).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-design`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 3 plan (`board/HANDOFF.md` §Next action), after the Phase 2 gate passed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: written by a ui-designer, then refreshed against the final mockups: design/compare.md (173 lines), design/compare/ (26 JPEGs, 2.5 MB), design/INDEX.md (65). cleanup.sh (with p0f-52's fix) reports INDEX drift: none. The remaining sample-figure follow-ups run only for the picked direction (the owner's speed-up decision, HANDOFF 2026-12-23).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
