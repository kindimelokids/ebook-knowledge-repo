---
id: p2-10-feature-09-payments.f2-second-mandate
title: "Feature 9: a second mandate from paying a plan month twice"
phase: 2
agent: spec-writer
status: in-progress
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

- [ ] AC1 — Given the case in the reproduction, when it is read against the changed file, then the defect
      is gone: whenever a plan month is paid twice, the file says which mandate the plan keeps and what happens to the other, so that a plan has exactly one live mandate and a cancel or account deletion leaves none. Any choice with more than one real answer is asked of the owner
      (`spec-interview`) or, while the owner's delegation stands, recorded as "owner-delegated <date>", and
      listed on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.
- [ ] AC2 — The **class** is addressed, not only this instance: every path that registers a mandate (AC10, AC18, AC25, and paying a paused plan while a retry is due, round-2 finding 3) is checked for leaving a second mandate, and what was found is stated.
- [ ] AC3 — A regression check fails without the fix: a Given / when / then for the reproduction's case exists, and reading the old AC10, AC21, AC22 for it leaves two live mandates.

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

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p2-10-feature-09-payments`
- Round 2: pending — fresh

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: created by split.sh from p2-10-feature-09-payments round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-f2b0a3e7: claimed.
