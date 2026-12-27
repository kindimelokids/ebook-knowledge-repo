---
id: p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel
title: "Feature 9: a paused plan's payment confirmed after the plan was cancelled"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: p2-10-feature-09-payments.f2-second-mandate
depth: 2
source: review of p2-10-feature-09-payments.f2-second-mandate round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-f2b0a3e7
claimed_at: 2026-12-22T12:36:57+0530
branch: 
review_round: 1
review_lines: 1
---

# p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel — fix surviving finding: payment-after-cancel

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

Paste the reviewer's row and its concrete failure from `p2-10-feature-09-payments.f2-second-mandate`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | projects/ebook-generator/specs/features/feature-09-payments.md:113-122 (AC28), :163-165 (AC26), :158-162 (AC25), glossary :38 | The card's class is every path that registers a mandate, on every outcome of its payment. One outcome of AC25's path is still not handled: the user's payment is confirmed after the paused plan it was for has been cancelled. AC26 and AC28 say a cancel cancels every mandate and leaves none live. But AC28's second branch makes the mandate of the "first payment confirmed for that purchase" the plan's kept mandate, which AC28 itself calls the plan's one live mandate. AC25 then starts a new month with the full allowance. Nothing limits either rule to a plan that has not been cancelled, so AC28 contradicts itself and the card's AC1 ("a cancel … leaves none") is broken. | The plan is paused and holds M0, and its retries are over. The user taps "pay now" and pays by UPI, which registers M3; the payment shows pending (AC21). The user then cancels the paused plan (AC26): the plan ends at once, nothing is refunded, and M0 and M3 are cancelled. The UPI payment is then confirmed. By AC28 branch 2, M3 becomes the plan's kept, live mandate. By AC25, a new month starts on the cancelled plan. A test-writer cannot tell which result is right: M3 live and renewals resumed on a plan the user cancelled, or no mandate and the user charged for a plan that has ended, with no refund rule for that payment. Both outcomes lose money or break "a cancel leaves none". |

## Reproduction

```text
1. Read specs/features/feature-09-payments.md AC21, AC25, AC26, AC28 and the glossary's "Mandate".
2. Case: a paused plan holds mandate M0, its retries over. The user pays it ("pay now") by a method whose
   mandate M3 is registered; the payment is pending (AC21). The user cancels the paused plan (AC26): it ends
   at once, M0 and M3 are cancelled. Then the pending payment is confirmed.
3. Apply AC28's "first payment confirmed for that purchase" branch and AC25's "a new month starts".
```

Observed 2026-12-22: AC28 makes M3 the plan's kept, live mandate and AC25 starts a new month on a plan the user cancelled, while AC26 and AC28 say the cancel left no mandate; nothing says whether the late payment is refunded.

## Acceptance criteria

- [x] AC1 — Given the case in the reproduction, when it is read against the changed file, then the defect
      is gone: a payment for a plan that has ended (cancelled, or its account deleted) does not revive it or its
      mandate, and the file says what happens to that payment and its mandate. Any choice with more than one real
      answer is asked of the owner (`spec-interview`) or, while the owner's delegation stands, recorded as
      "owner-delegated <date>", and listed on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are
      not edited here.
- [x] AC2 — The **class** is addressed, not only this instance: every payment for a plan that can be confirmed
      after the plan's state changed (a subscription attempt, undo cancel, paying a paused plan, a retry, a
      renewal) is checked against a plan that has ended meanwhile, and what was found is stated.
