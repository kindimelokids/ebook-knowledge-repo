---
id: p4-16-adr-data-storage.m4-gathered
title: "Storage ADR: gathered findings (done replay, drill, owner wording)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0006-data-and-storage.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-16-adr-data-storage.m3-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:39:15+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-16-adr-data-storage.m4-gathered — Storage ADR: gathered findings (done replay, drill, owner wording)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-16-adr-data-storage.m3-gathered` round 1 (quoted on its done card). Findings 1 and 3 are the map's and are fixed on p4-01.m5.

## Acceptance criteria

- [x] AC1 — Findings 2, 4, 5 of `p4-16-adr-data-storage.m3-gathered`'s round 1 are closed: a done record always replays (a restored erasing row at the same stateAt finishes erasure without step 7), matching account-deletion.md; the twice-restore drill runs the runbook sweep between the restores and states what passes; 'once the owner opens the two accounts' is restored.
- [x] AC2 — 0006's map follow-ups list 'a store outage delays the start of erasure'; ≤300 lines; INDEX exact; the f1 and restore-cancel checks still hold.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-16-adr-data-storage.m3-gathered.md` | the findings |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | the ADR |
| `projects/ebook-generator/architecture/account-deletion.md` | the replay |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (one kind: ADR card) on 2026-12-25, 4 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 1 Low), reviewer-architecture, 2026-12-25, pinned 21381bf
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Low | 0006:286 | first Revisit line dropped "is accepted" and "files"; nothing lost (concrete failure: none) |
  done replay matches the map; backup between step 4 and step 5 sends at most one final message; later-stateAt case unreachable or safe; drill runs the sweep between restores with a pass rule; owner wording restored; map follow-up names the outage delay; Revisit triggers broader, none lost; checks hold; 300 lines, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-16-adr-data-storage.m3-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): 0006 item 3: a `done` record always replays (others only if later than the row or the row is missing), finishing erasure without the final message, so a backup between step 4's commit and step 5's put sends no second message (matches account-deletion.md). Drill: runbook blob sweep between the two restores; passes if the second reconcile finds every record and leaves each closure and book as the first did. 'once the owner opens the two accounts' restored. Map follow-up lists a store outage delaying the start of erasure. Two Revisit lines shortened to fit. 300 lines, INDEX 300; f1 greps nothing, nothing, 2; restore-cancel check 0 1 1 0 1 1.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. done always replays, without the final message; drill runs the sweep between restores with a pass rule; owner opens the two accounts; map follow-up names the store-outage delay.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS. The Low names no failure; recorded here, not carded.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
