---
id: p5-07-plan-f01-accounts.f2-link-reason-after-24h
title: Fix surviving finding — link-reason-after-24h
phase: 5
agent: planner
status: in-progress
reviewer: reviewer-plan
modules: [projects/ebook-generator/plans/feature-01-accounts.md, projects/ebook-generator/board/todo/p6-f01-01-sign-in-tests.md, projects/ebook-generator/board/todo/p6-f01-04-email-link-sign-in.md, projects/ebook-generator/board/todo/p6-f01-06-sign-in-screens.md]
depends_on: [p5-07-plan-f01-accounts.f1-resend-not-counted-yet]
repo: knowledge-repo
severity: High
parent: p5-07-plan-f01-accounts
depth: 1
source: review of p5-07-plan-f01-accounts round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T07:41:51+0530
branch: 
---

# p5-07-plan-f01-accounts.f2-link-reason-after-24h — fix surviving finding: link-reason-after-24h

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

Paste the reviewer's row and its concrete failure from `p5-07-plan-f01-accounts`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 2 | High | `board/todo/p6-f01-04-email-link-sign-in.md:56-61` (AC3); `plans/feature-01-accounts.md:58, :197` (Risk 16) | The fix deletes the whole one-time record, "it and its address", 24 h after issue. That record is also the only way to know a link's reason (ADR 0007 Decision 4, `adr/0007-sign-in.md:46-48`: "refuses a used, voided or expired record with that reason"). After 24 h an expired or used link has no record, so it is an unknown token, which is `invalid` (01 AC1). Card 04 AC3 then contradicts itself: "a link opened after its hour … refused as `expired`" against "deleted 24 hours after issue". Risk 16 weighs four options but does not mention this cost. No test covers an open after 24 h. | A buyer asks for a link in the evening and opens the email the next evening (25 h later). Feature-01 AC13 says an expired link (after 1 hour) is "refused with the reason and an offer to send a new one". The buyer is told instead that the link is invalid or wrong and is asked to type their address. A link already used and opened again the next day gets the same answer. Card 04's reviewer grades against a criterion that cannot be met for this case. 01's suite stays green, so the AC13 and ADR 0007 break survives to launch. |

## Reproduction

```sh
cd projects/ebook-generator
grep -n "deleted 24 hours after issue" board/todo/p6-f01-04-email-link-sign-in.md plans/feature-01-accounts.md
grep -n "refused as .expired." board/todo/p6-f01-04-email-link-sign-in.md
grep -n "unknown token" board/todo/p6-f01-01-sign-in-tests.md      # unknown token = invalid
grep -n "after 24\|25 h\|past 24" board/todo/p6-f01-01-sign-in-tests.md   # no test opens a link after 24 h
sed -n 46,48p adr/0007-sign-in.md
```

Observed 2026-12-29: at `45dfe010` the whole record goes at 24 h, so a link opened at 25 h has no record, reads as an
unknown token and is refused `invalid`, though it is expired (or used); feature-01 AC13 and ADR 0007 Decision 4 want
the real reason. No test opens a link after 24 h.

## Acceptance criteria

- [ ] AC1 — Given a link opened 25 hours after issue, unopened or already used, when the fixed cards are followed, then
      it is refused `expired` or `used` (never `invalid`) with the offer of feature-01 AC13, while no address, language
      or return path of it is kept past 24 hours; card 01 has a test for an open after 24 h in the group card 04
      passes; card 04 AC3 no longer contradicts itself; the pick is weighed in plan Risk 16 (owner-delegated
      2026-12-28: recommended option, options shown), names what removes the fields at 24 h and where that is
      registered (round 2 Medium 3, if it belongs to the pick), and keeps ADR 0007 Decision 4 true.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p6-f01-04-email-link-sign-in.md` §Acceptance criteria (AC3, AC5) | the record and its deletion |
| `projects/ebook-generator/board/todo/p6-f01-01-sign-in-tests.md` §Acceptance criteria (AC1) | the refusals tested |
| `projects/ebook-generator/board/todo/p6-f01-06-sign-in-screens.md` §Acceptance criteria (AC4) | where queues and sweeps are registered |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Accounts interface, §Risks row 16 | the pick |
| `projects/ebook-generator/adr/0007-sign-in.md` §Decision (item 4) | refuse with the reason |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Queues, capacity and the scheduler | how a timed sweep runs |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` §Acceptance criteria (AC13) | the behaviour |
| `factory/agents/planner.md`, `factory/agents/reviewer-plan.md` | role; the pre-flight checklist |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (the feature's list; holds round 2 Medium 3) |
| `projects/ebook-generator/board/done/p5-07-plan-f01-accounts.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p5-07-plan-f01-accounts`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: created by split.sh from p5-07-plan-f01-accounts round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claim refused (exit 1): depends on `.f1-resend-not-counted-yet`, in review.
  Not claimed, not hand-moved. Notes for whoever takes it (not decided; weigh them on the card): (a) at 24 h a sweep
  blanks the address, language and return path and keeps a tombstone (token hash, kind, issue, used or voided time,
  no personal data), so `expired`/`used` stay answerable and `resendOf` answers `resend-unknown` (the screen asks for
  the address); the sweep is an `accounts` queue on a 10-minute schedule like ADR 0002's sweeps, registered by card 06
  (folds round 2 Medium 3); the tombstone's own life (kept, or deleted after a stated time, then `invalid`) is the
  choice to weigh; (b) a signed token carrying its issue time answers `expired` with no record, but `used` still needs
  one, so (b) alone does not meet ADR 0007 Decision 4; (c) keep the whole record longer: keeps the address, against
  Risk 16. Add a 25-hour open test to 01's AC1 group (card 04's). Round 2 Low 6 (erasing `accounts_links` by address,
  not only user id) touches the same record: the coordinator routes it to the deletion plan.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
