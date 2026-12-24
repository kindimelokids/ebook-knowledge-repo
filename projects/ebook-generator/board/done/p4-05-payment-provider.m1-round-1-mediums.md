---
id: p4-05-payment-provider.m1-round-1-mediums
title: "Payment ADR: the round-1 Mediums and Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0001-payment-provider.md]
depends_on: [p4-05-payment-provider]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T01:22:23+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p4-05-payment-provider.m1-round-1-mediums — Payment ADR: the round-1 Mediums and Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-05-payment-provider` round 1 had 3 Medium and 3 Low findings (quoted on its done card). Rule 6 makes each a card.

## Acceptance criteria

- [x] AC1 — Findings 3-8 of `p4-05-payment-provider`'s round-1 verdict are closed in the ADR, each checked against the source page it cites: both timings quoted, the reserve balance stated as the owner's open choice with a fallback, the separable decisions split or justified, the questions the sources already answer removed, f10 AC21 and AC23 in the spec fit.
- [x] AC2 — adr/INDEX.md count exact; no TBD.
- [x] AC3 — Round-2 findings 2-4 of `p4-05-payment-provider` (quoted on its done card) are closed: debit timing is not benchmarked in test mode (E32), and Revisit-when cites E32; AC14's 24-hour minimum gap is checked for cards and eMandate as well as UPI, with F3(b) updated; AC19 cites the integrate page's amount rule (max_amount).
- [x] AC4 — Findings 2-4 of `p4-05-payment-provider.f1-card-retry-status-time`'s round 1 (quoted on its done card) are closed: the 36-72 h figure is labelled as the success-path time and AC23, F2, F6 cite RQ7 (f) as open for failures; F7's earliest UPI result is about D+1; RQ7 (f) also asks whether a card failure can come sooner.
- [x] AC5 — Round-2 Medium of `p4-05-payment-provider.f1-card-retry-status-time` (quoted on its done card): F6 carries a regression check that fails if the 36-72 h status sentence or the worst cases are removed, if the old gap text returns, or if any option again promises a fixed spacing it cannot keep; show each of those four edits failing it.

  The check, on the F6 row's columns (gap = 2nd, options = 4th; (a) and (b) cut from the options); run with `bash -s <adr> <<'EOF'`:
  ```sh
  f="$1"; row=$(grep '^| F6 |' "$f"); fail=0
  gap=$(printf '%s' "$row" | awk -F' \\| ' '{print $2}'); opt=$(printf '%s' "$row" | awk -F' \\| ' '{print $4}')
  a=$(printf '%s' "$opt" | sed -n 's/.*(a)\(.*\); (b).*/\1/p'); b=$(printf '%s' "$opt" | sed -n 's/.*(b)\(.*\); (c).*/\1/p')
  no() { echo "FAIL: $1"; fail=1; }
  printf '%s' "$gap" | grep -q "status takes 36 to 72 hours" || no "1 status sentence gone"
  printf '%s' "$a" | grep -Eq "[0-9.]+ days at worst" || no "2 option (a) has no worst case"
  printf '%s' "$b" | grep -Eq "[0-9.]+ days at worst" || no "2 option (b) has no worst case"
  printf '%s' "$row" | grep -Eq "fails 36 hours after|1\.5, 3 and 4\.5|4, 8 and 12|raised at 0|36 hours apart" && no "3 old gap text is back"
  printf '%s' "$opt" | grep -Eiq "once a day|daily|every [0-9]+ hours|[0-9]+ hours apart|a day apart|(two|2|three|3) retries in|retries? in [0-9]+ days" && no "4 a fixed spacing promised"
  [ "$fail" = 0 ] && echo PASS; exit "$fail"
  ```
  Run 2026-12-25 on copies: the ADR as left by this card PASS. (1) the "A successful card debit's status takes 36 to 72
  hours ..." sentence deleted: FAIL 1. (2) ", 5, 10 and 15 days at worst" deleted: FAIL 2 (a); ", 5 days at worst"
  deleted: FAIL 2 (b). (3) "a renewal that fails 36 hours after it was raised: up to about 1.5, 3 and 4.5 days" put
  back in the gap: FAIL 3; the whole F6 row as `.f1` left it: FAIL 2 (b), 3, 4. (4) (b) as "two retries in 3 days, 36
  hours apart": FAIL 3, 4; (a) as "retry once a day, three times": FAIL 4.
- [x] AC6 — The ADR names the module as the module map does (`billing`, not `payments`), or the map's Gaps entry is resolved the other way with the map changed by its own card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/board/done/p4-05-payment-provider.md` | the findings |

