---
id: p2-10-feature-09-payments.f2-second-mandate
title: "Feature 9: a second mandate from paying a plan month twice"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: p2-10-feature-09-payments
depth: 1
source: review of p2-10-feature-09-payments round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-f2b0a3e7
claimed_at: 2026-12-22T12:06:38+0530
branch: 
review_round: 2
review_lines: 1
---

# p2-10-feature-09-payments.f2-second-mandate — fix surviving finding: second-mandate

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

Paste the reviewer's row and its concrete failure from `p2-10-feature-09-payments`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 2 | High | projects/ebook-generator/specs/features/feature-09-payments.md:123-125, :126-131, :81-84 (glossary :38) | New defect from fixes 1 and 3 together. AC21 lets the user pay again for a pending purchase "with the same or another method", and A11 counts one plan month as one purchase. AC10 registers a mandate for each subscription payment before it is taken. AC22 refunds the payment confirmed second, but nothing says what happens to that payment's mandate. The glossary says every plan has one mandate. AC14 debits "under the registered mandate", and AC17 cancels only "its mandate". | A user subscribes with UPI (mandate registered, first payment pending), then subscribes again by card (second mandate registered, confirmed first). The UPI payment confirms later and is refunded under AC22, but its mandate stays registered. At renewal a test-writer cannot tell which mandate is debited. After the user cancels (Q2) or deletes the account (R48), one mandate is still live at their bank, which breaks "mandate cancelled". |

## Reproduction

```text
1. Read specs/features/feature-09-payments.md AC10 (lines 81-84), AC21 (lines 123-125), AC22 (lines 126-131),
   AC14, AC17 and the glossary's "Mandate" (line 38).
2. Case: a user subscribes with one method (mandate registered, payment pending), then subscribes again
   with another (second mandate registered, confirmed first); the first payment then confirms and is refunded (AC22).
3. Ask: which mandate does AC14 debit at renewal, and which does AC17 (or account deletion, R48) cancel?
```

Observed 2026-12-22: Nothing says what happens to the refunded payment's mandate; the plan holds two mandates although the glossary says it has one, and one can stay live after a cancel or a deletion.

## Acceptance criteria

- [ ] AC1 — (broken by round 2 finding 1: `p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel`) Given the case in the reproduction, when it is read against the changed file, then the defect
      is gone: whenever a plan month is paid twice, the file says which mandate the plan keeps and what happens to the other, so that a plan has exactly one live mandate and a cancel or account deletion leaves none. Any choice with more than one real answer is asked of the owner
      (`spec-interview`) or, while the owner's delegation stands, recorded as "owner-delegated <date>", and
      listed on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.
