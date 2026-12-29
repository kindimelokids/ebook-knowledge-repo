---
id: p5-07-plan-f01-accounts
title: "Plan feature 01 (accounts), email link and Google sign-in, for the core-first slice"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/specs/features/feature-01-accounts.md, projects/ebook-generator/plans/feature-01-accounts.md]
depends_on: [p5-01-plan-f02-order, p5-02-plan-f03-generation]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T06:42:52+0530
branch: 
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p5-07-plan-f01-accounts — Plan feature 01 (accounts), email link and Google sign-in, for the core-first slice

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
   - [Carried from p5-01](#carried-from-p5-01)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Feature 01's core part is signing up and in by email link and by Google, the app language, and the admin role (`accounts`, carried by `messaging` for the link; ADR 0007, ADR 0008; module map F1 and §Core-first slice). After this card the board holds the build cards for a buyer to have an account before ordering. The card also carries the deletion amendments of G9-G11 into the feature file, though deletion is built later.

The slice is the owner's core first (HANDOFF §Decisions 2026-12-23: order, pay, download the PDF, in English and
Hindi), built on this Mac with every outside service behind its port on a local stand-in (2026-12-28: text AI by
setting, placeholder pictures, Razorpay test mode or a fake, email and SMS to a local log). One feature, one planning
session: this card plans `feature-01-accounts` only and writes no code.

## Why these dependencies

`depends_on: [p5-01-plan-f02-order, p5-02-plan-f03-generation]`: f02's plan decides what an order needs of `accounts` (the signed-in buyer, F2 carrier) and f02's and f03's plans decide the notices sent through `notifications` and `messaging` (delay, ready, refunded). Either may cut an `accounts` or `messaging` card; this plan must see them to keep those modules' cards exclusive.

## Acceptance criteria