## Out of scope

- Opening any account.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card; module-map, schema, cost-model and prototype items n/a: none produced, no prototype exists) on 2026-12-25, 3 items fixed (f10 AC20 row still assumed a reserve; F6 (b) wording "one at best and at worst ... two at best"; "test mode cannot time" narrowed to the page's "must not be used to benchmark").

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 3 Medium, 2 Low), reviewer-architecture, 2026-12-25, pinned 5d2358c
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0001:82 (F6 (a), after (c)) | worst cases ignore a late notice moving D to D′ = send + 4 days; (a)'s exact D needs slack; one late notice takes a retry result to about 8 days, (b) to none in 3 days |
  | 2 | Medium | 0001:169 (09 AC14 row) | "Meets for cards, UPI and eMandate alike", but AC14 needs an issuer's notice with opt-out; E34 shows none for eMandate |
  | 3 | Medium | 0001:175, :268 (09 AC22 row, E18) | Razorpay's same-order duplicate refund is "processed at normal speed", not at once; the map's handleProviderEvent refunds any duplicate with no same-order exception and no follow-up asks it to change |
  | 4 | Low | 0001:176, :283 (E33) | "cancelled after the bank's notice, also payment.failed" sourced only for UPI |
  | 5 | Low | 0001:62-63, :204 | the refund re-issue fallback needs a queue the map's billing lacks (risk-001) |
  AC1-AC6 closed; 8 Razorpay pages re-read, every quote found; F6 recomputed (2.5/5/7.5 best, 5/10/15 worst; (b) one or two); AC14's 24 h holds for an instant eMandate debit; reserve fallback labelled the author's and does not claim to close risk-001; nothing lost; F6 check passes and catches each edit; 300 lines, INDEX exact, no TBD.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-05-payment-provider`'s round-1 FAIL (its Mediums and Lows).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0001-payment-provider.md` 273 -> 300 lines, INDEX row exact, no TBD; 14 Razorpay pages re-read 2026-12-25 (new E33 webhooks/UPI tokens, E34 eMandate). Reserve is the owner's (OQ2, F5 (a)/(b)) with Decision 4's fallback; RQ2, RQ6 withdrawn; module named `billing`. Beyond the ACs, for 0008 Decision 7: each retry now waits 24 h after its own notice, so F6 is recomputed (results by 2.5/5/7.5 days at best, 5/10/15 at worst; (b) one retry). For other cards: the map's Gaps line on the name is stale (`p4-01…m5`); `billing.mandates` should not treat UPI `cancellation_initiated` as done (E33); `risk-001` may use Decision 4's fallback.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. AC1-AC6: both card timings quoted (E22); reserve balance the owner's OQ2 with a re-issue fallback; why one ADR; RQ2/RQ6 withdrawn; test mode not benchmarked (E32); AC14 via delivery-gated debit (0008 D7); 36-72 h success-path; F6 check; module billing. Also: F6 recomputed with 24 h after each retry notice; webhook dedup by x-razorpay-event-id (E33); Razorpay refunds a same-order second payment.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; findings filed as `p4-05-payment-provider.m2-gathered` (map side on p4-01.m6).
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
