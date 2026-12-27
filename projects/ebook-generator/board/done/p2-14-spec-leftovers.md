---
id: p2-14-spec-leftovers
title: "SPEC.md: the Medium and Low findings of round 1, before any feature file"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-01-spec]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T01:00:03+0530
branch: 
severity: Medium
source: review of p2-01-spec rounds 1 and 2, 2026-12-22
created: 2026-12-22
review_round: 2
review_lines: 2
---

# p2-14-spec-leftovers — SPEC.md: the Medium and Low findings of round 1, before any feature file

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

SPEC.md and the 12 feature cards leave no gap that a feature-file writer would fill with a guess. Do this before
any of `p2-02` to `p2-13` is claimed.

Source: review of p2-01-spec round 1 (findings 6 to 16).

## Acceptance criteria

- [x] AC1 (6) — The owner's 3 retries fit N4's 30 minutes (ask how, if they cannot). When generation fails, a buyer who paid the per-book price gets back what they paid, as the owner
      decides (ask); F3 and F10 agree.
- [x] AC2 (7) — KICKOFF §6's "QnA" input is in F2, or the owner says it is the MCQs (ask).
- [x] AC3 (8) — N1 and C8 say whether ₹20 is the cost or the price of a Basic book, as the owner decides (ask).
- [x] AC4 (9) — HANDOFF's decisions record the "keep original" exception for uploads, and C4 states it.
- [x] AC5 (10) — "Left to Phase 4" names `research/INDEX.md`'s risks so they cannot be read as SPEC.md's R-ids.
- [x] AC6 (11) — C7 keeps RBI's rules and drops one provider's retry schedule.
- [x] AC7 (12) — F5 to F12 each have Trigger, Steps, Success and Failure modes, as F1 to F4 do; every failure
      mode is the owner's answer or follows from one (ask where it does not).
- [x] AC8 (13) — Each feature card loads what its criteria must trace to (KICKOFF §3 and §6, and the research
      rows its flow cites); the feature index and `specs/INDEX.md` are updated by one card at the end, not by
      each feature card in parallel.
- [x] AC9 (14, 15, 16) — "the hosting" leaves Scope's Phase 4 list (C1 locks it); HANDOFF's board lists each card
      once; the tier names and the four reader levels trace to an owner answer (ask if they do not).
- [x] AC10 (round 2: 2) — N5's rule for a reflowing EPUB's text styles agrees with KDP's rule for reflowable
      body text (`book-design` C7.2, safe form).
- [x] AC11 (round 2: 3) — SPEC.md says whether readability has a free programmatic check (KICKOFF §3), and if
      not, HANDOFF's decisions record that narrowing.
- [x] AC12 (round 2: 4) — "The editor shows the page count while the user edits" traces to an owner answer, or
      goes.
- [x] AC13 (round 2: 5) — The glossary defines the AI judge, the AI check for sensitive content and the paid
      "check with AI", and says whether the paid check can set off R24.
- [x] AC14 (from `p2-01-spec.f1`) — SPEC.md says how long the free outline and chapter 1, and a 7-day fix, may
      take, as the owner decides (ask).
- [x] AC15 (from round 1 of `p2-01-spec.f1`) — F4 says what happens when the AI judge finds medical, legal or
      financial content in a book whose topic the order-time check did not flag (no confirmation exists), as the
      owner decides (ask); F4's reason no longer claims a confirmation that may not exist.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/skills/spec-interview/SKILL.md` | how to ask |
| `specs/SPEC.md` | the findings' lines |
| `KICKOFF.md` §3, §6 | settled |
| `board/review/` or `board/done/p2-01-spec.md` | round 1's findings |

## Out of scope

- The feature files themselves.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

Owner asked 2026-12-22, `AskUserQuestion`, three rounds (11 questions, some with the fix card); answers are
R25, R27, R32 to R37 in SPEC.md's Traceability.

