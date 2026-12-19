---
id: p1-02-research-book-design
title: Research ebook interior and cover design conventions for the book types
phase: 1
agent: researcher
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-19T22:36:08+0530
branch: card/p1-02-research-book-design
created: 2026-12-19
---

# p1-02-research-book-design — Research ebook interior and cover design conventions for the book types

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

Collect the concrete layout conventions the deterministic templates must implement, per book type (course/workbook, and reference/case book as in KICKOFF §3), so Phase 3 designs rest on convention rather than taste.

## Questions to answer

1. For a visual/practical workbook: typical trim size, margins, type scale, words per page, image-to-text ratio.
2. For a reference/case book (complaint → diagnosis → investigations → treatment → advice → follow-up → complications): how is a repeating per-case layout usually structured?
3. What front and back matter is conventional (TOC, copyright, disclaimer, about the author, back cover)?
4. How many words per page should a template assume, by trim size and type scale? This number drives the page-count guarantee — cite it.
5. What are the practical constraints of the common distribution formats (print-on-demand trim sizes, PDF/X, EPUB reflow)?
6. ZebraLearn (brand orange #FF5612) and digitotal.store: what do their preview pages actually do, page by page?

## Acceptance criteria

- [ ] AC1 — `projects/ebook-generator/research/book-design.md` exists, opens with a priority-sorted INDEX, and is ≤300 lines (split by question if longer).
- [ ] AC2 — Every claim carries a source URL **and** a retrieval date, or a visible `UNVERIFIED` tag with a note on how it could be verified.
- [ ] AC3 — Claims are grouped into clusters of 3–7 with stable ids (`C1.1`…), so one verifier can check one cluster independently.
- [ ] AC4 — Each question above is answered, or explicitly listed under "Open questions / needs measurement" with the prototype that would settle it.
- [ ] AC5 — Vendor promises are labelled separately from observed behaviour, and the file contains **no recommendations** — facts only.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | method |
| `factory/standards/index-first.md` | document shape |
| `projects/ebook-generator/research/INDEX.md` | what already exists; do not duplicate |
| `KICKOFF.md` §9, §10 | the open risks and the reference links |

## Out of scope

- Choosing our themes → Phase 3.
- PDF rendering mechanics → `p1-03-research-pdf-rendering`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-research.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: card created.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: claimed.
