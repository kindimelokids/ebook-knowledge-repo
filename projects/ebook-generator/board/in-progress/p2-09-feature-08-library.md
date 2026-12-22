---
id: p2-09-feature-08-library
title: "Feature file 08: Keep every version and download its three files"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-5d7be287
claimed_at: 2026-12-22T10:38:12+0530
branch: 
created: 2026-12-22
---

# p2-09-feature-08-library — Feature file 08: Keep every version and download its three files

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-08-library.md` holds the acceptance criteria for flow F8 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [ ] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F8 in SPEC.md, and every requirement (R-id) and NFR that F8 names.
- [ ] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [ ] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [ ] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F8, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/book-design.md` C6.1, C6.5, C7.1, C7.2 | the research rows F8 cites; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-5d7be287: claimed.
