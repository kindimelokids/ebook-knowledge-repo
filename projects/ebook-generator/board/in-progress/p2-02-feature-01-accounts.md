---
id: p2-02-feature-01-accounts
title: "Feature file 01: Sign up, sign in, and delete the account"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-44c3ef05
claimed_at: 2026-12-22T10:36:15+0530
branch: 
created: 2026-12-22
---

# p2-02-feature-01-accounts — Feature file 01: Sign up, sign in, and delete the account

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-01-accounts.md` holds the acceptance criteria for flow F1 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [ ] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F1 in SPEC.md, and every requirement (R-id) and NFR that F1 names.
- [ ] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [ ] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [ ] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.
- [ ] AC5 (from `p2-19` review, finding 9, Low) — The feature file settles: Nothing for a renewal debit already announced (C7) when the account is deleted. Ask the owner if it is a choice. Record the answer for `p2-15` to carry into SPEC.md.
- [ ] AC6 (from `p2-19` round 2, finding 1, Medium) — The feature file settles: what happens to credits that
      return after the deletion request, from a running order or fix that fails (F3, F10, R44); the user must see
      them before they are forfeited, or the owner decides otherwise. Ask the owner; record for `p2-15`.
- [ ] AC7 (from `p2-19` round 2, finding 2, Medium) — The feature file settles: what the user may do between
      confirming deletion and the deletion (sign in, order, buy, fix, rewrite), and that a rewrite or check with
      AI running at the request ends by F7's rules (N4). Ask the owner; record for `p2-15`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F1, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |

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
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 added from `p2-19`'s review (finding 9), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC6 and AC7 added from `p2-19` round 2.
- 2026-12-22 s-Prashants-MacBook-Pro-44c3ef05: claimed.
