# Plan — feature-08-library (core-first slice)

## INDEX
1. [Phase table](#phase-table) — the plan: which card, when, on which modules
2. [Library interface](#library-interface) — the exact calls, routes, tables and columns these cards build and test
3. [Module exclusivity map](#module-exclusivity-map) — the collision check, against every open card
4. [Feature criteria covered](#feature-criteria-covered) — every AC of the feature file: a card, or later with its carrier
5. [Known-issues accounting](#known-issues-accounting) — every list found, and every entry loaded
6. [Cards produced](#cards-produced)
7. [Risks and open questions](#risks-and-open-questions) — owner-delegated choices, costs, edits for the coordinator

Source spec: `specs/features/feature-08-library.md` (AC4, AC6, AC9, AC11, AC18, AC24, AC28, A7, D6, D7 and the p2-15 note edited by this card)
Planned: 2026-12-29 by s-Prashants-MacBook-Pro-b497c1a2 (card `p5-06-plan-f08-library`)
Slice: core first (HANDOFF §Decisions 2026-12-23): My Library, a book's versions with the rules across them, the screen
PDF's download through `blob-store` (ADR 0006 Decision 3), its remake on `library.remake`, the in-app file-ready notice.
Local stand-ins only (2026-12-28): files in `blob-store`'s local folder, placeholder pictures, the fake payment provider,
email to a local log. Module keys as `plans/feature-03-generation.md`: `m/<name>` = `ebook-app/src/modules/<name>`;
`src/app` = route files; `src/worker` = the worker entry and subscriptions (`p5-generation-interface-decisions` D1); `tests/<suite>` = `ebook-app/tests/<suite>`. Ids short:
`04` = `p6-f08-04-…`, `f05-07` = `p6-f05-07-…`.

## Phase table

All cards `repo: ebook-app`, `phase: 6`. Review depth by risk (HANDOFF §Decisions 2026-12-27, 2026-12-28): `reviewer-code`
at Opus 5.5 `high`; `xhigh` for 08, which edits `addVersion`'s locked step that also answers `seal` (refund path, f03 Risk 3).

| Phase | Card id | Behaviour (one line) | Agent (author effort) | Reviewer | Modules touched | Depends on | Files to load (beyond the agent file) |
|---|---|---|---|---|---|---|---|
| 1 | p6-f08-01-download-link-tests | Failing tests: a version's screen PDF through a 15-minute link; expired, another user's, a visitor | test-writer (medium) | high | tests/f08-download | — | §Library interface 1-5; f08 AC7-AC12, D6; ADR 0006 D3 |
| 1 | p6-f08-02-remake-tests | Failing tests: a missing file made again in 5 minutes, 3 more attempts, reported by 30 minutes | test-writer (medium) | high | tests/f08-remake | f03-14 | §Library interface 8-11; f08 AC14, AC22, AC23, D4; ADR 0002 §Queues |
| 1 | p6-f08-03-version-rules-tests | Failing tests: rule 6 over all of a book's versions, and a raced disclaimer kind | test-writer (high) | high | tests/f08-versions | f04-07 | §Library interface 12-13; map rule 6, A11; f04 §Validator interface |
| 2 | p6-f08-04-download-a-version | Download a version's screen PDF through a 15-minute link; refused or expired otherwise | implementer (high) | high | src/app, m/library, m/blob-store, m/languages, m/ui-kit | 01, f05-07, f03-15 | §Library interface 1-5; ADR 0006 D3, D5; A13 |
| 3 | p6-f08-05-book-page | A book's page: its versions, what made each, its check, a download per version | implementer (medium) | high | src/app, m/library, m/orders, m/languages, m/ui-kit | 04 | §Library interface 4, 6, 7; A12; f04 AC24, AC28 |
| 4 | p6-f08-06-my-library-list | My Library: every book with its versions, refunded entries, the terms, the empty state | implementer (medium) | high | src/app, m/library, m/orders, m/languages, m/ui-kit | 05 | §Library interface 4, 6; A11; f08 AC1-AC4, AC21 |
| 5 | p6-f08-07-remake-a-missing-file | A file that cannot be served is made again from stored content; told in the app | implementer (high) | high | src/app, src/worker, m/library, m/blob-store, m/images, m/notifications, m/languages | 02, f09-10 | §Library interface 8-11; ADR 0002 §Queues; A12 |
| 6 | p6-f08-08-rules-across-versions | `addVersion` keeps rule 6 over every version and completes a raced disclaimer page | implementer (high) | **xhigh** | m/library, m/book-model | 03, 07 | map rule 6, 9, A11; §Library interface 12-13; `sameShape` |
| 6 | p6-f08-09-admin-downloads | The admin downloads any version's screen PDF from an order's page | implementer (medium) | high | src/app, m/admin, m/languages | 07, f11-10 | §Library interface 1, 4; f11 §Admin interface |
| 7 | p6-f08-10-admin-files-not-made | The admin's overdue list shows each file not made at 30 minutes | implementer (medium) | high | src/app, m/admin, m/languages | 09 | §Library interface 8; B18 |
| 8 | p6-f08-11-library-e2e | End to end: order, list, download, expiry, refusals, remake, the admin; sizes and times at tier sizes | e2e-tester (medium) | high | tests/f08-e2e | 10, 08, f05-10 | f08 §AC; SPEC N2, N3 |

Test-first pairs: 01 → 04, 02 → 07, 03 → 08. 05, 06, 09, 10 write their own failing tests first. 01 and 03 may be claimed
early (they touch only their suites); 02 waits for C's `f03-14` (`notify`, `notices`); 04 waits for `f05-07`, the end of the open
chain on `languages` (Risk 14). Milestones: 01, 04-06 B; 02, 03, 07, 08 C; 09-11 E. 02 and 07 moved B → C
(`p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`): `notifications` is created by C's `f03-09`, so 07 sits at C's tail,
after `f09-10` and before `f04-12`, and C's `f02-09` follows 06.

## Library interface

Names are the map's `library` row, made exact here (map edits: Risk 16). Times are ISO 8601 UTC strings. Build cards and
their tests use exactly these shapes; the card that creates each is in brackets.

| # | Call, route or table | Shape and rule |
|---|---|---|
| 1 | `library.download(requester, versionId, format)` (04; `remaking` 07) | `requester` `{userId}` (owner only: another user's or an unknown version answers `{refused: 'not-found'}` alike) or `{admin: adminId}` (no owner check; called only by `admin` after `admin.guard`). `format` `'screen'` (render's name); any other `{refused: 'format'}` until the later slice. Answers `{link: '/d/<token>', expiresAt}` (issue + 900 s on `library`'s injected clock), or from 07 `{remaking: {requestedAt}}`. No charge, credit or count (AC8, D2) |
| 2 | `library.open(token)` (04) | `{url}` = `blob-store.signedUrl('library', key, 60, {fresh: true})` while now − issuedAt < 900 s; `{expired}` at 900 s or later; `{refused}` for an unknown token or a version or file row gone. The 15 minutes bound the opening (D6) |
| 3 | table `library_links` (04, `library`'s migration) | `token_hash` (SHA-256 of a 32-byte random token, base64url; the token is never stored) primary key, `version_id`, `format`, `requester_kind` (`user` \| `admin`), `requester_id`, `issued_at`, `expires_at` (Risk 3) |
| 4 | routes (`src/app`) | `POST /api/library/download` `{versionId, format}` → `200 {link, expiresAt}`, `202 {remaking: {requestedAt}}` (07), `400 {error: 'format'}`, `401 {error: 'sign-in'}`, `404 {error: 'not-found'}` (04). `GET /d/<token>` → `302` to `url`, `302 /link-refused?reason=expired` (A13 `#s-recov`) or `302 /link-refused?reason=invalid` (A13 `#s-fatal`) (04). Pages `/library` (A11, 06), `/library/books/<bookId>` (A12, 05), `/link-refused` (04), `/terms` (06); a visitor's page `302 /sign-in?returnTo=<path>`, as `p6-f11-01`. `POST /api/admin/library/download` same body, through `admin.guard` (09) |
| 5 | `blob-store.signedUrl(prefix, key, ttlSeconds, {fresh})`, local adapter (04) | `/blob/<prefix>/<key>?exp=<unix seconds>&sig=<hex HMAC-SHA256 of "<prefix>/<key>:<exp>">`, served by `src/app/blob/[...path]/route.ts`, which refuses a bad `sig` or a passed `exp` (`403`); key from `BLOB_LOCAL_SIGNING_KEY`, else a random key made once per process: never a start-up refusal (Risk 4) |
| 6 | `orders.listFor(userId)` (built by 05 in B, which runs before C's `p6-f02-11` since `p5-reorder-milestones-b-to-e`; `p6-f02-11`'s pay tests then call it; `p6-f02-map-sync-2` had it the other way) | `[{orderId, bookId, topic, state, acceptedAt, endedAt}]`: the user's accepted orders, newest `acceptedAt` first; `state` as `orders.order` (f11 plan §Admin interface): `accepted`, `delivered`, `failed` (05, in B), and `refunded-by-admin`, added by E's `p6-f11-05`; `endedAt` `null` until ended (Risk 13) |
| 7 | `library.list(userId)`, `library.version(id)` (06 extends `list`; `version` is `p6-f03-02`'s) | `list` → `[{bookId, title, made: boolean, versions: [{versionId, number, origin: 'order' \| 'edit' \| 'rewrite' \| 'fix', madeAt}]}]`, newest book first, versions newest first; only `userId`'s books. `version(id)` returns the check record as f04's `ValidationRecord` |
| 8 | remake state (07) | `library_files` gains `remake_state` (`null` \| `making` \| `unavailable`), `remake_round` (integer, default 0), `remake_requested_at`, `remake_attempts`. Queue `library.remake` (owner `library`; ADR 0002 row: 2 workers, 5,000 retries, 60 s backoff to 540 s, 10 years, 900 s expiry), payloads ids only: `{fileId, round, attempt}` keyed `library:remake:<fileId>:<round>:<attempt>`, and `{fileId, round, deadline: true}` keyed `library:remake:<fileId>:<round>:deadline`, `runAt` = request + 30 min. `library.unavailableFiles()` → `[{userId, bookId, versionId, number, format, requestedAt, attempts}]` |
| 9 | `images.read(assetId)` (07) | `{bytes, widthPx, heightPx, standIn}`: a stored picture and its stand-in mark, a cached read of `images/` (ADR 0006 Decision 3, last sentence; adr KI §2 finding 2) |
| 10 | `notifications.notify(userId, kind, params, {key, inAppOnly?})` (07) | `inAppOnly: true` keeps the notice and sends no email or text; absent or false, `p6-f03-09`'s behaviour unchanged. Kinds `file-ready`, `file-not-available`, params `{bookId, versionId, format}`, keys `library:remake:<fileId>:<round>:ready` and `…:not-available` |
| 11 | `library`'s render port (07) | `library` is built with `{clock, render}`: in `src/app`'s wiring `render` is the `render` module's `render(content, 'screen')`, given each picture as `generation`'s render step gives it, the bytes from `images.read`; tests give a fake that returns `{bytes, pages, overflows}` or throws on chosen calls |
| 12 | `library.disclaimerOf(bookId)` (08) | `{rev, page: null \| {addedBecause: 'tick' \| 'ai-judge', kinds: Kind[], wordings: [{kind, wordingRef}]}}`: every kind and wording any version had; `library_books.disclaimer_rev` (integer, default 0) goes up by one when a version adds a kind |
| 13 | `addVersion(bookId, content, files, origin, madeFrom, disclaimerRev, {originRef})` answers (08) | f03's answers unchanged (`{versionId, number}`, `sealed`), plus `{refused: true, rule: 'profile' \| 'made-from' \| 'shape' \| 'disclaimer' \| 'page-count' \| 'free-checks', pageCount?, failures?}`; rules read after the book's row lock is granted; a raced kind is added (map rule 6, A11); `freeChecks` is called `(content, pageCounts, overflows, {judgedKinds, files: {screen}, costRef})`, `judgedKinds` the merged page's kinds |

## Module exclusivity map

| Module key | Cards that touch it (in chain order) | Phases | Collision? |
|---|---|---|---|
| tests/f08-download, tests/f08-remake, tests/f08-versions, tests/f08-e2e | 01, 02, 03, 11 | 1, 1, 1, 8 | No — one card each |
| src/app | A's f02-17, B's f03-15; 04, 05, 06; then C's chain from f02-09 … f09-10, 07, f04-12, D's f12-05 … -08, E's f11-01 … -09, 09, 10 | 2-7 | No — 04 → f03-15 (and 04 → f05-07); 05, 06 one after another; f02-09 → 06; 07 → f09-10; f04-12 → 07; 09 → f11-10 → f11-09 (`p5-reorder-milestones-b-to-e` round 2; `.f2-f08-07-needs-notifications`) |
| m/languages | B's f05-04 … -07, f03-15; 04, 05, 06; then C's cards to f09-10, 07, f04-12, D's and E's cards, 09, 10 | 2-7 | No — 04 depends on f05-07 and f03-15; C's f02-09 on 06; 07 on f09-10; f04-12 on 07 (`p5-reorder-milestones-b-to-e` round 2; `.f2-f08-07-needs-notifications`) |
| m/ui-kit | f03-15 (B), then 04, 05, 06; then C's, D's and E's cards | 2-4 | No — f03-15 is in 04's closure; C's f02-09 follows 06 (`p5-reorder-milestones-b-to-e` round 2; `.f2-f08-07-needs-notifications`) |
| m/library | f03-02, f03-15, 04, 05, 06, 07, 08 | 2-6 | No — chain 08 → 07 → … (C's chain) → f02-09 → 06 → 05 → 04 → … → f03-15 |
| m/blob-store | f03-02, 04, 07 | 2, 5 | No — 07 → … → 04 → … → f03-02 |
| m/orders | f03-15 (B), then 05, 06; then C's cards | 3, 4 | No — f03-15 is in 04's closure; C's f02-09 follows 06 (`p5-reorder-milestones-b-to-e` round 2; `.f2-f08-07-needs-notifications`) |
| m/images | f03-03, 07 | 5 | No — f03-03 in 07's closure |
| m/notifications | C's f03-09 (creates it), f03-14, then 07, f04-12 | 5 | No — 07 → f09-10 → … → f03-14 → … → f03-09; f04-12 → 07 (`p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`: 07 moved to C, as `notify` is f03-09's) |
| src/worker | C's f01-06, f02-11, f02-14, f03-09, f03-12, f03-worker-adapters, f09-03, f09-04, then 07 | 5 | No — 07 → f09-10 → … → f09-04 and every other C card on it (`.f2-f08-07-needs-notifications`); the side `f03-17a…m1`, `f03-17c…m1` pairs are older than that move, which added none |
| m/admin | open chain ending `f11-09`, then 09, 10 | 6, 7 | No — 09 depends on f11-10 → f11-09 |
| m/book-model | open chain ending `f05-05`, then 08 | 6 | No — f05-05 is in 08's closure (via f05-07); 08 adds `sameShape`, which no card made |

08 (`m/library`, `m/book-model`) and 09 (`src/app`, `m/admin`, `m/languages`) share phase 6 and no module. Checked by script over every
card in `todo/`, `in-progress/`, `review/` and `blocked/` (121 cards, 2026-12-29), a parent and a child path counted as one module:
every pair of this plan's cards, and each with an open card, that shares a module reaches the other through
`depends_on`. Pairs among other cards that the script reports are listed in Risk 17; none involves a `p6-f08-` card.

## Feature criteria covered

| AC | Card | Notes |
|---|---|---|
| AC1 | 06 (list), 05 (book page) | D5's four origins shown; the core makes only `order` versions |
| AC2 | 05, 06 (versions 1..k listed, each downloads), 08 (the rules) | versions by edit, rewrite or fix come with features 07 and 10 |
| AC3 | `p6-f03-15` (already cut) | 06 AC1 keeps its tests |
| AC4 | 06 | A7: the order, not a book (feature-03 AC16); coordinator edit to f03-16 AC4 (Risk 6) |
| AC5 | later | free previews: the later previews plan (map §Core-first `orders` row) |
| AC6 | f11-05 AC2 (an admin-refunded book on 05's and 06's screens, D7; from 05, 06 on 2026-12-30: E makes the state) | a book refunded as unfixable: feature 10's plan (`fixes` not in the core), same display |
| AC7 | 04 (screen PDF), 05 | print interior, wrap cover, EPUB: feature 08's later slice (map §Core-first `library`, `layout`, `render`) |
| AC8 | 04 | no charge; credits and plans are feature 09's later parts |
| AC9, AC10 | 01, 04, 11 | D6 |
| AC11, AC12 | 01, 04 (files), 05, 06 (pages), 11 | G12's window is not reproducible locally (Risk 20) |
| AC13 | 09, 11 | |
| AC14 | 07 (the remade file holds the stored content) | across formats: later slice |
| AC15 | `p6-f03-10`, `p6-f05-09` (N to N+2), 07 (a remake keeps it) | print interior: later slice |
| AC16-AC20 | later | EPUBs, print interior, wrap cover: feature 08's later slice |
| AC21 | 06 (terms), 11 (no mention, no protection in the screen PDF) | other formats: later slice |
| AC22, AC23 | 02, 07, 10 (admin list), 11 | D4 |
| AC24-AC27 | later | deleting a book: feature 08's later slice (map §Core-first `library` row) |
| AC28 | later | account deletion: feature 01's deletion slice (`account-closure` not in the core) |
| card AC6, AC7 | spec edits by this card | G12 (AC24, AC28, and AC11's window), G8 (AC18) |

## Known-issues accounting

`find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` re-run 2026-12-29 at start and before
release: 18 lists; `known-issues-rule.sh` passes. Modules scheduled: `library`, `blob-store`, `book-model`, `orders`, `images`,
`notifications`, `admin`, `languages`, `ui-kit`, `app`; called, not edited: `render`, `jobs`, `validator`,
`content-policy`. Step 3 literally: a list whose name or header names one of them is loaded whole.

| List | Loaded (step 4) |
|---|---|
| specs/features/known-issues-f08.md | whole (the feature planned) |
| specs/known-issues-spec.md | whole (header: read at every Phase 5 planning card) |
| specs/features/known-issues-f02, f06, f11, f12 | whole (headers name `order`, `images`, `admin`, `languages`) |
| adr/known-issues-adr.md | whole: §1, §2 (`images`), §3, §5, §6 (`render`, `jobs`: called here), §4 (`book-model`, scheduled by 08) |
| architecture/known-issues-architecture.md | §5, §7 (tagged none); §1-§4, §6, §8 skipped: names only features and modules this plan does not touch (`billing`, `metering`, `catalog`, `layout`) |
| prototypes/print-files/…, prototypes/renderer-bench/… | whole (headers: the renderer, `render`) |
| prototypes/ai-cost/known-issues-ai-cost.md | skipped: names only features and modules this plan does not touch (header: the generation module) |
| specs/features/known-issues-f01.md | §4, §5, §7 (`app`, `orders`); §2, §3 (untagged; the header names feature 01, `accounts`, for the whole file) and §6 (`accounts`, `tests`) skipped: names only features and modules this plan does not touch |
| specs/features/known-issues-f03.md | §4, §5, §6, §8, §9 (`library`, `blob-store`, `images`, `book-model`, `app`, `orders`); §2, §3 (untagged; header: feature 03, generation) and §7 (`catalog`, `writer`) skipped: names only features and modules this plan does not touch |
| specs/features/known-issues-f04.md | §4, §5 (`library`, `app`, `orders`, `notifications`, `languages`); §2, §3 skipped (untagged; header: feature 04, validator): names only features and modules this plan does not touch |
| specs/features/known-issues-f05.md | §2 (its INDEX line names images), §4 (`admin`, `orders`, `book-model`), §5 (`app`, `orders`); §3 skipped (untagged; header: feature 05, book types): names only features and modules this plan does not touch |
| specs/features/known-issues-f09.md | §4 (`orders`, `notifications`), §5 (`languages`, `app`); §2, §3 skipped (untagged; header: feature 09, payments): names only features and modules this plan does not touch |
| specs/features/known-issues-f07, f10 | skipped: names only features and modules this plan does not touch (headers: editor, fixes and refunds; no tag) |

| Entry | Becomes |
|---|---|
| f08 m1 | spec edit: AC18 in `p5-04`'s G8 words (card AC7) |
| f08 l1 | spec edit: AC9 and D6 (owner-delegated, Risk 7); criterion 01 AC3, 04 AC3 |
| f08 f1.m2, m2, m3, m4 | dropped: print interior, bleed, spine and wrap cover are feature 08's later slice; its planning card loads this list |
| f08 f1.m3 | dropped: `p2-15` is done and D3 stands in AC15 |
| spec p2-20.m8 | spec edit: the p2-15 note dated as done by `p2-20` (AC1); its AC2 (re-scope p2-15.m2) is `specs/known-issues-spec.md`'s, outside this card (Risk 16) |
| spec p2-20.m11 | criterion: 07 AC2-AC4 time the remake (5 and 30 minutes); N2 and N4 wording in SPEC.md is the coordinator's (Risk 16) |
| spec p2-15.m1-m3, m5, m6; p2-20.m1-m7, m9, m10, m12; owner-answers.m1 | dropped: SPEC.md, SIGN-OFF, ANSWERS, GLOSSARY, done cards, or features other than 08 (m9 resolved 2026-12-29) |
| arch §5 f2 | spec edits: AC24, AC28 and AC11's window (G12; card AC6) |
| arch §5 f3 | addressed: every list the find returns is named above |
| arch §5 f4 | spec edit: AC18 cites G8 option (a) and feature-05 D12; the owner accepted (a) at the gate, so the missing argument is dropped |
| arch §5 f5-f9; §7 f1, f2 | dropped: gate-packet lines and counts; a check on a done card |
| print-files f1-f5 | dropped: print files are feature 08's later slice; the screen PDF is sRGB (ADR 0003 D4) |
| renderer-bench f1 / f2 / f3, f4 | Risk 12 (a remake's render cost, at most twice the bench floor) / carried by `p6-f03-05` AC4 / dropped: other engines |
| adr §1 f3; §6 f3, r2 f1 | carried by `p6-f03-04`, `p6-f03-05` and f03 plan Risks 7, 12 (frame sizes, `overflows`, `RenderInput` language) |
| adr §1 f4, f5, f6; §2 f1 | dropped: picture-making time and ADR structure (a remake reads stored pictures, makes none); the worker host is `p4-07`'s |
| adr §2 f2 | criterion: 07 AC3 (`images.read` returns the stand-in mark) |
| adr §3 f3 | criterion: 07 AC5 (each remake step safe to repeat after a sleep or kill) |
| adr §3 f4-f9, r2 f2; §5 f4-f6; §6 f2, f4-f7, r2 f2 | dropped: `closure.steps`, worker restart and the host (`p4-07`), demo and cost lines, ADR structure, wording; a remake is one or two compiles, no NFR at risk |
| adr §5 f1, f2 | carried by `p6-f02-07` AC3, AC4 (the `jobs` adapter 07 uses) |
| adr §4 r1 f2-f11; r2 f2-f6; fix-card f1 | dropped: text-AI routing, the paying-tier release bar and prices; 08's `sameShape` compares fixed counts and calls no AI |
| adr §5 f3 | criterion: 07 AC5 (remake payloads hold ids only) |
| f02 m1, m4, m7, m8; m2; m3, m5, m6 | dropped: previews; credits; feature 02's own cards and template |
| f02 m9 | carried by `p6-f03-03` AC1 |
| f02 §4 f4, f5 | addressed: §Library interface fixes every shape before 01-03 are written; no planning card in any `depends_on` |
| f02 §4 f6 | addressed: 08, which holds the seal path, is reviewed at `xhigh` with a Sonnet `high` author |
| f02 §4 f7; r2 f1 | dropped: feature 02's cards; 04 and 07 are at the edge of a day (Risk 15) |
| f01 §4 f4; §7 f1, f3, f4 | addressed: 07 defines `library.remake` and registers it in the worker, with ADR 0002's row verbatim and §Library interface 8's payloads |
| f01 §7 f2 | Risk 16: `library_links` and the `library_files` columns get their rows in account-deletion.md (rule 8) |
| f01 §7 f5 | criterion: 07 AC4 (the deadline handler acts whenever run; tests run it directly) |
| f01 §5 f4 | addressed: known-issues-f09 §4 (tagged `orders`) is loaded here |
| f01 §4 f5, f6; §5 f3, f5, f6; §7 f6 | dropped: feature 01's records, sign-in record and stand-in notes |
| f03 §4 f4 | criterion: 04 AC5 (the local `blob-store` route wired by setting); `render`'s wiring is f03's |
| f03 §4 f5-f7; §6 f2-f4; §8 f5, f6; §9 f1, f3-f5 | dropped: feature 03's cards, cost model and image counts (`p5-02`, `p5-04`) |
| f03 §4 f8 | addressed: the exclusivity script counts parent and child paths (Risk 17) |
| f03 §4 f9 | addressed: §Library interface times are ISO 8601 UTC strings |
| f03 §5 f3; §8 f2 | criterion: 07 AC3 (a remake that loses removes its file); `generation`'s refused save stays f03's |
| f03 §5 f4; §8 f4 | addressed: 08 at `xhigh`; every list by the rule loaded here |
| f03 §5 f5 | criterion: 07 AC4 (the deadline is decided when its entry runs, not by a fixture's clock) |
| f03 §5 f6, f7 | dropped: f02-13's Goal, f02-14's load |
| f03 §9 f2 | criterion: 08 AC2 (rules read after the book's row lock is granted) |
| f04 §4 f7 | criterion: 08 AC4 (`judgedKinds` = the merged page's kinds) |
| f04 §4 f4, f6, f9 / f5, f8, f10-f13 | addressed: lists loaded; `ctx` as the 4th argument; no CLI here / dropped: feature 04's cards |
| f04 §5 f3 | criterion: 03 AC5 (the render fake's bytes leave `template` `not-checked`, as `p6-f04-09`) |
| f04 §5 f4 / f5, f6 | addressed: f11 §4 and f05 §4 loaded / dropped: feature 04's e2e and count |
| f05 Medium m1, m2, m3, m8, m9; §4 f3-f8, f10 | dropped: feature 05's types, sizes, costs and cards (`p5-04`) |
| f05 §4 f9 | addressed: f08 m1 is accounted above as a spec edit |
| f05 §5 f4 | addressed: every suite walk names only suites in the card's closure (checked by script) |
| f05 §5 f2, f3, f5 | dropped: feature 05's card 11 |
| f06 all 15 entries | dropped: uploads, swaps, retired models, captions and wording are feature 06's later plan; m5 carried by `p6-f03-04` AC3 |
| f09 §4 f5 | addressed: 02's closure holds `notifications` (`p6-f03-09`) |
| f09 §5 f12 | addressed: notice keys use the round, never the attempt (§Library interface 10) |
| f09 §5 f13 | criterion: 04 AC5 (no start-up refusal; `BLOB_LOCAL_SIGNING_KEY` optional) |
| f09 §4 f2-f4, f6-f10; §5 f11, f14, f15 | dropped: `billing` and feature 09's cards |
| f11 Medium and Low (10 entries) | dropped: credits, packs, plans, fixes and wording: feature 11's later parts |
| f11 §4 f2 | criterion: 01 AC4 (a visitor made as `p6-f11-01`'s tests make one) |
| f11 §4 f4 | spec edit D7 in AC6; criterion `p6-f11-05` AC2 (05 AC4, 06 AC3 until 2026-12-30) |
| f11 §4 f1, f3, f5-f7 | dropped: `admin`'s refund cards; 09 writes no `admin_actions` row (a read) |
| f12 m4-m13 | dropped: digits, character sets, shaping, set-apart English, Urdu: `p5-08`; m7 carried by `p6-f02-01` AC4 |

## Cards produced

- `board/todo/p6-f08-01-download-link-tests.md` · `p6-f08-02-remake-tests.md` · `p6-f08-03-version-rules-tests.md`
- `board/todo/p6-f08-04-download-a-version.md` · `p6-f08-05-book-page.md` · `p6-f08-06-my-library-list.md`
- `board/todo/p6-f08-07-remake-a-missing-file.md` · `p6-f08-08-rules-across-versions.md` · `p6-f08-09-admin-downloads.md`
- `board/todo/p6-f08-10-admin-files-not-made.md` · `p6-f08-11-library-e2e.md`

## Risks and open questions

Each choice is owner-delegated 2026-12-28: recommended option (the owner's standing instruction; marked
"owner-delegated 2026-12-28: recommended option" for the bulk review), options weighed.

| # | Risk or choice | Affects | Mitigation / who decides |
|---|---|---|---|
| 1 | **What the core carries.** (a) My Library, the book page, the screen PDF's link, the remake, the cross-version rules and the admin's two F8 parts (AC13, AC23's list), the rest later — **recommended**: map §Core-first `library` row; `p6-f11-07` and the f11 plan's Risk 11 point F8.13 and the admin's downloads here; (b) leave the admin parts to feature 11's later card — two F8 criteria with no card in the core | all | owner-delegated: (a) |
| 2 | **The rules across versions now** (08). (a) Build them in `library` now, tested at the interface — **recommended**: the map puts them in the core, f03-02 and f04's plan (AC27, Risk 6) point them here, known-issues-f04 §4 f7 expects `p5-06` to call `freeChecks` with `ctx`; (b) wait for feature 07's plan — leaves those pointers dangling and the raced path unowned. No core path makes a version 2 yet; F7 and F10 call it | 03, 08 | owner-delegated: (a) |
| 3 | **The link.** (a) A row per link in `library_links`, the token stored only as its hash — **recommended**: no secret, so no start-up refusal; checked in the database on every open (ADR 0006 D3), so a later deletion ends it at once; (b) an HMAC token — needs a secret setting in every mode, cannot be ended early; (c) the session only — fails AC12 (a link works signed out) | 01, 04 | owner-delegated: (a); `library_links` is a new table (Risk 16) |
| 4 | **Local signed addresses.** `blob-store`'s local adapter serves `signedUrl` through its own route with an HMAC whose key falls back to a random one per process: an address made by one process fails in another and after a restart, harmless at 60 s. (a) as written — **recommended**; (b) a required key — a start-up refusal that breaks the test runner (known-issues-f09 §5 f13) | 04 | owner-delegated: (a) |
| 5 | **Counting a remake's attempts.** (a) `library` counts 1 + 3 attempts on the file row, one queue entry per attempt, the queue's own 5,000 retries only for crashes, and a deadline entry at 30 minutes — **recommended**: ADR 0002's row stays as written; (b) the queue's retry limit as the attempt count — breaks ADR 0002's settings and mixes crashes with failures. `giveUp` (ADR 0002's "owning module's alert") marks the round unavailable, which puts it on the admin's list (10): no new call edge | 02, 07 | owner-delegated: (a) |
| 6 | **AC4 against feature-03 AC16.** A failed order is listed, marked "refunded", as the order, with no book (A7). `p6-f03-16` AC4 says "My Library holds nothing from it" | 06, f03-16 | **Coordinator:** before `p6-f03-16` is claimed, change its AC4 to "My Library holds no book, version or file from it". 06 AC1 walks f03-16's suite |
| 7 | **D6** (known-issues-f08 l1): the 15 minutes bound the opening; (a) start — **recommended**; (b) end; (c) longer links | 01, 04 | owner-delegated: (a), in feature 08 D6 |
| 8 | **D7** (known-issues-f11 §4 f4): an admin-refunded book shown as AC6 — **recommended**; unmarked; hidden | f11-05 (on 05's, 06's screens) | owner-delegated: (a), in feature 08 D7 |
| 9 | **The terms page** (AC21) holds only the ownership words of R21. Full terms of service are a lawyer's (`UNVERIFIED`, research row 41) | 06 | owner, before launch |
| 10 | **Author effort for 04.** (a) Sonnet `high` — **recommended**: who may download is the one security rule here (AC11), HANDOFF 2026-12-23 (c) "strong for … security"; (b) `medium` by the app-code rule. 07 is `high` too: its page count is page fit | 04, 07 | owner-delegated: (a) |
| 11 | **Pictures for a re-render.** `layout` and `render` may not call `blob-store` (ADR 0003 D2), so 07 adds `images.read`, used by 07 and 08. If a read of an asset's bytes is in `images/index.ts` by then, 07 uses it and adds none | 07, 08 | implementer; map edit (Risk 16) |
| 12 | **Costs at the sizes sold** (Basic 24-50 pages, Premium to 300; G5 ₹23 and ₹122). Locally ₹0. Hosted: a remake is one render, 300 pages × $0.00106 per 1,000 ≈ ₹0.03 (ADR 0003 cost row; at most ×2.3 for the bench floor, renderer-bench f1). A download is free and unlimited (D2): at ADR 0006's $0.317 per GB from origin and its assumed 25 MB file (`UNVERIFIED`), ≈ ₹0.74 each; a 300-page picture book with ≈ 294 pictures may be hundreds of MB (`UNVERIFIED`), several rupees per download against ₹122 | 11 | 11 AC4 records each tier's screen PDF size and remake time; the coordinator carries them to the cost model before G4's prices |
| 13 | **`orders.listFor`.** `p6-f03-15` links a book being made to its order and may add a per-user lookup; 05 then extends it under the name `listFor` rather than adding a second. Since `p6-f02-map-sync-2` (2026-12-29): `p6-f02-11` builds `listFor` with row 6's shape, so 05 and 06 read it and add a field only by a map change. Since `p5-reorder-milestones-b-to-e` (2026-12-30) B runs before C, so 05 builds it with row 6's shape (its Goal) and `p6-f02-11` reads it; its `refunded-by-admin` state comes only with E's `p6-f11-05` (`p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order`, for the coordinator) | 05, 06 | implementer |
| 14 | **Chain position.** 04-10 follow the whole open chain on `languages` and `src/app` (`f05-07` → … → `f05-11`); a parallel start would need another plan's cards to change. `p5-08` (feature 12) plans after this and orders its `languages` and `src/app` cards after 10 or before 04 | 04-10, p5-08 | coordinator, if the order is to change |
| 15 | 04 and 07 are at the edge of one day; if either will not finish, its implementer splits by the drift protocol (04: link and route, then the local signed address; 07: the round, then the attempts and deadline) | 04, 07 | implementer |
| 16 | **Edits outside this card's modules, for the coordinator.** module-map `library` row: `download(requester, versionId, format)` and its answers, `open(token)`, `unavailableFiles()`, `disclaimerOf`'s shape, `addVersion`'s refusals (§Library interface 1, 2, 8, 12, 13), Owns `library_links`; `images` row adds `read(assetId)`; `notifications` row `notify(…, {key?, inAppOnly?})`; `orders` row adds `listFor(userId)`. account-deletion.md: `library_links` (deleted with the user's or the book's versions) and `library_files`' remake columns; `library.remake` payloads hold ids only. SPEC N2 adds "a remade file within 5 minutes of the request" and N4 "a remade file ready or reported within 30 minutes" (p2-20.m11). `p6-f03-16` AC4 (Risk 6). The f11 plan's Risk 11 and `p6-f11-07`'s out-of-scope line now point to 09 and 10; f01 plan Risk 9's empty state is 06's (its balance stays feature 09's). SIGN-OFF's delegated list gains f08 D6, D7. `specs/INDEX.md` row 08: 256 → 268 lines. p2-20.m8's AC2 | map, SPEC, cards | coordinator |
| 17 | The exclusivity script also reports 8 pairs among open factory and planning cards: `p0f-53`/`-56…m1`, `p0f-53`/`-57…m1`, `p0f-54…m1`/`-55…m1`, `p0f-54…m1`/`-56…m1`, `p0f-56…m1`/`-57…m1`, and `p0f-55…m1` (holding `projects/ebook-generator/specs`, a parent of this card's feature file) with `p5-04…f1`, `p5-06` and `p5-08`; none with a `p6-f08-` card | p0f, p5 | coordinator |
| 18 | 03 and 08 test the raced page only at `addVersion`: no core flow races two jobs on one book. Feature 07's and 10's plans add the callers; their cards walk 03's suite | 03, 08 | later plans |
| 19 | The A11 and A12 balance and credits (f01 AC3's balance) stay feature 09's credits slice; 06 shows the empty state without a balance | 06 | feature 09's later plan |
| 20 | **G12's window** happens only at Vercel's edge, which the local adapter does not have: no test can show it; 04's local route serves only while `exp` holds. It returns when hosting is measured (`p4-07`) | 04, 11 | `p4-07` |
