---
id: p2-16-spec-leftovers-2
title: "SPEC.md: the Medium and Low findings of p2-14 round 1, before any feature file"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-14-spec-leftovers]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T01:20:31+0530
branch: 
severity: Medium
source: review of p2-14-spec-leftovers rounds 1 and 2, 2026-12-22
created: 2026-12-22
---

# p2-16-spec-leftovers-2 — SPEC.md: the Medium and Low findings of p2-14 round 1, before any feature file

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Close the Medium and Low findings of `p2-14`'s round 1 before any feature card is claimed, since three of them
change what the feature writers load or trace to.

## Acceptance criteria

- [ ] AC1 (2) — N4, F3 and F10 say whether "refunded within 24 hours" means the refund is issued or the money
      has arrived, consistent with `payments-india` C6.1's refund times.
- [ ] AC2 (3) — C7's Source no longer cites `payments-india` C5.1 (one provider's retry schedule), and `p2-10`
      no longer loads it.
- [ ] AC3 (4) — The free readability check's limits have a rule that bounds them from both sides (not only "lax
      enough"), and the samples it is set from cover every reader level and language, or SPEC.md says how the
      unmeasured pairs are set (ask the owner if it is a choice).
- [ ] AC4 (5) — `p2-06` (feature 05, book types) loads the template research (`book-design` C3.3, C5, C8, C9)
      and C7.2.
- [ ] AC5 (6) — C6 states R36: the AI judge adds the page to an unticked book it finds sensitive.
- [ ] AC6 (7) — HANDOFF's board snapshot lists `p2-01-spec` and its fix card in its done row.
- [ ] AC7 (p2-14 round 2: 1) — N2's fix target and N4 agree with R39: a fix that needs more attempts is held
      to 24 hours, and that limit has a verification.
- [ ] AC8 (p2-14 round 2: 2) — The glossary's "Attempt" covers "check with AI", and SPEC.md says what a failed
      check is (it could not run), as opposed to a check that reports problems.
- [ ] AC9 (p2-14 round 2: 4) — F10 says whether a version made by "rewrite with AI" restarts the 7 days (ask).
- [ ] AC10 (p2-14 round 2: 5) — A rewrite or check with AI has a time after which an attempt counts as failed,
      and the user is told (ask).
- [ ] AC11 — SPEC.md stays within 300 lines; if these changes push it over, move a section (such as
      Traceability) into its own file under `specs/` with its own INDEX, and link it.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SPEC.md` | the findings' lines |
| `research/payments-india.md` C5.1, C6.1; `research/book-design.md` C3.3, C5, C7.2, C8, C9 | the sources |
| `board/done/p2-14-spec-leftovers.md` | the findings |

## Out of scope

- The feature files themselves.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed from round 1 of `p2-14` (5 Medium, 1 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC7 to AC11 added from round 2 of `p2-14` (4 Medium; SPEC.md is at 298 lines).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