| AC | Change | Checked by |
|---|---|---|
| 1 | F3: up to 3 more attempts; delayed notice at 30 minutes; delivered or refunded within 24 hours; a per-book payment refunded automatically (R32). N4 now 24 hours; N2 counts first-attempt books | Read F3, F10, N2, N4, R12, R32 together |
| 2 | QnA (open questions with model answers) in F2, F4, F7 and R2, R33 | `grep -n QnA` |
| 3 | N1 ≤ ₹10 to make; C8 and R34: sells at about ₹20 | `grep -n '₹'` |
| 4 | C4 states the "keep original" exception; HANDOFF's decisions record it | Read C4, HANDOFF row |
| 5 | "Left to Phase 4" says "research risk R1…R4" and "checks P4-…", not SPEC's R-ids | Read the table |
| 6 | C7 keeps RBI's rules; the provider's retry rule is gone; a failed renewal pauses the plan (R37) | `grep -n 'retried, then'` finds nothing |
| 7 | F5 to F12 have Trigger, Steps, Success and Failure modes; each failure mode is an owner answer (R32, R36, R37) or follows from one (R12, R16, C2, R14) | `grep -c 'Failure modes'` = 12 |
| 8 | The 12 feature cards load KICKOFF §3, §6 and the research rows their flow cites; they no longer edit SPEC.md or `specs/INDEX.md`; `p2-15` does, once, after them | Read each card's load list and AC4 |
| 9 | "the hosting" left Scope's Phase 4 list; HANDOFF lists each card once; tier names (R27) and the four reader levels with defaults (R25) trace to owner answers | Read Scope, R25, R27, HANDOFF board |
| 10 | N5: a reflowing EPUB keeps the template's fonts, but body text stays at the default size and line height with no imposed colour or background (`book-design` C7.2) | Read N5 against C7.2 |
| 11 | The free checks keep a readability check, as KICKOFF §3 says, so nothing is narrowed; its limits are calibrated in Phase 4 against the AI judge's scores (Left to Phase 4) | Read F4, R31, Left to Phase 4 |
| 12 | The live page count traces to the owner's answer (the option chosen said so); R28 now says it | Read R28 |
| 13 | Glossary: free checks, AI judge, topic check, check with AI, attempt. The paid check never adds a disclaimer page and R24 acts only at order time | Read the glossary |
| 14 | Free preview ≤ 5 minutes, fix ≤ 30 minutes (R35, N2, F10) | Read N2, F10 |
| 15 | F4: an unticked book the AI judge finds sensitive gets the page added, unless the user confirmed it is not (then recorded and shown to the admin) (R36, N7, F11) | Read F4, N7, R36, F11 |

Pre-flight fix: "remove a disclaimer they ticked" in Users and roles became "remove a disclaimer page", since a
page may now be added without a tick.


- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, independent `reviewer-spec` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | specs/SPEC.md:109-110 (F5), 97 (F4), 118 (F6), 177 (F12) vs 131-132 (F7), 83-87 (F3), 158-160 (F10), 270 (R12), 290 (R32) | F3's failure path (3 more attempts, delayed notice, 24 hours, refund of credits or the per-book payment) was written for orders, and R32 covers only orders; F4/F5 route AI rewrites and fixes to it, while F7 says a failed rewrite returns its credits at once. No owner answer covers rewrites or fixes | feature-05 and feature-07 write contradictory criteria; read literally, a failed rewrite refunds the original per-book payment of a delivered book |
| 2 | Medium | specs/SPEC.md:203 (N4), 84-87 (F3); payments-india C6.1 | "Refunded within 24 hours" vs a refund taking 3-5 working days plus bank time; "refund issued" not said | Phase 7 fails N4, or the email promises money in 24 hours |
| 3 | Medium | specs/SPEC.md:219 (C7 Source); p2-10 card | C7 still cites payments-india C5.1 (the provider's retry schedule), and p2-10 loads it | feature-09 reintroduces the retry schedule beside R37 |
| 4 | Medium | specs/SPEC.md:231 | The readability-limit calibration only bounds strictness and 9 measured books cannot cover 36 level-language pairs | Loose limits; free readability check never fails |
| 5 | Medium | p2-06 card:50 | p2-06 loads only book-design C6.1, not the template research (C3.3, C5, C8, C9) or C7.2 | feature-05 written without the template research or the EPUB rule |
| 6 | Medium | specs/SPEC.md:218 (C6) | C6 omits R36 (the AI judge adds the page) | Phase 4 designs disclaimer insertion at order time only |
| 7 | Low | board/HANDOFF.md:61 | Done row omits p2-01-spec and its f1 card | Next session cannot see p2-01 closed on a split |

Notes: the other 14 criteria hold, some with the Mediums above. Not checked: the interview; cleanup.sh and wc (no shell); the KDP and Razorpay pages.
```
**Fixes before round 2**

Finding 1 needed the owner: asked 2026-12-22 (2 questions), recorded as R38 and R39.

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High | Yes: F4, F5, F6 and F12 sent every failure to "F3's failure path", which refunds an order, while F7 returned a rewrite's credits at once | Owner: a rewrite or "check with AI" gets up to 3 more attempts, then its own credits return and the book stays as it was; the book's payment is never touched (R38). A fix gets up to 3 more attempts, a delayed notice at 30 minutes, and ends within 24 hours fixed or with what was paid for the book returned (R39). F4, F5, F6 and F12 now send a failure to "the failure path of what made the version: F3 for an order, F7 for a rewrite, F10 for a fix"; F7 and F10 state their paths; glossary "Attempt" and "Failure path" cover all three | `grep "F3's failure path"` finds only F3's own uses for orders; read F3, F7, F10, R32, R38, R39 together |

Findings 2 to 7 (Medium and Low) are filed as `p2-16-spec-leftovers-2`, before the feature cards.

- Round 2: started 2026-12-22 while the card stayed in review/ (it was not moved back after round 1); its verdict is under the next Round 2 line

- Round 2: 2026-12-22, independent `reviewer-spec` agent (fresh)

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | specs/SPEC.md:202 (N2), 204 (N4) vs 157-161 (F10), R35, R39 | N2's 30-minute fix has no first-attempt limit, though R39 lets a failing fix run 24 hours; N4 covers orders only | A fix needing a second attempt fails N2 though F10 allows it |
| 2 | Medium | specs/SPEC.md:251 (Attempt), 131 (F7), R38 | "Check with AI" gets attempts, but the glossary omits it and a failed check is undefined (could not run vs found a problem) | Every check reporting a problem retried and refunded |
| 3 | Medium | this card's fix table vs specs/SPEC.md:236-252 | The fix table names a glossary entry "Failure path" that does not exist; SPEC.md itself has no gap | Readers trust a change not in the file |
| 4 | Medium | specs/SPEC.md:155 (F10), 252 (Fix) | Whether a rewritten version restarts the 7 days is not said | A fix on day 20 refunds the original payment |
| 5 | Medium | specs/SPEC.md:131-132 (F7), R38 | A rewrite or check with AI has no time limit or delayed notice | A hanging rewrite keeps credits spent and the user is never told |

Notes: round 1's High is gone: one failure path each for orders (F3), rewrites and checks (F7), fixes (F10); F4, F5, F6, F12 route correctly; no reading refunds a delivered book's payment for a failed rewrite. AC1-AC15 hold; 298 lines, INDEX, no TBD. Not checked: the interview, a diff against round 1, wc.
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed from round 1 of `p2-01` (8 Medium, 3 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC10 to AC13 added from round 2 of `p2-01` (3 Medium, 1 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: owner answers already given (asked with the fix card, to ask once): AC1 — a failed per-book
  order is retried up to 3 times, then the money is refunded automatically; AC2 — QnA is open questions with
  model answers, separate from MCQs; AC3 — ₹20 is the buyer's price of a Basic book, not our cost. AC14 added.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC15 added from `p2-01-spec.f1`. Note for AC13: R24 now acts at order time only.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed; owner asked; all 15 criteria done; `p2-15` filed. Next: review by `reviewer-spec`.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). evidence per criterion
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (1 High). Owner asked; fixed (R38, R39). Mediums and Low are `p2-16`. Next: round 2, fresh reviewer.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS. Correction to the fix table (round 2 finding 3): the glossary gained only
  "Attempt"; there is no "Failure path" entry, and each flow spells the path out. Mediums 1, 2, 4, 5 are AC7 to AC10
  of `p2-16`. Closing.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: back for the High fix (move missed earlier)
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round 2: the High fix (already reviewed: PASS)
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 PASS
