---
id: p4-16-adr-data-storage
title: "ADR: the database and file storage"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0006-data-and-storage.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:36:00+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p4-16-adr-data-storage — ADR: the database and file storage

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The module map's `db` and `blob-store` ports have no deciding card and no evidence card.

## Acceptance criteria

- [ ] AC1 (split: `p4-16-adr-data-storage.f1-expired-url-cache`) — `adr/0006-data-and-storage.md` follows `factory/templates/adr.md` and decides the database and file storage, citing measured evidence from the cards it depends on or a sourced claim (URL and date) for each fact.
- [x] AC2 — It covers India data residency where the research names it, backups, cost at the expected scale, and how it works with the hosting the `p4-06` ADR picks (or states the assumption if `p4-06` is not yet accepted).
- [x] AC3 — The decision names the port's module from the module map, keeps every vendor type inside that module's adapter, records at least two rejected alternatives with why, and states what would make the team revisit it.
- [x] AC4 — `adr/INDEX.md` lists it with its exact line count.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/architecture/module-map.md` | §Ports the map does not decide, and the module that holds this port |

## Out of scope

- Writing app code.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 9 items fixed (one decision for both ports, prices tagged unmeasured with a bill trigger, totals UNVERIFIED, Supabase Storage cost corrected, two paraphrases unquoted, an unsourced Neon claim removed, two claims narrowed, a source for the storage saving, a table row).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 5 Medium, 2 Low), reviewer-architecture, 2026-12-24, pinned dbce71e
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0006:113 (A2), :218 (E4) | A2's rejection reason is contradicted by E4's page: Smart CDN keys each signed token separately, offers cacheNonce, and a delete invalidates every token; with a new 60 s URL per open, Supabase Storage fails at once for any URL first fetched after the delete. E4 quotes only the supporting half |
  | 2 | Medium | 0006:101-103 (OQ1) | OQ1 omits the ₹23 vs ₹20 comparison, what "no" means (Neon, Singapore), and that bom1 Blob needs Vercel Pro |
  | 3 | Medium | 0006:136, :141-146 | Blob costs ignore Pro's included transfer and $20 usage credit |
  | 4 | Medium | 0006:79-81, :54 | the replay and sweep need to list a prefix; blob-store has no list operation |
  | 5 | Medium | 0006:72-85 | a deletion confirmed but still waiting for work has no erasure record; a restore from before it drops the closure |
  | 6 | Medium | 0006:69, :162 | Postgres error lines (e.g. unique-violation DETAIL) can hold an email for 7 days; LQ2 does not ask about logs |
  | 7 | Low | 0006:72, :217 | E3's quote is from the PITR section, not daily backups |
  | 8 | Low | 0006:138-139 | rupee figures truncated, not rounded |
  16 evidence rows re-read; cost arithmetic recomputes; no download path serves a deleted file; 6-day restore walk holds for finished erasures; INDEX exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: A2 rejected on a reason E4's page contradicts | E4 re-read and quotes both halves (per-token keys, first miss, cacheNonce, delete invalidates; vs 60 s invalidation, same-URL hits, expiring a token does not purge); A2 re-assessed on true facts ($20.50/month cheaper, one vendor fewer, same delete behaviour); Blob kept as author's choice on the one open point (whether an expired signed URL is refused when the cache answers, f08 AC10-AC11), with its price stated; A2's trigger is now a prototype result; E22 added, E10 tightened | yes: E4 page read 2026-12-24 | the page text against E4 and A2 |

- Round 2: FAIL (0 Critical, 1 High, 0 Medium, 0 Low), reviewer-architecture, 2026-12-24, pinned 0470503
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0006:219 (E4), :113 (A2), :246, :172-173 | E4 says "whether an expired token is served from cache is not stated"; the same Smart CDN page says a cached response "can continue to be served for the same signed URL until the CDN cache duration expires, even if the token in that URL has already expired". A2's open point is already answered against Supabase; its limit is cacheControl, not eviction; the new trigger tests the opposite of documented behaviour |
  E10, E11, E22 match; $10.65 vs $31.15 correct; costs recompute; Decision still meets f08 AC10/AC11/AC24/AC28 and f01 AC23/AC29/AC30; INDEX exact. The decision (Blob) is supported more strongly by the fact than the ADR claims.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): wrote `adr/0006-data-and-storage.md` (253 lines, proposed): Supabase Postgres in Mumbai `ap-south-1` + a private Vercel Blob store in `bom1`; downloads via the app then 60 s origin-read signed URLs; daily backups 7 days, erasure records (8-day TTL) replayed after any restore. Pre-flight against reviewer-architecture ADR checklist on 2026-12-24: 9 items fixed. Not done here: the `adr/INDEX.md` row (AC4, the coordinator adds it), ticking the pre-flight line, commit. Open: LQ1, LQ2 (lawyer), OQ1, OQ2 (owner); follow-ups listed in the ADR §Consequences.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Status proposed. Follow-ups filed on p4-01-module-map.m2 (blob expiry, closure/ prefix, erasure records, replay).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 High fixed: re-read the Smart CDN page; E4 now quotes both halves (per-token cache keys, new URL per request hits origin, `cacheNonce`, delete invalidates all tokens; and the 60 s propagation, same-URL hits, expiry does not purge). A2 re-assessed: Supabase Storage is $10.65 vs about $31 at 1,000 books and one vendor fewer, with deletion as good as Blob except a refetch within the minute; Blob kept as the author's choice on one open point (whether an expired token is served from cache, AC10/AC11), with the prototype as the switch trigger (A2, follow-ups, Revisit when). Added E22, tightened E10. 256 lines; `adr/INDEX.md` 0006 row updated to 256.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| expired-url-cache | `p4-16-adr-data-storage.f1-expired-url-cache` |

See standards/review-loop.md#the-split.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 FAIL (1 High); split into `p4-16-adr-data-storage.f1-expired-url-cache`; AC1 unticked with its id. Mediums and Lows are on `p4-16-adr-data-storage.m1-round-1-mediums`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 split into 1 fix card(s)
