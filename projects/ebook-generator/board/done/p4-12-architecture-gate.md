---
id: p4-12-architecture-gate
title: "The Phase 4 gate packet: decisions, prototypes passed, open risks"
phase: 4
agent: orchestrator
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/phase-4-gate.md]
depends_on: [p4-01-module-map, p4-02-book-schema, p4-04-renderer-bench, p4-10-print-files, p4-11-cost-model]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T04:18:04+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p4-12-architecture-gate — The Phase 4 gate packet: decisions, prototypes passed, open risks

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

KICKOFF §7: the Phase 4 gate is review plus prototypes pass.

## Acceptance criteria

- [x] AC1 — `architecture/phase-4-gate.md` lists each ADR, prototype and document with its verdict, what each prototype proved, and every risk R1-R6 as settled or still open with its owner.
- [x] AC2 — Questions only the owner, a lawyer or an accountant can answer are listed for the owner.
- [x] AC3 (owner, 2026-12-29: "Accept all" = G9 refund in full, the map's provisional choice; no map change) — (owner) Moved from `p4-01-module-map.m11-gathered` AC3: a pack payment pending at confirmation follows the owner's Phase 4 gate answer to OQ-D1 (HANDOFF gate list); the module map's provisional refund, labelled the author's choice, is changed to match the answer if it differs.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |

## Out of scope

- Phase 5 planning.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-29 (a gate packet: no ADR, map, schema or cost model is changed, so those items are n/a by `definition-of-done.md` rule 2; walked as: every figure traced to its file and line, every count re-run), 3 items fixed (closure counts 76/61/14 → 73/59/13; two stale line references in `cost-model.md`).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `architecture/phase-4-gate.md` §3 (every ADR, prototype and document with its closure and what each prototype proved), §4 (R1-R6, settled or open, who settles), §5 (deferred `p4-07`, `p4-09`), §9 (closures re-counted: 73 cards, 59 PASS, 13 SPLIT, 1 ACCEPTED; 25 split links all `done/`) | yes |
| AC2 | `architecture/phase-4-gate.md` §1 G1-G12 (owner, now), §2 D1-D10 (delegated, to accept), §8 (owner before launch, accountant, lawyer, providers) | yes |
| AC3 | Owner answered 2026-12-29 "Accept all": G9 = refund in full, as `architecture/account-deletion.md:261-265` already provides; HANDOFF §Decisions 2026-12-29 row G9 | yes (owner) |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (fresh `reviewer-architecture`, Opus 5.5 xhigh, 2026-12-29, at `218d79d6`), 0 Critical, 1 High, 3 Medium, 5 Low:
  ```
  VERDICT: FAIL

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | 1 | High | phase-4-gate.md:93 (also :75) | "page fit lands every tested book in ≤ 3 renders" overstates `prototypes/page-fit/README.md:26`: with a writer biased one way (243 more books) at most 5 renders at ±15%, 6 at +25%; max 4 even at 0 bias (:52); `cost-model.md:49` I8 uses up to 5 (6). ≤ 3 holds only for round 1's 45 books | The owner passes "prototypes pass" on a stronger result than measured; a `layout` planner caps the fit loop at 3 renders |
  | 2 | Medium | phase-4-gate.md:38 | G12 omits that Decision 3 leaves f08 AC24/AC28 "Not met as it stands" (ADR 0006:73), the passed-on expired link (OQ3 :142, f08 AC10-11), and streaming's $10.00-22.50/month; "accept" needs a spec change | Owner accepts the window from a one-line summary; the spec amendment is never filed |
  | 3 | Medium | phase-4-gate.md:135-136, :139-147 | §7 says a Phase 5 planning card loads three lists; orchestrator.md:55-58 and review-loop.md §Finding every list say every list `find` returns, INDEX first; "Read by" narrows adr/ai-cost/print-files lists further | A Phase 5 seeder leaves `adr/known-issues-adr.md` and the prototype lists out of Files to load |
  | 4 | Medium | phase-4-gate.md:34 (with :22) | G8's bold (a) has no source arguing for it; both cited places leave it to the owner | "accept = recommended" turns every small accent heading black on screen too, unweighed against (b) |
  | 5 | Low | phase-4-gate.md:40, :58, :59 | HANDOFF lines moved by 2 after this card's own HANDOFF edit: D10 :234 → :236, D9 :64-87 → :66-89, :125 → :127; OQ-D2 is at :139 | Owner checking D10 reads another row |
  | 6 | Low | phase-4-gate.md:174 | "25 parent-to-fix links" is 15 by the split tables (all in done/) | A recount gets 15 |
  | 7 | Low | phase-4-gate.md:154 | `p0f-55-lean-review.f1-load-every-list` already done (a3757a9d); its fix card `.f1-tag-check-selftest` in todo/ is missing | Open-card list misses one card |
  | 8 | Low | phase-4-gate.md:79 | p4-08 row drops Premium Hindi picture book ₹6.01 (ai-cost README:27) | Reads as Hindi measured at ₹62 only |
  | 9 | Low | phase-4-gate.md:45-46 | The named grep also finds `p0f-55…f1-load-every-list`'s owner-delegated choices; not in D1-D10 though D10 (factory) is | "Accept all" leaves them unreviewed |

  Notes: card, packet and INDEX row (187 lines). Gate not presented as passed; AC3 by design. Re-checked: 73 done (59/13/1), 15 split fix cards in done/, 5 open Phase 4 cards, p4-06/p4-15 record gaps real, known-issues counts 18/137/15/44/4/5; G3-G6, D6-D8, OQ-D1-3, ADR samples, prototype figures, R1-R6 labels right. gate-records.sh ok (434), known-issues-rule.sh ok; board-scripts.sh not run.
  ```
Round-1 fixes (High only; findings 2-9 copied unchanged to `architecture/known-issues-architecture.md` §5):

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | `sed -n 26p prototypes/page-fit/README.md` → "243 more books: no miss; at most 5 renders at ±15%, 6 at +25%"; table :46-56 max 4 at 0 bias; packet :75 and :93 said ≤ 3 for every book | `phase-4-gate.md:75` and :93 now state ≤ 3 for round 1's 45 books, up to 5 at ±15% and 6 at +25% for the 243 biased books (max 4 at 0), citing README :26, :46-56 and `p4-08`'s real bias (cost-model :225) | `grep -n renders architecture/phase-4-gate.md` → no "every tested book in ≤ 3" left; packet still 187 lines |

- Round 2: PASS (fresh `reviewer-architecture`, Opus 5.5 xhigh, 2026-12-29, at `0a1b99da`), 0 Critical, 0 High, 1 Medium, 1 Low:
  ```
  VERDICT: PASS

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | 1 | Medium | phase-4-gate.md:93-94 (with :126) | The fixed sentence gives `p4-08`'s real bias, −29% to +76%, next to the tested ±25%, but omits `prototypes/page-fit/README.md:66-67`: a writer biased beyond ±25% is not tested, and 6 renders at +25% is the stop rule's limit; §6 :126 says the beyond-+25% run settles only I5 and C, not whether the loop still never misses | The owner counts page fit as passed for the real model; six measured biases (+34% to +76%) fall where the loop was at its render cap at +25%. Medium: the numbers are on the page and the README states the limit |
  | 2 | Low | phase-4-gate.md:143 | `known-issues-architecture.md` listed with 15 entries; d1d7bfca added round 1's 8 rows, so it now has 23 | A recount gets 23 |

  Notes: High 1 fixed in the file (:75, :93-94 match README :26, :46-56; recomputed from ac2_bias_books.csv: max renders 4/4/4/5/6, 0 misses, 27 books per bias; ac2_books.csv 45 books). No new Critical/High; packet 187 lines, INDEX row right. Re-checked 73 done (59/13/1), G1, G3-G5, D6-D8, G9-G11, R1-R6 labels, §5 and §8 citations, p4-06/p4-15 gaps. gate-records.sh ok (434), known-issues-rule.sh ok. Round-1 findings 2-9: none High; they stay in known-issues-architecture.md §5. Gate not presented as passed; AC3 waits on the owner (G9).
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision "local first, outside services later" (HANDOFF §Decisions). The gate packet lists every deferred item (hosting, image AI, live payments, SMS/email, print services) with what would switch it on; owner questions take the recommended option, marked delegated, for one batch review.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: owner decision: the Phase 4 gate passes with `p4-07` and `p4-09` deferred; they run before launch, not before Phase 5 (HANDOFF §Decisions). The packet passes with these two listed as deferred, each with its risk and what would switch it on; KICKOFF §7 "prototypes pass" applies to the prototypes that run locally.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: restored: commit ba64af6 had truncated this card to its last log line (a script bug: the file was opened for writing before it was read). Content from ba64af6^ plus the 2026-12-28 line, unchanged.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: wrote `architecture/phase-4-gate.md` (owner decisions G1-G12, delegated D1-D10, per-card decisions, R1-R6, deferred cards, measurements, known-issues counts, gate check) and its `architecture/INDEX.md` row. Gate checks: gate-records.sh ok (433 files); known-issues-rule.sh ok; board-scripts.sh 155 failures, all `27 AC2 p2-… still matches` from the fold (`p0f-57` fixes; not fixed here). Record gaps found, not fixed: `p4-06` AC4/5/7 and `p4-15` AC1-4 unticked though their pre-flight tables mark them met. D9's three accepted cards are not yet folded into known-issues lists. Next: independent `reviewer-architecture` round 1; then the owner's batch answers to packet §1-§2 (AC3 = G9), recorded in HANDOFF §Decisions; only then is the gate passed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 1). packet written; round 1 next (reviewer-architecture), then the owner batch review
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to in-progress/. round 1 FAIL: fix High 1 only; Mediums/Lows to known-issues-architecture
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 2). round-1 High fixed; round 2 next
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: round 2 PASS (1 Medium, 1 Low to `architecture/known-issues-architecture.md` §6). Card stays in `review/` with its PASS: AC3 is the owner's (packet §1 G9), so it cannot reach `done/` yet. Next: the owner's batch answers to packet §1 G1-G12 and §2 D1-D10, recorded in HANDOFF §Decisions; then tick AC3 (and change the map's provisional refund if G9 differs), `release.sh p4-12-architecture-gate done`, record the gate passed in HANDOFF, seed Phase 5.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: the owner answered the packet in chat: "Accept all" (every G1-G12 recommended or provisional option, every D1-D10 choice; G7 to be sent by the owner). Recorded as 14 rows in HANDOFF §Decisions 2026-12-29; ADRs 0001-0008 `accepted` (G1); AC3 ticked (G9 = refund in full, no map change); D9's three cards folded (`p4-01…m12`, `risk-001…m2` into `known-issues-architecture.md`, `p4-04…m1` into the new `prototypes/renderer-bench/known-issues-renderer-bench.md`). Gate passed. Next: Phase 5 seeding (HANDOFF §Next action).
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to done/. Gate passed: owner accepted all 2026-12-29
