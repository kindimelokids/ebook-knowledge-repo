---
id: p5-07-plan-f01-accounts.f2-link-reason-after-24h
title: Fix surviving finding — link-reason-after-24h
phase: 5
agent: planner
status: done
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
review_round: 1
review_lines: 1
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
      *Found (2026-12-29):* the shape is "a deletion that removes what a later answer needs". Walked every field the
      one-time record holds against every reader: the refusal (`expired`, `used`: issue and used or voided time, kept);
      the resend (address, language, return path: blanked at 24 h, so `resend-unknown`, and card 07 AC1 already asks
      for the address then, unchanged); `messaging.signin` (card 04 AC4 drops its entry at the link's hour, before 24 h,
      so it never needs the blanked address); erasure (round 2 Low 6: a tombstone holds no address and no user id, so
      only a row under 24 hours old holds anything personal; noted for the coordinator in Risk 17). The job payload holds
      only the record id, so no address reaches `pgboss.job`. No other instance.
- [ ] AC3 — A regression check fails without the fix.
      *Check:* card 01's new 25-hour tests (`p6-f01-01…md:59-62`) fail against the old design: with the whole record
      deleted at 24 h, the open reads as an unknown token and answers `invalid`. `grep -n "deleted 24\|record is gone"`
      over the plan and cards 01-07 finds 3 lines at `c3b69db4` and none after the fix.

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

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 1 item fixed (the 25-hour test's
  "with the offer" read as screen wording in an API test; now "with a `resend` reference").

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| High 2 — the whole record deleted at 24 h, so an expired or used link opened later reads as `invalid`, against ADR 0007 Decision 4 and feature-01 AC13; no test after 24 h | Yes: the reproduction's greps at `c3b69db4` match "deleted 24 hours after issue" in 04 AC3 and the plan (`:63`, `:202`), and no test in 01 opens a link after 24 h | Plan Risk 17 (new, `plans/feature-01-accounts.md:203`): options weighed, picks (a) a tombstone kept with no personal data and (t1) a per-link `accounts.links` job enqueued in the record's `db.tx` for 24 h on, plus a read guard past 24 h, owner-delegated 2026-12-28: recommended options; §Accounts interface rows (`:62-63`) and Risk 16 (`:202`) say "blanked", not "deleted"; 04 AC1 (`:50`) and AC3 (`:57-65`); 06 AC4 registers `accounts.links` (`p6-f01-06…md:61-64`); 01 AC1 adds the 25-hour `expired` and `used` tests and the blanked-row check (`p6-f01-01…md:59-62`) | AC3's check; walk below |
| Medium 3 (round 2, folded in: it belongs to the pick) — nothing deleted the record at 24 h | Yes: no card held a job or a registration for it | the same: card 04 enqueues and exports the handler, card 06 registers it with Risk 17's settings, card 01 tests the row is blanked | the walk below |

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | 01 AC1 `:59-62` (25-hour open, `expired`/`used`, never `invalid`, row blanked); 04 AC3 `:57-65` no longer contradicts itself; Risk 17 `:203` (options, pick, owner-delegated, what blanks the fields and who registers it); ADR 0007 Decision 4 kept: every open is decided by the record, which keeps hash, kind and times | Yes |
| AC2 | AC2's *Found* note | Yes |
| AC3 | AC3's *Check* | Yes |

