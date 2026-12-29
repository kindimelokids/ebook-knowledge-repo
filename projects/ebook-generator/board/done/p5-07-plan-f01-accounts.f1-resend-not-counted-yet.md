---
id: p5-07-plan-f01-accounts.f1-resend-not-counted-yet
title: Fix surviving finding — resend-not-counted-yet
phase: 5
agent: planner
status: done
reviewer: reviewer-plan
modules: [projects/ebook-generator/plans/feature-01-accounts.md, projects/ebook-generator/board/todo/p6-f01-01-sign-in-tests.md, projects/ebook-generator/board/todo/p6-f01-04-email-link-sign-in.md, projects/ebook-generator/board/todo/p6-f01-05-limits-on-link-requests.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p5-07-plan-f01-accounts
depth: 1
source: review of p5-07-plan-f01-accounts round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T07:26:28+0530
branch: 
review_round: 2
review_lines: 1
---

# p5-07-plan-f01-accounts.f1-resend-not-counted-yet — fix surviving finding: resend-not-counted-yet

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

> | 1 | High | `board/todo/p6-f01-01-sign-in-tests.md:54-55` (AC1 group); `p6-f01-04-email-link-sign-in.md:49-51, :68-69`; `p6-f01-05-limits-on-link-requests.md:47, :55` | This is new in the H2 fix, and it repeats round-1 H1's defect. Card 01's AC1 group now tests that "`{resendOf}` sends a new link to the same address, **counted by L2**". Card 04 must pass the AC1 group unchanged (04 AC5), but L2 is card 05's work (05 AC2, "a resend counts"). Card 05 passes only the AC4 group. Card 04 AC1 also says the resend goes "through the same limits", which do not exist until card 05. | Card 01's test-writer puts the resend-counted check in `f01-ac1-…`, as the card's group rule requires (`:45-47`). The only way to see the count is an L2 `429` after the resend. At card 04 (phase 13) there is no L2, so that test cannot pass. The implementer then has the round-1 choices again: build part of card 05 early, edit 01's tests (Risk 8 forbids it), or fail AC5 in review. |

## Reproduction

```sh
cd projects/ebook-generator/board/todo
grep -n "counted by L2" p6-f01-01-sign-in-tests.md                 # in the AC1 group's criterion
grep -n "passes AC1 and AC3\|AC1 and AC3 groups" p6-f01-01-sign-in-tests.md p6-f01-04-email-link-sign-in.md
grep -n "through the same limits" p6-f01-04-email-link-sign-in.md   # 04 AC1 names limits 05 builds
grep -n "AC4 group" p6-f01-05-limits-on-link-requests.md            # 05 passes only AC4
```

Observed 2026-12-29: at `45dfe010` each grep matches: 01 AC1 holds "counted by L2", 04 must pass the AC1 group unchanged and says
"through the same limits", while L2 arrives only with card 05, which passes only the AC4 group. The test cannot pass at
card 04.

## Acceptance criteria

- [ ] AC1 — Given the four greps of the reproduction, when they are run after the fix, then "counted by L2" (or any
      limit check on a resend) appears only in card 01's AC4 group, which card 05 passes; card 01's AC1 group and card
      04's criteria name no limit (L1-L3) that card 04 cannot reach; and card 05 AC2 and AC5 state that a resend
      (`{resendOf}`) counts against L2 like a request by address, tested in the AC4 group. The plan's §Accounts
      interface, test-first note and Risk 16 say the same.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
      *Found (2026-12-29):* every criterion of cards 01-07 that names another card was walked (`grep -n -o
      "p6-f01-0[1-7]…\|L[1-3]\|bot.check\|429\|403"` over the seven cards). Each test group now needs only its card's
      work: AC1 (04) the link, resend and refusals; AC2 (02) Google; AC3 (04) both methods, 02 already built; AC4 (05)
      the limits. Every other mention of a later card in 02 and 04 is a deferral ("→ `p6-f01-06`"), not a
      requirement. One more instance of the same shape was found and fixed: the suite builds `accounts` with a
      bot-check double that no card before 05 uses; the plan's §Accounts interface now says `accounts` takes its ports
      in one object from card 02 on and ignores one not yet used, and 04 AC1 says the `captchaToken` and the bot-check
      port are accepted and ignored.
- [ ] AC3 — A regression check fails without the fix.
      *Check:* `grep -n "counted by L2\|same limits" board/todo/p6-f01-01-sign-in-tests.md
      board/todo/p6-f01-04-email-link-sign-in.md` finds two lines at `45dfe010` (01:55, 04:50) and none after the fix;
      `grep -n "resend" board/todo/p6-f01-01-sign-in-tests.md` shows the counted resend only in the AC4 group (`:67-69`).

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p6-f01-01-sign-in-tests.md` §Acceptance criteria | the AC1 and AC4 groups |
| `projects/ebook-generator/board/todo/p6-f01-04-email-link-sign-in.md` §Acceptance criteria (AC1, AC5) | the resend and the groups it passes |
| `projects/ebook-generator/board/todo/p6-f01-05-limits-on-link-requests.md` §Acceptance criteria (AC2, AC5) | L2 and the group it passes |
| `projects/ebook-generator/plans/feature-01-accounts.md` §Phase table (test-first note), §Accounts interface, §Risks row 16 | the plan's statement of the same |
| `factory/agents/planner.md`, `factory/agents/reviewer-plan.md` | role; the pre-flight checklist |
| `projects/ebook-generator/specs/features/known-issues-f01.md` whole | by the rule (the feature's list; header names `accounts`) |
| `projects/ebook-generator/board/done/p5-07-plan-f01-accounts.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 1 item fixed (the unused bot-check
  port, same shape, AC2).

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| High 1 — the AC1 group (card 04's) tested a resend "counted by L2", and 04 AC1 named "the same limits"; L2 is card 05's | Yes: the reproduction's greps at `45dfe010` match 01:55 and 04:50; 05 passes only the AC4 group | 01 AC1 tests the resend with no limit (`p6-f01-01…md:54-55`); 01 AC4 tests a resend counted for its record's address (`:67-69`); 04 AC1 says no limit or bot check applies there (`p6-f01-04…md:49-52`); 05 AC2 counts a resend by address or `{resendOf}`, 05 AC5 passes the AC4 group "a resend by reference included" (`p6-f01-05…md:46-49, :56-57`); plan test-first note (`plans/feature-01-accounts.md:43-44`), §Accounts interface (`:52-55`, `:60`), Risk 16 (`:200`) | AC3's grep: no match after the fix; each group walked against the card that must pass it (AC2 above) |

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | the four reproduction greps after the fix: "counted by L2" and "same limits" gone; the counted resend is in 01's AC4 group only; 04 names no limit it cannot reach; 05 AC2/AC5 state the resend counts; the plan matches (lines above) | Yes |
| AC2 | AC2's *Found* note; plan `:52-55`; 04 AC1 `:49-52` | Yes |
| AC3 | AC3's *Check* | Yes |

Checks 2026-12-29 (round 1 fix rerun: 78 open cards, 10 unordered pairs, none with a `p6-` card or this card or `.f2`; no cycle, no missing dependency; both scripts pass): exclusivity over all 80 open cards (method as the parent's Pre-flight): 12 unordered pairs, none with a
`p6-` card or this card, no cycle, no missing dependency; `known-issues-rule.sh` and `any-tool.sh` pass. Known-issues
lists by the rule: the find gives the same 18 lists; this card adds no module, so the parent plan's accounting stands;
`known-issues-f01.md` read whole (round 2 findings 3-6 belong to `.f2` and the coordinator). For the coordinator:
`plans/INDEX.md` row 3's line count is now 202 (outside this card's modules).

**Round 1 fix (2026-12-29).**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| High 1 — nothing kept the AC1/AC3 groups inside L1-L3 and past the bot check once card 05 turns them on; the class walk was forward only | Yes: at `72a59e24` 01's group rule (`:45-47`) bound each group only to its own card; 01 AC1 said only "no limit is tested"; Risk 7 called the double "a failing double in tests"; a resend at t0 after a request at t0 passes at 04 and is `429 L2` at 05 | 01's group rule: each group passes unchanged at every later card through 05; each test has its own address, requester and empty store, stays inside the L2/L3 windows by the set clock, and the bot-check double passes unless an AC4-group test sets it to fail (`p6-f01-01…md:45-51`); 01 AC1's resend test moves the clock more than a minute first (`:59-60`); 05 AC5 names the AC1-AC3 groups as passing unchanged (`p6-f01-05…md:56-58`); plan test-first note (`plans/feature-01-accounts.md:42-46`), Risk 7 (`:193`) | Walk below, both directions |
| Low 2 — which limits a resend counts against was stated three ways | Yes: 01 AC4 named none, 05 AC2 and the interface row L2, Risk 16 L1-L3 | Stated once, in the §Accounts interface row (`:62`): a resend counts against L2 and L3 exactly as a request for its record's address (L3 only for an address with no account); 01 AC4 (`:72-75`, with an L3 test), 05 AC2 (`:47-48`) and Risk 16 point there | `grep -n "against L2 like\|counts for its record"` over the plan and cards: no match |

Walk, both directions (each group at its own card and at every later card through 05):

| Group | At 02 | At 03 | At 04 | At 05 |
|---|---|---|---|---|
| AC2 (Google) | built here | admin adds no rule to sign-in | email link adds no rule to Google | L1-L3 apply only to `POST /api/auth/link`; Google sends none |
| AC1 (link, resend, refusals) | not yet required | — | built here; the bot-check port is accepted and ignored | own address and requester per test, at most one request a minute and three a day each, resend after the minute, double passing: inside L1-L3 |
| AC3 (one account, both ways) | not yet required | — | built here | one link request per test, own address and requester, double passing |
| AC4 (limits) | not yet required | — | not yet required | built here |

Cards 06 and 07 add no limit and no rule to `accounts`' sign-in; they wire routes and screens and write their own tests.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | `board/todo/p6-f01-01-sign-in-tests.md:49-56` (AC1 group), `:45-47`; `p6-f01-05-limits-on-link-requests.md:56-57` (AC5 "the full suite passes"); `plans/feature-01-accounts.md:53-55`, `:191` (Risk 7) | The forward leak is fixed, but the same class now runs the other way. Nothing requires the AC1 group (and the AC3 group) to stay inside L1-L3 once card 05 turns them on. The AC1 group now says only "no limit is tested in this group: card 04 builds none". It does not say its requests must pass the bot check and stay inside the L2/L3 windows. Card 05 must pass the whole suite (AC5), and Risk 8 forbids changing 01's tests. The bot-check double is the port the card's AC2 names. The plan builds `accounts` "the same way for every group", and Risk 7 calls the test double "a failing double in tests". 01 AC1 never says the double passes in the AC1/AC3 groups. Card 04 ignores it, so nothing before 05 runs it. AC2's class walk only checked forwards ("each test group now needs only its card's work"). It never checked that an earlier group still passes after a later card adds its rules. | Card 01's test-writer writes `f01-ac1-…resend` the quick way: request a link for `a@x` from requester R at t0, open it, open it again to get `…refused=used&resend=<ref>`, then POST `{resendOf: ref}` at t0 and expect `200 sent`. This passes at card 04. At card 05 it is R's second request for `a@x` within a minute, so it gets `429 limit L2`, exactly what 01 AC4 (`:67-68`) requires. The AC1 group sends at least five requests for one fixture address in a day. If its state carries over between tests, that also crosses L2's "fourth in a day". A double that refuses by default makes every AC1/AC3 request `403 bot-check`. Card 05's implementer is back at round 1's choices: edit 01's tests (Risk 8), weaken L1/L2, or fail AC5 in review. |
| 2 | Low | `board/todo/p6-f01-01-sign-in-tests.md:67-68` against `p6-f01-05-limits-on-link-requests.md:47-48`, `plans/feature-01-accounts.md:60` | 01 AC4 says a resend "counts as a request for its record's address", with no limit named. 05 AC2 and the §Accounts interface row say it counts against L2. Risk 16 says "through L1-L3". So it is open whether a resend of an expired link for an address with no account also counts toward L3. No test can see this. | Two readers build different L3 counts for resends. The suite stays green either way. |

Notes: Scope 72a59e24 at HEAD 9c4682a. "counted by L2" and "same limits" gone; counted resend only in 01's AC4 group; 04 AC1 names no limit; 05 AC2/AC5 and plan match. Forward walk 02 → 04 → 05 clean. Each card ≤5 ACs. Ports-object rule fits the module map (rule 4, §Ports; accounts → messaging allowed); no ADR 0007 conflict. Not checked: how card 02 keeps p6-f02-01/p6-f03-09's callers on accounts working once accounts takes a ports object. Exclusivity over 79 open cards: 11 unordered pairs, none with p6-, this card or .f2; no cycle; no missing dep. known-issues-rule.sh passes; 18 lists. Not graded: .f2's record change; the stand-in's session() answer in the f01 suite (predates this fix).
````

- Round 2: PASS, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `board/todo/p6-f01-01-sign-in-tests.md:62-65` (AC2 "no session"); `plans/feature-01-accounts.md:65` (`session` row) | This predates the fix and is outside this card's finding. It is not the same cross-card class: card 06 keeps the stand-in for test-runner processes, so its answer stays the same at 02-07. In the test runner, `session(request)` with no database session returns `p6-f02-01`'s stand-in user, not `null`. Card 01 never says how its tests see "no session" (no `Set-Cookie`? no real `userId`?), and its Files to load leave out `p6-f02-01`, whose AC3 has a visitor case. | The test-writer writes AC2's cancel test as `expect(session(req)).toBeNull()`. At card 02 this returns the stand-in, so the test fails. 02 AC5 forbids switching the stand-in off and Risk 8 forbids editing the test. Goes to known-issues-f01. |
| 2 | Low | `board/todo/p6-f01-01-sign-in-tests.md:48-51` | "Nothing shared between tests" sits in a parenthesis about address and requester. It does not clearly cover the bot-check double: "passes every token unless a test in the AC4 group sets it to fail" can be read as a state that stays once set. Card 04 ignores the port, so the leak would first show at card 05. | One shared double is set to fail by the AC4 group's `403` test and never reset. At card 05, AC1/AC3 tests that run after it in the same worker get `403 bot-check`. Unlikely, because each test already starts from an empty store and builds `accounts` the same way. |
| 3 | Low | `board/todo/p6-f01-05-limits-on-link-requests.md` §Files to load (row `p6-f01-01…` "§Acceptance criteria (AC4)") against AC5 `:56-58` | 05 AC5 now cites "01's group rule" (the paragraph before 01 AC1) and the AC1-AC3 groups. Its load row narrows 01 to AC4, which leaves out that paragraph and 01 AC5's rule that the set clock measures every limit window ("never the database's `now()`"). | 05's implementer writes L2's window as `now() - interval '1 minute'` in the conditional update. The AC4 group's "fourth in a day" test fails at card 05 itself, so the error is caught and fixed there with no edit to 01's tests. This costs one round of rework. It does not break the plan. |

Notes: Scope cd011ddd at HEAD 8f9f00f plus cards 01-07, plan §Phase table, §Accounts interface, Risks 7 and 16. Round-1 H1 fixed; each group walked both ways (AC1 fits under L2/L3 at 05 from its own requester and empty store with the double passing; AC2 untouched by 03-05; AC3 one request per test for an address with an account; AC4 needs only 05; 06/07 don't change ports; stand-in unchanged in the test runner). Thresholds match ADR 0007 L2/L3 (adr/0007-sign-in.md:98-99). Low 2 stated once in the interface row; {resendOf} L3 test buildable. Regression greps clean. Every card ≤5 ACs; fix card 3. Exclusivity over 78 open cards: 10 pairs, all factory/planning; no cycle, no missing dep. known-issues-rule.sh passes, 18 lists. Not verified: how a requester (IP) is carried in a request (predates the fix).
````

Closure: Passed. Findings 1-3 to `specs/features/known-issues-f01.md`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: created by split.sh from p5-07-plan-f01-accounts round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: fixed: the counted resend moved to 01's AC4 group (card 05); 04 names no limit; the unused bot-check port pinned in the plan. Ready for review (`reviewer-plan`, Opus 5.5 high, fresh: not a reviewer of the parent).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). fix: counted resend in card 05 group; card 04 names no limit; unused port pinned
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to in-progress/. round 1 FAIL: fix High 1
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 1 FAIL recorded; fixed High 1 (01's group rule keeps AC1-AC3 inside L1-L3 and the bot check at every later card; walked both ways) and Low 2 (a resend counts against L2 and L3, stated once in §Accounts interface). Ready for round 2 (a fresh `reviewer-plan`).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 2). round 1 fix: groups stay inside L1-L3 at later cards; resend counts against L2 and L3
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 2 PASS recorded; findings 1-3 filed in known-issues-f01 §6 and named in the Files to load of `p6-f01-01` and `-05` (coordinator-delegated).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to done/. Passed: round 2 VERDICT: PASS
