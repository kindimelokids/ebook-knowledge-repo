---
id: p2-19-spec-leftovers-5
title: "SPEC.md: the last gaps before the feature files (p2-18 round 1)"
phase: 2
agent: spec-writer
status: done
modules: []
depends_on: [p2-18-spec-leftovers-4]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T09:19:44+0530
branch: 
severity: Medium
source: review of p2-18-spec-leftovers-4 round 1, 2026-12-22
created: 2026-12-22
review_round: 2
review_lines: 1
---

# p2-19-spec-leftovers-5 — SPEC.md: the last gaps before the feature files (p2-18 round 1)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Settle, with the owner, the gaps a feature writer would otherwise guess, before `p2-02` to `p2-13` start. This
is the last spec card before them: Medium and Low findings of its own review that concern one flow go onto that
flow's feature card as a criterion, not onto another spec card.

## Acceptance criteria

- [x] AC1 (1) — F3, F9 and F10 say what happens to returned credits that came from a plan's allowance (ask).
- [x] AC2 (2) — F2 and R15 say whether the paid book keeps the free preview, and how many free previews a user
      gets (ask).
- [x] AC3 (3) — The "how much did you learn" check is defined (ask).
- [x] AC4 (4) — F7 says what one "rewrite with AI" acts on (ask); F10 and R41 agree.
- [x] AC5 (5) — F1 says what account deletion does to an active plan and to a running order, fix or refund (ask).
- [x] AC6 (6) — F4 says how many times a part may be regenerated within one attempt, and how that relates to the
      3 retries (ask).
- [x] AC7 (7) — F7's failed attempt matches the glossary's "Attempt".
- [x] AC8 (8) — R43 says what happens when fewer than 5 at-level chapters score 4 or more.
- [x] AC9 (9) — F10 and R41 say whether a rewrite whose own window has ended counts in a failed fix's refund (ask).
- [x] AC10 — HANDOFF records the rule above: this card's own review findings that concern one flow go to that
      flow's feature card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md`, `factory/skills/spec-interview/SKILL.md` | role, how to ask |
| `specs/SPEC.md`, `specs/TRACEABILITY.md` | the findings' lines |
| `board/done/p2-18-spec-leftovers-4.md` | the findings |

## Out of scope

- The feature files themselves.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

Owner asked 2026-12-22 (7 questions, two calls): R44 to R50 in `specs/TRACEABILITY.md`.

| AC | Change | Checked by |
|---|---|---|
| 1 | F9: allowance credits returned after a failure never expire (R44) | Read F9, R44 |
| 2 | F2: up to 3 free previews a month; the paid book keeps them (R15, R45) | Read F2 step 4 |
| 3 | F2 and glossary: a checklist of each chapter's key points, not in picture books (R46) | Read F2, glossary |
| 4 | F7 and glossary: a rewrite acts on one chapter or its tips, worksheet or QnA (R47); F10, R41 and "Fix" say "chapter" | Read F7, F10, R41 |
| 5 | F1: plan and mandate cancelled, anything running stopped and a per-book payment refunded, then everything deleted; no charge follows (R48) | Read F1 |
| 6 | F4: a part up to 2 regenerations within an attempt, then the attempt fails and counts as a retry (R49) | Read F4, F3 |
| 7 | F7: a rewrite that does not pass the validator is a failed attempt, as in the glossary | Read F7 and "Attempt" |
| 8 | R43 and Left to Phase 4: more at-level chapters until 5 score 4 or more, mirroring the owner's rule for harder ones | Read R43 |
| 9 | F10 and R41: only rewrites whose own window is still open (R50) | Read F10, R41 |
| 10 | HANDOFF's decisions record that this card's own findings for one flow go to that flow's feature card | Read the row |

Pre-flight fix: F1 now says credits are lost with the account, which R14 ("all data deleted") already implies;
without it, F1's refund rule read as if credits were refunded too.


- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-22, independent `reviewer-spec` agent

