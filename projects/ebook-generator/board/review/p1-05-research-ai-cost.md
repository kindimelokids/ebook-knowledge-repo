---
id: p1-05-research-ai-cost
title: Research the AI cost drivers for generating one book
phase: 1
agent: researcher
status: review
modules: []
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-19T23:01:01+0530
branch: card/p1-05-research-ai-cost
created: 2026-12-19
---

# p1-05-research-ai-cost — Research the AI cost drivers for generating one book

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

Assemble the published per-unit prices and the token/image volume a book implies, so Phase 4 can build a measured cost model and test whether ≈₹20/book at the Basic tier (KICKOFF §9 risk 3) is even plausible.

## Questions to answer

1. Current published per-token prices for the candidate text models, with retrieval dates and the exact plan they apply to.
2. Current published per-image prices at book-quality resolution, by provider and size.
3. How many output tokens does a chapter of N words cost, including structure overhead? Show the arithmetic.
4. What does a validator pass (programmatic + LLM judge, KICKOFF §3) add per book?
5. What do caching, batching, and prompt reuse actually save, per the providers' own documentation?
6. What is the INR/USD assumption, and where does it come from?

## Acceptance criteria

- [x] AC1 — `projects/ebook-generator/research/ai-cost.md` exists, opens with a priority-sorted INDEX, and is ≤300 lines (split by question if longer).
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

- The cost model itself and the final tier prices → Phase 4, from **measured** runs. Nothing here may be presented as measured.
- Payment processing fees → `p1-06-research-payments-india`.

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
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: wrote research/ai-cost.md (7 clusters, 36 claims) from price pages. No AI model was called; every rupee figure is arithmetic. Next: independent review by `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. ai-cost.md ready for round 1
