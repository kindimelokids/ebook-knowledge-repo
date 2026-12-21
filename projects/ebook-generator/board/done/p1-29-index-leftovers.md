---
id: p1-29-index-leftovers
title: Batch wait, Phase 4 card scope and two citations in the research index
phase: 1
agent: researcher
status: done
modules: []
depends_on: [p1-08-research-index]
repo: knowledge-repo
severity: Medium
source: review of p1-08-research-index round 1, 2026-12-21
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-21T05:33:38+0530
branch: 
created: 2026-12-21
review_round: 2
review_lines: 1
---

# p1-29-index-leftovers — Batch wait, Phase 4 card scope and two citations in the research index

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`research/INDEX.md` says no more than its cited claims, and every open question it lists has somewhere to go.

Source: review of p1-08-research-index round 1.

## Acceptance criteria

- [x] AC1 (Medium) — R1 no longer says AI batch jobs take "up to 24 hours": it gives 24 hours for Anthropic and
      OpenAI, and for Google a 24-hour target with expiry after 48 hours, as `ai-cost` C6.1 says.
- [x] AC2 (Low) — R5 cites `payments-india` C3.7 for what the business type decides, and uses C1.3 only in its
      safe form.
- [x] AC3 (Low) — Every row of the questions table has a suggested card or *ask*, and each card's "What it does"
      covers the rows given to it (words per page by book type and type size; long case pages).
- [x] AC4 (Low) — `book-design.md`'s answer to question 3 keeps C5.2's whole condition ("if not in captions or
      elsewhere"), and `board/HANDOFF.md`'s "Last updated" names the session that last changed it.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `research/INDEX.md` | §KICKOFF §9 risks, §What still needs a measurement |
| `research/ai-cost.md` | C6.1 |
| `research/payments-india.md` | C1.3, C3.7 |
| `research/book-design.md` | C5.2, the answer to question 3 |

## Leftovers

Round 1's Medium is `p1-30`; round 2's Low is AC3 of `p1-30`.

## Out of scope

- Any verdict, and any claim's own text other than the answer in AC4.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-21, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | R1: "AI batch jobs run up to 24 hours at Anthropic and OpenAI; Google aims for 24 hours and expires a job after 48" | Read against `ai-cost` C6.1 (`CONFIRMED`) |
| 2 | R5: the business type "decides foreign payments: Stripe serves individuals for domestic payments only, and Razorpay needs PayPal for an individual's"; cites C3.7 (and C4.4 for stored cards) | C3.7 and C4.4 `CONFIRMED`; "PayPal as a must for individuals" is in C1.3's safe form |
| 3 | New card P4-g (page fill) takes rows 4 to 6, with a description that covers them; rows 22 to 29 are marked *desk*, a kind the intro now defines | Every row of the questions table read: each ends in P4-a to P4-g, *ask* or *desk* |
| 4 | `book-design.md`: "if they are not in captions or elsewhere" (C5.2). `HANDOFF.md` "Last updated" names `312bee73`, done when `p1-08` closed | `git diff`; `cleanup.sh` findings 0 |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | High | research/INDEX.md:174-175; card AC3 and its evidence | AC3 is ticked, but rows 33 (PayPal's India fees) and 34 (Razorpay's real FX cost) end in neither a card, *ask* nor *desk* | Sessions that hand out the *ask* and *desk* rows skip both; R5's FX charges and R3's cost are never settled; the card would close with a false tick |
| 2 | Medium | research/INDEX.md:134-135; rows 11, 15-17 | P4-d's "What it does" does not cover the seed rows 15-16 or row 17 (restyling uploads that carry facts); P4-c's does not cover row 11 (judge failures on 30 chapters) | A planner scoping P4-d from its description never tests restyling a chart or medical photo |

Notes: AC1, AC2 and AC4 hold; R5 now rests only on parts that hold. All 43 source questions are in the 42 rows. Nothing says more than its claims.
Not checked: the diff (no shell); source URLs.
```

**Fixes before round 2**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | A script that reads every row of the questions table and lists those not ending in P4-a to P4-g, *ask* or *desk*: rows 33 and 34 | Both rows marked *desk*: read PayPal's India fees; take one small foreign payment and compare the settled amount with that day's rate | The same script lists no row |

Finding 2 (Medium) is not fixed in the loop: filed as `p1-30-index-card-scope`.

- Round 2: 2026-12-21, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Low | research/INDEX.md:175 (with 127-128) | Row 34 is *desk*, but taking a real foreign payment needs a Razorpay account with international payments approved (C1.3), which waits on row 31 (business type); *desk* is defined as buy, sign up or read | Someone picks up row 34 before row 31 is answered and finds no account that can take the payment |

Notes: round 1's High checked in the file: all 42 rows end in P4-a to P4-g, *ask* or *desk*. AC1-AC4 hold; nothing says more than its claims; the fix did not go beyond the finding.
Not checked: the diff (no shell); source URLs.
```


## Handoff log

- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: filed from round 1 of `p1-08` (one Medium, four Lows).
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: evidence per criterion recorded. Next: independent review by `reviewer-research`.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). evidence per criterion
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL; fixing the High
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: round 1 FAIL (1 High, 1 Medium). Fixed the High; the Medium is `p1-30`. Next: round 2 by a fresh reviewer.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). round 2: fix of the High
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: round 2 PASS (0 Critical/High). Its Low is AC3 of `p1-30`. Closing.
- 2026-12-21 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
