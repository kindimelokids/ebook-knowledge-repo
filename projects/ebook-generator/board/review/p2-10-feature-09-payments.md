---
id: p2-10-feature-09-payments
title: "Feature file 09: Pay per book, by pack or by monthly plan"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-f2b0a3e7
claimed_at: 2026-12-22T10:38:30+0530
branch: 
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p2-10-feature-09-payments — Feature file 09: Pay per book, by pack or by monthly plan

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-09-payments.md` holds the acceptance criteria for flow F9 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F9 in SPEC.md, and every requirement (R-id) and NFR that F9 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F9, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/payments-india.md` C4.1, C4.2, C6.1 | the research rows F9 cites; read the matching `verification-*.md` verdicts |
| `research/competitors.md` C3.2 | the research rows F9 cites; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

Owner asked 2026-12-22 (12 questions, three calls; one asked again because two of the day's answers disagreed).

| AC | Change | Checked by |
|---|---|---|
| 1 | `specs/features/feature-09-payments.md` (258 lines after the round-1 fixes, INDEX first) from `factory/templates/feature.md`: AC1–AC27 cover F9's three ways to pay (AC5–AC19), its success state with a receipt (AC5–AC7, AC13, AC25), both failure modes (AC20–AC26), R7, R8, R22, R37, R44 and C7; F9 names no NFR | Read F9 line by line against the Traceability table |
| 2 | Every AC is Given / when / then; AC20–AC23 and AC26 are error paths | Read each AC |
| 3 | Each AC traced to an R-id, C7, a `payments-india` claim (C4.1, C4.3–C4.5 CONFIRMED; C4.2 and C8.1 PARTIAL, cited in their weak form), an owner answer Q1–Q11, or an assumption A1–A10 stated as this file's; no TBD | Traceability table; `grep TBD` |
| 4 | No provider, library or schema named; SPEC.md, TRACEABILITY.md and specs/INDEX.md untouched; the gaps SPEC leaves are in the handoff log below for `p2-15` | `grep -i` for provider names; `git diff --stat` |

Pre-flight fix: the file used terms SPEC's glossary lacks (balance, allowance, billing country, mandate,
renewal, pending, active / ending / paused); they are now defined at the top of the file.

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, independent `reviewer-spec` agent, on a pinned copy at e040ed8

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | feature-09-payments.md:122-125 (with :118-121) | AC22 refunds the second payment when the first is only **pending**, not confirmed. Owner Q8 covers a second payment for the same thing; the "pending" part is the author's addition, not listed as an assumption. It clashes with F9 Success (SPEC.md:155) and AC5. AC21 does not say whether a user may pay again while a payment is pending | A UPI payment for an order hangs as pending; the user pays again by card, confirmed; AC22 refunds the card payment; the UPI payment then fails. The user paid twice, holds a refund and has no book |
| 2 | High | feature-09-payments.md:122 | AC22 does not define "the same thing" for a pack: the same purchase attempt or the same pack product | A user buys the same pack on Monday and on Friday; read literally, Friday's is refunded and its credits never added |
| 3 | High | feature-09-payments.md:80-81, 92-94, 106-107 (glossary :37) | C7 says every plan is a recurring payment under RBI's e-mandate rules (SPEC.md:231). The file narrows this to "a payment method issued in India" with no owner answer, assumption or cited claim; C4.6 is not cited and C4.1 covers "domestic or cross-border". More than one reasonable answer, not asked | A US user subscribes with a foreign card: SPEC C7 requires registration with extra authentication, AC10 requires none, and AC14's 24-hour notice never applies. One test suite cannot satisfy both |
| 4 | High | feature-09-payments.md:134-136 (with :126-127) | AC25 resumes a paused plan when the user pays, without the mandate registration with extra authentication that AC10 and AC18 require (C7); AC23 itself names "mandate withdrawn at the bank" as a cause of the pause | The user withdrew the mandate, then pays to resume; a new month starts with no mandate; the next renewal fails and the plan pauses again |
| 5 | Medium | feature-09-payments.md:131-133 | AC24 requires up to 3 automatic retries even when the mandate was withdrawn (AC23, A4) | A test expecting 3 retries after a withdrawn mandate cannot pass under C7 |
| 6 | Medium | feature-09-payments.md:105-107 | AC18 has no outcome for a failed re-registration when a cancel is undone | Unspecified whether the plan stays "ending" or becomes active with no mandate |
| 7 | Medium | feature-09-payments.md:84-85, 153 | A1's short-month rule moves the anchor day for good (31 Jan → 28 Feb → 28 Mar); keeping day 31, or 30-day cycles, are also reasonable: should have been asked | A subscriber from the 31st renews on the 28th from February on |
| 8 | Medium | feature-09-payments.md:34, 193 vs :73-74, :95-97 | The glossary's "Balance" makes every non-allowance credit (sign-up, admin-granted) one that "never expires"; R22 says this only of packs, and expiry is out of scope | One reader says sign-up credits never expire, another that it is undecided |
| 9 | Medium | feature-09-payments.md:92-94 | AC14's observable is the issuer's notification, which the app cannot see | A test-writer cannot write a failing test for it without asking |
| 10 | Medium | feature-09-payments.md:118-121 | AC21 has no end for a pending payment that never resolves | A purchase shows "pending" forever |
| 11 | Medium | feature-09-payments.md:57 | AC4 hands how long a shown price holds to F2 step 3, which says nothing about it, and the gap is not in the hand-off for p2-15 | The pay screen never refreshes a price, or at an arbitrary moment |
| 12 | Low | feature-09-payments.md:168, 180-181 | The "empty" state shows a balance of 0 though F1 gives sign-up credits (R15); the split balance display in "Out" has no criterion | A new user never sees the "empty" state; no test covers the split display |