- [x] AC3 — A regression check fails without the fix: a Given / when / then for the reproduction's case exists, and reading the old AC25, AC26, AC28 (afeadf4) for it gives a live mandate on a cancelled plan.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` (F9, C7, F1 for R48) | what it must agree with |
| `projects/ebook-generator/board/done/p2-10-feature-09-payments.f2-second-mandate.md` | the round-1 and round-2 verdicts, Q15 |
| `projects/ebook-generator/board/done/p2-10-feature-09-payments.f2-second-mandate.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 2 items fixed.

## Review

**What changed, per criterion** (`specs/features/feature-09-payments.md`, 293 lines)

| AC | Change | Checked by |
|---|---|---|
| 1 | New AC29: a plan payment started before the user cancelled the plan or deleted the account, and confirmed after, revives or extends nothing (no month, no allowance, renewal date unchanged); its mandate is cancelled at once and the payment refunded in full at once, the user told with the bank's time (delegated Q16). AC28's "becomes the kept mandate" branch now holds only for a plan not cancelled meanwhile (else AC29); AC25's new month only while the plan is not cancelled | Replayed the finding's case (paused, M0; pay-now by UPI, M3 pending; cancel; UPI confirmed): M3 cancelled, refunded, no month; AC26 and AC28 leave no mandate |
| 2 | Class: every plan payment that can be confirmed after the plan's state changed. Subscription's first payment: only an account deletion can come first, covered by AC29. Undo cancel (AC18): takes no payment, nothing to check. Paying a paused plan (AC25), a retry (AC24), a renewal pending when an active plan is cancelled (AC17): all in AC29's Given; an ending plan keeps its paid month (AC17) | Read AC10, AC14, AC17, AC18, AC24–AC26, AC28, AC29 |
| 3 | Regression: AC29 is a Given / when / then for the case; read with the old AC25, AC26, AC28 (afeadf4), the same case makes M3 the live kept mandate and starts a month on a cancelled plan | Diff against afeadf4 |

Pre-flight fixes: AC25's condition first sat on "that payment is taken", which would skip extra authentication;
moved onto the sentence that starts the month. AC29 first said "after the cancellation" and "in the app" for a
deleted account; now "cancellation or deletion", and the app only while the account exists.

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, an independent `reviewer-spec` agent, on a pinned copy at d35fd6d

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/specs/features/feature-09-payments.md:115-117 (AC28 branch 2), :81-84 (AC10) | AC28 sends a payment to AC29 only when "the plan has not been cancelled meanwhile". Account deletion is not in that condition, but card AC1 names it ("cancelled, or its account deleted"). AC10's "the plan is active" has no pointer to AC29 either. | The user subscribes by UPI (M1 pending), deletes the account, and then the UPI payment is confirmed. Read literally, no plan was cancelled, so AC28 branch 2 makes M1 the kept mandate and AC10 makes the plan active. AC29 instead refunds the payment and cancels M1. AC29 names this exact case (the subscription's first payment, then deletion), so a reader can still find the answer. That is why this is Medium, not High. |
| 2 | Medium | :144-151 (AC21) | AC21's general rule has no pointer to AC29: when the first payment for a purchase is confirmed, "the credits or allowance added … with the receipt". AC25 and AC28 got an "(else AC29)" pointer; AC21 and AC6 did not. | The reproduction's own case: the paused plan's pay-now is pending (AC21), the user cancels, then the payment is confirmed. Read literally, AC21 adds the allowance and sends a receipt, while AC29 adds nothing and refunds. AC29 is the specific error-path rule, so it decides. The cross-references are uneven and will confuse the next reader. |
| 3 | Medium | :107-109 (AC18), :118-119 (AC28 "registered with no payment … becomes the kept mandate when it is registered") | The card's AC2 row dismisses undo cancel with "takes no payment, nothing to check". But AC18's re-registration can also finish after the plan has ended. AC28 then makes that mandate kept with no condition. | The user taps "undo cancel" on the last day, or just before deleting the account. A UPI mandate registration completes after the end date or after the deletion. Read literally, AC28 keeps it live on a plan that has ended. The file never defines a "pending registration", and this is close to `.m2`, so it is Medium. |

Notes: Scope was card AC1–AC3, AC6, AC10, AC13, AC14, AC17–AC18, AC20–AC26, AC28–AC29, the glossary, A6, Q15–Q16, the trace rows, SPEC F1/F9/C7, and KICKOFF §3/§6. The finding's own case is fixed. AC29 refunds the late UPI payment, cancels M3 and starts no month. AC25 and AC28 now point to AC29 for a cancelled plan, so AC26 and AC28 leave no mandate. Card AC2's class (subscription, paying a paused plan, retry, renewal) is covered by AC29's Given. Q16 is delegated properly and traced. There is no TBD, and SPEC.md and TRACEABILITY.md are untouched. I had no shell, so I did not run the afeadf4 diff. AC3's old-text result is taken from the parent's round-2 finding text. Rows 1–2 are uneven cross-references: AC29 answers both cases explicitly. If the orchestrator reads AC28's cancel-only condition as the original self-contradiction coming back for deletion, row 1 is the one to reconsider.
```
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: created by split.sh from p2-10-feature-09-payments.f2-second-mandate round 2 (depth 2).
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: fixed; released to review.

  **Owner answers for p2-15:**
  16. Q16 (delegated) — A plan payment still pending when the user cancels the plan or deletes the account, and
      confirmed after, is refunded in full at once and its mandate cancelled; it revives or extends nothing.
      Weighed: (a) this; (b) apply it, undoing the cancellation (the plan resumes or renews); (c) keep the money as
      credits. Recommended (a): the cancellation is the user's later and clearer act; (b) charges for a plan the
      user ended, and (c) turns money into credits the user did not ask for, which a deleted account cannot use.

  **For p2-15 and feature-01 (not edited here):** account deletion with a plan payment still pending: AC29
  refunds it and cancels its mandate; F1 and R48 should say so, and how a deleted user is told (by email).
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to review/ (round 1). AC1: AC29 refund and cancel mandate (Q16 delegated), AC25/AC28 limited; AC2: every late plan payment checked; AC3: old wording revives the plan
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: round 1 PASS; its three Mediums filed as `p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel.m1` to `.m3`.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to done/. round 1 PASS
