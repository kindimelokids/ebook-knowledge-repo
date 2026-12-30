---
id: p0f-67-faster-card-cycle
title: Cut a simple code card's claim-to-done time from ~45 min to 15-20 min, with every check kept
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/pre-review.sh, factory/scripts/merge-card.sh, factory/scripts/release.sh, factory/scripts/claim.sh, factory/scripts/lib.sh, factory/scripts/tests/, factory/standards/definition-of-done.md, factory/standards/review-loop.md, factory/agents/implementer.md, factory/agents/reviewer-code.md, factory/templates/task-card.md]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-30T20:05:08+0530
branch: 
created: 2026-12-30
---

# p0f-67-faster-card-cycle — a simple card in 15-20 minutes, no check removed

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Owner, 2026-12-30, in chat: "Seed the card", after asking that a simpler card finish "within 4-5 minutes" and agreeing
to target 15-20 min, as the timeline below shows that independent review and a 4-5 min card can't both fit.

Measured from git (knowledge-repo and ebook-app commit times), `p6-f02-18-author-name-on-the-form`, 2026-12-30:

| Step | Min |
|---|---|
| claim, release (modules missed two test files), claim again | 3 |
| read card, worktree, failing tests | 3 |
| code, tests green | 2 |
| implementer pre-flight: full suite, lint, `pre-review.sh`, AC evidence table, handoff | 15 |
| reviewer-code round 1: read, re-run tests, verdict | 14 |
| merge, re-test, closure, release | 8 |

`p6-f02-16` and `p6-f08-12` match (44 min each; code in 3-7 min). Across 55 `p6-` cards: median 55 min,
build 16 min, review 40 min. Code is ~10% of a card; verification ~65%; ceremony ~25%. The full suite runs about
three times per card.

This card removes the repeated work and the hand-written paperwork. **Quality bar unchanged:** every card still has
an independent reviewer, test-first evidence, a full-suite run that gates the merge, and max 2 review rounds; payment,
refund and deletion cards keep `xhigh` review.

## Acceptance criteria

- [ ] AC1 — **One full-suite run per card, on the merge result.** The implementer's pre-flight and the reviewer run
  only the tests the card touches (its new and changed test files, plus the suites of the modules in `modules:`);
  `merge-card.sh` runs the full suite once on the merge result and refuses the merge on any failure. A planted
  failing test in an untouched module is caught by that run (self-test in `factory/scripts/tests/`).
- [ ] AC2 — **Paperwork by script.** `pre-review.sh` (or a script it calls) writes the card's AC-to-evidence table
  skeleton from the test run (test names, pass/fail, commit ids) and the pre-flight handoff line; the implementer
  fills only the evidence it cannot derive. No AC is ticked by the script without a passing test or a recorded
  artifact naming it.
- [ ] AC3 — **Closure in one command.** One command does merge (AC1), records the verdict and the merge commit on the
  card, and releases to `done` in a single knowledge-repo commit, where today it takes three or more. `release.sh`'s
  verdict check still reads the same line.
- [ ] AC4 — **Review depth by risk, written down.** `review-loop.md` and `reviewer-code.md` give two tiers: *light* for
  a card with no payment, refund, deletion, auth or migration path and a diff under a stated size (diff + touched
  tests + ACs only; effort `medium`); *full* for the rest (today's review; `high`, or `xhigh` for payment, refund and
  deletion). The tier is set by a rule the script can check (paths and diff size), not by the author's say-so.
- [ ] AC5 — **Modules checked at claim.** `claim.sh` warns (exit code documented) when a card's `Files to load` or its
  named test files fall outside `modules:`, so the claim, release and claim again seen on `p6-f02-18` does not recur.
- [ ] AC6 — **Measured.** After the change, run three simple `p6-` cards (or replay three done ones on a scratch
  branch) and record claim-to-done per step in the table above's shape on this card. Target ≤ 20 min each. If a card
  misses the target, record why; do not remove a check to hit it.
- [ ] AC7 — `definition-of-done.md` §Closing order, `implementer.md` and `task-card.md` describe the new flow;
  `factory/scripts/tests/` passes, including new self-tests for AC1, AC3, AC4 and AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Which gate applies, §Closing order | the flow to shorten |
| `factory/standards/review-loop.md` §Rounds, §Follow-up cards | review tiers (AC4) |
| `factory/agents/reviewer-code.md` | what the reviewer runs today |
| `factory/scripts/pre-review.sh`, `merge-card.sh`, `release.sh`, `claim.sh`, `lib.sh` | the scripts changed |
| `factory/scripts/tests/` (list, then only the files for these scripts) | self-tests |
| `projects/ebook-generator/board/done/p6-f02-18-author-name-on-the-form.md` | a real card's pre-flight and closure |

## Out of scope

- Merging before review, or batching reviews per milestone (owner chose not to trade quality for speed, 2026-12-30).
- Lowering review effort on payment, refund, deletion or auth cards.
- Chain length across cards: `p5-reorder-milestones-b-to-e` and `p5-a22-remodule-screens`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high` (factory script card). Author: `implementer`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (coordinator, owner's word "Seed the card"): seeded from the card
  timeline measured in chat. Large for one card: if the author finds it over `task-sizing.md`'s limit, split AC1-AC3
  (scripts) from AC4-AC5 (review tiers, claim check) before starting. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851: claimed.