- [x] AC2 — The **class** is addressed, not only this instance: every path that registers a mandate (AC10, AC18, AC25, and paying a paused plan while a retry is due, round-2 finding 3) is checked for leaving a second mandate, and what was found is stated.
- [x] AC3 — A regression check fails without the fix: a Given / when / then for the reproduction's case exists, and reading the old AC10, AC21, AC22 for it leaves two live mandates.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/specs/features/feature-09-payments.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` (F9, C7, F1 for R48) | what it must agree with |
| `projects/ebook-generator/research/payments-india.md` C4.1–C4.6, with `verification-payments-india.md` | the mandate rules |
| `projects/ebook-generator/board/done/p2-10-feature-09-payments.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed.

## Review

**What changed, per criterion** (`specs/features/feature-09-payments.md`, 279 lines)

| AC | Change | Checked by |
|---|---|---|
| 1 | New AC28: when more than one payment registers a mandate for a plan, the plan keeps only the mandate of the payment that applied; every other is cancelled at once (its payment ended unconfirmed, was refunded as a later payment, or was replaced); renewals are debited only under the kept one; a cancel or deletion leaves none (delegated Q15). AC17 cancels every mandate registered for the plan. Glossary "Mandate": one live mandate | Replayed the finding's case (UPI subscription pending, card subscription confirmed first, UPI confirmed and refunded): the UPI mandate is cancelled with the refund; AC14 debits the card mandate; AC17 leaves none |
| 2 | Class: every path that registers a mandate. AC10 (subscribe) and a plan month paid twice: AC28. AC18 (undo cancel): the old mandate was already cancelled by AC17, so one is registered; nothing found. AC25 (paying a paused plan): the new mandate replaces the earlier one, which is cancelled (AC28), and AC24 tries no retry after the user's own payment resumes the plan (A13). This settles the mandate half of parent round-2 finding 3 (`.m9`); a retry already in flight as the user pays is left to `.m9` | Read AC10, AC17, AC18, AC24, AC25, AC28 |
| 3 | Regression: AC28 is a Given / when / then for the case; read with the old AC10, AC21, AC22 (e038e83), the same case leaves two live mandates and no rule for which AC14 debits | Diff against e038e83 |

Pre-flight fix: AC24's new clause first read "once the user's payment resumes the plan … no more are tried and
the plan resumes", which made the user's payment also resume the plan through AC24; split into two clauses.

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, an independent `reviewer-spec` agent, on a pinned copy at ef12546

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-09-payments.md:113-119 (AC28), :155-157 (AC25), :160-162 (AC26), :123-126 (AC20) | Card AC2's class (every path that registers a mandate) was checked only on its success path. AC28's whole outcome sits under "when a payment for it applies", so AC28 does nothing when no payment applies. "A cancel" in AC28 means only AC17, whose Given is an active plan. AC10 and AC25 register the mandate before the payment is taken. AC20 says nothing about a mandate whose payment then fails. The card's AC2 row says of AC25 only "the new mandate replaces the earlier one", which covers only a payment that succeeds. | The plan is paused and holds mandate M0. The user taps "pay now" with a new card. M3 is registered with extra authentication, and then the card is declined (AC20). No payment applies, so AC28 never takes effect. The plan now has two live mandates, although the glossary (:38) says it keeps one. The user then cancels the paused plan (AC26): nothing in the file cancels M0 or M3, so both stay live at the bank. This breaks card AC1 ("a plan has exactly one live mandate and a cancel or account deletion leaves none") and AC28's own claim that a cancel leaves none. The same gap at subscription: a UPI try is declined, then a card try is declined, and the user gives up. Two mandates stay live and there is no plan to cancel. |

Notes: Scope: AC1–AC3 of the card; AC10, AC14, AC17, AC18, AC20–AC26 and AC28, glossary, A13, Q15, and trace rows; SPEC F1/R48, C7; payments-india C4.1–C4.6. The finding's own case is fixed: AC28 cancels the UPI mandate with the refund, AC14 debits only the card mandate, and AC17 leaves none. AC3's Given/When/Then exists. A13 has one real answer. Q15 is properly delegated.
Medium, not filed as rows: (a) read literally, AC28 also fires on a later renewal or an AC24 retry. Neither registered a mandate, so "keeps only the mandate registered with the payment that applied" would keep none. (b) While the other payment is still pending, its mandate stays live after the first payment applies, so the plan briefly holds two live mandates, contrary to the glossary.
AC26's cancel of a paused plan not cancelling M0 was already a gap before this change. The new part is the second mandate from AC25.
Could not run git diff (no shell). I reviewed the file as it is now, against the parent's round-2 text.
```
**Fixes before round 2**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High | Yes: a paused plan holding M0, paid with a new card whose mandate M3 is registered and then declined, kept M0 and M3 live; cancelling it (AC26) cancelled neither; two declined subscription tries left two mandates and no plan | AC28 now covers every outcome of the payment a mandate was registered with: ends unconfirmed, cancelled at once; first confirmed, becomes the kept mandate and replaces any earlier one; confirmed later, refunded and cancelled; registered with no payment (AC18), kept at once. Renewals and retries register none and use the kept one. Cancelling (AC17, AC26), a subscription attempt that ends unpaid, or deletion leaves no mandate live. AC26 now cancels every mandate. Glossary and Q15 say the same. The reviewer's two Medium notes (AC28 firing on a renewal; a pending payment's mandate briefly live) are answered by the same rewrite: AC28 is about the payment a mandate was registered with, and the glossary says another mandate lives only until its payment ends | Replayed: M0 + M3 declined (M3 cancelled, M0 kept; cancel leaves none); UPI then card subscription both declined (both cancelled); the parent's case (UPI refunded, its mandate cancelled) |

