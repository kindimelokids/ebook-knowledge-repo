---
id: p4-16-adr-data-storage.m2-gathered
title: "ADR 0006: gathered findings"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0006-data-and-storage.md]
depends_on: [p4-16-adr-data-storage.m1-round-1-mediums]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:13:04+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-16-adr-data-storage.m2-gathered — ADR 0006: gathered findings

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b): run near the Phase 4 gate. Source: `p4-16-adr-data-storage.m1-round-1-mediums` round 1 (quoted on its card).

## Acceptance criteria

- [x] AC1 — Findings 2-8 of `p4-16-adr-data-storage.m1-round-1-mediums`'s round 1 are closed: the pending record agrees with account-deletion.md (or a map follow-up is filed) and which record wins is stated; A2's bound carries Decision 3's condition and the shared-copy AC11 exposure is in OQ3; edge-test step 4 waits out the first URL's copy and tests a cache=0 refill; step 1 has a positive control; ₹2,596; the stream price shows cached reads; OQ1 separates Supabase and Vercel Pro.
- [x] AC2 — ≤300 lines; adr/INDEX.md exact.
- [x] AC3 — Round-2 finding 5 of `p4-16-adr-data-storage.m1-round-1-mediums`: replay precedence is stated per closure, not per user folder.
- [x] AC4 — Round-1 findings 2-3 of `p4-16-adr-data-storage.m1-round-1-mediums.f1-restore-cancel` (quoted on its done card): reconcile order across one user's closures and the closing flag set by a recreated waiting row; :107 and LQ2 describe records as ids, states and times.
- [x] AC5 — Round-2 findings of `p4-16-adr-data-storage.m1-round-1-mediums.f1-restore-cancel` (quoted on its done card): the restore runbook stops writes (or re-drains) before replacing the database, or the window names a post-drain commit; LQ2 and :93 state record life as 8 days past the put; erasing gets a record or the mid-erasure restore case and done's timing are stated.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-16-adr-data-storage.m1-round-1-mediums.md` | the findings |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | the ADR |
| `projects/ebook-generator/architecture/account-deletion.md` | replay |

## Out of scope

- Accepting the ADR (the Phase 4 gate does).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (one kind: ADR card) on 2026-12-25, 13 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 3 Medium, 2 Low), reviewer-architecture, 2026-12-25, pinned 3796b6b
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0006:140 (OQ3) vs :175-176 | streaming floor $6.65 treats a cached function read as free; Vercel charges Blob Data Transfer when a function fetches a private blob; at all hits it is $10.00 more, not $6.65 |
  | 2 | Medium | 0006:105, :113-114 | cancelled replay does not re-run the confirmation's effects; a backup from before the confirm brings the plan back live behind a kept account (f01 AC27, AC21) |
  | 3 | Medium | 0006:110 | the runbook sweeps blobs no restored row references, which includes every erasure record; a second restore then brings back an erased account (f01 AC29/AC30) |
  | 4 | Low | 0006:95 vs :85-86 | "a store outage never delays a deletion" no longer holds now that done is owed at erasing |
  | 5 | Low | 0006:215-218 | edge-test step 4 depends on step 5, listed after it |
  Findings of AC1-AC5 closed; all figures recomputed apart from #1; restore walks hold apart from #2-#3; Open questions word for word where required; 300 lines, INDEX exact; f1 and restore-cancel checks hold.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-16-adr-data-storage.m1-round-1-mediums`'s round-1 FAIL (its High is fixed on that card).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): 0006 revised. AC1: replay agrees with account-deletion.md (done owed at `erasing`, flag and facts on recreate); A2's bound now conditional on per-URL copies; OQ3 adds the shared-copy AC10/AC11 exposure; edge test step 1 has an intact-URL control, step 4 waits out X's copy and reads a hit on a new URL, new step 4b tests a `fresh` refill; ₹2,596; OQ3 stream price $6.65-$22.50 with cached reads (E11 re-read 2026-12-25); OQ1 split into OQ1 (Supabase) and OQ1b (Vercel Pro). AC2: 300 lines, INDEX row 300 (Open questions made a table to fit, no text dropped). AC3: precedence per closure id. AC4: one user's closures oldest first, the newest sets the closing flag, an older live one set cancelled; recreated row sets flag `waiting` and rereads facts; :107 and LQ2 say ids, states and times. AC5: runbook stops writes before the drain until reconcile ends; records live 8 days past the put (LQ2, :107, item 1); `done` owed at `erasing`, no erase step before it is stored. Checks: f1 greps nothing, nothing, 2; restore-cancel inline check 0 1 1 0 1 1. Map side for the next p4-01 card: account-deletion.md stopped writes, 8 days past the put, oldest-first order, book records via `recordDue` with blobs kept until written.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): added item from the module map's review (High there, same root at 0006:98-99): the restore rule no longer relies on `closure.steps` to cancel the plan. Replaying `confirmed` (recreate or reset) re-runs the confirmation's own effects, as account-deletion.md lists them, idempotently in the same `db.tx`; the `done` replay does the same before moving row and flag to `erasing` and erasing, so a backup older than the confirmation leaves no live plan. 0006 = 300 lines, INDEX 300; checks unchanged (f1: nothing, nothing, 2; inline 0 1 1 0 1 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. AC1-AC5: replay matches the map (done owed at erasing; recreated waiting row sets flag, rereads notice facts); A2 bound conditional on per-URL edge copies; edge test 70 s wait plus 4b refill test; step 1 positive control; ₹2,596; streaming .65-2.50 (E11 quote); OQ1/OQ1b split; per-closure precedence, oldest first; runbook stops writes; records 8 days after written; plus: confirmed/done replay re-runs the confirmation's own effects in one tx (plan, mandates, flag).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p4-16-adr-data-storage.m3-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