```
VERDICT: FAIL

| # | Severity | Flow | File:line | Finding | Concrete failure |
|---|---|---|---|---|---|
| 1 | High | cross-flow (F1, F3, N4) | specs/SPEC.md:60-62 (F1); R14, R48 | "Loses ... credits" was the author's decision credited to R14; forfeiting paid credits has more than one answer and touches the lawyer question on credits | Paid credits forfeited without an owner decision; a credit-paid running order stopped and lost, breaking N4 |
| 2 | High | cross-flow (F1, F10) | specs/SPEC.md:63-64 (F1); R48 vs F10, R12 | "A running ... fix ... stopped and any per-book payment for it refunded": the only payment is the book's; an issued refund cannot be stopped | A delivered ₹20 book is refunded because a fix was running at deletion; F1 and F10 writers build opposite rules |
| 3 | Medium | F2, F4, F5 | (see card) | The paid book "keeps the preview" with no precedence over F4 regenerating a failing part or F5 fitting N to N+2; nothing for a preview whose order is changed before paying; no failure path for the preview | F4 must regenerate a repeated chapter 1, breaking R45, or a fixable book is refunded |
| 4 | Medium | F7, F10 | (see card) | A rewrite of a chapter's tips, worksheet or QnA opens a window that F10's steps, R41 and the glossary call "a chapter" but F10's trigger calls "a part" | A worksheet rewrite lets the whole chapter be regenerated free, or not |
| 5 | Medium | F7 | (see card) | A chapter rewrite says nothing of the chapter's MCQs and "how much did you learn" checklist | Questions about text that is gone ship |
| 6 | Low | F2 | (see card) | The checklist is "not in picture books" but F2 offers it on every order | The form accepts it and the book lacks it, or the picture template gets one |
| 7 | Low | F3, F4 | (see card) | "The attempt fails and counts as one of the 3 retries" can read as 3 attempts in all; F3 says up to 3 more (4) | F3 and F4 writers allow 4 and 3 |
| 8 | Low | F3, F7, F10 | (see card) | R44 (returned allowance credits never expire) is stated only in F9 | F3 returns allowance credits into the resetting allowance |
| 9 | Low | F1 | (see card) | Nothing for a renewal debit already announced (C7) when the account is deleted | A debit goes through after deletion with no refund path |
| 10 | Low | F10 | (see card) | R50's "window still open" does not say at the request or at the final failure | A window closes during a running fix; refund undecided |
| 11 | Low | F4 | (see card) | The at-level rule writes chapters until 5 score 4+, with no stop and no record of the failure rate | A 75% judge failure rate for a level and language is never reported |

Notes: AC1-AC10 hold as written; findings 1 and 2 are defects in what AC5 put in. The author's R43 rule has one real answer; F1's credit loss did not. 271 and 65 lines, INDEX, no TBD. Not checked: the interview; a diff.
```
**Fixes before round 2**

Both Highs needed the owner: asked 2026-12-22 (2 questions): "Warn, then forfeit" and "Finish, then delete".

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High | Yes: F1 said credits are lost, my decision credited to R14; a stopped credit-paid order ended neither delivered nor refunded | F1 and R48: the user is shown unspent credits and confirms giving them up (owner); running work ends by its own rules, so N4 holds; Left to Phase 4 adds forfeiting at deletion to the lawyer question | Read F1, R48, N4, the lawyer row |
| 2 High | Yes: "stopped and any per-book payment for it refunded" refunded a delivered book when a fix was running | F1 and R48: an order or fix still running ends by its own rules (F3, F10) before deletion; no delivered book is refunded because of a deletion (owner) | Read F1 against F10 and R12 |

Findings 3 to 11 (Medium and Low) went onto the feature cards for their flows, as HANDOFF's decision of
2026-12-22 says: p2-02 (9), p2-03 (3, 6), p2-04 (8), p2-05 (7, 11), p2-08 (5), p2-11 (4, 10).

- Round 2: 2026-12-22, independent `reviewer-spec` agent (fresh)

```
VERDICT: PASS

| # | Severity | Flow | File:line | Finding | Concrete failure |
|---|---|---|---|---|---|
| 1 | Medium | F1 (with F3, F10) | specs/SPEC.md:60-64; R48 | Credits that return after the deletion request, from a running order or fix that fails, are deleted unseen; "warn, then forfeit" covers only those shown at the request | 100 credits return at hour 3 and are deleted unseen, while a per-book buyer gets cash back |
| 2 | Medium | F1 (with F7, N4) | specs/SPEC.md:61-64 | The period between confirming deletion and the deletion is undefined (sign in, order, buy, fix, rewrite?); a running rewrite or check with AI is no longer covered | A pack bought then forfeited unwarned; a running rewrite never returns its credits, breaking N4 |

Notes: both Highs are gone: F1/R48 agree with F3, F10, R12, N4 and C7; nothing about deletion is the author's decision; no delivered book is refunded because of a deletion; every accepted order and fix still ends. Findings 3-11 are on the feature cards as actionable criteria, none made worse. AC1-AC10 hold; 271 and 65 lines, INDEX, no TBD.
Not checked: the interviews; a diff; whether "only the payment records the law requires are kept" is new (it is not: it dates from p2-01).
```

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed from round 1 of `p2-18` (5 Medium, 4 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed; owner asked; all 10 criteria done. Next: review by `reviewer-spec`.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). evidence per criterion
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the Highs
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: round 1 FAIL (2 High, both about deletion; finding 1 was my own decision). Owner asked; fixed. Findings 3-11 to feature cards.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round 2: the two High fixes
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS. Both Mediums concern F1: AC6 and AC7 of `p2-02`. Closing; the spec cards are done.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to done/. round 2 PASS