- Round 2: 2026-12-22, a fresh independent `reviewer-spec` agent, on a pinned copy at afeadf4

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-09-payments.md:113-122 (AC28), :163-165 (AC26), :158-162 (AC25), glossary :38 | The card's class is every path that registers a mandate, on every outcome of its payment. One outcome of AC25's path is still not handled: the user's payment is confirmed after the paused plan it was for has been cancelled. AC26 and AC28 say a cancel cancels every mandate and leaves none live. But AC28's second branch makes the mandate of the "first payment confirmed for that purchase" the plan's kept mandate, which AC28 itself calls the plan's one live mandate. AC25 then starts a new month with the full allowance. Nothing limits either rule to a plan that has not been cancelled, so AC28 contradicts itself and the card's AC1 ("a cancel … leaves none") is broken. | The plan is paused and holds M0, and its retries are over. The user taps "pay now" and pays by UPI, which registers M3; the payment shows pending (AC21). The user then cancels the paused plan (AC26): the plan ends at once, nothing is refunded, and M0 and M3 are cancelled. The UPI payment is then confirmed. By AC28 branch 2, M3 becomes the plan's kept, live mandate. By AC25, a new month starts on the cancelled plan. A test-writer cannot tell which result is right: M3 live and renewals resumed on a plan the user cancelled, or no mandate and the user charged for a plan that has ended, with no refund rule for that payment. Both outcomes lose money or break "a cancel leaves none". |

Notes: I reviewed card AC1–AC3, round-1 finding 1, AC10, AC14, AC17, AC18, AC20–AC26, AC28, the glossary, Q15, A12, A13, the trace rows, SPEC C7 and F1/R48, and the m-card titles. I had no shell, so I could not run git diff; I graded the current text.
The parent's finding is fixed: the refunded UPI payment's mandate is cancelled, AC14 debits only the kept mandate, and AC17 leaves no mandate. Round-1 finding 1 is fixed too: a declined M3 is cancelled, M0 is kept, AC26 cancels every mandate, and two declined subscription attempts leave no mandate live. AC3's Given/When/Then exists (AC28). Q15 is delegated correctly. A13 has one real answer.
The same race already existed before this change (AC25 resuming a plan that AC26 had ended). What is new is AC28's claim that it covers every outcome, which now contradicts its own cancel clause. The same late confirmation after account deletion belongs to feature-01/p2-15 under the card's hand-off note, so it is not raised here.
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: created by split.sh from p2-10-feature-09-payments round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: fixed; released to review.

  **Owner answers for p2-15:**
  15. Q15 (delegated) — When a plan ends up with more than one mandate (a plan month paid twice while one payment
      was pending, or a paused plan paid with a new registration), it keeps only the mandate registered with the
      payment that applied; every other is cancelled at once. Weighed: (a) this; (b) keep the most recently
      registered mandate; (c) keep all and debit the first registered. Recommended (a): the payment that applied
      shows that method works, and a single mandate keeps renewals (AC14), cancelling (AC17) and deletion (R48)
      unambiguous; (b) may keep the mandate of a payment that failed, (c) leaves live mandates the user cannot see.
      Widened after round 1: a mandate whose payment ends unconfirmed or is refunded is cancelled at once, so no
      failed or abandoned attempt leaves a live mandate.
  Assumption stated in the file (not the owner's): A13, no retry after the user's own payment resumes a paused plan.

  **For p2-15 and feature-01 (not edited here):** SPEC F1 and R48 say account deletion cancels "an active plan and
  its mandate"; with AC28 it must cancel every mandate registered for the plan, including one whose payment is
  still pending at deletion.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to review/ (round 1). AC1: AC28 one live mandate (Q15 delegated), AC17; AC2: AC10, AC18, AC24/AC25 (A13) checked; AC3: old wording leaves two mandates
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to in-progress/. round 1 FAIL: fixing finding 1 (High)
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: round 1 FAIL (1 High); fixed (AC28 covers every outcome, AC26); released to review for round 2.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to review/ (round 2). round-1 High fixed: AC28 every outcome, AC26 cancels every mandate, glossary, Q15

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| payment-after-cancel | `p2-10-feature-09-payments.f2-second-mandate.f1-payment-after-cancel` |

See standards/review-loop.md#the-split.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: fix card filled in; round 2 had no Medium or Low rows. Owner answer Q15 (delegated) above stands for p2-15, as does the feature-01 note.
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: released to done/. round 2 split into 1 fix card(s)
