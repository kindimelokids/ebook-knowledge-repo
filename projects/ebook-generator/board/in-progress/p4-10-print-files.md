---
id: p4-10-print-files
title: "Prototype: will Indian print services take our PDFs, and how low can JPEG quality go"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/prototypes/print-files]
depends_on: [p4-03-page-fit]
repo: both
claimed_by: s-Prashants-MacBook-Pro-747442ec
claimed_at: 2026-12-28T23:49:24+0530
branch: card/p4-10-print-files
created: 2026-12-23
---

# p4-10-print-files — Prototype: will Indian print services take our PDFs, and how low can JPEG quality go

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Research rows 19-20 (P4-e). Prototype code goes in `../ebook-app` on branch `card/<id>` in its own worktree (`factory/scripts/worktree.sh`); the measured results, the commands that produced them and the raw numbers go in `projects/ebook-generator/prototypes/<name>/README.md` with an INDEX. A prototype is thrown away after Phase 4: no app code builds on it. The print-service half is a question for named services: the card writes the question and the owner sends it.

## Acceptance criteria

- [ ] AC1 — JPEG quality steps are rendered into the print PDF and compared at print size; the README states the lowest quality with no visible loss, with the files.
- [ ] AC2 — The RGB question to two or three Indian print services is written, ready for the owner to send; until answered it stays UNVERIFIED with a Revisit-when.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/research/pdf-rendering.md` | row 19 |
| `projects/ebook-generator/research/image-consistency.md` | row 20 |

## Out of scope

- Sending anything for the owner.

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
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). Runs the PDF half now (our files against the print rules, JPEG quality); the question to print services is written but waits for the owner to send it.
- 2026-12-28 s-Prashants-MacBook-Pro-747442ec: claimed.
