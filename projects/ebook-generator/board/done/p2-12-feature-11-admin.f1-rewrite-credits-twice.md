---
id: p2-12-feature-11-admin.f1-rewrite-credits-twice
title: "Fix surviving finding — a rewrite's credits returned twice (feature 11)"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: p2-12-feature-11-admin
depth: 1
source: review of p2-12-feature-11-admin round 2, 2026-12-22
created: 2026-12-22
claimed_by: s-Prashants-MacBook-Pro-6c0b6972
claimed_at: 2026-12-22T11:09:42+0530
branch: 
review_round: 2
review_lines: 1
---

# p2-12-feature-11-admin.f1-rewrite-credits-twice — fix surviving finding: rewrite-credits-twice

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

Paste the reviewer's row and its concrete failure from `p2-12-feature-11-admin`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | projects/ebook-generator/specs/features/feature-11-admin.md:106-108, 117-126 (AC22, AC25, AC26) | The round-1 finding 1 fix blocks double payment for a **book**, but not for a **rewrite's credits**. AC25 blocks it in one direction only: an admin return (AC22) of credits that were already returned is refused. The other direction is not blocked: after an admin return, a failed fix through the rewrite's own 7-day window still returns that rewrite's credits under F10/R41/R50. AC25's "returns nothing" clause applies only to a refunded *book*, and AC26's "unless" applies only to a refunded book. So the Q13 claim that "nothing is paid twice" is not true | Day 0: book delivered. Day 10: the user spends 5 credits rewriting chapter 3. Day 11: the user complains and the admin returns the 5 credits (AC22). Day 12: after the book's 7 days, the user asks for a fix of chapter 3 within the rewrite's window, or the admin triggers one under AC26. The fix fails. F10/R50 returns the credits of every covered rewrite whose window is open, so the 5 credits come back a second time. The user gets 10 credits for a 5-credit rewrite, and no criterion in this file lets a test-writer catch it |

## Reproduction

```sh
grep -n 'AC22\|AC25\|AC26' projects/ebook-generator/specs/features/feature-11-admin.md
grep -n 'R41\|R50' projects/ebook-generator/specs/TRACEABILITY.md
```

Then walk the day 0 / 10 / 11 / 12 scenario above through AC22, AC25, AC26 and SPEC F10.

Observed 2026-12-22: AC25's "returns nothing" and AC26's "unless" name only a refunded book; nothing in the
file stops F10/R50 returning a rewrite's credits that AC22 already returned, so the scenario ends with 10
credits back for a 5-credit rewrite.

## Acceptance criteria

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing exactly 5 credits back in all, with the criterion
      that says so cited by AC number in `feature-11-admin.md`.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found. Walk every path that gives credits or money back for one thing — F3's
      failed order, F7's failed rewrite or check (R38, R42), F10's failed fix (R12, R41, R50), and the admin's AC22,
      AC23 and AC24 — in every order, and show each pays at most once. Any choice with more than one real answer is
      asked of the owner (`spec-interview`), or taken as the recommended option under the owner's delegation of
      2026-12-22 and recorded as "owner-delegated 2026-12-22", and listed for `p2-15`.
- [x] AC3 — A regression check fails without the fix: a Given/when/then criterion in `feature-11-admin.md`
      that states the reproduction's scenario and its outcome, and that the file as it stood at the parent's
      round 2 does not satisfy.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `feature-11-admin.md` AC32 walks the day 0/10/11/12 scenario: the admin's return (AC22) closes the rewrite's window, so the user's day-12 fix request is refused, and an admin-triggered fix that ends unfixed returns nothing for the rewrite: 5 credits back in all | Read AC22, AC25, AC26 and AC32 against the reproduction |
| AC2 | AC33 states the class: one thing paid for (an order, a rewrite, a check) is paid back at most once across F3, F7 (R38), F10 (R12, R41, R50) and the admin's AC22-AC24, in any order; the first return stands, a later automatic one returns nothing, a later admin one is refused (AC25). Walked every pair: order refund then admin refund (AC25 refuses); admin refund then F10 fix (windows closed, feature-10 O7/O11) or admin fix (returns nothing); F7 or F10 credit return then admin return (AC25 refuses); admin return then F10 fix (window closed, Q15) or admin fix (returns nothing); book refund vs rewrite credits (never cross, feature-10 O8, AC23); AC24 credits refund (treated as AC23). One delegated choice (Q15); Q13 revised to the owner's feature-10 answers | Read AC22-AC26, AC32, AC33; feature-10 AC20-AC30 and O7, O8, O11, O12 on master |
| AC3 | AC32 and AC33 are Given/when/then error paths; the parent's round-2 file had neither, and its AC25/AC26 named only a refunded book, so the 10-credit outcome satisfied it | `git show e147b4e:projects/ebook-generator/specs/features/feature-11-admin.md \| grep -c 'AC32\|AC33'` gives 0 |

