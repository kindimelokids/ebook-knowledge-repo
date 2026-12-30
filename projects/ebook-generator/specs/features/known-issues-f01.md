# Known issues — feature 01, accounts

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 14 open `p2-02-feature-01-accounts.…` follow-up cards, under
> `factory/standards/review-loop.md` §Follow-up cards. One entry per card: its id, severity, source, title, Goal and
> acceptance criteria, copied word for word. "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 01
2. [Medium](#medium) — 6 entries; each can change a criterion of `feature-01-accounts.md`
3. [Low](#low) — 8 entries; wording, pointers, order
4. [p5-07-plan-f01-accounts round 1, findings 4-6](#p5-07-plan-f01-accounts-round-1-findings-4-6) — `accounts`, `jobs`, `app`: no f01 card defines or registers the `accounts.events` queue `UserSignedUp` is published on; Lows: the plan's f03 row leaves out §6; AC21 and AC26 cited without lines
5. [p5-07-plan-f01-accounts round 2, findings 3-6](#p5-07-plan-f01-accounts-round-2-findings-3-6) — `accounts`, `app`, `orders`, `account-closure`: nothing deletes the one-time record at 24 h; known-issues-f09 §4 (tagged `orders`) unaccounted; Lows: a stale stand-in line in the accounting; `accounts_links` addresses and erasure by user id
6. [p5-07-plan-f01-accounts.f1-resend-not-counted-yet round 2, findings 1-3](#p5-07-plan-f01-accountsf1-resend-not-counted-yet-round-2-findings-1-3) — `accounts`, `tests`: how card 01's tests see "no session" with the stand-in on; Lows: the bot-check double reset per test; card 05's load row narrows card 01 to AC4
7. [p5-07-plan-f01-accounts.f2-link-reason-after-24h round 1, findings 1-6](#p5-07-plan-f01-accountsf2-link-reason-after-24h-round-1-findings-1-6) — `accounts`, `jobs`, `app`, `account-closure`: no card defines `accounts.links` before card 06 registers it; the queue and tombstones missing from the map and account-deletion; the handler export and table shape unfixed; Lows: queue settings mislabelled, `runAt`'s clock, `expired`/`used` not paired
8. [p5-author-name-on-the-book round 1, finding 4](#p5-author-name-on-the-book-round-1-finding-4) — `accounts`: feature-01's data in, out and persisted do not name the Google name `accounts` now keeps (feature-02 D4)

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 01, beside
  [feature-01-accounts.md](feature-01-accounts.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card or a spec edit the planning card makes, citing its
  card id; one that no longer applies is dropped with a line why, on the planning card. No card is filed per entry.
  The rule, and who grades a spec edit: `factory/standards/review-loop.md` §Follow-up cards.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F01-F06.md](../ANSWERS-F01-F06.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### m1-preview-at-deletion
`p2-02-feature-01-accounts.m1-preview-at-deletion` · Medium · review of p2-02-feature-01-accounts round 1, 2026-12-23 (finding 4, Medium)
**Feature 01: a free preview running when deletion is confirmed**

AC24 stops a free preview still being made at confirmation and calls it an assumption; letting it finish is a real alternative (AC25 lets the user watch running work, AC27 lets them cancel), and whether a stopped preview counts toward R45's 3 a month is unstated.

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if delegated) whether a running free preview is stopped or finishes at deletion confirmation, and whether a stopped one counts toward R45; AC24 follows, traced to that answer.
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

### m2-free-actions-while-waiting
`p2-02-feature-01-accounts.m2-free-actions-while-waiting` · Medium · review of p2-02-feature-01-accounts round 1, 2026-12-23 (finding 5, Medium)
**Feature 01: free edits, image swaps and previews while a deletion waits**

AC25 lists what is refused while a deletion waits (order, buy, fix, rewrite, check) but not free text edits, image swaps or starting a free preview, while Q4 says "read-only".

- [ ] AC1 — AC25 says, for each of free text edit, image swap and free preview, whether it is refused while the deletion waits, traced to Q4 ("read-only") or to an owner answer if it is a choice.
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

### m3-allowance-after-cancel
`p2-02-feature-01-accounts.m3-allowance-after-cancel` · Medium · review of p2-02-feature-01-accounts round 1, 2026-12-23 (finding 6, Medium)
**Feature 01: this month's allowance after a cancelled deletion**

AC27 returns "every credit it holds" after a cancelled deletion and keeps the plan cancelled, but does not say whether this month's remaining plan allowance is still held; AC19 counts it among the credits given up.

- [ ] AC1 — The owner chooses (or delegates) whether the remaining allowance survives a cancelled deletion; AC27 states what a user with 40 allowance credits left holds after cancelling, traced to that answer.
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

### m4-account-exists-disclosure
`p2-02-feature-01-accounts.m4-account-exists-disclosure` · Medium · review of p2-02-feature-01-accounts round 1, 2026-12-23 (finding 7, Medium)
**Feature 01: whether sign-up reveals that an address has an account**

AC10 (an assumption) tells a person signing up with a password that the address already has an account, while AC12 deliberately says only "email or password is wrong"; revealing that an account exists is a product and security choice.

- [ ] AC1 — The owner chooses (or delegates) whether sign-up and reset screens reveal that an address has an account; AC10 (and AC12, AC14 if they change) follow, traced to that answer.
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

### m5-no-refund-on-delete
`p2-02-feature-01-accounts.m5-no-refund-on-delete` · Medium · review of p2-02-feature-01-accounts round 1, 2026-12-23 (finding 8, Medium)
**Feature 01: no delivered book refunded because of a deletion, as behaviour**

F1's "no delivered book is refunded because of a deletion" is only text on the deletion screen (AC19), not a behaviour criterion.

- [ ] AC1 — A Given/when/then criterion states that deleting an account with a delivered book still inside its 7-day fix window issues no refund and returns no credits for it, traced to R48.
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

### m10-late-mandate-debit
`p2-02-feature-01-accounts.m10-late-mandate-debit` · Medium · review of p2-02-feature-01-accounts round 2, 2026-12-23 (finding 1, Medium)
**Feature 01: a renewal debit taken after a late mandate cancellation**

AC22 covers only a debit whose 24-hour notice went out before the deletion was confirmed. AC21 says no later renewal debit is taken, but nothing says what happens to a debit the issuer takes anyway after acting late on the mandate cancellation, nor how the user is told after their address is gone (AC28).

- [ ] AC1 — A criterion settles a renewal debit taken after the confirmation without an earlier notice: whether it is refunded in full at once and how the user is told, given that no address is kept (Q10); asked of the owner, or "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

## Low

### m6-phone-lockout-reset
`p2-02-feature-01-accounts.m6-phone-lockout-reset` · Low · review of p2-02-feature-01-accounts round 1, 2026-12-23 (finding 9, Low)
**Feature 01: lockout offer for a phone-only account**

AC15 offers a password reset after 5 wrong codes, including to a phone-only account, which has no password.

- [ ] AC1 — AC15 says what a locked-out phone-only account is offered instead of a password reset, traced to Q7 or an owner answer.
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

### m7-language-without-picking
`p2-02-feature-01-accounts.m7-language-without-picking` · Low · review of p2-02-feature-01-accounts round 1, 2026-12-23 (finding 10, Low)
**Feature 01: account language when the picker is never used**

AC3 gives the account "the app language they picked (AC2)" but does not cover a visitor who never touches the picker.

- [ ] AC1 — AC3 states the account language for a visitor who never uses the picker (the language the screen was shown in, AC2, or an owner answer if a choice).
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

### m8-malformed-input-and-pending-life
`p2-02-feature-01-accounts.m8-malformed-input-and-pending-life` · Low · review of p2-02-feature-01-accounts round 1, 2026-12-23 (finding 11, Low)
**Feature 01: malformed email or phone, and how long an unverified sign-up lasts**

No criterion covers a malformed phone number or email address, nor how long an unverified email-and-password sign-up lasts.

- [ ] AC1 — Error-path criteria for a malformed email and a malformed phone number, and a criterion for when an unverified sign-up lapses (asked of the owner if a choice).
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

### m9-terms
`p2-02-feature-01-accounts.m9-terms` · Low · review of p2-02-feature-01-accounts round 1, 2026-12-23 (finding 12, Low)
**Feature 01: one term each for phone-only account, app language and payment records**

"Account made by phone code", "phone-only account" and "phone-code account" name one thing; "app language" and "user's language" are not in the glossary; AC30's "its payment records" differs from "the payment records the law requires".

- [ ] AC1 — The feature file uses one term for each; any new term is listed for `p2-15` to add to SPEC.md's glossary.
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

### m11-screen-refund-wording
`p2-02-feature-01-accounts.m11-screen-refund-wording` · Low · review of p2-02-feature-01-accounts round 2, 2026-12-23 (finding 2, Low)
**Feature 01: the deletion screen's refund wording for a failing fix**

AC19 says both that a per-book payment refunded by a failing order or fix is still refunded and that no delivered book is refunded. A fix is always of a delivered book, and F1's qualifier "because of a deletion" was dropped.

- [ ] AC1 — AC19's wording keeps F1's "because of a deletion", so a running fix that proves unfixable and is refunded (AC26) does not contradict the screen.
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

### m12-void-signup-new-link
`p2-02-feature-01-accounts.m12-void-signup-new-link` · Low · review of p2-02-feature-01-accounts round 2, 2026-12-23 (finding 3, Low)
**Feature 01: a new link for a voided sign-up**

AC31 refuses a voided sign-up's link "as used (AC7)", and AC7 offers to send a new link; nothing says what a new link does for a sign-up that is void.

- [ ] AC1 — AC31 says what opening a voided sign-up's link offers (sign in or reset rather than a new link), with no loop.
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

### m13-ac8-pointer
`p2-02-feature-01-accounts.m13-ac8-pointer` · Low · review of p2-02-feature-01-accounts round 2, 2026-12-23 (finding 4, Low)
**Feature 01: AC8's pointer to signing in**

AC8's "signs in (AC10)" points to the wrong criterion; AC10 is the refusal of a password sign-up for an existing address.

- [ ] AC1 — AC8 points to the criterion for signing in (AC11).
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

### m14-ac31-order
`p2-02-feature-01-accounts.m14-ac31-order` · Low · review of p2-02-feature-01-accounts round 2, 2026-12-23 (finding 5, Low)
**Feature 01: AC31 out of numeric order**

AC31 sits between AC10 and AC11 in the criteria and between AC28 and AC29 in Traceability.

- [ ] AC1 — Criteria and Traceability rows read in numeric order (moved or renumbered, with every pointer to them updated).
- [ ] AC2 — Any owner answer is recorded on this card for `p2-15` to carry into SPEC.md (F1) and TRACEABILITY.md.

## p5-07-plan-f01-accounts round 1, findings 4-6

Source: `board/*/p5-07-plan-f01-accounts.md` §Review, round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high,
FAIL on Highs 1-3, fixed on the card), on `plans/feature-01-accounts.md` and the cards `p6-f01-01` to `-07` at
`8201392`. Copied word for word (`review-loop.md` §Follow-up cards).
Modules: `accounts`, `jobs`, `app` (`module-map.md`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | `board/todo/p6-f01-06-sign-in-screens.md:58-61`; `p6-f01-02`:44-47 | Card 02 publishes `UserSignedUp` on `accounts.events`, a queue the module map gives to `accounts` and ADR 0002 sets up at `adr/0002-hosting-and-jobs.md:107` (5,000 tries, 60 s to 540 s backoff, 10-year retention). No f01 card defines that queue or registers it in the worker entry: card 06 AC4 registers only `messaging.signin`. Compare `p6-f03-12` AC5, which does this for `generation.events`. | In the running app, the first sign-up's enqueue goes to a queue nobody defined, so it errors (and sign-up may roll back if the enqueue is inside the `db.tx`). Or the queue gets created with default settings instead of ADR 0002's, which weakens at-least-once delivery for the sign-up credits that `ledger` will use later. |
| 5 | Low | `plans/feature-01-accounts.md:123` | The f03 accounting row names §4 and §5 as loaded and §2 and §3 as skipped, but leaves out §6 (`p5-02…f1-image-count-per-chapter`; tagged `catalog`, `metering`, `images`, `validator`, `generation`), which was in the list at `7ccda08`. Skipping it is correct by its tags; the record is incomplete under step 4. | A later checker can't tell whether §6 was skipped on purpose or missed. |
| 6 | Low | `plans/feature-01-accounts.md:108` | Card AC6 asks the plan to cite the line where feature 01 already agrees with G9-G11. The plan cites AC21 and AC26 by id only, with no line number. | Wording only. |

**Status after the round-1 fix** (2026-12-29): findings 5 and 6 fixed in the plan (the f03 row names §6 and §7 as
skipped; AC21 and AC26 cited with their lines). Finding 4 open, for whoever builds `p6-f01-02` and `p6-f01-06` (both
load this list whole).

## p5-07-plan-f01-accounts round 2, findings 3-6

Source: `board/*/p5-07-plan-f01-accounts.md` §Review, round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high,
FAIL on Highs 1-2, split into `p5-07-plan-f01-accounts.f1-resend-not-counted-yet` and `.f2-link-reason-after-24h`), on
`plans/feature-01-accounts.md` and the cards `p6-f01-01` to `-07` at `f85209b`. Copied word for word
(`review-loop.md` §Follow-up cards).
Modules: `accounts`, `app`, `orders`, `account-closure` (`module-map.md`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | `board/todo/p6-f01-04-email-link-sign-in.md:59`; `p6-f01-06-sign-in-screens.md:61-64` (AC4) | No card says what deletes the record 24 h after issue. Card 04 holds no scheduler or worker entry. Card 06 AC4 registers only `messaging.signin`. 01 AC1 tests only the behaviour (`resend-unknown`), not that the row is gone. | Suppose it is built as "refuse after 24 h" with no sweep. Then a person who asked for a link and never came back keeps their address in `accounts_links` for good, against Risk 16's "deleted 24 hours after issue", and no test or reviewer sees it. |
| 4 | Medium | `plans/feature-01-accounts.md:130` (f04-f11 row: "no `Module:` tag in any"); `p6-f01-06-sign-in-screens.md:88-93` | `known-issues-f09.md` §4 (`p5-05-plan-f09-payments round 1, findings 2-10`, `:171-176`) is tagged `orders`. Card 06 schedules `orders`. The section landed at `fb04fa3`, 1 minute after the fix commit `8ad887b7`, so the plan's step-4 record is now out of date and card 06's Files to load leaves it out. No failure scenario identified for the sign-in cards: its `orders` entry (finding 4) is a decline reason on the pay screen. | A later checker running step 3 finds a section the plan does not account for. |
| 5 | Low | `plans/feature-01-accounts.md:148` | The f02 §4 round 2 finding 1 row still says card 02 makes "the stand-in off by default". After the H3 fix, card 02 does not switch it off (02 AC5, Risk 3). | A reader of the accounting gets the stand-in's state wrong for cards 02-05. |
| 6 | Low | `architecture/account-deletion.md:30` (not this card's module) | The one-time record in `accounts_links` now holds an address, and possibly no user id. The deletion row says only "erased", which suggests `eraseUser(userId)`. The plan gives the coordinator no note for the deletion plan. | If the deletion code erases by user id, an erased user's address can stay in `accounts_links` for up to 24 h after erasure. |

**Status at the split** (2026-12-29): finding 3 done by `.f2-link-reason-after-24h` (plan Risk 17: an `accounts.links`
job blanks the fields at 24 h, card 06 registers it; PASS 2026-12-29); findings 4, 5 and 6 are open, for the fix cards' authors, the coordinator (6: the
deletion plan, `architecture/account-deletion.md`) and the builders of `p6-f01-06`.

## p5-07-plan-f01-accounts.f1-resend-not-counted-yet round 2, findings 1-3

Source: `board/*/p5-07-plan-f01-accounts.f1-resend-not-counted-yet.md` §Review, round 2 (2026-12-29, a fresh
`reviewer-plan`, Opus 5.5 high, PASS), on `cd011ddd` and the cards `p6-f01-01` to `-07`. Copied word for word
(`review-loop.md` §Follow-up cards).
Modules: `accounts`, `tests` (`module-map.md`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `board/todo/p6-f01-01-sign-in-tests.md:62-65` (AC2 "no session"); `plans/feature-01-accounts.md:65` (`session` row) | This predates the fix and is outside this card's finding. It is not the same cross-card class: card 06 keeps the stand-in for test-runner processes, so its answer stays the same at 02-07. In the test runner, `session(request)` with no database session returns `p6-f02-01`'s stand-in user, not `null`. Card 01 never says how its tests see "no session" (no `Set-Cookie`? no real `userId`?), and its Files to load leave out `p6-f02-01`, whose AC3 has a visitor case. | The test-writer writes AC2's cancel test as `expect(session(req)).toBeNull()`. At card 02 this returns the stand-in, so the test fails. 02 AC5 forbids switching the stand-in off and Risk 8 forbids editing the test. Goes to known-issues-f01. |
| 2 | Low | `board/todo/p6-f01-01-sign-in-tests.md:48-51` | "Nothing shared between tests" sits in a parenthesis about address and requester. It does not clearly cover the bot-check double: "passes every token unless a test in the AC4 group sets it to fail" can be read as a state that stays once set. Card 04 ignores the port, so the leak would first show at card 05. | One shared double is set to fail by the AC4 group's `403` test and never reset. At card 05, AC1/AC3 tests that run after it in the same worker get `403 bot-check`. Unlikely, because each test already starts from an empty store and builds `accounts` the same way. |
| 3 | Low | `board/todo/p6-f01-05-limits-on-link-requests.md` §Files to load (row `p6-f01-01…` "§Acceptance criteria (AC4)") against AC5 `:56-58` | 05 AC5 now cites "01's group rule" (the paragraph before 01 AC1) and the AC1-AC3 groups. Its load row narrows 01 to AC4, which leaves out that paragraph and 01 AC5's rule that the set clock measures every limit window ("never the database's `now()`"). | 05's implementer writes L2's window as `now() - interval '1 minute'` in the conditional update. The AC4 group's "fourth in a day" test fails at card 05 itself, so the error is caught and fixed there with no edit to 01's tests. This costs one round of rework. It does not break the plan. |

**Status** (2026-12-29): open, for the builders of `p6-f01-01` (findings 1-2) and `p6-f01-05` (finding 3); both cards
name this section in their Files to load.

## p5-07-plan-f01-accounts.f2-link-reason-after-24h round 1, findings 1-6

Source: `board/*/p5-07-plan-f01-accounts.f2-link-reason-after-24h.md` §Review, round 1 (2026-12-29, a fresh
`reviewer-plan`, Opus 5.5 high, PASS), on `21281a12`: plan Risk 17 and the cards `p6-f01-01`, `-04`, `-06`. Copied
word for word (`review-loop.md` §Follow-up cards).
Modules: `accounts`, `jobs`, `app`, `account-closure` (`module-map.md`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `board/todo/p6-f01-04-email-link-sign-in.md:60-61` (AC3); `p6-f01-06-sign-in-screens.md:63` (AC4); `plans/feature-01-accounts.md:203` (Risk 17, "card 04 enqueues and exports the handler, card 06 registers it") | Every link issue now enqueues `accounts.links` inside its `db.tx`, starting at card 04. No card says who **defines** the queue (`defineQueue`, with Risk 17's settings) before card 06 registers it in the worker entry. The pre-flight walk says the tests "pass at card 04" without covering this. It is the same class as known-issues-f01 §"round 1, findings 4-6" finding 4 (`accounts.events` defined by no card). Here it bites on the happy path, not on a send failure. | Suppose `jobs.enqueue` refuses a queue that was never created (pg-boss 12 needs `createQueue` before `send`; the adapter is not built yet, so this is UNVERIFIED). Then every `POST /api/auth/link` at cards 04 and 05 rolls back, and card 01's AC1 group fails at card 04, against 04 AC5. The implementer can fix it inside `accounts` (defining the queue there, or in test setup), but has to guess, because the card gives no rule. That costs a round of rework. |
| 2 | Medium | `architecture/module-map.md:39` (`accounts` owns only "queue `accounts.events`"), `:231` (rule 8); `architecture/account-deletion.md:30`, `:37`; `plans/feature-01-accounts.md:203` (coordinator note names only ADR 0002) | `accounts.links` is a new queue owned by `accounts`, with no row in the map's owned items and none in account-deletion's table, which rule 8 requires for a new queue. Account-deletion `:30` still says `accounts_links` is "erased", but a tombstone has no user id or address: `eraseUser(userId)` cannot find it and does not need to. Risk 17's note for the coordinator mentions only ADR 0002's missing row. | Card 04's `reviewer-code` checks map rule 8, finds a queue (and kept rows) the architecture documents do not list, and raises it. The implementer cannot fix it from `ebook-app`. The deletion plan reads "erased" and could try to find tombstones by user id. |
| 3 | Medium | `board/todo/p6-f01-01-sign-in-tests.md:59-62`; `plans/feature-01-accounts.md:59-68` (§Accounts interface) | The new test-first check calls "`accounts.links`' handler" and reads the row "with `db.query`". The plan's interface names neither the handler's export nor the `accounts_links` table and column names. Card 01 is written before card 04 builds either, whereas the plan elsewhere fixes every shape the suite uses (Google's path constants). | The test-writer makes up an export name and column names. Card 04 must then match them "unchanged", or argue for an edit to 01's tests, which Risk 8 forbids. No behaviour breaks, but the shape is decided by whoever writes first, not by the plan. |
| 4 | Low | `plans/feature-01-accounts.md:203` | Risk 17 gives `accounts.links` "1 worker … expiry 300 s" and labels these "ADR 0002's settings for the event queues". ADR 0002 `:107` gives the event queues 2 workers and 900 s expiry. | Card 06's implementer or reviewer finds two different values for the same setting. The explicit numbers will probably win, but someone has to decide. |
| 5 | Low | `board/todo/p6-f01-04-email-link-sign-in.md:60`, `:72-73` (AC5, "the record's 24 hours measured by the clock `accounts` is given") | `runAt` is "24 hours on". The cards do not say whether that is measured on `accounts`' injected clock or on the database clock, which is the one pg-boss's `start_after` compares against. | If a set clock is in the past and a worker is running during the accounts suite (from card 06 on), the job fires as soon as it is enqueued and blanks an in-hour record. The `{resendOf}` test then gets `resend-unknown`. This is unlikely, because card 01 calls `accounts.handle` with no worker running. |
| 6 | Low | `board/todo/p6-f01-01-sign-in-tests.md:59-60` | "never opened before or opened once in its hour, is refused `expired` or `used`" does not say "respectively". ADR 0007 Decision 4 does not say whether `used` or `expired` wins for a used link past its hour. | A test that accepts either reason for either case still passes if the two reasons are swapped. "Never `invalid`" is still enforced. |

**Status** (2026-12-29): open. Findings 1, 3, 5 and 6 for the builders of `p6-f01-01`, `-04` and `-06`, which name this
section in their Files to load; finding 2 (the map's owned items, rule 8, and `account-deletion.md`'s row) and
finding 4 for the coordinator.

## p5-author-name-on-the-book round 1, finding 4

Source: `board/*/p5-author-name-on-the-book.md` §Review, round 1 (2026-12-30, a fresh `reviewer-plan`, Opus 5.5
medium, PASS). Copied word for word; not fixed by that card (findings 1-3, 7, 9 and 11 were fixed in the loop by
coordinator decision, a recorded exception to rule 6). For the next card that edits
`feature-01-accounts.md`, and for `p6-f01-02`, whose AC5 keeps the name. Modules: `accounts`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | specs/features/feature-01-*.md §Data in / data out (:184-189); specs/features/feature-02-order.md D4 | D4 and `f01-02` AC5 now keep the name Google gives at sign-up (`profile.name`). Feature-01's Data in, Out and Persisted do not mention it. The edit was made only in feature-02, and only the module-map row was routed (known-issues-plans §9 row 7). | `f01-02` is reviewed against feature-01, which lists no stored name. The spec and the code disagree about which personal data `accounts` keeps. Plan AC1 ("the spec edit it needs is made or routed") is only partly met. |
