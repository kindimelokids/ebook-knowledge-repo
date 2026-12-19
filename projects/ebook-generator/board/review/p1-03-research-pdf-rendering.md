---
id: p1-03-research-pdf-rendering
title: Research PDF rendering options under serverless constraints
phase: 1
agent: researcher
status: review
modules: []
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-19T22:45:27+0530
branch: card/p1-03-research-pdf-rendering
created: 2026-12-19
---

# p1-03-research-pdf-rendering — Research PDF rendering options under serverless constraints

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

Settle, with sources, how a multi-page designed PDF can be produced from structured JSON in a Vercel-hosted app — and whether it can be produced inside a serverless function at all. KICKOFF §9 risks 1 and 2 both live here.

## Questions to answer

1. What are Vercel's current function time, memory, and bundle-size limits, per plan? Cite the docs with a retrieval date.
2. Can headless Chrome run inside a Vercel function today? What does it cost in bundle size and cold start?
3. What are the alternatives — a dedicated render service, a server-side PDF library, a print API — and what does each cost per 1000 pages?
4. Which approaches support: precise page breaks, repeating headers/footers, accurate page counting, embedded fonts, print-quality images?
5. How is a page count obtained reliably *after* render, so the generator can adjust and re-render?
6. What does a long-running generation need: a queue, a background worker, polling, or streaming? What do the limits force?

## Acceptance criteria

- [x] AC1 — `projects/ebook-generator/research/pdf-rendering.md` exists, opens with a priority-sorted INDEX, and is ≤300 lines (split by question if longer).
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

- Choosing the renderer → Phase 4 ADR, after a prototype.
- Image generation cost → `p1-05-research-ai-cost`.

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
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: wrote research/pdf-rendering.md (9 clusters, 56 claims), plus one laptop test of Chrome printing books of 1 to 400 pages. Nothing was run on Vercel: that is the first open question. Next: independent review by `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. pdf-rendering.md ready for round 1