Walk of the new tests, both directions (01's group rule): each 25-hour test makes one request with its own address,
requester and empty store and meets the passing bot-check double. At card 04 (it builds the record, the job and the
handler) they pass; at card 05 one request per test sits inside L2 and L3, and the double passes, so they pass
unchanged; cards 06 and 07 register the queue and draw screens and change no rule the tests touch. The AC2, AC3 and AC4
groups are untouched.

Checks 2026-12-29: exclusivity over all 77 open cards: 10 unordered pairs, none with a `p6-` card or this card; no cycle,
no missing dependency. `known-issues-rule.sh` and `any-tool.sh` pass; the find gives 18 lists. Known-issues by the rule:
`known-issues-f01.md` read whole; §5 finding 3 folded in here; §5 findings 4-6 and §6 stay for their owners. Cards 01,
04 and 06 keep 5 criteria each (120, 114, 114 lines); the plan is 203 lines.

For the coordinator: `known-issues-f01.md` §5's status line can mark finding 3 as done by this card, and `plans/INDEX.md`
row 3's count is now 203 (both outside this card's modules); ADR 0002's queue table has no `accounts.links` row (Risk 17).

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: PASS, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `board/todo/p6-f01-04-email-link-sign-in.md:60-61` (AC3); `p6-f01-06-sign-in-screens.md:63` (AC4); `plans/feature-01-accounts.md:203` (Risk 17, "card 04 enqueues and exports the handler, card 06 registers it") | Every link issue now enqueues `accounts.links` inside its `db.tx`, starting at card 04. No card says who **defines** the queue (`defineQueue`, with Risk 17's settings) before card 06 registers it in the worker entry. The pre-flight walk says the tests "pass at card 04" without covering this. It is the same class as known-issues-f01 §"round 1, findings 4-6" finding 4 (`accounts.events` defined by no card). Here it bites on the happy path, not on a send failure. | Suppose `jobs.enqueue` refuses a queue that was never created (pg-boss 12 needs `createQueue` before `send`; the adapter is not built yet, so this is UNVERIFIED). Then every `POST /api/auth/link` at cards 04 and 05 rolls back, and card 01's AC1 group fails at card 04, against 04 AC5. The implementer can fix it inside `accounts` (defining the queue there, or in test setup), but has to guess, because the card gives no rule. That costs a round of rework. |
| 2 | Medium | `architecture/module-map.md:39` (`accounts` owns only "queue `accounts.events`"), `:231` (rule 8); `architecture/account-deletion.md:30`, `:37`; `plans/feature-01-accounts.md:203` (coordinator note names only ADR 0002) | `accounts.links` is a new queue owned by `accounts`, with no row in the map's owned items and none in account-deletion's table, which rule 8 requires for a new queue. Account-deletion `:30` still says `accounts_links` is "erased", but a tombstone has no user id or address: `eraseUser(userId)` cannot find it and does not need to. Risk 17's note for the coordinator mentions only ADR 0002's missing row. | Card 04's `reviewer-code` checks map rule 8, finds a queue (and kept rows) the architecture documents do not list, and raises it. The implementer cannot fix it from `ebook-app`. The deletion plan reads "erased" and could try to find tombstones by user id. |
| 3 | Medium | `board/todo/p6-f01-01-sign-in-tests.md:59-62`; `plans/feature-01-accounts.md:59-68` (§Accounts interface) | The new test-first check calls "`accounts.links`' handler" and reads the row "with `db.query`". The plan's interface names neither the handler's export nor the `accounts_links` table and column names. Card 01 is written before card 04 builds either, whereas the plan elsewhere fixes every shape the suite uses (Google's path constants). | The test-writer makes up an export name and column names. Card 04 must then match them "unchanged", or argue for an edit to 01's tests, which Risk 8 forbids. No behaviour breaks, but the shape is decided by whoever writes first, not by the plan. |
| 4 | Low | `plans/feature-01-accounts.md:203` | Risk 17 gives `accounts.links` "1 worker … expiry 300 s" and labels these "ADR 0002's settings for the event queues". ADR 0002 `:107` gives the event queues 2 workers and 900 s expiry. | Card 06's implementer or reviewer finds two different values for the same setting. The explicit numbers will probably win, but someone has to decide. |
| 5 | Low | `board/todo/p6-f01-04-email-link-sign-in.md:60`, `:72-73` (AC5, "the record's 24 hours measured by the clock `accounts` is given") | `runAt` is "24 hours on". The cards do not say whether that is measured on `accounts`' injected clock or on the database clock, which is the one pg-boss's `start_after` compares against. | If a set clock is in the past and a worker is running during the accounts suite (from card 06 on), the job fires as soon as it is enqueued and blanks an in-hour record. The `{resendOf}` test then gets `resend-unknown`. This is unlikely, because card 01 calls `accounts.handle` with no worker running. |
| 6 | Low | `board/todo/p6-f01-01-sign-in-tests.md:59-60` | "never opened before or opened once in its hour, is refused `expired` or `used`" does not say "respectively". ADR 0007 Decision 4 does not say whether `used` or `expired` wins for a used link past its hour. | A test that accepts either reason for either case still passes if the two reasons are swapped. "Never `invalid`" is still enforced. |

Notes: Scoped follow-up review: card, parent High 2 and Medium 3, diff 21281a12, touched sections; HEAD 27876cb. Tombstone keeps exactly ADR 0007 Decision 4's record (hash, kind, issue, used/voided): Decision 4 and feature-01 AC13 hold at any age; read guard is the backstop. Per ADR 0002 the enqueue joins the db.tx (Decision 3); delayed runAt survives restart (P3b); 10-year retention ≫ 24 h; payload id only; jobs_keys key no personal data. Tombstone holds no personal data (reviewer's reading, not legal advice); under-24-hour erasure stays round 2 Low 6 with the coordinator. Card 01's group rule holds at 04-07. Each card 5 ACs; plan 203 lines. Exclusivity over 77 open cards: 10 factory/planning pairs; no cycle, no missing dep. known-issues-rule.sh passes, 18 lists. Could not check whether pg-boss 12 / the jobs adapter refuses to enqueue to an undefined queue (finding 1).
````

Closure: Passed. Findings 1-6 to `specs/features/known-issues-f01.md`.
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
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: fixed: Risk 17 picks a tombstone with no personal data and a per-link `accounts.links` job that blanks the address, language and return path at 24 h (owner-delegated 2026-12-28: recommended options); card 06 registers it; card 01 tests an open at 25 h. Ready for review (a fresh `reviewer-plan`, Opus 5.5 high).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). fix: tombstone keeps the reason; accounts.links blanks the address at 24 h; 25-hour test
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 1 PASS recorded; findings 1-6 filed in known-issues-f01 §7 and named in the Files to load of `p6-f01-01`, `-04`, `-06` (coordinator-delegated); §5 finding 3 marked done.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to done/. Passed: round 1 VERDICT: PASS
