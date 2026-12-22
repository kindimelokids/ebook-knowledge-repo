---
id: p2-15-spec-index
title: "SPEC.md feature index, specs/INDEX.md and owner answers from the feature files"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-02-feature-01-accounts, p2-03-feature-02-order, p2-04-feature-03-generation, p2-05-feature-04-validator, p2-06-feature-05-book-types, p2-07-feature-06-images, p2-08-feature-07-editor, p2-09-feature-08-library, p2-10-feature-09-payments, p2-11-feature-10-fixes-refunds, p2-12-feature-11-admin, p2-13-feature-12-languages]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T01:14:04+0530
branch: 
created: 2026-12-22
---

# p2-15-spec-index — SPEC.md feature index, specs/INDEX.md and owner answers from the feature files

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

After the 12 feature files pass review, one card brings SPEC.md and `specs/INDEX.md` up to date, so parallel
feature cards never edit the same file.

## Acceptance criteria

- [ ] AC1 — SPEC.md's feature index marks each passed feature file written, with its link.
- [ ] AC2 — Every owner answer recorded on a feature card is in `specs/TRACEABILITY.md`, and any flow, NFR or
      constraint it changes says so.
- [ ] AC3 — `specs/INDEX.md` lists SPEC.md, TRACEABILITY.md and every feature file with its line count; `cleanup.sh` reports no
      drift.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SPEC.md`, `specs/TRACEABILITY.md` | the feature index and the requirements |
| `board/done/p2-02-…` to `p2-13-…` | owner answers recorded on the feature cards |

## Out of scope

- Changing a feature file's criteria.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
