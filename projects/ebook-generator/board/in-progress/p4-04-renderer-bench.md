---
id: p4-04-renderer-bench
title: "Prototype: Chrome against the other PDF renderers on a 200-page illustrated book"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/prototypes/renderer-bench]
depends_on: [p4-03-page-fit]
repo: both
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T14:00:30+0530
branch: card/p4-04-renderer-bench
created: 2026-12-23
---

# p4-04-renderer-bench — Prototype: Chrome against the other PDF renderers on a 200-page illustrated book

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Research row 7 (P4-b). Chrome is installed; the others must be installed first. Prototype code goes in `../ebook-app` on branch `card/<id>` in its own worktree (`factory/scripts/worktree.sh`); the measured results, the commands that produced them and the raw numbers go in `projects/ebook-generator/prototypes/<name>/README.md` with an INDEX. A prototype is thrown away after Phase 4: no app code builds on it. **Needs from the owner before it can run:** a yes to install each free renderer (WeasyPrint, Typst, react-pdf) from its official source, which the orchestrator asks for when the card is claimed; Prince is paid, so its numbers come from its own pages or a trial only with the owner's yes.

## Acceptance criteria

- [ ] AC1 — The same 200-page illustrated sample (from `p4-03`'s Course workbook theme, Hindi and Urdu chapters included) is rendered by each renderer installed: wall time, peak memory and output size, three runs each.
- [ ] AC2 — Each output is checked for the things the themes need: Devanagari and Nastaliq shaping, right-to-left pages, page numbers, running heads, image placement, print sizes with bleed.
- [ ] AC3 — The README ranks them with the measured numbers and states each one's licence and cost from its own pages (URL and date).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/research/pdf-rendering.md` | claims to compare with |

## Out of scope

- Vercel (`p4-07`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