### Fixes before round 2

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High: an admin return or refund during a fix already running, then that fix failing, pays twice under feature-10 AC26 / AC9+AC20 and SPEC F10, while AC33 said the later return gives nothing | Yes: AC25 refused only after a return; nothing stopped the admin mid-run, and AC33 contradicted SPEC F10 for that order | New AC34: the admin cannot refund or return while a run that may pay the same thing back (an order, a rewrite or check, a fix, the admin's own fix included) is still going; refused with the reason, and possible once the run ends. AC33 no longer says an automatic return "returns nothing"; it points to AC34, so F3, F7 and F10 keep their own returns unchanged. AC34 walks the reviewer's 09:00 / 09:05 / 11:00 scenario to 5 credits in all. Delegated choice Q16 | Read AC33, AC34 against feature-10 AC9, AC20, AC26 and SPEC F10: F10 still returns at its failure, and the admin's return is refused first |

Findings 2 (Medium) and 3 (Low) are filed as cards `p2-12-feature-11-admin.f1-rewrite-credits-twice.m1-…` and `.m2-…`.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/specs/features/feature-11-admin.md` | the defect |
| `projects/ebook-generator/specs/SPEC.md` (F3, F7, F10, F11), `specs/TRACEABILITY.md` (R12, R38, R41, R42, R50) | the other return paths |
| `projects/ebook-generator/board/done/p2-12-feature-11-admin.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 0 items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: FAIL (reviewer-spec, graded neither round of the parent; pinned copy at 1333a76; 1 High, 1 Medium, 1 Low)

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | feature-11-admin.md:136-141 (AC33) vs feature-10-fixes-refunds.md:122-123 (AC26), 58-59 + 104-107 (AC9, AC20); SPEC.md:170-172 (F10); board/review/…f1-rewrite-credits-twice.md:120-131 | The class rule holds only inside feature-11. When the admin pays back during a fix that is already running, AC33 says the later automatic return "returns nothing". Feature-10 AC26 says the opposite, resting on SPEC F10 ("returns the credits of every rewrite the fix covered whose own window is still open") and owner answer O2 (window judged at the request). So the file now contradicts SPEC F10 and feature-10 for this order of events, and the notes for p2-15 do not record it. The AC2 walk covers "admin return, then F10 fix" but not a fix asked for before the return that fails after it | Day 10: 5-credit rewrite of chapter 3. Day 12 09:00: fix of chapter 3 asked for and accepted (window open). 09:05: the admin returns the 5 credits (AC22); AC25 does not refuse it; the window closes. 11:00: the fix's last attempt fails. Feature-10 AC26 and SPEC F10 give 5 more (10 in all); feature-11 AC33 gives none (5 in all). A developer building F10 from feature-10 and SPEC pays twice. The same for a book: the admin refunds it (AC23) during a running book-window fix, and feature-10 AC9 + AC20 refund it again |
| 2 | Medium | feature-11-admin.md:136-141 (AC33), 118-123 (AC25) | AC33's "a later automatic one returns nothing" does not say what the user is told; AC25 covers only the admin-triggered fix | The user's own fix ends unfixed with nothing returned; feature-10's notice promises a refund that never comes, or nothing is said |
| 3 | Low | feature-11-admin.md:221-223 | Open-questions rows are ordered 13, 15, 14 | A reader scanning by number thinks Q14 is absent |

Notes: Read the pinned copy: reviewer-spec, review-loop, severity-rubric, the fix card, the parent card, all of feature-11 (253 lines, INDEX first, no TBD, no implementation choice), feature-10 AC1-AC33 and O1-O12/D1, feature-07 AC29-AC37, SPEC F3/F7/F10/F11/N4, TRACEABILITY R12/R32/R38/R40/R41/R42/R44/R50, KICKOFF §3 §6.
The finding itself is fixed: AC32 ends at 5 credits in all; every other order tried pays at most once within feature-11. Q15 and revised Q13 are recorded as owner-delegated and distinguishable; the Q2/O10 conflict is recorded for p2-15.
Could not run git, so the AC3 claim (AC32/AC33 absent at e147b4e) is unverified; the parent's round 2 was pinned at 5b3af80. AC32's "5 in all" assumes an admin fix after 7 days returns no book price: the Q2/O10 conflict on card .m4, not raised again.
```

- Round 2: PASS (fresh reviewer-spec, graded no earlier round; pinned copy at eed3856; 1 Medium)

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | feature-11-admin.md:144-147 (AC34) | AC34 reads two ways when the admin returns a rewrite's credits while a fix in the book's window is running: its rule ("a run that may itself pay a thing back") lets the return go ahead, since by feature-10 O8 a book-window fix never returns rewrite credits; its list ("a fix covering the book or the rewrite") refuses it. Either reading pays at most once | Day 3: a book-window fix running; the admin returns the day-2 rewrite's 5 credits. One test-writer expects a refusal, another success; the amount paid back is right either way |

Notes: Read the pinned copy only: the loop documents, the fix card, the parent card, all of feature-11 (264 lines, INDEX first, no TBD, no implementation choice), feature-10 AC1-AC33, O1-O12, D1, feature-07 AC29-AC37, SPEC F3/F7/F10/F11/N4, TRACEABILITY R12/R32/R38-R42/R44/R50, KICKOFF §3.
Original finding fixed (AC22 closes the window; AC32 ends at 5 credits). Round-1 High fixed: AC34 refuses the admin mid-run; the 09:00/09:05/11:00 scenario gives 5 in all; SPEC F10 and feature-10 AC9/AC20/AC26 unchanged. Walked F3, F7, F10, AC22-AC24 in every order, mid-run included: no double payment, none wrongly lost beyond the owner's recorded choices.
Q15, Q16 recorded as owner-delegated and distinguishable; the Q2/O10 conflict recorded for p2-15. Feature-10 AC2/AC28/AC24 not yet refusing a fix after an admin return or refund is recorded for p2-15, so not a finding.
Could not run git (AC3's claim unverified). Medium 2 / Low 3 (.m1/.m2) not raised again; row order 13, 15, 16, 14 is the same Low, no worse.
```


## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: created by split.sh from p2-12-feature-11-admin round 2 (depth 1).
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: fixed in `feature-11-admin.md` (AC22, AC25, AC26, new AC32, AC33; 252 lines); pre-flight done.

### Owner answers for p2-15

13. (delegated, revised) Q13 of the parent said a refunded book could still be fixed by the user's own request. The
    owner had already answered in feature-10 (O7, O11, owner 2026-12-22) that a book refund closes every fix window,
    so AC25 now follows that: the user's own fix requests for a refunded book are refused; the admin may still
    trigger a fix of it, and one that ends unfixed returns nothing. owner-delegated 2026-12-22 for the admin part only.
15. (delegated) The admin returning a rewrite's credits (AC22) closes that rewrite's fix window; the book's other
    windows are untouched. Weighed: (a) close the window, as feature-10 O12 does when a failed fix returns a
    rewrite's credits; (b) keep the window open but have a later failed fix return nothing for that rewrite.
    Recommended (a): one rule for every return of a rewrite's credits, and the user gets a clear refusal instead of a
    fix that can never pay anything. owner-delegated 2026-12-22.

16. (delegated) The admin may not refund a book or return a rewrite's or check's credits while a run that may pay the
    same thing back is still going (an order, a rewrite or check with AI, a fix, the admin's own fix included); it
    is refused with the reason and may be done once the run ends (AC34). Weighed: (a) refuse until the run ends;
    (b) let the admin's return stand and have the run's later failure return nothing. Recommended (a): it leaves
    SPEC F10 and feature-10 AC9, AC20, AC26 exactly as they are, and the wait is at most 24 hours (N4).
    owner-delegated 2026-12-22.

### Notes for p2-15 (other feature files and SPEC)

- **Conflict between two owner answers.** `p2-12` Q2 (owner 2026-12-22): an admin-triggered fix after the book's
  7 days that fails follows F10, so what was paid returns (feature-11 AC26). `p2-11` O10 (owner 2026-12-22): an admin
  fix after the windows that fails returns nothing automatically; the admin decides (feature-10 AC30). Both were
  picked by the owner themself; this card does not choose between them. p2-15 should ask the owner. Card
  `p2-12-feature-11-admin.m4-admin-fix-after-7-days` touches the same criterion.
- feature-10 AC28 refuses a fix of a rewrite whose credits a failed fix returned (O12). With Q15, it should also
  refuse one whose credits the admin returned (feature-11 AC22, AC32). feature-10 AC24 already refuses fixes of a
  book refunded under its AC20; an admin refund (feature-11 AC23, AC24) should close the windows the same way (O11).
- SPEC N4 ("every fix ends delivered or refunded") should count a fix of an already-refunded book that ends unfixed,
  with nothing returned, as ended (also card `.m7-n4-refunded-fix`).
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: released to review/ (round 1). AC1: AC32 gives 5 credits back; AC2: AC33 at-most-once across F3/F7/F10/admin; AC3: AC32/AC33 absent at e147b4e
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: released to in-progress/. round 1 FAIL: 1 High to fix
- With Q16 (AC34) nothing in feature-10 or SPEC F10 changes for a fix running when the admin acts: F10 pays at
  its own failure, and the admin's refund or return is refused until then.
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: round 1 FAIL (1 High); fixed by AC34 (Q16, delegated); Medium and Low filed.
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: released to review/ (round 2). round-1 High fixed: AC34 refuses admin pay-back while a run may pay it back; AC33 no longer contradicts SPEC F10
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: round 2 PASS; its Medium filed as `.m3-ac34-book-window-return`. Closing.
- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: released to done/. round 2 PASS