Notes: Card AC1–AC4; the feature file against SPEC F9 and its touches on F1, F2, F3, F7, F10, F11, C7, Left to Phase 4, glossary; TRACEABILITY R7, R8, R22, R37, R40, R44, R48; KICKOFF §3, §6; template; payments-india C4.1–C4.6, C6.1, C8.1 with verdicts.
Passed: no TBD, no provider named; 244 lines, INDEX first; error paths; C4.2 and C8.1 cited as PARTIAL; Q1–Q11 match the card.
Not checked: p2-12's admin file for agreement with Q5 and Q7. Findings 3 and 4 both come from applying C7 unevenly.
```
**Fixes before round 2**

Findings 1 and 3 were choices: the owner had delegated open choices on 2026-12-22 (relayed by the coordinating
session), so the recommended option was taken and recorded as "owner-delegated 2026-12-22" (Q12, Q13).
Findings 2 and 4 have one real answer each, stated as assumptions A11 and A12.

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High | Yes: AC22 refunded a confirmed card payment because an earlier one was only pending | AC21: while pending, the user may pay again; the first payment confirmed applies. AC22: only a payment confirmed after another for the same purchase is refunded; the first confirmed never is (delegated Q12) | Replayed the reviewer's UPI-then-card case against AC21, AC22 |
| 2 High | Yes: "the same thing" read as the same pack product refunded a second pack | AC22 and A11: the same purchase is one order, one pack bought from one pay screen, or one plan month; a new pack purchase is new | Read AC7, AC22, A11 |
| 3 High | Yes: AC10, AC14, AC18 applied C7 only to methods issued in India, with no source | AC10, AC18: every plan's method is registered with extra authentication; AC14: the app tells every plan user at least 24 hours before each debit, the issuer's notice added for Indian methods; glossary "Mandate"; C4.6 cited in its vendor form (delegated Q13) | Read AC10, AC14, AC18, AC24 against SPEC C7 |
| 4 High | Yes: a paused plan resumed by paying had no mandate after a withdrawal | AC25 and A12: paying a paused plan registers the method with extra authentication, as at subscription | Replayed the withdrawn-mandate case through AC23, AC25 |

Findings 5 to 12 (Medium, Low) are filed as cards `p2-10-feature-09-payments.m1` to `.m8` in `board/todo/`.

- Round 2: 2026-12-22, a fresh independent `reviewer-spec` agent, on a pinned copy at e038e83

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | feature-09-payments.md:120-125 (with :116-119) | New defect from the round-1 fix for finding 1. AC21 lets the user pay again while a payment is pending, yet still says, with no exception, that when the pending payment "finally fails, AC20 applies and the user is told the same way": no order accepted, nothing added, "did not go through", try again. AC21:124-125 and AC22 say the first payment confirmed applies; when that is the other payment, the criteria contradict each other | A UPI payment is pending; the user pays by card, confirmed, order accepted; the UPI payment then fails. AC21 → AC20 says no order is accepted and tells the user to try again; a user who follows it pays a third time and is refunded under AC22 |
| 2 | High | feature-09-payments.md:123-125, :126-131, :81-84 (glossary :38) | New defect from fixes 1 and 3 together. A user may pay again for a pending plan month "with the same or another method"; AC10 registers a mandate for each subscription payment; AC22 refunds the payment confirmed second but says nothing of its mandate. The glossary says every plan has one mandate; AC14 debits "under the registered mandate"; AC17 cancels only "its mandate" | Subscribe by UPI (mandate, pending), then by card (second mandate, confirmed first); the UPI payment confirms and is refunded, its mandate still registered. At renewal no one can tell which mandate is debited; after a cancel (Q2) or deletion (R48) one mandate is still live |
| 3 | Medium | feature-09-payments.md:140-143 with :137-139 | AC25 registers a new method when a paused plan is paid, without saying the old mandate is replaced or that AC24's remaining retries stop | Paused day 0, paid with a new card day 1; the day-2 retry runs under the old mandate and, a different plan month under A11, is not refunded |
| 4 | Medium | feature-09-payments.md:241 | AC10's trace cites C4.6 as a source, though C4.6 (a vendor: the rules apply only to domestic cards) argues against AC10's all-methods rule; the real sources are delegated Q13 and C4.1 | A Phase 4 reader follows the trace and drops extra authentication for foreign cards |
| 5 | Low | feature-09-payments.md:93 | AC14's Given is "an active plan", but the retries it covers (AC24) run on a paused plan | A test for the notice before a retry has no matching Given |

Notes: Round-1 findings 2, 3 and 4 are fixed; finding 1's fix is in place but adds findings 1 and 2 above.
Passed: card AC1–AC4; F9 steps, success, both failure modes, R7, R8, R22, R37, R44, C7; no TBD; no provider named; C4.2 and C8.1 PARTIAL, C4.6 as a vendor's; no contradiction with KICKOFF §3/§6 or TRACEABILITY.
Not re-raised: round-1 findings 5–12 (cards m1–m8). Not verified: whether a provider can mandate foreign methods (Phase 4); p2-12's file.
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: wrote `specs/features/feature-09-payments.md`; released to review.

  **Owner answers for p2-15** (owner 2026-12-22; Q-numbers are the feature file's Open questions). Each is a gap
  SPEC.md leaves, to carry into SPEC.md F9 (and F11 where named) and TRACEABILITY.md:
  1. Q1 — The plan's allowance is spent before the credits that never expire.
  2. Q2 — A user may cancel the plan: no further debits, mandate cancelled; the allowance stays usable to the end
     of the paid month; nothing refunded.
  3. Q3 — A paused plan stays paused until paid or cancelled; when paid, a new month starts that day and the
     renewal date moves to it.
  4. Q4 — There is one monthly plan (F11's "plans" should read "the plan").
  5. Q5 — The user's billing country (India or not), picked once, sets rupees or dollars for every payment on the
     account; only the admin can change it (a new F11 power).
  6. Q6 — The admin sets every price in rupees and in dollars separately (also p2-12's answer).
  7. Q7 — The admin changing the plan's price or allowance: current subscribers keep their terms until they
     cancel; new subscribers get the new ones. First answered the other way here; asked again because it
     contradicted p2-12's answer, and the owner chose p2-12's.
  8. Q8 — A payment confirmed late shows as pending, is applied when confirmed, and the user is told by email
     and in the app; a second payment for the same thing is refunded in full.
  9. Q9 — Visitors see prices in both currencies; a signed-in user is asked the billing country the first time
     a price is shown to them.
  10. Q10 — A cancelled plan still running may have its cancellation undone before its end date, with no payment.
  11. Q11 — A failed renewal debit is retried once a day for up to 3 days; then the plan waits for the user.
  Also for p2-15's glossary: balance, allowance, billing country, mandate, renewal, pending, active / ending /
  paused (defined in the feature file).
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to review/ (round 1). AC1: F9 steps, success, both failure modes, R7/R8/R22/R37/R44/C7 in AC1-AC27; AC2: Given/when/then, error paths AC20-AC23, AC26; AC3: traceability table, owner Q1-Q11, assumptions A1-A10, no TBD; AC4: no provider named, SPEC untouched, gaps for p2-15 in handoff log
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to in-progress/. round 1 FAIL: fixing findings 1-4 (High)
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: round 1 FAIL (4 High); fixed, released to review for round 2.

  **Owner answers for p2-15, continued** (from the round-1 fixes):
  12. Q12 (delegated) — While a payment is pending, the user may pay again for the same purchase; the first
      payment confirmed applies, and any later one for that purchase is refunded in full. Weighed: (a) this;
      (b) block paying again while one is pending. Recommended (a): a payment stuck as pending would otherwise
      leave the user unable to buy, and refunding only the later confirmed payment never undoes the one that applied.
  13. Q13 (delegated) — Every plan, in either currency and with any method, is registered with extra
      authentication, and the app itself tells every plan user at least 24 hours before each debit, with how to
      cancel; a method issued in India also gets its issuer's notice (C7). Weighed: (a) this; (b) C7 only for
      methods issued in India, as a vendor reads RBI (`payments-india` C4.6); (c) registration for every method,
      but no notice from the app. Recommended (a): SPEC C7 calls every plan a recurring payment under these rules;
      (a) gives every subscriber the same protection, and the app's own notice is the one a test can observe.
      For SPEC C7: it should say the app's own 24-hour notice applies to every plan.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to review/ (round 2). round-1 Highs fixed: AC21/AC22 (Q12 delegated, A11), AC10/AC14/AC18/AC24 (Q13 delegated), AC25 (A12)

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| pending-payment-that-fails | `p2-10-feature-09-payments.f1-pending-payment-that-fails` |
| second-mandate | `p2-10-feature-09-payments.f2-second-mandate` |

See standards/review-loop.md#the-split.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: round 2 FAIL; split into 2 fix card(s). Remaining scope closed, not parked.
