---
id: p2-02-feature-01-accounts
title: "Feature file 01: Sign up, sign in, and delete the account"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-44c3ef05
claimed_at: 2026-12-22T10:36:15+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-02-feature-01-accounts — Feature file 01: Sign up, sign in, and delete the account

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-01-accounts.md` holds the acceptance criteria for flow F1 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F1 in SPEC.md, and every requirement (R-id) and NFR that F1 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.
- [x] AC5 (from `p2-19` review, finding 9, Low) — The feature file settles: Nothing for a renewal debit already announced (C7) when the account is deleted. Ask the owner if it is a choice. Record the answer for `p2-15` to carry into SPEC.md.
- [x] AC6 (from `p2-19` round 2, finding 1, Medium) — The feature file settles: what happens to credits that
      return after the deletion request, from a running order or fix that fails (F3, F10, R44); the user must see
      them before they are forfeited, or the owner decides otherwise. Ask the owner; record for `p2-15`.
- [x] AC7 (from `p2-19` round 2, finding 2, Medium) — The feature file settles: what the user may do between
      confirming deletion and the deletion (sign in, order, buy, fix, rewrite), and that a rewrite or check with
      AI running at the request ends by F7's rules (N4). Ask the owner; record for `p2-15`.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-01-accounts.md` (226 lines) from `factory/templates/feature.md`: F1's steps 1–3 (AC2, AC3, AC8, AC9), success (AC11), failure modes (AC12–AC16, AC18–AC30), R14, R15, R26, R48 and N4 (AC24) | Traceability table, one row per AC |
| AC2 | 30 Given/when/then criteria; error paths AC12, AC13, AC15, AC16, AC29 | reading each AC |
| AC3 | Every AC traced to an R-id, SPEC flow, C7, N4, or an owner answer Q1–Q12 (2026-12-22/23); 5 points with one real answer marked "assumption" (AC4, AC10, AC24, AC27, AC29); no TBD | `grep -niE 'TBD\|to be decided'` empty |
| AC4 | No library, service or schema named; SPEC.md, INDEX.md, TRACEABILITY.md untouched; the 12 answers listed below for `p2-15` | `git diff --stat` |
| AC5 | AC22: an announced debit is not taken; taken anyway → refunded in full at once (Q1) | feature file AC22 |
| AC6 | AC19 + AC26: the deletion screen says up front that credits returned by running work are given up; money refunds still issued (Q3) | feature file AC19, AC26 |
| AC7 | AC24 + AC25 + AC27: read-only between confirmation and deletion (sign in, watch, download, cancel; nothing new); a running rewrite or check ends by F7 within 30 min (N4) (Q4) | feature file AC24, AC25, AC27 |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F1, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23, 2 items fixed (AC3 credit timing for verified sign-ups; a stray R44 in AC26's trace).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 added from `p2-19`'s review (finding 9), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC6 and AC7 added from `p2-19` round 2.
- 2026-12-22 s-Prashants-MacBook-Pro-44c3ef05: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-44c3ef05: feature file written; 12 owner questions asked and answered.

### Owner answers for p2-15

To carry into SPEC.md F1 and TRACEABILITY.md (as new R-ids or extensions of R14, R26, R48):

| # | Question | Answer | Date | Feature AC |
|---|---|---|---|---|
| Q1 | Renewal debit already announced (C7) at deletion | Not taken; if taken anyway, refunded in full at once, no action from the user | owner 2026-12-22 | AC22 |
| Q2 | This month's plan fee at deletion | Not refunded; remaining allowance shown with the unspent credits and given up | owner 2026-12-22 | AC19, AC21 |
| Q3 | Credits returned after the request by running work that fails | Deletion screen says so up front; they are given up; per-book money refunds still issued | owner 2026-12-22 | AC19, AC26 |
| Q4 | Between confirmation and deletion | Read-only: sign in, watch running work, download, cancel the deletion; no order, purchase, fix, rewrite or check | owner 2026-12-22 | AC25, AC27 |
| Q5 | Same email by different methods | One account per verified email (Google, email link, email and password); a phone-code account is its own | owner 2026-12-22 | AC9 |
| Q6 | Email-and-password sign-up | Verified by link first: no sign-in and no sign-up credits until opened | owner 2026-12-22 | AC6, AC7 |
| Q7 | Lifetimes and limits | Phone code 10 min, email sign-in, verification and reset links 1 hour, each single use; 5 wrong passwords or codes in a row pause that method 15 min with reset offered; passwords 8+ characters | owner 2026-12-22 | AC5–AC8, AC13–AC15 |
| Q8 | Phone codes | Any country | owner 2026-12-22 | AC8 |
| Q9 | Identity before deletion | Sign in again if the last sign-in was over 10 minutes ago | owner 2026-12-22 | AC18 |
| Q10 | Deletion done | Final email (SMS for phone-only) in the user's language; then the address or number is not kept | owner 2026-12-22 | AC28 |
| Q11 | Screen language before picking | Browser's language if one of the nine, else English; picker on the screen | owner 2026-12-22 | AC2 |
| Q12 | Notices for a phone-only account | SMS instead of email, besides in-app (touches F3's R17 notices) | owner 2026-12-23 | AC17 |

Assumptions stated in the feature file (one real answer each, not the owner's): AC4 no retroactive sign-up credits;
AC10 a password sign-up for an existing address offers sign-in or reset; AC24 a free preview being made is stopped;
AC27 a cancelled deletion leaves the plan cancelled; AC29 a re-sign-up after deletion is a new account with sign-up credits.
- 2026-12-23 s-Prashants-MacBook-Pro-44c3ef05: released to review/ (round 1). AC1-4: feature-01-accounts.md 226 lines, 30 Given/when/then ACs, traceability per AC, no TBD, SPEC untouched; AC5: AC22; AC6: AC19+AC26; AC7: AC24/25/27; owner answers Q1-Q12 on card
