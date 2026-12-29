---
id: p4-09-image-consistency
title: "Prototype: which image model holds one style over a whole book, and at what cost"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: todo
modules: [projects/ebook-generator/prototypes/image-consistency]
depends_on: []
milestone: M5
repo: both
claimed_by:
claimed_at:
branch:
created: 2026-12-23
---

# p4-09-image-consistency — Prototype: which image model holds one style over a whole book, and at what cost

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

R4 and research rows 12-18 (P4-d). Prototype code goes in `../ebook-app` on branch `card/<id>` in its own worktree (`factory/scripts/worktree.sh`); the measured results, the commands that produced them and the raw numbers go in `projects/ebook-generator/prototypes/<name>/README.md` with an INDEX. A prototype is thrown away after Phase 4: no app code builds on it. **Needs from the owner before it can run:** an API key for each image model to test, in `../ebook-app/.env.local` (never in chat), and a spending cap on each account. The card states its expected spend before it runs.

## Acceptance criteria

- [ ] AC1 — For each model tested: one picture book's 50 pictures in one style; drift by picture 50 is shown side by side and judged by a stated rubric; cost per picture from the provider's price page (URL, date).
- [ ] AC2 — Seeds and reference images are tested as research rows 15-16 ask.
- [ ] AC3 — Restyling an upload that carries facts (a chart, a photo) is tested; the README says when restyle must be refused or warned.

- **Price condition carried from `p5-02…f1` (plan `feature-03-generation.md` Risk 18 (e), D7; known-issues-f03 §f1 round 2 finding 1):** the chosen image model must cost at most about **₹0.73 a picture hosted** (₹0.79 before the hosted render line): (₹23 − ₹0.54 payment fee − ₹0.50 render − ₹16.14 Basic Hindi course C) ÷ 8 pictures. D7's ₹0.85 counts C and pictures only. Above the ceiling the worst-case Basic Hindi book loses money; the admin then lowers K/T or the owner changes the price. Record the chosen model's price per picture against this ceiling.
- **Per type (plan `feature-05-book-types.md` Risk 9, round 1; `architecture/cost-model.md` §10):** the ceiling above is Course's, and how-to's alike. Case and picture books break even only at Basic case ₹0.12-0.14, Basic picture ₹0.46-0.48, Premium case ₹0.10, Premium picture ₹0.38-0.39 a picture, under I14's cheapest; record the chosen price against each. Passing does not put a type on sale: that is the owner's call under feature-05 D10 (`p6-f05-11` holds them off).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/research/image-consistency.md` | the claims |

## Out of scope

- Text cost (`p4-08`).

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
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). **Deferred:** no image AI key yet (DeepSeek has no image generation). Until then the `images` port uses placeholder pictures; this runs when the owner gives a key.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision: the Phase 4 gate passes with `p4-07` and `p4-09` deferred; they run before launch, not before Phase 5 (HANDOFF §Decisions). Not a gate prerequisite. Risk to carry: a model without reference-picture input may force rework in feature 06.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: restored: commit ba64af6 had truncated this card to its last log line (a script bug: the file was opened for writing before it was read). Content from ba64af6^ plus the 2026-12-28 line, unchanged.
- 2026-12-29 coordinator: added the image-price condition from `p5-02-plan-f03-generation.f1-image-count-per-chapter` (round 2 finding 1 corrected the ceiling to ≈ ₹0.73 hosted).
- 2026-12-29 p5-10-pre-build-coordinator-edits: the image-price condition stated per type (`plans/feature-05-book-types.md` Risk 9, round 1 coordinator item).
