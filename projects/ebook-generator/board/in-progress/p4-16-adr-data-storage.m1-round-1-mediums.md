---
id: p4-16-adr-data-storage.m1-round-1-mediums
title: "ADR 0006: round 1's Mediums and Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0006-data-and-storage.md]
depends_on: [p4-16-adr-data-storage]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T15:49:32+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-16-adr-data-storage.m1-round-1-mediums — ADR 0006: round 1's Mediums and Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-16-adr-data-storage` round 1 had 5 Medium and 2 Low (quoted on its card). ADR 0006 is proposed, so it can still be edited until the Phase 4 gate.

## Acceptance criteria

- [x] AC1 — Findings 2-8 of `p4-16-adr-data-storage`'s round 1 are closed in adr/0006-data-and-storage.md, each checked against its cited page.
- [x] AC2 — OQ1 as asked of the owner states the per-book comparison with the Basic price, what a 'no' means, and any plan the choice requires.
- [x] AC3 — A list operation, if added to `blob-store`, is carried to the module map through `p4-01-module-map.m2-round-1-mediums` or a new card.
- [x] AC4 — ≤300 lines; adr/INDEX.md exact.
- [x] AC5 — Findings 4-5 of `p4-16-adr-data-storage.f1-expired-url-cache`'s round 1 (quoted on that card): Decision 3's cached reads for function inputs agree with the library/ fresh-only constraint; the 94.5 MB figure is cited to the row that states it.
- [x] AC6 — Round-2 findings of `p4-16-adr-data-storage.f1-expired-url-cache` (quoted on its done card): the per-pathname shared-copy open point is named, tested by the edge test (a second URL for the same object) and bounded; the 60 s after-delete gap is moved out of 'meets the spec' and follows the owner's Phase 4 gate answer; the edge test reads an outright refusal and separates delete invalidation from max age.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-16-adr-data-storage.md` | the findings |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | the ADR |

## Out of scope

- Accepting the ADR (the Phase 4 gate does).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card) on 2026-12-24, 13 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 3 Medium, 4 Low), reviewer-architecture, 2026-12-24, pinned 241ecc4
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0006:88-94 | the pending closure record is removed only when the closure finishes, not on cancel (f01 AC27) or a rolled-back confirmation; a restore replays it and erases an account the user chose to keep |
  | 2 | Medium | 0006:88-95, :197-199 vs account-deletion.md | the pending record is not in the map or account-deletion.md; their replay erases every record at once; which record wins in steps 5-8; recreated request lacks finalNoticeFacts |
  | 3 | Medium | 0006:135 (A2), :134 vs :50-53 | A2 still states the 120 s bound unconditionally; the shared-copy f08 AC11 exposure is not put to the owner |
  | 4 | Medium | 0006:206-207, :52-53 | edge-test step 4 cannot separate shared from per-URL copies (timing; cache=0 reads may refill) |
  | 5 | Low | 0006:204 | step 1 has no positive control |
  | 6 | Low | 0006:160 | ₹2,595 should be ₹2,596 |
  | 7 | Low | 0006:126 | the stream price assumes every read fresh; overstated |
  | 8 | Low | 0006:115-120 | OQ1's "no" removes only Supabase, not Vercel Pro |
  Figures recomputed and correct otherwise; E3, E9-E14, E25 quotes accurate; f1 greps hold; 298 lines, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-16-adr-data-storage`'s round-1 FAIL (its Mediums and Lows).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): fixed in 0006 (298 lines; adr/INDEX.md row 298). AC1: OQ1 rewritten (F2); Flat Rate CDN and the $20 credit stated, not netted, with eligibility caveat, E25 (F3); restore replay lists prefixes via `blob-store.list` (F4); pending closure record at confirmation (F5); Postgres error lines in the logs row and LQ2 (F6); E3 re-read, daily vs PITR wording (F7); ₹25.9 → ₹26.0, ₹9,200 → ₹9,230 (F8). AC2: OQ1 has ₹23 vs ₹20, what no means (Neon, Singapore), Vercel Pro. AC3: `list(prefix, under)` already in the map via `p4-01-module-map.m2-round-1-mediums`, named. AC5: all `library/` reads fresh, functions included; E20 now states 200 pages 94.5 MB. AC6: shared-per-pathname copy named and bounded, edge test step 4; after-delete gap now 'not met as it stands', follows OQ3 at the gate; edge test step 1 reads outright refusal, step 6 separates delete invalidation (Z, default max age). f1 regression greps still: nothing, nothing, 2.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Findings 2-8 and f1 round-2 items closed; OQ1 rewritten (₹23/book at 100, Pro needed, Neon = Singapore); library/ reads from origin; shared-copy open point bounded and tested; new OQ3 (accept the 60 s or stream, ~$22.50/month); f1 greps still pass.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
