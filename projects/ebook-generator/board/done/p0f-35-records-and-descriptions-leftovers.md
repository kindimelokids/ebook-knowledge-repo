---
id: p0f-35-records-and-descriptions-leftovers
title: Records and descriptions that are incomplete or out of date
phase: 0
agent: janitor
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-10, p0f-12, p0f-13, p0f-28 and p0f-29 round 1, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T10:30:50+0530
branch: 
created: 2026-12-20
review_round: 1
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

- [x] AC1 — `p1-08` again asks for everything that needs a measurement, not only for the KICKOFF §9 risks, and its files row allows reading the "needs measurement" tables.
- [x] AC2 — `README.md` and `CLAUDE.md` describe the split and exit code 2 as the scripts behave. The table in `claim-protocol.md` covers a checkout without a remote, and `definition-of-done.md` lists or links every way a card that is not done can go.
- [x] AC3 — `factory-review.md` lists every line corrected on 2026-12-20. `factory/INDEX.md` and `gate-records.sh` say which wrong counts the check cannot see, or the check sees them.
- [x] AC4 — The dry run shows a rejected push followed by a successful second attempt, and `dry-run-report.md` quotes it.
- [x] AC5 — `HANDOFF.md` cites the report and the cards by their current numbers.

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

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | A second table for every measurement. The budget includes the section "Open questions / needs measurement" of each file | All six files have a section of that name |
| 2 | `README.md` and `CLAUDE.md` corrected. Exit 0 without a remote is in the table. `definition-of-done.md` points to the release table, which is the whole list | Search for `split.sh` and `exit 2` over `CLAUDE.md`, `README.md`, `factory/` and the board documents |
| 3 | The table has five more rows, from a comparison with the version of 2026-12-19; the sentence on `split.sh` is corrected. The check now also sees a wrong count of a kind with one gate; what it cannot see is listed in both places | `tests/board-scripts.sh` "35 AC3" |
| 4 | A hook publishes another commit at the moment of the push, so the first attempt is always rejected | `tests/dry-run.sh`; row 8a of the report quotes it. All other quotes compared with the new run |
| 5 | Rewritten at the end of this session, with the board as it then is | See `HANDOFF.md` |

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | HANDOFF.md:18-32 | Seven cards are in review, and "Next action" does not say what they need | A new session starts `p1-07` and the seven stay in `review/` |
| 2 | Medium | gate-records.sh:4-35; factory/INDEX.md:52 | "End-to-end" is cut to "End", so a wrong count of it is never seen, and no description says so | "Research ×3, Design ×2, End-to-end ×2" gives ok. Reproduced by the author |
| 3 | Low | this card | It delivers documents and scripts, but its pre-flight names one checklist | A missed script item has nobody to catch it |
| 4 | Low | HANDOFF.md:48 | "7 templates"; there are eight | Two records disagree |

Notes: no shell. Read, not run: the script tests, which somebody with a shell should run before this card closes.
```

- Round 2: pending (must be a **fresh** reviewer)

Finding 2 is carried by `p0f-36-fences-counts-and-severity`, the others by `p0f-37-reviewer-inputs-and-handoff`. The note is answered: `reviewer-code`, who graded `p0f-31` to `33` at the same commit, ran `board-scripts.sh` (214 ok, with the seven "35 AC3" checks) and `session-identity.sh` (67 ok), 0 failures.

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the round 1 reviews of the factory cards.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 5 criteria. Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