- [x] AC1 — Given `projects/ebook-generator/specs/features/feature-01-accounts.md`, when the plan is written, then `projects/ebook-generator/plans/feature-01-accounts.md` exists from `factory/templates/plan-table.md`, opens with an INDEX, stays at or under 300 lines, and holds a phase table (no prose plan) for the core-first part only: sign-up and sign-in by email link and by Google (ADR 0007), the link sent through `messaging` to the local log (ADR 0008), sessions, the app language, the admin role.
- [ ] AC2 — (unticked: carried by `p5-07-plan-f01-accounts.f2-link-reason-after-24h`, feature-01 AC13 after 24 h) Given the feature file's acceptance criteria, then each is either covered by a named card of this plan or listed in the plan as later (outside the core-first slice, owner 2026-12-23) with the feature or slice that will carry it; none is silently dropped (DoD §Plan, read under the core-first decision).
- [x] AC3 — Given the module exclusivity map, then no two concurrently-claimable cards share a module, counting the cards already in `board/todo/` from earlier plans: a card that shares a module with one of them `depends_on` it, by id. A module that does not exist yet is created by the first behaviour card that needs it, never by a layer card.
- [x] AC4 — Given §Finding every list, then the plan's known-issues accounting names every list the re-run `find` returns, each as `whole`, `§<n>, §<m>` or `skipped: ...` (step 4), and every entry loaded becomes exactly one of: a criterion of a named card, a spec edit made by this card to the feature file, or a drop with a one-line reason.
- [ ] AC5 — (unticked: carried by `p5-07-plan-f01-accounts.f1-resend-not-counted-yet` and `.f2-link-reason-after-24h`, a test group card 04 cannot pass; card 04 AC3) Given the cards written to `board/todo/`, then each has every task-card field, one behaviour as a vertical slice, at most 5 Given/when/then criteria, `modules` from `module-map.md`, an exact `Files to load` (sections, not whole files where a section will do, with that card's known-issues lists found by the rule), its `depends_on`, a test-writer card before it where the invariants are not obvious, and its reviewer with a model and effort by the review-depth rule (Opus 5.5 `xhigh` for payment, refund and deletion code; app code at Sonnet 5.5 `medium`, `high` for payments, refunds, deletion and page fit). Each plans against the local stand-ins, not a live service.
- [x] AC6 — Given the owner's G9, G10 and G11 (HANDOFF §Decisions 2026-12-29; `architecture/account-deletion.md:261-280`), then this card checks feature 01's deletion criteria (AC19-AC28, AC22a) against each: G9 a pack payment pending at confirmation and confirmed later is refunded in full; G10 a late capture is accepted if its purchase is unpaid and the account open, else refunded, and a plan's first or paused payment captured late is refunded at once; G11 a paid image swap running at confirmation counts as running and the deletion waits. Where the feature file is silent or disagrees (the deletion screen and final message wording included) it is amended; where it agrees, the plan cites the line. Deletion stays out of this plan's cards.
- [x] AC7 — Given the card's commits, then none touches `../ebook-app` and none edits a file outside this card's `modules`, the new cards in `board/todo/` and `plans/INDEX.md` (one row for this plan; the first plan creates it and sets row 9 of `projects/ebook-generator/INDEX.md`). A spec edit the plan needs outside `modules` is listed in the plan's Risks and the handoff log for the coordinator, not made.

### Carried from p5-01

- [x] AC8 — Given plan `plans/feature-02-order.md` Risk 14 (owner-delegated 2026-12-28: recommended option; Risk 9), then this card words in `feature-01-accounts.md` AC3 that a new account's language is the language the sign-up page was shown in (known-issues-f01 m7 (a)): not always English, and no extra question at first sign-in; with its trace to the answer.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `factory/skills/plan-feature/SKILL.md` | the sequence, cutting cards, module exclusivity, Done when |
| `factory/templates/plan-table.md` | the plan's shape; prose plans are rejected |
| `factory/templates/task-card.md` | every card this plan writes |
| `factory/standards/task-sizing.md` | what one card holds |
| `factory/standards/review-loop.md` §Finding every list | the rule; **re-run it**: the lists named below are today's `find`, a copy that may be stale |
| `factory/standards/definition-of-done.md` §Plan | the gate this card closes on |
| `factory/agents/reviewer-plan.md` | the pre-flight checklist |
| `projects/ebook-generator/board/HANDOFF.md` §Decisions made since KICKOFF | rows: 2026-12-23 core first, individual seller, current usage limit; 2026-12-24 phone matters; 2026-12-28 local first, review depth by risk, lean review; 2026-12-29 G1-G12, D1-D10. Never re-ask them |
| `projects/ebook-generator/architecture/module-map.md` | §Modules, §Allowed calls, §Flows to modules, §Core-first slice, §Rules every module keeps |
| `projects/ebook-generator/specs/features/feature-01-accounts.md` | the feature planned, whole |
| `projects/ebook-generator/specs/SPEC.md` | §Scope, §Users and roles, §F1, §Non-functional requirements, §Constraints and decisions |
| `projects/ebook-generator/adr/0007-sign-in.md` | email link, Google, sessions, limits |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the link by email, a local log now |
| `projects/ebook-generator/adr/0006-data-and-storage.md` | what an account stores; deletion and retention (for G9-G11) |
| `projects/ebook-generator/architecture/account-deletion.md` | :255-280, the OQ-D1 to OQ-D3 answers (G9-G11) |
| `projects/ebook-generator/architecture/deletion-payments.md` | the rows G9 and G10 touch (`:34` and its neighbours) |
| `projects/ebook-generator/design/app/direction-2/INDEX.md` | a02 sign-up, a03 sign-in, a04 links, a05 settings, a06 delete account |

**Known-issues lists.** Today's `find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` returns the 18 lists
below; the selection is today's reading of §Finding every list step 3 for the modules named in the Goal. Re-run the
find and `factory/scripts/tests/known-issues-rule.sh` first; if a list was added or a section's tag changed, the rule
wins over this table. Every list: read its header and INDEX (step 2).

| List | Load (step 3) |
|---|---|
| `projects/ebook-generator/adr/known-issues-adr.md` | §3 (`account-closure`, for the G9-G11 amendment only), §5 (`messaging`) |
| `projects/ebook-generator/architecture/known-issues-architecture.md` | §5 (untagged, read at Phase 5 seeding) |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/print-files/known-issues-print-files.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/prototypes/renderer-bench/known-issues-renderer-bench.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f01.md` | whole (the feature planned) |
| `projects/ebook-generator/specs/features/known-issues-f02.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f03.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f04.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f05.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f06.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f07.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f08.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f09.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f10.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f11.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/features/known-issues-f12.md` | INDEX only; step 3 skips it today: names only features and modules this plan does not touch |
| `projects/ebook-generator/specs/known-issues-spec.md` | whole (its header: read at every Phase 5 planning card) |

## Out of scope

- Writing or scaffolding any code in `../ebook-app` (the manager pattern; drift protocol in the skill).
- Planning any other feature, or editing another feature's file. 
- The parts of `feature-01-accounts` outside the core-first slice: password and phone with a one-time code, text messages, and account deletion (`account-closure`, `ledger`: module map §Core-first slice). They are listed in the plan as later,
  not cut into cards now.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29 (round 1 fix), 1 item fixed beyond the
  Highs: the f01 list's new section is tagged `jobs` and `app`, so it is named in the plan's accounting (its own row).
  Before round 1, the same checklist on 2026-12-29 fixed 3 items (f03 §5 loaded, f02 whole, card 06's Files to load).

Round 1 fix (Highs 1-3 only; Medium 4 and Lows 5-6 filed in `known-issues-f01.md` §p5-07-plan-f01-accounts round 1,
findings 4-6; Lows 5 and 6 also fixed, as they are this plan's own text):

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| H1 — card 02 AC2 required 01's AC2 tests, half of which need card 04's email-link routes | Yes: 01 AC2 (at `8201392`) tested "an email link for its address is opened … and the reverse"; `POST /api/auth/link` is 04's (phase 13), 02 is phase 6 | 01's tests are named groups per criterion (`p6-f01-01…md:45-47`); AC2 is the Google half only (`:57-60`), AC3 the email-link half of one account per address, both ways (`:61-63`); old AC4 and AC5 merged into AC5 (`:69-74`) to stay at 5. 02 AC2 passes only the AC2 group and requires no AC1/AC3/AC4 test (`p6-f01-02…md:51-55`); 04 AC2 proves AC9 both ways (`p6-f01-04…md:52-55`) and AC5 passes the AC1 and AC3 groups (`:67-69`); 05 AC5 passes the AC4 group (`p6-f01-05…md:55`); plan test-first note (`plans/feature-01-accounts.md:41-44`) and AC9 row | Walking each group against the card that must pass it: AC2 group uses only the Google paths and the fake (built by 02); AC1/AC3 groups use `/api/auth/link` (04); AC4 group the limits (05). `grep -n "p6-f01-01" board/todo/p6-f01-0*.md` shows no card asks for a group it cannot reach |
| H2 — "send a new link" had no source for the address; `invalid` has none at all | Yes: card 07 AC1 (at `8201392`) "for the same address" incl. `invalid`; the redirect carried no address; 04 AC3's record held none | Risk 16 (owner-delegated, 4 options weighed): the record keeps the address, language and return path, deleted 24 h after issue; `expired`/`used` redirect with the record's unguessable `resend` reference, `invalid` with none; `POST /api/auth/link` takes `{resendOf}` or answers `400 resend-unknown` (`plans/feature-01-accounts.md` §Accounts interface `:57-58`, Risk 16 `:197`); 01 AC1 tests it (`p6-f01-01…md:49-56`); 04 AC1, AC3 build it (`p6-f01-04…md:45-51, :56-61`); 07 AC1 posts the reference and asks for the address on `invalid` or `resend-unknown` (`p6-f01-07…md:42-46`) | Each refusal walked: `expired`/`used` → reference → resend to the record's address, no address in a URL; `invalid` → address asked; reference past 24 h → `resend-unknown` → address asked. The interface 01 AC5 pins now holds all of it |
| H3 — the stand-in switched off in card 02, before any real local sign-in, and earlier suites had no way to get the setting | Yes: 02 AC5 (at `8201392`) "off by default"; real local sign-in arrives with 06 (phase 15); `p6-f03-10` to `-16` unordered against 02; 02 holds no `tests/f02-*`/`f03-*` | 02 leaves the stand-in as `p6-f02-01` left it (`p6-f01-02…md:62-66`, Goal, Out of scope). 06 AC5 switches it off only in local development, keeps it for processes the test runner starts so earlier suites need no setting or edit, and start-up refuses it elsewhere (`p6-f01-06…md:65-69`); 06 now depends on `p6-f03-16` (`:9`), the last run on this Mac that uses it; Risk 3 rewritten with options (`plans/feature-01-accounts.md:184`); §Accounts interface `session` row | Exclusivity script: 06 reaches f03-16; `p6-f09-11` (the only later on-Mac run) follows 07 and signs up a new local user for real. The switch lives in `src/app`/`accounts`, both 06's modules |

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `plans/feature-01-accounts.md:3-11` (INDEX), `:24-45` phase table, 197 lines (`wc -l`) | Yes |
| AC2 | `plans/feature-01-accounts.md:88-103`: AC1-AC31, AC22a, AC22b each a card or later with its carrier (AC1's prices now `p6-f09-06`) | Yes |
| AC3 | `plans/feature-01-accounts.md:65-86`; the script below: 79 open cards (`p5-05`'s 11 included), 13 unordered pairs, none with a `p6-` card, no cycle, no missing dependency | Yes |
| AC4 | `plans/feature-01-accounts.md:113-167`: 18 lists named (f03 §6, §7 recorded as skipped); 91 entries, plus this plan's own round-1 section; `known-issues-rule.sh` passes | Yes |
| AC5 | `board/todo/p6-f01-01` … `-07`: every field; 5, 5, 3, 5, 5, 5, 5 criteria; Files to load by section with each card's lists; test-writer 01's named groups before 02, 04, 05; Opus 5.5 `high` / Sonnet 5.5 `medium` | Yes |
| AC6 | `plans/feature-01-accounts.md:105-111` (AC21 `:115-117`, AC26 `:146-148` cited); `specs/features/feature-01-accounts.md` AC19 `:105-112`, AC22a `:124-128`, AC22b `:129-133`, AC24 `:136-141`, AC25 `:142-145`, AC28 `:152-156`, rows G9-G11 `:230-232` | Yes |
| AC7 | `git show --stat` of this card's commits: the feature file, the plan, `plans/INDEX.md` row 3, the seven cards, `known-issues-f01.md` (the review's own findings, `review-loop.md` §Follow-up cards) and this card | Yes |
| AC8 | `specs/features/feature-01-accounts.md:46-49` (AC3), row D4 `:229` | Yes |

Exclusivity method (for the reviewer to re-run): read every card in `board/{todo,in-progress,review,blocked}/`, take
`modules` and `depends_on` from the frontmatter, close `depends_on` transitively, and report every pair of cards that
share a module (equal paths, or one a parent directory of the other) with neither reaching the other. Result on
2026-12-29 after the fix: 13 pairs, all among factory cards or `p0f-55-lean-review.m1-gathered` against the planning
cards (this one included, plan Risk 10); none with a `p6-` card. `factory/scripts/tests/any-tool.sh` and
`known-issues-rule.sh` pass.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28; `orchestrator.md` §Cost discipline). Author: `planner`, Opus 5.5 at `high`. The deletion amendments are paper: `high`; deletion **code** is reviewed at `xhigh` when it is planned.
- Round 1: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | `board/todo/p6-f01-02-google-sign-in.md:51-54` (with `p6-f01-01-sign-in-tests.md:51-53`) | Card 02's AC2 requires "`p6-f01-01`'s AC2 tests pass unchanged". But 01 AC2 tests "an email link for its address is opened … reaches that account, and the reverse". That needs `POST /api/auth/link` and `GET /api/auth/link/open` plus `accounts`' one-time record, and card 04 builds those (phase 13, after `p6-f03-15`). | When card 02 is built (phase 6), the email-link half of 01's AC2 tests cannot pass. The implementer has three bad options: build part of card 04's scope early, change 01's tests (Risk 8 forbids that), or fail AC2 in review. |
| 2 | High | `board/todo/p6-f01-07-refusals-and-sign-out.md:42-44` | AC1 says the refusal screen's "send a new link" action "sends a new link for the same address", and this includes `invalid`. Nothing holds that address: an unknown token has none by definition. The interface's redirect `302 /sign-in?refused=expired \| used \| invalid` (plan:56) carries no address. Card 04 AC3's one-time record holds "token hash, kind, issue time, used or voided time", also no address. Card 01 AC4 fixes the interface exactly, and card 07 may not edit the suite. | A person asks for a link on a computer and opens it on a phone, or opens a mangled link. They reach A03 `#s-recov`, and the card's AC1 cannot be met for `invalid` at all. For `expired`/`used` it can only be met by adding the address to the redirect URL (a privacy leak, and it changes the interface 01's tests pin) or by adding a field to card 04's record. Either way card 07 fails review or needs a split. |
| 3 | High | `board/todo/p6-f01-02-google-sign-in.md:61-64`; plan:180 (Risk 3) | The `p6-f02-01` stand-in user is replaced at the wrong point. `p6-f02-01` defines it as "a fixed local test user, local mode only", always on locally, and the f02/f03 cards were planned on that. Card 02 makes it "off by default" in phase 6. The only real way to sign in locally arrives with card 06's route and screens (phase 15, after `p6-f03-15`). AC5 also does not say how the earlier suites get "the setting on": card 02 holds only `package.json` and `m/accounts`, not `tests/f02-*` or `tests/f03-*`. Risk 3 (a)'s reason, "locally a person signs in for real through the local log", is only true from card 06 on. | `p6-f03-10` to `-16` are not ordered against card 02, so they may be built after it. If so: `p6-f03-15` AC1 ("Given a signed-in user … opens My Library") and `p6-f03-16`'s on-this-Mac run to My Library get a visitor, are redirected to a sign-in screen that does not exist yet, and their cards never mention the setting. If an earlier suite reads the default, it goes red when card 02 merges, and card 02 cannot fix it inside its modules. |
| 4 | Medium | `board/todo/p6-f01-06-sign-in-screens.md:58-61`; `p6-f01-02`:44-47 | Card 02 publishes `UserSignedUp` on `accounts.events`, a queue the module map gives to `accounts` and ADR 0002 sets up at `adr/0002-hosting-and-jobs.md:107` (5,000 tries, 60 s to 540 s backoff, 10-year retention). No f01 card defines that queue or registers it in the worker entry: card 06 AC4 registers only `messaging.signin`. Compare `p6-f03-12` AC5, which does this for `generation.events`. | In the running app, the first sign-up's enqueue goes to a queue nobody defined, so it errors (and sign-up may roll back if the enqueue is inside the `db.tx`). Or the queue gets created with default settings instead of ADR 0002's, which weakens at-least-once delivery for the sign-up credits that `ledger` will use later. |
| 5 | Low | `plans/feature-01-accounts.md:123` | The f03 accounting row names §4 and §5 as loaded and §2 and §3 as skipped, but leaves out §6 (`p5-02…f1-image-count-per-chapter`; tagged `catalog`, `metering`, `images`, `validator`, `generation`), which was in the list at `7ccda08`. Skipping it is correct by its tags; the record is incomplete under step 4. | A later checker can't tell whether §6 was skipped on purpose or missed. |
| 6 | Low | `plans/feature-01-accounts.md:108` | Card AC6 asks the plan to cite the line where feature 01 already agrees with G9-G11. The plan cites AC21 and AC26 by id only, with no line number. | Wording only. |

Notes: Reviewed at HEAD 8201392. Exclusivity over 69 open cards (parent/child as one, following depends_on): 14 unordered pairs, none with a p6- card; no cycles; all deps on board; matches pre-flight. p5-05 had pushed no cards yet; p5-02 .f1/.f2 added no app card — coordinator must re-run when those land. Card 02 depending on f03-03 correct (last open card on package.json). Known issues: find run, known-issues-rule.sh passes; all 18 lists named; f01 14/14, f02 whole, f03 §4-§5, f12 whole, spec 18, adr §3/§5, arch §5/§7 accounted. Review depth: no payment/refund/account-deletion code; high/medium correct. Feature edits inside modules; G9-G11 agree with account-deletion.md:261-280 and deletion-payments.md:31-69. f01 AC1/AC3 left to p5-05/p5-06 acceptable per Risk 9. Not checked: Better Auth's real routes on the pinned version; whether p6-f02-01's tests read the stand-in default.
````

- Fix: H1 reproduced / 01's tests split into named groups (AC2 Google half, AC3 email-link half), 02 passes only AC2,
  04 passes AC1 and AC3 / verified by walking each group against the card that builds its routes.
- Fix: H2 reproduced / Risk 16 (a): the one-time record keeps the address for 24 h; `expired`/`used` carry a `resend`
  reference, `invalid` asks for the address; plan interface, 01 AC1, 04 AC1/AC3, 07 AC1 / verified by walking each refusal.
- Fix: H3 reproduced / 02 leaves the stand-in alone; 06 AC5 switches it off in local development only, keeps it for the
  test runner, depends on `p6-f03-16`; Risk 3 rewritten / verified by the exclusivity script and the declared modules.

- Round 2: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`; round-1 Highs 1-3 confirmed fixed)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | `board/todo/p6-f01-01-sign-in-tests.md:54-55` (AC1 group); `p6-f01-04-email-link-sign-in.md:49-51, :68-69`; `p6-f01-05-limits-on-link-requests.md:47, :55` | This is new in the H2 fix, and it repeats round-1 H1's defect. Card 01's AC1 group now tests that "`{resendOf}` sends a new link to the same address, **counted by L2**". Card 04 must pass the AC1 group unchanged (04 AC5), but L2 is card 05's work (05 AC2, "a resend counts"). Card 05 passes only the AC4 group. Card 04 AC1 also says the resend goes "through the same limits", which do not exist until card 05. | Card 01's test-writer puts the resend-counted check in `f01-ac1-…`, as the card's group rule requires (`:45-47`). The only way to see the count is an L2 `429` after the resend. At card 04 (phase 13) there is no L2, so that test cannot pass. The implementer then has the round-1 choices again: build part of card 05 early, edit 01's tests (Risk 8 forbids it), or fail AC5 in review. |
| 2 | High | `board/todo/p6-f01-04-email-link-sign-in.md:56-61` (AC3); `plans/feature-01-accounts.md:58, :197` (Risk 16) | The fix deletes the whole one-time record, "it and its address", 24 h after issue. That record is also the only way to know a link's reason (ADR 0007 Decision 4, `adr/0007-sign-in.md:46-48`: "refuses a used, voided or expired record with that reason"). After 24 h an expired or used link has no record, so it is an unknown token, which is `invalid` (01 AC1). Card 04 AC3 then contradicts itself: "a link opened after its hour … refused as `expired`" against "deleted 24 hours after issue". Risk 16 weighs four options but does not mention this cost. No test covers an open after 24 h. | A buyer asks for a link in the evening and opens the email the next evening (25 h later). Feature-01 AC13 says an expired link (after 1 hour) is "refused with the reason and an offer to send a new one". The buyer is told instead that the link is invalid or wrong and is asked to type their address. A link already used and opened again the next day gets the same answer. Card 04's reviewer grades against a criterion that cannot be met for this case. 01's suite stays green, so the AC13 and ADR 0007 break survives to launch. |
| 3 | Medium | `board/todo/p6-f01-04-email-link-sign-in.md:59`; `p6-f01-06-sign-in-screens.md:61-64` (AC4) | No card says what deletes the record 24 h after issue. Card 04 holds no scheduler or worker entry. Card 06 AC4 registers only `messaging.signin`. 01 AC1 tests only the behaviour (`resend-unknown`), not that the row is gone. | Suppose it is built as "refuse after 24 h" with no sweep. Then a person who asked for a link and never came back keeps their address in `accounts_links` for good, against Risk 16's "deleted 24 hours after issue", and no test or reviewer sees it. |
| 4 | Medium | `plans/feature-01-accounts.md:130` (f04-f11 row: "no `Module:` tag in any"); `p6-f01-06-sign-in-screens.md:88-93` | `known-issues-f09.md` §4 (`p5-05-plan-f09-payments round 1, findings 2-10`, `:171-176`) is tagged `orders`. Card 06 schedules `orders`. The section landed at `fb04fa3`, 1 minute after the fix commit `8ad887b7`, so the plan's step-4 record is now out of date and card 06's Files to load leaves it out. No failure scenario identified for the sign-in cards: its `orders` entry (finding 4) is a decline reason on the pay screen. | A later checker running step 3 finds a section the plan does not account for. |
| 5 | Low | `plans/feature-01-accounts.md:148` | The f02 §4 round 2 finding 1 row still says card 02 makes "the stand-in off by default". After the H3 fix, card 02 does not switch it off (02 AC5, Risk 3). | A reader of the accounting gets the stand-in's state wrong for cards 02-05. |
| 6 | Low | `architecture/account-deletion.md:30` (not this card's module) | The one-time record in `accounts_links` now holds an address, and possibly no user id. The deletion row says only "erased", which suggests `eraseUser(userId)`. The plan gives the coordinator no note for the deletion plan. | If the deletion code erases by user id, an erased user's address can stay in `accounts_links` for up to 24 h after erasure. |

Notes: Reviewed at HEAD f85209b. H1 fixed for Google, AC3, AC4 (02 → AC2, 04 → AC1/AC3, 05 → AC4); finding 1 is a new leak into the AC1 group. H2 fixed in substance (redirect carries only an unguessable reference; screen shows no address; invalid and resend-unknown ask for the address); the fix brought in findings 1-3. H3 fixed (stand-in in m/accounts per p6-f02-01, mode check at start-up in src/app, both card 06's modules; three modes; card 02 leaves it alone; f03-16 reaches no f01 card). Exclusivity over 79 open cards: 13 unordered pairs, none with p6-, no cycle, no missing dep. known-issues-rule.sh passes, find 18 lists. Plan 197 lines, cards ≤113 lines, 3-5 criteria, INDEX-first. Round-1 Medium 4 / Lows 5-6 not re-raised. Not checked: how p6-f02-01 lets a test act as a visitor while the stand-in is on (card 06 AC3/AC5).
````

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator after the Phase 4 gate (HANDOFF §Next action). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: plan written (`plans/feature-01-accounts.md`), seven cards `p6-f01-01` to
  `-07` in `todo/`, feature 01 amended (AC3/D4, AC8, AC19, AC22a, AC22b, AC24, AC25, AC28, rows G9-G11). Worked in the
  new checkout `knowledge-repo-p4-07` (cloned per README §Running two sessions at once; it did not exist). **For the
  coordinator** (plan Risks 9-13, 15): SPEC F1 failure modes for G9, G10, G11; SPEC glossary terms (f01 m9);
  `specs/INDEX.md` row 01 line count 253 → 270; SIGN-OFF's delegated list gets f01 D4; G10's open-account half into
  feature 09 (`p5-05`); prices on public pages and My Library's empty state have no card (`p5-05`, `p5-06`);
  `p0f-55-lean-review.m1-gathered` overlaps this card; re-run exclusivity after `p5-05` and the `p5-02` fix cards land.
  Next: `reviewer-plan`, Opus 5.5 `high`.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1). plan feature-01-accounts (core: email link, Google, sessions, language, admin): 7 cards p6-f01-01..07; feature 01 amended for D4, G9-G11; pre-flight and exclusivity done
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to in-progress/. round 1 FAIL: fix Highs 1-3
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 1 FAIL recorded; fixed Highs 1-3 (table in Pre-flight); Medium 4 and
  Lows 5-6 filed in `known-issues-f01.md` (Lows also fixed). Card ids and order kept, so `p6-f09-04` → `p6-f01-07`
  holds. New for the coordinator: card 06 now depends on `p6-f03-16`; the f01 list's new section is tagged `accounts`,
  `jobs`, `app`, so later cards on `jobs` or `app` (e.g. `p6-f09-04`) load it by the rule. Next: round 2, a fresh
  `reviewer-plan`.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 2). round 1 fix: Highs 1-3 fixed (test groups split, resend reference, stand-in until card 06); Medium 4, Lows 5-6 filed

## Review — round 2 outcome: SPLIT

Split: Highs 1-2 to `p5-07-plan-f01-accounts.f1-resend-not-counted-yet` and
`p5-07-plan-f01-accounts.f2-link-reason-after-24h` (f2 depends on f1: both edit cards 01, 04 and the plan). AC2 and AC5
stay unticked, carried by them; AC1, AC3, AC4, AC6, AC7, AC8 passed. Round 2 findings 3-6 are in `known-issues-f01.md`
§p5-07-plan-f01-accounts round 2, findings 3-6 (finding 4 leaves AC4's record one section short, after `p5-05`'s list
landed; finding 6 for the deletion plan, via the coordinator).

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| resend-not-counted-yet | `p5-07-plan-f01-accounts.f1-resend-not-counted-yet` |
| link-reason-after-24h | `p5-07-plan-f01-accounts.f2-link-reason-after-24h` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 2 FAIL; split into 2 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 2 bookkeeping: verdict recorded, split (Highs 1-2 to .f1-resend-not-counted-yet, .f2-link-reason-after-24h; f2 depends on f1), fix cards filled (modules: the plan and the named `p6-f01-` cards; reviewer `reviewer-plan`, Opus 5.5 high), findings 3-6 filed in known-issues-f01.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to done/. Split: round 2 Highs to p5-07-plan-f01-accounts.f1-resend-not-counted-yet, p5-07-plan-f01-accounts.f2-link-reason-after-24h
