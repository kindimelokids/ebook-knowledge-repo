---
id: p2-02-feature-01-accounts
title: "Feature file 01: Sign up, sign in, and delete the account"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-44c3ef05
claimed_at: 2026-12-22T10:36:15+0530
branch: 
created: 2026-12-22
review_round: 2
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
| AC1 | `specs/features/feature-01-accounts.md` (246 lines after round-1 fixes) from `factory/templates/feature.md`: F1's steps 1–3 (AC2, AC3, AC8, AC9), success (AC11), failure modes (AC12–AC16, AC18–AC30), R14, R15, R26, R48 and N4 (AC24) | Traceability table, one row per AC |
| AC2 | 31 Given/when/then criteria; error paths AC12, AC13, AC15, AC16, AC29, AC31 | reading each AC |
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
- Round 1: FAIL (3 High), reviewer-spec on pinned copy of f913d9f

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | feature-01-accounts.md:151 (with :55-58, :63-66) | Edge case "pending email-and-password sign-up, then Google with the same address → one account" does not say what happens to the pending sign-up's password; AC6 makes it usable when its link is opened, AC9 says email and password then reaches the same account; Q5 says "verified" email, but the pending password was never verified by the address owner | A signs up with V's address and A's password; V signs in with Google (merged, AC9); V opens the still-valid verify email (AC6); A's password now opens V's account |
| 2 | High | feature-01-accounts.md:108-110 vs :111-112, :128-130 | AC22 refunds an announced debit "taken anyway" and tells the user the bank time; AC23 deletes at once when nothing runs; AC28 keeps no address after the final message — the user cannot be told | Notice at T-24h, deletion at T-10h with nothing running, address dropped; issuer debits at T; nobody can be told; AC22 and AC28 tests cannot both pass |
| 3 | High | feature-01-accounts.md:48-49 vs :51-52 | AC3 gives the sign-up credits set "at that moment" the account becomes usable; AC4 says only accounts created after a change get the new amount; AC6 creates first, usable later | Admin changes 10→20 while a sign-up waits for its link; link opened after: AC3 expects 20, AC4 expects 10 |
| 4 | Medium | feature-01-accounts.md:116-117 | Stopping a running free preview is a product choice, not an assumption; R45 count unclear | Confirm with preview running, then cancel (AC27): preview gone, monthly count unspecified |
| 5 | Medium | feature-01-accounts.md:118-121 | AC25 does not say whether free text edits, image swaps or a free preview are refused while waiting | Test-writer cannot tell if a free edit saves a version |
| 6 | Medium | feature-01-accounts.md:125-127 | AC27 does not say whether this month's remaining allowance survives a cancelled deletion | 40 allowance credits, confirm, cancel: 40 or 0 both fit |
| 7 | Medium | feature-01-accounts.md:67-69 vs :75-76 | AC10's assumption reveals an account exists; AC12 is neutral; account enumeration is a choice | Anyone can test whether an address has an account via sign-up |
| 8 | Medium | feature-01-accounts.md:101 | "No delivered book is refunded because of a deletion" is only screen text, not a behaviour criterion | A build refunding books inside their 7 days on deletion passes |
| 9 | Low | feature-01-accounts.md:83-85 | AC15 offers a password reset to a phone-only account | Locked-out phone user is offered an inapplicable reset |
| 10 | Low | feature-01-accounts.md:47 | AC3 does not cover a visitor who never touches the picker | Account language left to inference |
| 11 | Low | feature-01-accounts.md:61-62, :55-58 | No criterion for malformed phone or email, nor how long an unverified sign-up lasts | No expected outcome to test |
| 12 | Low | feature-01-accounts.md:88, :129, :144, :136 | Term drift: phone-code/phone-only account; "app language" not in glossary; AC30 "its payment records" | Reader cannot tell if they name the same thing |

Notes: Pinned copy only (228 lines, INDEX first, template followed, no TBD) against card AC1-AC7, SPEC F1/F3/F7/F10/F11, C7, N4, glossary, TRACEABILITY, KICKOFF §3/§6, HANDOFF decisions. Card AC5-AC7 each settled by an owner answer; every criterion traced; 5 error paths; no implementation choice or KICKOFF/HANDOFF conflict. AC4, AC27, AC29 assumptions each have one real answer. Q1-Q12 checked only against the card's record. AC28's legality is deferred to a lawyer (Out of scope), not flagged.
```

- Round 2: PASS, a fresh reviewer-spec on a pinned copy of 0c27053

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | feature-01-accounts.md:113-117 (AC21 vs AC22) | AC22's refund-and-told-in-advance covers only a debit announced before confirmation; AC21 says "no later renewal debit is taken" but nothing covers a debit taken after a late mandate cancellation | Confirm at T-25h, nothing running, deleted at once with no AC22 text; issuer acts late, notifies at T-24h, debits at T: no criterion says it is refunded, and the user was never told |
| 2 | Low | feature-01-accounts.md:107-108 (AC19) | Screen says a per-book payment refunded by a failing order or fix is refunded, and "no delivered book is refunded"; a fix is always of a delivered book; "because of a deletion" dropped | A running fix proves unfixable and its per-book payment is refunded (AC26), contradicting the screen text |
| 3 | Low | feature-01-accounts.md:62-63, :74-75 (AC7 vs AC31) | A voided sign-up's link is "refused as used (AC7)", and AC7 offers a new link; what a new link does for a void sign-up is unsaid | V asks for a new link, which AC31 must refuse again: a loop instead of pointing to sign-in or reset |
| 4 | Low | feature-01-accounts.md:65 (AC8) | "signs in (AC10)" points to the wrong criterion | A test-writer following the pointer reaches an unrelated criterion |
| 5 | Low | feature-01-accounts.md:73, :244 | AC31 sits between AC10 and AC11, and between AC28 and AC29 in Traceability | A reader scanning by number misses AC31 |

Notes: Pinned copy only (246 lines, INDEX first, template, no TBD). Round-1 fixes hold: AC31 voids the waiting sign-up (AC6, edge row agree); AC19/AC22/AC28 tell in advance and the T-24h/T-10h/T timeline passes without breaking Q10; AC3/AC4/AC6 give the amount at becoming usable. F1 fully covered (steps, success, failures, R14/R15/R48, R26, N4 via AC24); card AC5-AC7 settled; every criterion Given/when/then and traced; 6 error paths; no implementation choice; no conflict with SPEC, TRACEABILITY, KICKOFF §3/§6 or HANDOFF. Assumptions in AC4, AC27, AC29 have one real answer; AC10, AC24 carded as m4, m1. Q1-Q12, D1-D3 checked against the card's record only. Findings 1-5 are new Medium/Low, none repeats m1-m9.
```


## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC5 added from `p2-19`'s review (finding 9), as HANDOFF's decision of 2026-12-22 says.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: AC6 and AC7 added from `p2-19` round 2.
- 2026-12-22 s-Prashants-MacBook-Pro-44c3ef05: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-44c3ef05: feature file written; 12 owner questions asked and answered.
- 2026-12-23 s-Prashants-MacBook-Pro-44c3ef05: round 1 FAIL (3 High); fixed by D1-D3 (delegated); m1-m9 filed.
- 2026-12-23 s-Prashants-MacBook-Pro-44c3ef05: round 2 PASS; its Medium/Low findings 1-5 filed as m10-m14.

### Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High: a pending password sign-up merged into a Google account | Yes: AC6 + AC9 + the edge row let A's password open V's account | New AC31: the waiting sign-up is void once the address has an account another way; its link refused as used, its password never works, a password only by reset; AC6 points to it; edge row updated (D1) | reading AC6, AC9, AC31, AC14 and the edge row together |
| 2 High: an announced debit refunded after deletion cannot be told | Yes: AC22 told the user afterwards, AC28 drops the address | AC22: the user is told in advance, on the deletion screen (AC19) and in the final message (AC28), that a debit taken anyway is refunded in full at once, and the bank time (D2) | the T-24h / T-10h / T timeline against AC19, AC22, AC23, AC28 |
| 3 High: AC3 and AC4 give a waiting sign-up different amounts | Yes: 10 to 20 during a pending link | AC4: an account receives the amount set when it becomes usable, so a waiting sign-up gets the new amount (D3) | the 10-to-20 case against AC3, AC4, AC6 |

Findings 4 to 12 (Medium, Low) are filed as `p2-02-feature-01-accounts.m1` to `p2-02-feature-01-accounts.m9` in `board/todo/`.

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

Delegated after round 1 (the owner told the coordinating session on 2026-12-22 to take the recommended option;
recorded as "owner-delegated 2026-12-22: recommended option"; the owner reviews them at the Phase 2 sign-off):

| # | Choice (delegated) | Options weighed | Taken, and why | Feature AC |
|---|---|---|---|---|
| D1 | A waiting email-and-password sign-up when the address gets an account another way (delegated) | Void it; keep it and add its password when the link is opened; ask the account's owner to approve the password | Void it: the password was set by someone not proven to own the address, and keeping it lets a stranger's password open the account; a password is still available by reset | AC31, AC6 |
| D2 | Telling the user of an announced debit refunded after deletion (delegated) | Tell in advance on the deletion screen and in the final message; keep the address until the debit date passes and send a notice; refund silently | Tell in advance: keeps Q10 (nothing kept after the final message) and still meets R40's "told how long the bank may take" | AC22, AC19, AC28 |
| D3 | Which sign-up credit amount a sign-up waiting for its link gets (delegated) | The amount set when the account becomes usable; the amount set when the sign-up was submitted | When usable: one moment for every method, matches AC3 and Q6 (no credits until verified) | AC4 |

Assumptions stated in the feature file (one real answer each, not the owner's): AC4 no retroactive sign-up credits;
AC10 a password sign-up for an existing address offers sign-in or reset; AC24 a free preview being made is stopped;
AC27 a cancelled deletion leaves the plan cancelled; AC29 a re-sign-up after deletion is a new account with sign-up credits.
- 2026-12-23 s-Prashants-MacBook-Pro-44c3ef05: released to review/ (round 1). AC1-4: feature-01-accounts.md 226 lines, 30 Given/when/then ACs, traceability per AC, no TBD, SPEC untouched; AC5: AC22; AC6: AC19+AC26; AC7: AC24/25/27; owner answers Q1-Q12 on card
- 2026-12-23 s-Prashants-MacBook-Pro-44c3ef05: released to in-progress/. round 1 FAIL: fixing findings 1-3
- 2026-12-23 s-Prashants-MacBook-Pro-44c3ef05: released to review/ (round 2). round-1 Highs fixed: AC31 (finding 1), AC22/AC19/AC28 (finding 2), AC4 (finding 3); Medium/Low filed as m1-m9
- 2026-12-23 s-Prashants-MacBook-Pro-44c3ef05: released to done/. round 2 PASS
