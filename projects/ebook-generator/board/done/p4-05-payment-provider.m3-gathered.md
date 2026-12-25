---
id: p4-05-payment-provider.m3-gathered
title: "Payment ADR: eMandate PDN evidence, delivery-lag slack, F6 check"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0001-payment-provider.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-05-payment-provider.m2-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T12:53:49+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-05-payment-provider.m3-gathered — Payment ADR: eMandate PDN evidence, delivery-lag slack, F6 check

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-05-payment-provider.m2-gathered` round 1 (quoted on its done card). Lows only; gates nothing.

## Acceptance criteria

- [x] AC1 — Findings 1-2 of `p4-05-payment-provider.m2-gathered`'s round 1 are closed: E34 and the AC14 row quote E32's method-neutral pre-debit paragraph and say it may cover eMandate (RQ7 (g) stays the question); F6 states how often a delivery lag over 1 h takes the late path, or widens the slack, labelled the author's.
- [x] AC2 — The F6 check fails when (a)'s on-time worst case is deleted even though the late-notice figure stays; ≤300 lines; INDEX exact.

  The F6 check, replacing the one on `p4-05-payment-provider.m1-round-1-mediums`; run with `bash -s <adr> <<'EOF'`:
  ```sh
  f="$1"; row=$(grep '^| F6 |' "$f"); fail=0
  gap=$(printf '%s' "$row" | awk -F' \\| ' '{print $2}'); opt=$(printf '%s' "$row" | awk -F' \\| ' '{print $4}')
  a=$(printf '%s' "$opt" | sed -n 's/.*(a)\(.*\); (b).*/\1/p'); b=$(printf '%s' "$opt" | sed -n 's/.*(b)\(.*\); (c).*/\1/p')
  no() { echo "FAIL: $1"; fail=1; }
  printf '%s' "$gap" | grep -q "status takes 36 to 72 hours" || no "1 status sentence gone"
  printf '%s' "$a" | grep -Eq "[0-9.]+ days at worst with each notice on time" || no "2 option (a) has no on-time worst case"
  printf '%s' "$a" | grep -Eq "[0-9.]+ days at worst if all three are late" || no "2 option (a) has no late-notice worst case"
  printf '%s' "$b" | grep -Eq "[0-9.]+ days at worst" || no "2 option (b) has no worst case"
  printf '%s' "$row" | grep -Eq "fails 36 hours after|1\.5, 3 and 4\.5|4, 8 and 12|raised at 0|36 hours apart|2\.5, 5\.1 and 7\.6|raised at 25 hours|about 5, 10 and 15" && no "3 old gap text or arithmetic is back"
  printf '%s' "$opt" | grep -Eiq "once a day|daily|every [0-9]+ hours|[0-9]+ hours apart|a day apart|(two|2|three|3) retries in|retries? in [0-9]+ days" && no "4 a fixed spacing promised"
  [ "$fail" = 0 ] && echo PASS; exit "$fail"
  ```
  Run 2026-12-25 on copies: the ADR as left by this card PASS. (a)'s on-time worst case ("about 5.6, 11.2 and 16.8
  days at worst with each notice on time ...") deleted with the 33-day figure kept: FAIL 2 (the m1 check PASSed that
  edit). Late-notice worst deleted: FAIL 2; (b)'s worst deleted: FAIL 2; status sentence deleted: FAIL 1; m2's "about
  5, 10 and 15" put back: FAIL 3; (a) as "retry once a day, three times": FAIL 4.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-05-payment-provider.m2-gathered.md` | the findings |
| `projects/ebook-generator/adr/0001-payment-provider.md` | the ADR |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | Decision 7 |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card; module-map, schema, cost-model and prototype items n/a: none produced, no prototype) on 2026-12-25, 2 items fixed (E35 had landed before E34; F6 (b)'s "two if RQ7 (f)" no longer held at 38 h and was replaced by why no second retry fits).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 1 Medium), reviewer-architecture, 2026-12-25, pinned 935f184
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | 0001:82 (F6); :300 | "an email notice is on time or Dropped, never late" overstates E35: SES's 14 h runs from SES accepting the message, while D counts from the send call; a refused-and-retried submission (0008 Decision 6) or a call lag eats the zero margin, so a Delivery can land after D-24h and the retry slips about 5.4 days; which event SES emits at the limit is unsourced |
  PDN quote re-fetched and exact; RQ7 (g) stays a question; SES 14 h default and maximum confirmed (console page and API_DeliveryOptions 50400 s); F6 recomputed (3.1/6.2/9.3; 5.6/11.2/16.8; 11/22/33; (b) one retry at 38 h); 0008 F4 and HANDOFF wording hold; F6 check PASS, fails on both deletions; no fact lost; 300 lines, INDEX exact.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-05-payment-provider.m2-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0001-payment-provider.md` stays 300 lines (two paragraphs rewrapped, no fact cut), INDEX exact, no TBD. E34 and the AC14 row quote E32's method-neutral PDN paragraph, which may cover eMandate (RQ7 (g) still asks). F6's slack widened to 14 h (author's choice), SES's default and longest email retry window (new E35, read 2026-12-25), so an email notice is on time or Dropped; a phone-only text's lag is unbounded and `UNVERIFIED`. F6 recomputed: (a) about 3.1/6.2/9.3 d best, 5.6/11.2/16.8 d worst on time, 11/22/33 d if all late; (b) one retry at 38 h, none if its notice is late. New Revisit trigger on text lag or SES's limit. F6 check strengthened (on this card). 0001 had no 0008 E-number links; its F6 now links 0008's F4 in `0008-findings-and-evidence.md`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. E32's method-neutral PDN quoted in E34 and the AC14 row; slack widened to 14 h = SES maximum delivery time (author's; E35), retry debit at 38 h; F6 recomputed; text lag UNVERIFIED; F6 check strengthened.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS; the Medium filed as `p4-05-payment-provider.m4-gathered`.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
