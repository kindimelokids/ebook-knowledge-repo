---
id: p0f-35-records-and-descriptions-leftovers
title: Records and descriptions that are incomplete or out of date
phase: 0
agent: janitor
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-10, p0f-12, p0f-13, p0f-28 and p0f-29 round 1, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T10:30:50+0530
branch: 
created: 2026-12-20
---

# p0f-35 — Records and descriptions that are incomplete or out of date

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Several documents describe the factory less exactly than they should. One of them, `p1-08`, lost part of a requirement.

## Acceptance criteria

- [ ] AC1 — `p1-08` again asks for everything that needs a measurement, not only for the KICKOFF §9 risks, and its files row allows reading the "needs measurement" tables.
- [ ] AC2 — `README.md` and `CLAUDE.md` describe the split and exit code 2 as the scripts behave. The table in `claim-protocol.md` covers a checkout without a remote, and `definition-of-done.md` lists or links every way a card that is not done can go.
- [ ] AC3 — `factory-review.md` lists every line corrected on 2026-12-20. `factory/INDEX.md` and `gate-records.sh` say which wrong counts the check cannot see, or the check sees them.
- [ ] AC4 — The dry run shows a rejected push followed by a successful second attempt, and `dry-run-report.md` quotes it.
- [ ] AC5 — `HANDOFF.md` cites the report and the cards by their current numbers.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p1-08-research-index.md` | AC3 and the files table |
| `README.md`, `CLAUDE.md` | the split, exit code 2 |
| `factory/standards/claim-protocol.md`, `definition-of-done.md` | exit codes; where a card goes |
| `projects/ebook-generator/board/factory-review.md`, `dry-run-report.md`, `HANDOFF.md` | the records |
| `factory/scripts/tests/dry-run.sh`, `gate-records.sh` | the run and the check |

## Out of scope

- Changing what the claim scripts do.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the round 1 reviews of the factory cards.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
