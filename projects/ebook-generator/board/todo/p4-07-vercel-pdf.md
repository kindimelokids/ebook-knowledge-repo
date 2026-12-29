---
id: p4-07-vercel-pdf
title: "Prototype: does Chrome on Vercel finish a 200-page book, and at what memory and cold start"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: todo
modules: [projects/ebook-generator/prototypes/vercel-pdf]
depends_on: [p4-03-page-fit]
milestone: M5
repo: both
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p4-07-vercel-pdf — Prototype: does Chrome on Vercel finish a 200-page book, and at what memory and cold start

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Research rows 1-3 (P4-a). Prototype code goes in `../ebook-app` on branch `card/<id>` in its own worktree (`factory/scripts/worktree.sh`); the measured results, the commands that produced them and the raw numbers go in `projects/ebook-generator/prototypes/<name>/README.md` with an INDEX. A prototype is thrown away after Phase 4: no app code builds on it. **Needs from the owner before it can run:** a Vercel account (free Hobby to start; Pro only if the owner agrees to pay), signed in by the owner, and a project linked to `ebook-app`. No secret is ever typed by an agent.

## Acceptance criteria

- [ ] AC1 — The 200-page sample renders on Vercel, or the README shows where it stops: time, memory, cold start, three runs, plan named.
- [ ] AC2 — Rendering chapters apart and merging them is measured against one pass: memory, time, and whether page numbers stay right.
- [ ] AC3 — The README states what `p4-06` may rely on and what stays UNVERIFIED.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/research/pdf-rendering.md` | the claims |

## Out of scope

- Deploying the app.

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
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). **Deferred:** runs only once the owner creates the Vercel account. Nothing local waits for it.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision: the Phase 4 gate passes with `p4-07` and `p4-09` deferred; they run before launch, not before Phase 5 (HANDOFF §Decisions). Not a gate prerequisite.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: restored: commit ba64af6 had truncated this card to its last log line (a script bug: the file was opened for writing before it was read). Content from ba64af6^ plus the 2026-12-28 line, unchanged.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: input from ADR 0005 (p4-15, done): when choosing the worker host, settle `adr/known-issues-adr.md` "ADR 0005 round 2" finding 1 — on a non-Vercel host the placeholder guard 6b needs that host's own production marker, or a stand-in book can reach a paying user. Also ADR 0002 (p4-06) lists M1-M5 for this card to measure.
