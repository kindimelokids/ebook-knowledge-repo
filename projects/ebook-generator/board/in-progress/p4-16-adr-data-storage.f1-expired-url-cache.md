---
id: p4-16-adr-data-storage.f1-expired-url-cache
title: Fix surviving finding — expired-url-cache
phase: 4
agent: architect
status: in-progress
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

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now printing nothing for the first two and at least 1 for the third; A2's rejection, its stated limit (`cacheControl`) and its trigger rest on the page's documented behaviour.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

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

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending — **not** a reviewer who graded either round of `p4-16-adr-data-storage`
- Round 2: pending — fresh

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: created by split.sh from p4-16-adr-data-storage round 2 (depth 1).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
