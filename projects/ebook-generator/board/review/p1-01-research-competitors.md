---
id: p1-01-research-competitors
title: Research competitor AI ebook generators and their differentiators
phase: 1
agent: researcher
status: review
modules: []
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-19T22:31:38+0530
branch: card/p1-01-research-competitors
created: 2026-12-19
---

# p1-01-research-competitors — Research competitor AI ebook generators and their differentiators

## INDEX
1. [Goal](#goal)
2. [Questions to answer](#questions-to-answer)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Establish what existing AI ebook tools actually do, so the spec can state a differentiator that is true rather than assumed. KICKOFF §10 names Scrivibe, Designrr and ZebraLearn as starting points; find the rest.

## Questions to answer

1. For each competitor: inputs accepted, book types supported, export formats, whether interior layout is controllable, and price.
2. Does any competitor guarantee a page count? How?
3. Does any competitor offer per-book image style consistency? How is it described?
4. Which of them target India, and at what price points?
5. What do their users complain about publicly (and where — cite the thread)?
6. Which feature in KICKOFF §6 does **no** competitor currently offer?

## Acceptance criteria

- [x] AC1 — `projects/ebook-generator/research/competitors.md` exists, opens with a priority-sorted INDEX, and is ≤300 lines (split by question if longer).
- [x] AC2 — Every claim carries a source URL **and** a retrieval date, or a visible `UNVERIFIED` tag with a note on how it could be verified.
- [x] AC3 — Claims are grouped into clusters of 3–7 with stable ids (`C1.1`…), so one verifier can check one cluster independently.
- [x] AC4 — Each question above is answered, or explicitly listed under "Open questions / needs measurement" with the prototype that would settle it.
- [x] AC5 — Vendor promises are labelled separately from observed behaviour, and the file contains **no recommendations** — facts only.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | method |
| `factory/standards/index-first.md` | document shape |
| `projects/ebook-generator/research/INDEX.md` | what already exists; do not duplicate |
| `KICKOFF.md` §9, §10 | the open risks and the reference links |

## Out of scope

- Pricing *our* tiers — that is Phase 4, from measured costs.
- Visual inspection of ZebraLearn's book design → `p1-02-research-book-design`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-19, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: card created.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: wrote research/competitors.md (9 clusters, 47 claims) and started research/INDEX.md. Nothing was bought or run; Reddit and Trustpilot blocked automated reading. Next: independent review by `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. competitors.md ready for round 1
