# Plan — feature-01-accounts (core-first slice: email link and Google sign-in)

## INDEX
1. [Phase table](#phase-table) — the plan: which card, when, on which modules
2. [Accounts interface](#accounts-interface) — the requests and calls the test suite and cards 02-07 build to
3. [Module exclusivity map](#module-exclusivity-map) — the collision check, against every open card
4. [Feature criteria covered](#feature-criteria-covered) — every AC of the feature file: a card, or later with its carrier
5. [Deletion criteria against G9-G11](#deletion-criteria-against-g9-g11) — the amendments made, and where the file already agreed
6. [Known-issues accounting](#known-issues-accounting) — every list found, and every entry loaded
7. [Cards produced](#cards-produced)
8. [Risks and open questions](#risks-and-open-questions) — owner-delegated choices, edits for the coordinator

Source spec: `specs/features/feature-01-accounts.md` (AC3, AC8, AC19, AC22a, AC24, AC25, AC28 amended, AC22b, D4 and
G9-G11 rows added by this card)
Planned: 2026-12-29 by s-Prashants-MacBook-Pro-29c28627 (card `p5-07-plan-f01-accounts`)
Slice: core first (HANDOFF §Decisions 2026-12-23), local stand-ins only (2026-12-28): sign-up and sign-in by email link
and by Google (ADR 0007 Decision 2), the link sent through `messaging` to the local log (ADR 0008 Decisions 4, 5),
database sessions, the app language (English and Hindi, f02 plan Risk 13), the admin role. Google is a local fake and
the bot check a local stand-in until the owner gives outside accounts; no key is read or needed.
Module keys as `plans/feature-02-order.md`: `m/<name>` = `ebook-app/src/modules/<name>`; `src/app` = route files; `src/worker` = the
worker entry and subscriptions (`p5-generation-interface-decisions` D1); `ebook-app/package.json`; `ebook-app/tests/<suite>`. Card ids are written short
(`01` = `p6-f01-01-…`, `f03-15` = `p6-f03-15-…`).

## Phase table

Cards in one phase are parallel-safe. All are `repo: ebook-app`, `phase: 6`. Review per HANDOFF §Decisions 2026-12-27,
2026-12-28: `reviewer-code` at Opus 5.5 `high` (sign-in is app code, not payment, refund or deletion); authors Sonnet
5.5 `medium`. No card here builds deletion; its cards, reviewed at Opus 5.5 `xhigh`, come with the deletion plan.
Phase numbers continue the f03 plan's (its last is 12); a phase starts when the cards it depends on are in `done/`.

| Phase | Card id | Behaviour (one line) | Agent (author effort) | Reviewer | Modules touched | Depends on | Files to load (beyond the agent file) |
|---|---|---|---|---|---|---|---|
| 5 | p6-f01-01-sign-in-tests | Failing tests: an email link works once within an hour; one account per address; the link-request limits hold | test-writer (medium) | high | tests/f01-signin | f03-09 | §Accounts interface; f01 AC3, AC9, AC13, AC16; ADR 0007 §Decision 4, §Limits L1-L3, §Spec fit |
| 6 | p6-f01-02-google-sign-in | Sign up or in with Google (local fake): one account per address, a cancel leaves nothing, a database session | implementer (medium) | high | package.json, m/accounts | 01, f03-03 | ADR 0007 §Decision, §Consequences; map `accounts`; f02-01 AC3, AC4; KI f02 §4 r2 |
| 7 | p6-f01-03-owner-is-admin | The owner's configured address is the admin; nobody else, by any request | implementer (medium) | high | m/accounts | 02 | SPEC §Users and roles; map `accounts`, `admin` |
| 13 | p6-f01-04-email-link-sign-in | Ask for an email link (written to the local log) and, opening it within an hour, be signed in | implementer (medium) | high | m/accounts, m/messaging, m/languages | 01, 03, f03-14 | ADR 0007 §Decision 3-4; ADR 0008 §Decision 1, 4, 6; ADR 0002 row `messaging.signin`; adr KI §5 |
| 14 | p6-f01-05-limits-on-link-requests | Link requests pass a bot check and per-address and per-requester limits, even all at once | implementer (medium) | high | m/accounts | 04 | ADR 0007 §Limits (L1-L3), §Consequences |
| 15 | p6-f01-06-sign-in-screens | Sign up or in from the sign-in screens by Google or email link, in my language, and land where I was going | implementer (medium) | high | src/app, m/accounts, m/orders, m/languages, m/ui-kit | 05, f03-worker-adapters | A02, A03, A01 `#s-recov`; f01 AC1-AC3, AC11; KI f03 §4 f4, f12 m7; the stand-in switched off in local development (Risk 3) |
| 16 | p6-f01-07-refusals-and-sign-out | A refused link, a cancelled Google sign-in or a limit says why and offers a way on (a new link to the same address, Risk 16); sign out | implementer (medium) | high | src/app, m/accounts, m/languages, m/ui-kit | 06 | A03 `#s-recov`, A05 `#s-success`; f01 AC13, AC16 |

Test-first pair: 01 → 02, 04 and 05 (one-time links, one account per address, limits under concurrency). 01's tests
are named groups, one per criterion: 02 passes its AC2 group (Google), 04 its AC1 and AC3 groups (email link, and one
account per address across both methods), 05 its AC4 group (limits, a resend by reference counted
against L2 and L3 included), each unchanged; no group needs a later card's work, and every group still passes,
unchanged, at each later card through 05: each test has its own address, requester and empty store, keeps inside the
L2 and L3 windows by the set clock, and meets a bot-check double that passes unless an AC4-group test sets it to fail. Cards 03, 06 and 07 write their
own failing tests first. Cards 01-03 run beside the f03 chain (phases 5-12 of that plan); 04 waits
for `p6-f03-15`, the last open card on `m/languages` and `src/app` (Risk 1).

## Accounts interface

The shapes below are this plan's, inside the map's `accounts` row (`handle`, `signIn`, `session`, `profile`, `isAdmin`,
event `UserSignedUp`). Card 01 writes its tests to them; 02, 04 and 05 build to them. The suite builds `accounts` with
its ports given: a fake Google (answers a confirmed address, or a cancel), `messaging`'s local-log adapter or fake
(`p6-f03-09`), a clock it sets, and a bot-check double. `accounts` takes its ports in one object from card 02 on; a port
no card has used yet (the bot check until card 05) is accepted and ignored, so the suite builds `accounts` the same way
for every group. A session is observed only through
`accounts.session(request)` given the response's `Set-Cookie`.

| Request or call | Shape and rule |
|---|---|
| `POST /api/auth/link` (through `accounts.handle`) | body `{email, lang, captchaToken, returnTo?}`, or `{resendOf, lang, captchaToken}` with a `resend` reference in place of the address (Risk 16), counted from card 05 on against L2 and L3 exactly as a request for its record's address (L3 only when that address has no account; this row is the one place the rule is stated); `200 {status: 'sent'}` for a known and a new address alike (Risk 5); `400 {error: 'malformed-email'}`; `400 {error: 'resend-unknown'}` once the reference's record has no address (24 hours after issue, Risk 17); `403 {error: 'bot-check'}`; `429 {error: 'limit', limit: 'L2' \| 'L3', retryAt}` (ISO 8601 UTC, as every time below) |
| `GET /api/auth/link/open?token=` | `302` to `returnTo` (an app path only) or `/library`, with a session; or `302` to `/sign-in?refused=expired&resend=<ref>`, `…refused=used&resend=<ref>` or `…refused=invalid` (no reference), decided by `accounts`' own one-time record before Better Auth sees the token (ADR 0007 Decision 4). The record keeps the token's hash, kind, issue time, used or voided time, and the address, language and return path asked with; `<ref>` is its unguessable id, never the address or the token; 24 hours after issue an `accounts.links` job blanks the address, language and return path and keeps the rest, a tombstone with no personal data, so `expired` and `used` stay answerable after 24 hours, and a reference then answers `resend-unknown` (Risk 17) |
| Google | Better Auth's own paths (`POST /api/auth/sign-in/social` `{provider: 'google', callbackURL}`, then `GET /api/auth/callback/google`; ADR 0007 E11), card 02 confirms them on the pinned version and, if they differ, changes only the suite's path constants, with its reviewer's agreement; a cancel or failure ends at `302 /sign-in?refused=google-cancelled` |
| `session(request) → {userId, lang} \| null` | the database session's user (no cookie cache, ADR 0007 Decision 4); with none, `p6-f02-01`'s stand-in user as that card left it, until card 06 switches it off in local development, leaving it for the test runner (Risk 3) |
| `profile(userId) → {contact, lang}` | the verified address and the account language kept on `accounts_users` (known-issues-f02 §4, round 2 finding 1) |
| `isAdmin(userId) → boolean` | true only for the account whose verified address is the configured owner address (Risk 4) |
| `UserSignedUp {userId, at}` | on `accounts.events`, key `accounts:<userId>:signed-up`, once per account, when it becomes usable (first sign-in for Google and email link; ADR 0007 §Spec fit) |

## Module exclusivity map

Re-run 2026-12-29 after round 1, by a script over all 79 open cards (`p5-05`'s 11 `p6-f09-…` cards included; todo,
in-progress, review, blocked), counting a parent path and its child as one module and any `depends_on` chain as ordering: no unordered pair
among the `p6-` cards, no cycle, no dependency missing from the board.

| Module key | Cards that touch it | Phases | Collision? |
|---|---|---|---|
| ebook-app/tests/f01-signin | 01 | 5 | No — single card |
| ebook-app/package.json | f02-01, f02-02, f02-07, f03-03, 02 | —, 6 | No — 02 depends on f03-03, the chain's tail (03 → 02 → 01 and f02-07) |
| m/accounts | f02-01, f03-09, 02, 03, 04, 05, 06, 07 | —, 6, 7, 13-16 | No — 01 → f03-09 → f02-12 → … → f02-01; then 02 → 03 → 04 → 05 → 06 → 07 |
| m/messaging | f03-09, 04 | —, 13 | No — 04 → 03 → 02 → 01 → f03-09 |
| m/languages | B's f05-04 … -07, f03-15, f08-04 … -07; f02-09 … f02-15, f03-13, f03-14, 04, 06, 07, f09-06 … f09-10 | —, 13, 15, 16, — | No — C's chain starts at f02-09, after B's f08-07; 04 depends on f03-14; 06 → 05 → 04; 07 → 06; f09-06 … f09-10 after f09-04 → 07 (`p5-reorder-milestones-b-to-e` round 2) |
| src/app | B's f03-15, f08-04 … -07; f02-09 … f02-15, f03-09, f03-12, f03-13, f03-14, f09-03, 06, 07, f09-04, f09-06, f09-07, f09-08, f09-10 | —, 15, 16, — | No — 06 reaches f03-14 (and f09-03, and B's f08-07 through f02-09) through 05 → 04; f09-04 depends on 07 (p5-05's order), the rest of f09 after f09-04 (`p5-reorder-milestones-b-to-e` round 2) |
| m/ui-kit | B's f03-15, f08-04 … -06; f02-01, f03-13, f03-14, 06, 07 | —, 15, 16 | No — as `src/app` |
| m/orders | B's f03-15, f08-05, -06; f02-01 … f02-15, f03-13, f03-14, 06, f09-07 … f09-10 | —, 15, — | No — as `src/app` |
| ebook-app/tests/f03-e2e | f03-16 (not edited here) | — | f03-16 depends on 06: the run follows the stand-in switch-off and turns the stand-in back on with Risk 3's local setting (`p5-reorder-milestones-b-to-e` round 2) |

Cards 02-07 call `db` (`tx`, `query`, `migrate`) and `jobs` (`defineQueue`, `enqueue`) but edit neither. The script's
only pair naming this plan (of 13 in all, the rest among factory cards) is `p0f-55-lean-review.m1-gathered` (`projects/ebook-generator/specs`) against this
planning card itself, a factory overlap (Risk 10). The script's method is in this card's Pre-flight, for the
reviewer to re-run.

## Feature criteria covered

| AC | Card | Notes |
|---|---|---|
| AC1 | 06 (a way to sign up or in; an order attempt returns after sign-in); `p6-f02-01` AC3 (an order asks for sign-in, nothing made for a visitor); `p6-f02-05` (the refused-topics list, readable by anyone); `p6-f09-06-public-prices` (the prices, `p5-05`'s plan) | |
| AC2 | 06 | the picker offers the languages `languages` marks offered: English and Hindi in the core; the other seven with their launch under feature 12 (`p5-08`; f02 plan Risk 13) |
| AC3 | 02 (Google), 04 (email link), 06 (screens, the language shown, D4) | password and phone methods later (F1 later part, map §Core-first `accounts` row); the sign-up credits and the balance later: `ledger`, feature 09's credits (G6: 0 until f09 has a guard); 02 and 04 publish `UserSignedUp` once for it; the empty library state with the balance: `p5-06` (A11 `#s-empty`), Risk 9 |
| AC4 | later | sign-up credits: `ledger` (feature 09's credits plan) |
| AC5-AC7, AC10, AC12, AC14, AC15, AC31 | later | email and password: F1's later part (map §Core-first `accounts`) |
| AC8, AC17 | later | phone code and texts: F1's later part, with MSG91 and DLT (ADR 0008 Decision 5) |
| AC9 | 04, both ways (an email link reaches a Google account; Google reaches an email-link account), on 02's linking by confirmed address | the password and phone halves later |
| AC11 | 06 | the balance later with AC3's |
| AC13 | 04 (refused with the reason and a resend reference), 07 (the screen; a new link to the same address, or the address asked for) | the code half later with AC8 |
| AC16 | 02 (nothing made), 07 (the screen) | |
| AC18-AC30, AC22a, AC22b | later | account deletion: `account-closure`, `ledger` (map §Core-first: not in the core); its build cards come with the deletion plan, reviewed at Opus 5.5 `xhigh`. G9-G11 amendments made now: §Deletion criteria |
| card AC1: sessions, admin role | 02, 06, 07 (sessions, sign out); 03 (admin) | |

## Deletion criteria against G9-G11

| Answer | Feature 01 before | Done by this card |
|---|---|---|
| G9 — a pack payment pending at confirmation and confirmed later is refunded in full | Silent: AC22a, AC19 and AC28 named plan payments only | AC22a covers plan and pack payments, confirmed while the deletion waits or after it; AC19 and AC28 say so; Open questions row G9 |
| G10 — a late capture is accepted if its purchase is unpaid and the account open, else refunded; a plan's first or paused payment captured late is refunded at once | Silent: no criterion for a late capture | AC22b: while closing or after, refunded in full at once, told in advance on the screen (AC19) and in the final message (AC28); the open-account half is feature 09's (Risk 11) |
| G11 — a paid image swap running at confirmation counts as running; the deletion waits | Disagreed: AC19 and AC24 named only an order, fix, rewrite or check | AC19 lists a running paid swap; AC24 ends it within 30 minutes (f07 AC36, N4) like a rewrite; AC25 refuses a new swap (Q4). AC26 already agrees ("running work … returns credits … given up", `feature-01-accounts.md:146-148`), as does AC21 for a pending plan payment (`:115-117`) |

## Known-issues accounting

`find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` re-run 2026-12-29: 18 lists, as seeded;
`factory/scripts/tests/known-issues-rule.sh` passes. Modules scheduled: `accounts`, `messaging`, `languages`, `ui-kit`,
`orders`, `app` (and the test suite). Step 3 read literally: a list whose name or header names one of them is loaded
whole; of the rest, each section tagged with one, and each untagged section whose INDEX line names none. 91 entries.

| List | Loaded (step 4) |
|---|---|
| specs/features/known-issues-f01.md | whole (the feature planned; its header names `accounts`) |
| specs/features/known-issues-f12.md | whole (its header names `languages`, scheduled by 04, 06, 07) |
| specs/known-issues-spec.md | whole (header: read at every Phase 5 planning card) |
| specs/features/known-issues-f02.md | whole: its header names feature 02, "order", and `orders` is scheduled by 06 (where the form's sign-in prompt leads); §4 is also tagged `accounts`, `ui-kit`, `languages`, `app` |
| specs/features/known-issues-f03.md | §4 (tagged `app`), §5 (tagged `orders`, scheduled by 06); §2, §3, §6, §7 skipped: names only features and modules this plan does not touch (§2, §3: INDEX lines naming feature 03 only, no tag; §6 tagged `catalog`, `metering`, `images`, `validator`, `generation`; §7, added after round 1, `catalog`, `writer`) |
| adr/known-issues-adr.md | §3 (`account-closure`, for the G9-G11 amendment), §5 (`messaging`); §1, §2, §4, §6 skipped: names only features and modules this plan does not touch |
| architecture/known-issues-architecture.md | §5, §7 (tag `none`, INDEX naming no module: loaded so nothing is ruled out); §1-§4, §6, §8 skipped: names only features and modules this plan does not touch (`billing`, `metering`, `catalog`, `layout`) |
| prototypes/ai-cost/…, print-files/…, renderer-bench/… | skipped: names only features and modules this plan does not touch (`generation`; `prototypes/print-files`; `render`) |
| specs/features/known-issues-f04 to f11 | skipped: names only features and modules this plan does not touch (each header names its own feature; f04 `validator`, f06 `images`, f08 `library`, f11 `admin`: none edited here, 03 only provides `isAdmin`; no `Module:` tag in any) |

| Entry | Becomes |
|---|---|
| f01 m7 language without picking | spec edit: AC3 with D4 (card AC8; f02 plan Risk 14); carded by 02 AC1, 04 AC2, 06 AC2 |
| f01 m13 AC8's pointer | spec edit: AC8 points to AC11 |
| f01 m11 screen refund wording | spec edit: AC19 keeps SPEC F1's "because of a deletion" |
| f01 m2 free actions while waiting | spec edit: AC25 refuses a free preview, any image swap and a text edit (Q4, read-only); with G11 |
| f01 m4 account-exists disclosure | criterion: 04 AC1 (an email-link request answers alike for a known and a new address; Risk 5); the password and reset half (AC10, AC12, AC14) stays in the list for the password plan |
| f01 m8 malformed input | criterion: 04 AC1 (a malformed address refused, nothing sent); the phone and unverified-sign-up halves stay for the phone and password plans |
| f01 m1, m3, m5, m10 | dropped: account deletion, previews, the plan's allowance and mandates, not in the core (map: `account-closure`, `ledger`); they stay for the deletion plan |
| f01 m6, m12 | dropped: phone lockout and a voided password sign-up's link, methods outside the core; they stay |
| f01 m9 terms | dropped: the phone-only terms come with the phone plan; the glossary is SPEC.md, outside this card's modules (Risk 12) |
| f01 m14 AC31's order | dropped: moving or renumbering AC31 changes no behaviour and would break ADR 0007's and design A02's pointers to it; it stays for the password plan |
| f02 §4 finding 4 (planning-card gates) | dropped as an f02 matter; applied here: every gate is a build card's id (02 on f03-03, 04 on f03-15), none a planning card |
| f02 §4 finding 5 (tests ahead of interfaces) | criterion: 01 AC5 (tests to §Accounts interface, which this plan fixes; 01 waits for f03-09's `messaging`) |
| f02 §4 finding 6 | dropped: settled on f02-14 (reviewed at `xhigh`) |
| f02 §4 finding 7 (cards at a day's edge) | dropped: no failure scenario; here the module work (02, 04, 05) and the screens (06, 07) are cut apart |
| f02 §4 round 2 finding 1 (stand-in language) | criterion: 02 AC5 (the account language kept on `accounts_users`, read by `profile`; the stand-in off by default, Risk 3) |
| f02 m1, m2, m4, m5, m7, m8, m9 | dropped: free previews, part-credit payment, template order, a month boundary, the preview reset message, the preset image style (f02 plan Risk 7); none is sign-in, and 06 changes only where the form's sign-in prompt leads; they stay for f02's later plans and feature 06 |
| f02 m3, m6 | dropped: already spec edits of the f02 plan (AC10a, AC5a), carded by `p6-f02-02`, `-05`, `-08` |
| f03 §4 finding 4 (adapters unwired) | criterion: 06 AC4 (route file, migrations, adapters by setting, `messaging.signin` in the worker entry, fakes refused outside local) |
| f03 §4 findings 5, 6, 7, 9 | dropped: card 03's files, the judge's marks, the `Profile` type, the time type of f03's events; none is here (this plan's times are ISO 8601 UTC, §Accounts interface) |
| f03 §4 finding 8 (`p0f-55…m1` overlap) | dropped here; it overlaps this card too: Risk 10, for the coordinator |
| f03 §5 finding 5 (a test clock the code does not read) | criterion: 01 AC5 (the suite's clock is the one `accounts` measures by; no database `now()` in those checks), held by 04 AC5 |
| f03 §5 findings 3, 4, 6, 7 | dropped: an orphan file of a refused save, card 02's review depth (carried by `.f2` AC4), f02-13's Goal and f02-14's files; f03's and f02's cards, none here |
| f12 m7 browser language list | criterion: 06 AC1 (first offered language of the browser's list, else English; as `p6-f02-01` AC4) |
| f12 m4, m5, m6, m8, m9, m10, m11, m12, m13 | dropped: digits, showable characters, shaping, same-script languages, set-apart English, Urdu, AC27's and AC22a's wording are book content and feature 12's text; no sign-in screen takes a number or book text; `p5-08` takes them |
| spec p2-15.m1, m2, m3, m5, m6; p2-20.m1-m12; owner-answers.m1 (18) | dropped: none names feature 01; each touches SPEC.md, SIGN-OFF, ANSWERS, GLOSSARY, a done card or features 02-12; p2-20.m9 and part of p2-15.m2 were resolved by the coordinator 2026-12-29 |
| adr §3 finding 5 (no worker restart) | dropped: carried by `p6-f02-11` AC5; a sign-in email is tried at once inside the request (ADR 0008 Decision 4), so a dead worker delays only retries |
| adr §3 finding 4 (`closure.steps` backlog) | dropped: deletion is not carded here; the deletion plan reads it |
| adr §3 findings 3, 6, 7, 8, 9; round 2 finding 2 | dropped: generation across a sleep, the demo, render runs, Q5/Q6 settings, key growth, a backoff sum; carried by f02's cards or harmless, as the f02 plan says |
| adr §5 finding 3 (contacts kept while the worker is down) | criterion: 04 AC4 (an entry past its link's hour is dropped unsent, its address deleted, on the first run after an outage) |
| adr §5 findings 1, 2, 4, 6 | dropped: `jobs` internals, criteria of `p6-f02-07` AC3, AC4 |
| adr §5 finding 5 | dropped: a blank line in an ADR table |
| arch §5 findings 2-9 | dropped: gate-packet wording the owner answered; finding 3 is honoured here (every list found); G8 and G12 are `p5-04`'s and `p5-06`'s |
| arch §7 findings 1-2 | dropped: a check on a done card; nothing here merges it |
| f01 §p5-07-plan-f01-accounts round 1, findings 4-6 | this plan's own round-1 Medium and Lows, filed there after the plan; 5 and 6 fixed here; 4 (`accounts.events` defined and registered) not reworked, for the builders of 02 and 06, who load the list whole |

## Cards produced

- `board/todo/p6-f01-01-sign-in-tests.md` · `p6-f01-02-google-sign-in.md` · `p6-f01-03-owner-is-admin.md`
- `board/todo/p6-f01-04-email-link-sign-in.md` · `p6-f01-05-limits-on-link-requests.md`
- `board/todo/p6-f01-06-sign-in-screens.md` · `p6-f01-07-refusals-and-sign-out.md`

## Risks and open questions

Each choice is owner-delegated 2026-12-28: recommended option (the owner's standing instruction, reviewed in the
owner's next bulk review), with the options weighed.

| # | Risk or choice | Affects card | Mitigation / who decides |
|---|---|---|---|
| 1 | **Where sign-in sits in the build.** `src/app`, `languages` and `ui-kit` are one chain through f02's and f03's cards, ending at f03-15. (a) Module work that needs none of them (01-03) runs beside the f03 chain; the cards on `languages`/`src/app` (04, 06, 07) follow f03-15 — **recommended**: edits no other plan's card, and every f02/f03 card stays testable on `p6-f02-01`'s stand-in behind the same `session`; (b) insert sign-in after f02-01 — the coordinator edits f02-05's `depends_on`, and the whole order chain waits for seven cards; (c) a sub-key such as `src/app/(auth)` — a parent and child path are one module, so it collides anyway | 01-07 | owner-delegated 2026-12-28: recommended option (a) |
| 2 | **Google before an outside account.** (a) A local fake behind the `accounts` adapter answers a configured address or a cancel; the real Google provider (`openid`, `email`, `profile`, offline access, ADR 0007) is switched in by setting later; start-up refuses the fake outside local mode — **recommended**: local first (2026-12-28), no key; (b) a Google test client now — needs the owner's Google Cloud account; (c) Google later — leaves AC9 and AC16 untested in the core | 02, 06 | owner-delegated 2026-12-28: recommended option (a). ADR 0007 OQ2 (brand verification) waits for the real switch |
| 3 | **`p6-f02-01`'s stand-in user, until real local sign-in exists.** f02 and f03 were planned on it: a fixed local test user, always on locally. Real local sign-in exists only once card 06 wires the route and the screens. (a) It stays exactly as `p6-f02-01` left it through cards 02-05; card 06 switches it off in local development (the web and worker processes on this Mac), with a local setting to turn it back on, and leaves it answering in a process the test runner starts, so no earlier suite needs a setting or an edit; `p6-f03-16`, the last run on this Mac that relies on it, follows card 06 and turns it back on with that local setting (`p5-reorder-milestones-b-to-e` round 2: C before E); outside local mode start-up refuses it, as f02-01 AC3 — **recommended**: nothing breaks before a real sign-in exists, and the switch sits in the card that has `src/app`, where start-up and the modes live; (b) switch it off in card 02 and set it on in each earlier suite — those suites are outside 02's modules, and `p6-f03-10` to `-16` are not ordered against 02 (round 1, finding 3); (c) never switch it off — real sign-in is never exercised locally. `p6-f09-11` (after 07) walks the app as a new local user, signing in for real through the local log | 02, 06 | owner-delegated 2026-12-28: recommended option (a) |
| 4 | **Who is admin.** SPEC §Users and roles: the admin is the owner. (a) The account whose verified address equals a configured owner address, read at each check — **recommended**: one person, no grant path to attack; (b) a stored flag set by a seed script — a second way to become admin; (c) the first account — a race | 03 | owner-delegated 2026-12-28: recommended option (a). Feature 11 (`p5-09`) builds the admin screens on `isAdmin` |
| 5 | **Does an email-link request reveal an account?** (known-issues-f01 m4.) (a) The same "check your email" for a known and a new address, as ADR 0007 already does for password sign-up — **recommended**: no address enumeration, and the link signs in or signs up alike; (b) "no account, sign up" — reveals who has an account | 04, 06 | owner-delegated 2026-12-28: recommended option (a); m4's password half stays for the password plan |
| 6 | **ADR 0007's prototype follow-up** (custom adapter, `testAdapter`, AC9, AC13, AC16, L1-L3, 100 concurrent requests, two opens of one link). (a) Folded into 01, 02, 04 and 05 as criteria for the two core methods — **recommended**: the adapter is built once, for real; (b) a separate prototype first — throwaway cost. Phone, password, L4-L7, AC15, AC18, AC23, AC29, AC31 stay for later plans | 01, 02, 04, 05 | owner-delegated 2026-12-28: recommended option (a) |
| 7 | **The bot check (L1) locally.** (a) A local stand-in verifier that passes in local mode, a double in tests that passes unless a test in 01's AC4 group sets it to fail, Turnstile switched in later; start-up refuses the stand-in outside local — **recommended** (local first); (b) Turnstile now — an outside account | 05, 06 | owner-delegated 2026-12-28: recommended option (a) |
| 8 | **Card 02 fixes Better Auth's version.** If its Google paths differ from §Accounts interface, only the suite's path constants change, with the reviewer's agreement; anything else in 01's tests is unchanged | 01, 02 | implementer and reviewer |
| 9 | **No card shows My Library's empty state with the sign-up credit balance (f01 AC3).** The prices on the public pages (f01 AC1) are now `p6-f09-06-public-prices` (`p5-05`'s plan) | — | **Coordinator:** `p5-06` (A11 `#s-empty`) takes the empty state, the balance after feature 09's `ledger`. Done: `p6-f08-06-my-library-list` shows the empty state without a balance, which stays feature 09's credits slice (f08 plan Risks 16, 19) |
| 10 | `p0f-55-lean-review.m1-gathered` holds `projects/ebook-generator/specs`, the parent of this card's feature file, with no `depends_on` either way (as known-issues-f03 §4 finding 8 says for the other planning cards) | p5-07 | **Coordinator** |
| 11 | **G10's open-account half** (a late capture accepted if unpaid, else refunded; a plan's first or paused payment refunded at once) belongs in feature 09 | — | **Coordinator:** `p5-05` writes it into `feature-09-payments.md` |
| 12 | **Edits outside this card's modules, for the coordinator:** SPEC F1 failure modes: a pack payment (G9), a late capture (G10) and a running paid swap (G11) beside the plan payment and order or fix; SPEC glossary: "app language", "phone-only account" (m9); `specs/INDEX.md` row 01's line count (253 → 270); SIGN-OFF's delegated list gets f01 D4; `module-map.md` §Choices may note Risk 4's admin rule; `accounts.markPaid` and `poolOf` matter only to texts (L6, L7): the phone plan adds them and `p5-05` has `orders`/`billing` call `markPaid` | — | coordinator |
| 13 | If the open fix card `p5-02-plan-f03-generation.f2-…` (`.f1-…` is done and added none) adds an app card on `src/app`, `languages`, `ui-kit`, `orders`, `accounts`, `messaging` or `package.json`, 02 or 04 must depend on the new tail; re-run the exclusivity check | 02, 04 | **Coordinator** |
| 14 | **`p5-08` (feature 12) depends on this card** and will cut cards on `languages` and `src/app`: they follow 07 or are ordered against it by `depends_on`. `p5-03`, `p5-04`, `p5-06` and `p5-09` count these cards among the open ones (their AC3) | p5-03..p5-09 | none to change |
| 15 | **`p5-05`'s plan landed during round 1**: `p6-f09-04-refund-sweep-and-stop` depends on `p6-f01-07` (the coordinator's order); `p6-f09-03` sits before `p6-f02-15` in the chain 04 follows. This plan keeps every card id and its place, so that order holds | 07; f09-04 | none to change; the exclusivity check above counts the f09 cards |
| 16 | **Where "send a new link" gets the address** (round 1, finding 2; feature-01 AC13 "an offer to send a new one"). (a) The one-time record keeps the address, language and return path it was asked with; an `expired` or `used` refusal carries the record's unguessable reference, and a resend posts it, so a new link goes to the same address, through L1-L3 once card 05 builds them (a resend counts as a request for its record's address, §Accounts interface; tested in 01's AC4 group, never in the group card 04 passes); its address, language and return path are blanked 24 hours after issue (Risk 17); `invalid`, or a reference gone, asks for the address — **recommended**: one tap, also from another device, and no address in any URL; (b) the address in the redirect URL — it leaks into history and logs; (c) always ask for the address again — keeps nothing, but turns AC13's offer into a form; (d) a cookie on the requesting device — fails when the link is opened on another device | 01, 04, 07 | owner-delegated 2026-12-28: recommended option (a). The 24 hours are the author's |
| 17 | **Keeping a link's reason after 24 hours without its address** (`.f2-link-reason-after-24h`; ADR 0007 Decision 4, feature-01 AC13; round 2 Medium 3). What is kept: (a) at 24 hours blank the address, language and return path and keep a tombstone (token hash, kind, issue time, used or voided time; no address, no user id) for good, so `expired` and `used` are answered for any later open — **recommended**: no personal data stays, AC13 holds at any age, a row is a few dozen bytes and each needs an accepted request (L2, L3); (a′) the same, tombstone deleted after a set time, after which the link reads `invalid` — breaks AC13 for an old link to save little; (b) a signed token carrying its issue time — answers `expired` with no record, but not `used`, so not Decision 4; (c) keep the whole record longer — keeps the address, against Risk 16. What blanks the fields: (t1) at issue, in the same `db.tx`, `accounts` enqueues `accounts.links` `{recordId}` with `runAt` 24 hours on and key `<recordId>:blank` (only an id in the payload); the handler blanks the three fields, a repeat changes nothing; past 24 hours by the clock `accounts` never reads them, even if the entry has not run — **recommended**: uses only `jobs.enqueue`, as `messaging.signin` does; (t2) a 10-minute scheduled sweep — needs `jobs.schedule`, which `p6-f09-04` adds after card 06; (t3) blank on the next read — never blanks a link nobody opens. `accounts.links`: 1 worker, 5,000 retries, 60 s backoff, 540 s cap, retention 10 years, expiry 300 s, `giveUp` an owner alert naming the record id (ADR 0002's settings for the event queues); card 04 enqueues and exports the handler, card 06 registers it in the worker entry. For the coordinator: ADR 0002's queue table has no `accounts.links` row (a follow-up for that ADR), and erasure (round 2 Low 6) finds nothing personal in a tombstone, only in a row under 24 hours old | 01, 04, 06 | owner-delegated 2026-12-28: recommended options (a) and (t1) |
