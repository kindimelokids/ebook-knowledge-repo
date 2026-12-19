---
id: p1-04-research-image-consistency
title: Research how to keep AI image style consistent across a whole book
phase: 1
agent: researcher
status: review
modules: []
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-19T22:56:11+0530
branch: card/p1-04-research-image-consistency
created: 2026-12-19
---

# p1-04-research-image-consistency — Research how to keep AI image style consistent across a whole book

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

KICKOFF §3 commits to per-book style guides (same model, same style prompt, same reference image) and §9 flags consistency as an unverified risk. Find out what actually holds style across 20–60 images, with sources.

## Questions to answer

1. Which image models support a reference image or style-locking, and how is it documented (name the parameter)?
2. What is documented about seed stability — does a fixed seed reproduce style across different prompts?
3. How do practitioners keep a character or style consistent across a long set? Cite the method, not a blog's opinion of it.
4. What does batch/parallel generation cost and rate-limit at, per provider?
5. How are user-uploaded images normalised to a book's theme (style transfer, recolour, framing)? What is lossy about each?
6. What are the per-image costs at book-quality resolution, and the compression trade-offs for a print-quality PDF?

## Acceptance criteria

- [x] AC1 — `projects/ebook-generator/research/image-consistency.md` exists, opens with a priority-sorted INDEX, and is ≤300 lines (split by question if longer).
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

- Picking the model → Phase 4 ADR, after a prototype generating a full book's images.
- Overall cost per book → `p1-05-research-ai-cost`.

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
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: wrote research/image-consistency.md (7 clusters, 41 claims) from provider pages and papers. No image was generated. Next: independent review by `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. image-consistency.md ready for round 1
