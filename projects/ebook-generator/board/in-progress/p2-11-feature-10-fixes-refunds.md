---
id: p2-11-feature-10-fixes-refunds
title: "Feature file 10: Fix a delivered book within 7 days, or refund it"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-0f3aead8
claimed_at: 2026-12-22T10:38:41+0530
branch: 
created: 2026-12-22
---

# p2-11-feature-10-fixes-refunds — Feature file 10: Fix a delivered book within 7 days, or refund it

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-10-fixes-refunds.md` holds the acceptance criteria for flow F10 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [ ] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F10 in SPEC.md, and every requirement (R-id) and NFR that F10 names.
- [ ] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [ ] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [ ] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.
- [ ] AC5 (from `p2-19` review, finding 4, Medium) — The feature file settles: A rewrite of a chapter's tips, worksheet or QnA opens a window that F10's steps, R41 and the glossary call "a chapter" but F10's trigger calls "a part". Ask the owner if it is a choice. Read the other flows it names (F7, F10) in SPEC.md; record the answer for `p2-15` to carry into SPEC.md.
- [ ] AC6 (from `p2-19` review, finding 10, Low) — The feature file settles: R50's "window still open" does not say at the request or at the final failure. Ask the owner if it is a choice. Record the answer for `p2-15` to carry into SPEC.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F10, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/competitors.md` C3.2 | the research rows F10 cites; read the matching `verification-*.md` verdicts |
| `research/payments-india.md` C6.1 | the research rows F10 cites; read the matching `verification-*.md` verdicts |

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
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 added from `p2-19`'s review (finding 4), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC6 added from `p2-19`'s review (finding 10), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-0f3aead8: claimed.
