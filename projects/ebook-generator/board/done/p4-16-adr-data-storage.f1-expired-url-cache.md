---
id: p4-16-adr-data-storage.f1-expired-url-cache
title: Fix surviving finding — expired-url-cache
phase: 4
agent: architect
status: done
modules: [projects/ebook-generator/adr/0006-data-and-storage.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-16-adr-data-storage
depth: 1
source: review of p4-16-adr-data-storage round 2, 2026-12-24
created: 2026-12-24
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T11:01:52+0530
branch: 
review_round: 2
review_lines: 1
---

# p4-16-adr-data-storage.f1-expired-url-cache — fix surviving finding: expired-url-cache

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p4-16-adr-data-storage`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | adr/0006-data-and-storage.md:219 (E4), :113 (A2), :246 (Revisit when), :172-173 (follow-up) | Round 1's High is only half closed. E4 now quotes the cache-key, `cacheNonce` and delete-invalidation sentences correctly. But it ends with "Whether an expired token is served from cache is not stated", and that is false. The same Smart CDN page (re-read 2026-12-24, dateModified 2026-11-12) says: "Token expiry (expiresIn) and the object's response cache TTL (cacheControl) are independent. Once a response is cached at the edge, that cached response can continue to be served for the same signed URL until the CDN cache duration expires, even if the token in that URL has already expired. If you need to cut off access to an asset, delete the object from the bucket rather than relying on token expiry alone." So A2's "Rejected, author's choice, on one open point" rests on a point the page has already answered, against Supabase. A2 also states the limit as "until the file changes or the edge evicts it", when the page says it is the cache duration (`cacheControl`). The new trigger ("the prototype shows Supabase's CDN refuses an expired signed URL on a cache hit: supersede Decision 2", lines 113 and 246) is testable, but it tests the opposite of the vendor's documented behaviour. | (a) At the Phase 4 gate the owner is told that $20.50 a month at 1,000 books buys certainty about an unknown. In fact the vendor documents that the risk is real, so the owner weighs the wrong trade-off. (b) The prototype card checks a fact that is already published. A single run that happens to see a refusal sends the team to Supabase Storage under this ADR's own trigger. A stale entry or a different edge can produce that refusal without proving the behaviour. Supabase then serves a 60 s URL that was passed on past its expiry, until `cacheControl` runs out, and feature-08 AC10 and AC11 break in production. |

## Reproduction

```sh
grep -n 'is not stated' projects/ebook-generator/adr/0006-data-and-storage.md            # E4's false claim: must print nothing
grep -n 'refuses an expired signed URL' projects/ebook-generator/adr/0006-data-and-storage.md   # the inverted trigger: must print nothing
grep -c 'even if the token in that URL has already expired' projects/ebook-generator/adr/0006-data-and-storage.md  # the page's sentence in E4: must be >= 1
```

Observed 2026-12-24 at 0470503: the first two print lines 219 and 113/246; the third prints 0.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now printing nothing for the first two and at least 1 for the third; A2's rejection, its stated limit (`cacheControl`) and its trigger rest on the page's documented behaviour.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/adr/0006-data-and-storage.md` | the defect (E4, A2, Revisit when, follow-ups) |
| `factory/agents/architect.md` | role |
| `factory/agents/reviewer-architecture.md` | the ADR checklist |
| `projects/ebook-generator/specs/features/feature-08-library.md` | AC10, AC11 |
| `projects/ebook-generator/board/done/p4-16-adr-data-storage.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: ADR card, and Prototype or investigation card for A2's trigger, whose question and settling number are written before any run) on 2026-12-24, 11 items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 3 High, 1 Medium, 1 Low), reviewer-architecture, 2026-12-24, pinned e2aa7c6
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | 0006:113, :176, :250 | the new trigger (20 refusals 2-5 min after expiry) has no positive control (prior cache hit at that edge; a long-cacheControl object still served); eviction gives the same result; (a)'s "at or under the link's lifetime" ignores that the edge entry starts at first fetch, up to 60 s in |
  | 2 | High | 0006:113 (option b) | (b) omits Fast Origin Transfer ($0.25/GB, E11, E13): $10.65 + 50 GB x $0.45 = $33.15, about $2 more than Blob, not $10.50 less |
  | 3 | High | 0006:163-164, :113, :174-176 | the useCache:false constraint covers only the app's own reads; if cache=0 is unsigned, a holder can drop it and the edge caches library/ for a month (E9); whether a cache hit checks validUntil is open (E10); no test or trigger; Blob's "checks at origin on every request" rests on the same kind of open point |
  | 4 | Medium | 0006:47-48 vs :163 | Decision 3's "cached reads" for function inputs contradicts the library/ fresh-only constraint (e.g. print file, f08 AC20) |
  | 5 | Low | 0006:113, :238 | 94.5 MB cited to E20, which states only the 50-page 24 MB result |
  AC1 and AC3 greps: nothing, nothing, 2 at e2aa7c6; 219, 113/246, 0 at 0470503. E2, E4, E9, E10, E11, E13 quotes accurate; (a)'s $20.50 and the 94.5 MB, 300/800 s arithmetic correct; 260 lines, INDEX exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: A2 trigger has no controls; (a)'s bound ignores first fetch | Supabase prototype trigger dropped; (a) reopens only on Supabase's written statement that cacheControl caps the edge for private signed URLs; A2 states what is undocumented; (a)'s bound counts from first fetch | yes | A2, follow-up and Revisit text against the Smart CDN page |
| 2 | High: (b) omits Fast Origin Transfer | (b) = $10.65 + 50 GB x ($0.20 + $0.25) = $33.15, about $2 more than Blob; old figures removed; E11 quotes both charge pairs | yes: E11 page | arithmetic recomputed |
| 3 | High: Vercel side has the same open points | Blob's two open points stated (cache=0 signed?; validUntil on cache hit?) with E10, E24; library/ uploaded at cacheControlMaxAge 60 s (E24 minimum; E9, E11 that it governs the CDN), bounding a URL to 120 s after issue and 60 s after delete; deletion table names the gap; streaming priced at about $22.50/month more; Vercel edge test with controls (X at 60 s, Y default, cache-hit control, expiry+5 s, delete repeat) and a matching Revisit trigger; A2 rests on documented limits on both sides, the $20.50 labelled author's choice | yes: E10 page | test design read against the three failure modes in the finding |

- Round 2: PASS (0 Critical, 0 High, 2 Medium, 1 Low), reviewer-architecture, 2026-12-24, pinned d767505
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0006:47-50, :116, :179-182 | the 120 s bound assumes an edge copy belongs to one URL; if copies are shared per pathname (E10's overwrite note), a fresh stripped URL or a cached function read refills it for a leaked old URL; the edge test cannot detect it |
  | 2 | Medium | 0006:70 vs :261 | the 60 s after-delete gap sits under "meets f08 AC24, AC28", yet line 261 says only the owner can accept such a window; no owner question asks |
  | 3 | Low | 0006:179-182 | the edge test does not read an outright refusal of a stripped URL; the delete repeat on X cannot separate invalidation from max age |
  Round-1 Highs closed: Supabase trigger dropped, (a) on a written vendor statement; (b) = $33.15 recomputed; Blob's open points stated, max age 60 s documented as the CDN duration and minimum; edge-test controls separate outcomes; AC1/AC3 greps hold; 270 lines, INDEX exact.
  ```

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-16-adr-data-storage round 2 (depth 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): fixed. Reproduction before: lines 219, 113/246, count 0; after: nothing, nothing, 2. E4 quotes the page's expiry/cacheControl paragraph and its "as long as possible" line; A2 now rejects Supabase Storage on that documented behaviour (breaks f08 AC10/AC11 unless the edge cache stays within the link's life), weighs (a) `cacheControl` ≤ 60 s (saves ~$20.50/month at 1,000 books, edge bound unsettled) and (b) streaming through a function (saves ~$10.50, but 300/800 s limits), keeps Blob as the author's choice; trigger and follow-up now test the open point (does 60 s `cacheControl` bound the edge, 20 of 20 fetches). AC2 sweep: E10 and E9 also stopped short (default cached presigned GETs; browsers keep old copies), fixed with quotes and a `library/`-reads-uncached constraint; a Consequences line contradicted Decision 3 (store URL never shown), fixed. ADR 260 lines; `adr/INDEX.md` row 260.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Reproduction greps: 'is not stated' 0, 'refuses an expired signed URL' 0, the page's sentence 2 (before: 1, 2, 0). AC2 sweep: E10, E9 and one Consequences line fixed; ten rows hold. 0006 now 260 lines.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the 3 Highs
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 Highs 1-3 fixed. (1) A2's Supabase prototype trigger dropped: (a) is closed until Supabase states in writing that `cacheControl` caps the Smart CDN edge for signed URLs; the 120 s bound counts the entry from first fetch. (2) Option (b) now includes Fast Origin Transfer: $10.65 + 50 GB x $0.45 = $33.15, about $2 more than Blob. (3) Blob's open points (unsigned `cache=0`, `validUntil` on a hit) stated; `library/` uploads at `cacheControlMaxAge` 60 s (E24) bound the worst case to 120 s after issue and 60 s after a delete; a Vercel edge test with controls and a Revisit trigger added; A2 judged on both stores' open points, resting on the documented bound. ADR 270 lines; INDEX row 270. Reproduction greps still: nothing, nothing, 2.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; findings added to p4-16…m1; the 60 s window joins the Phase 4 gate list.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
