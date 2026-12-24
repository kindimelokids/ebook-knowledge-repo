---
id: p4-16-adr-data-storage.m3-gathered
title: "Storage ADR: gathered findings (restore sweep, cancelled replay, stream floor)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0006-data-and-storage.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-16-adr-data-storage.m2-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:32:34+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-16-adr-data-storage.m3-gathered — Storage ADR: gathered findings (restore sweep, cancelled replay, stream floor)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-16-adr-data-storage.m2-gathered` round 1 (quoted on its done card). Findings 2-3 can lose a kept plan's cancellation or bring back an erased account after a second restore: run before the gate.

## Acceptance criteria

- [x] AC1 — Findings 2-3 of `p4-16-adr-data-storage.m2-gathered`'s round 1 are closed: a cancelled replay re-runs the confirmation's effects then the cancel's (as account-deletion.md's cancelClosure does); the runbook's blob sweep never deletes erasure records (closure/erasures/, library/erasures/), and a second restore from the same backup still finds them.
- [x] AC2 — Findings 1, 4, 5 are closed: OQ3's streaming floor prices a function's cached read with Blob Data Transfer (vercel.com/docs/vercel-blob, quoted and dated); :95 says a store outage delays the start of erasure; edge-test steps run in dependency order.
- [x] AC3 — ≤300 lines; INDEX exact; the f1 and restore-cancel inline checks still hold.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-16-adr-data-storage.m2-gathered.md` | the findings |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | the ADR |
| `projects/ebook-generator/architecture/account-deletion.md` | confirmClosure, cancelClosure, beginErasure |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | AC21-AC30 |

## Out of scope

- Owner answers (OQ1, OQ1b, OQ2, OQ3 stay questions).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (one kind: ADR card) on 2026-12-25, 5 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 3 Medium, 2 Low), reviewer-architecture, 2026-12-25, pinned 486f863
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | account-deletion.md:166 vs 0006:95, :204-207 | the map still says a store outage never delays a deletion; 0006's map follow-ups omit the change |
  | 2 | Medium | 0006:100-101, :107 vs account-deletion.md:242, :254-256 | 0006 replays only a later record or a missing row; a backup between step 4's commit and step 5's put restores an erasing row whose stateAt equals done's, so step 7 runs and a second final message goes out; the map always replays done |
  | 3 | Medium | account-deletion.md:242-243 vs 0006:101 | the map's separate db.tx per function is unsafe; 0006's one db.tx is right |
  | 4 | Low | 0006:210-211 | the twice-restore drill does not say the sweep runs between restores, nor what passes |
  | 5 | Low | 0006:208 | trim changed "once the owner opens the two accounts" to "once the two accounts exist" |
  Walks hold (09:00/10:00/11:00/12:00 keeps the plan cancelled; day-0 twice keeps the account erased); cost recomputed ($25.85 vs $15.85, $38.35 top, $0-$12.50); E9 quote matches; findings 4-5 closed; f1 and restore-cancel checks hold; 300 lines, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-16-adr-data-storage.m2-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): 0006 restore rule item 3: a `cancelled` replay re-runs the confirmation's effects, then the cancel's (flag off, sign-up grant), matching account-deletion.md; the blob sweep never touches `closure/erasures/` or `library/erasures/`, so a second restore from the same backup still finds every record (restore drill now restores the same backup twice). OQ3 floor $10.00 (all hits: Blob Data Transfer $0.067 + Fast Data $0.20 + Fast Origin $0.25 = $0.517/GB x 50 GB = $25.85 vs $15.85), quote added to E9 from vercel.com/docs/vercel-blob §Blob Data Transfer, read 2026-12-25; item 2 says an outage delays records and the start of erasure, never a cancel; edge test renumbered 1-7 in dependency order (max-age control now 4, before the shared-copy 5 and refill 6; Decision 3 points at step 6). No sentence conflicts with the map's replay running steps 6 and 8 itself or `billing.holdUnclaimed`. 300 lines, INDEX 300; f1 greps nothing, nothing, 2; restore-cancel check 0 1 1 0 1 1.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Cancelled replay re-runs the confirmation's effects then the cancel's; the runbook sweep never deletes closure/erasures/ or library/erasures/ (drill restores twice); OQ3 floor 0.00 with the Blob Data Transfer quote (E9); outage delays the start of erasure; edge-test steps in dependency order.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; findings 2, 4, 5 filed as `p4-16-adr-data-storage.m4-gathered`; 1 and 3 are p4-01.m5's round-1 Highs, being fixed there.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
