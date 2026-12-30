# Plan — feature-03-generation (core-first slice)

## INDEX
1. [Phase table](#phase-table) — the plan: which card, when, on which modules
2. [Generation interface](#generation-interface) — the calls and event payloads these cards and the f02 cards build to
3. [Module exclusivity map](#module-exclusivity-map) — the collision check, against every open card
4. [Feature criteria covered](#feature-criteria-covered) — every AC of the feature file: a card, or later with its carrier
5. [Known-issues accounting](#known-issues-accounting) — every list found, and every entry loaded
6. [Cards produced](#cards-produced)
7. [Risks and open questions](#risks-and-open-questions) — owner-delegated choices, the f02 swap, edits for the coordinator

Source spec: `specs/features/feature-03-generation.md` (AC6a, A6 and D1-D6 added by this card, from known-issues-f03; D6 revised after round 1)
Planned: 2026-12-29 by s-Prashants-MacBook-Pro-f266b915 (card `p5-02-plan-f03-generation`)
Slice: core first (HANDOFF §Decisions 2026-12-23), local stand-ins only (2026-12-28): text AI by setting (DeepSeek
default, a fake in tests), placeholder pictures, the fake payment provider, email to a local log; English and Hindi;
the Course / workbook type; the screen PDF.
Module keys as `plans/feature-02-order.md`: `m/<name>` = `ebook-app/src/modules/<name>`; `src/app` = route files; `src/worker` = the
worker entry and subscriptions (`p5-generation-interface-decisions` D1); `ebook-app/package.json`; `ebook-app/tests/<suite>`. Card ids are written short
(`01` = `p6-f03-01-…`, `f02-14` = `p6-f02-14-…`).

## Phase table

Cards in one phase are parallel-safe. All are `repo: ebook-app`, `phase: 6`. Review per HANDOFF §Decisions 2026-12-27,
2026-12-28: `reviewer-code` at Opus 5.5 `high`, `xhigh` for refund-path code; authors Sonnet 5.5.

| Phase | Card id | Behaviour (one line) | Agent (author effort) | Reviewer | Modules touched | Depends on | Files to load (beyond the agent file) |
|---|---|---|---|---|---|---|---|
| 1 | p6-f03-01-write-course-book | Write a Course book's outline and chapters as valid content, English or Hindi | implementer (medium) | high | m/book-model, m/writer, m/ai-text | f02-02 | book-schema.md, .json; f05 §B, §F; ADR 0004; adr KI §4 |
| 1 | p6-f03-08-attempt-policy-tests | Failing tests: attempts, deadlines, events, save | test-writer (high) | xhigh | tests/f03-generation | f02-07 | cards 11, 12; §Generation interface; ADR 0002 §Queues; adr KI §3, §5 |
| 2 | p6-f03-02-first-version-in-library | Keep a book being made, then its version 1 with the screen PDF | implementer (high) | **xhigh** | m/library, m/blob-store | 01 | map rule 6, 9; ADR 0006; KI f08 |
| 2 | p6-f03-06-free-checks-decide | Fail a book on content, page count, overflow, missing picture | implementer (high) | high | m/validator | 01 | f04 AC13; f05 §I; ADR 0003 D5; KI f04 |
| 3 | p6-f03-03-placeholder-pictures | Make a book's pictures in one style, as placeholders | implementer (medium) | high | m/images, package.json | 02, f02-07 | ADR 0005; f06 AC2-3; KI f06, adr §1-2 |
| 3 | p6-f03-07-ai-judge | Judge each chapter: 4 or more on every criterion | implementer (medium) | high | m/validator, m/ai-text | 06 | f04 §C, AC21; ADR 0004 D6; ADR 0005 D7 |
| 4 | p6-f03-04-compose-course-book | Compose a Course book into its screen layout, English and Hindi | implementer (medium) | high | m/layout, m/languages | 01, f02-12 | f05 §A, §B, §G; ADR 0003 D2, D6; themes; KI f12 |
| 4 | p6-f03-09-notify-by-email-and-in-app | Tell a user by email (local log) and in the app, once per key | implementer (medium) | high | src/app, m/notifications, m/messaging, m/accounts | f02-12 | map rows; ADR 0008; KI f01 |
| 5 | p6-f03-05-render-screen-pdf | Render the screen PDF with Typst and count its pages | implementer (high) | high | m/render | 04 | ADR 0003; KI renderer-bench, print-files |
| 6 | p6-f03-10-attempt-makes-book | One attempt writes, illustrates and renders within N to N+2 pages | implementer (high) | high | m/generation | 01, 03, 05 | f04 AC19; page-fit §AC2; arch KI §6 |
| 6 | p6-f03-08a-suite-author-image-total-start-up | Fix the f03 suite: a real image-total check, an author on its jobs, a worker started through the stub entry | test-writer (high) | high | tests/f03-generation, test/helpers/worker-stub-entry.ts | 08 (m1-gathered) | VERIFY.md; attempts.test.ts, support.ts, save.test.ts, startup.test.ts |
| 7 | p6-f03-11-save-only-a-passing-book | Save only a book the validator passed, decided under the job's lock; a failing part regenerated twice | implementer (high) | **xhigh** | m/generation | 10, 07, 02, 08, 08a, f05-09 | f04 §D; map rule 6, 9 |
| 8 | p6-f03-12-attempts-to-the-callers-policy | Attempts to the caller's policy; late; delivered or ended, never both | implementer (high) | **xhigh** | src/app, src/worker, m/generation | 11, 08, 08a, 09 | ADR 0002; f03 D6; adr KI §3, §5 |
| — | *f02-14, f02-15* (feature 02's plan) | *the delay notice; the failed order's refund* | | | | *f02-14 → 12 after the swap (Risk 1)* | |
| 9 | p6-f03-13-progress-page | Watch the book being made: stages, counts, attempts, delay, ready or ended | implementer (medium) | high | src/app, m/orders, m/languages, m/ui-kit | 12, f02-15 | A10; f03 D1-D4; KI f02, f12 |
| 10 | p6-f03-15-library-being-made | My Library lists a book being made (the drop on a failed order is f02-15 AC2, C, since 2026-12-30) | implementer (high) | high | src/app, m/library, m/orders, m/languages, m/ui-kit | f05-07 | A11; Risk 9 |
| 11 | p6-f03-14-ready-notice | Get the ready notice by email and in the app; the notices list | implementer (medium) | high | src/app, m/orders, m/notifications, m/languages, m/ui-kit | 13 | A18; f02-14 AC4; KI f02, f12 |
| 12 | p6-f03-16-every-order-ends-e2e | End to end: every order ends delivered or refunded; one in time | e2e-tester (medium) | high | tests/f03-e2e | 15, f02-15, f03-05a, f01-06 | f03 §AC; SPEC N2, N4 |

Test-first pair: 08 → 08a → 11 and 12. Every other implementer card writes its own failing tests first.

## Generation interface

The shapes below are this plan's (map §Modules gives the names; Risk 12 asks the coordinator to copy them into the map).
`p6-f02-13`, `-14`, `-15` build to them too (Risk 2). Times are absolute; `costRef` is `{bookId, jobId, attempt}`. A row marked
2026-12-30 records a coordinator decision of that date (owner-delegated; `p5-generation-interface-decisions`, from `p6-f03-08` round 1).

| Call or event | Shape and rule |
|---|---|
| `generation.start(jobSpec, policy) → jobId` | `jobSpec` `{owner: 'orders', ownerRef: orderId, userId, bookId, profile, imageCount, chapterCap, presetId, author}` (`author` the order's author name, required and non-blank, put in `cover.author`: feature-02 D4, feature-05 AC4-AC6, D8, `p6-f03-17` AC1; `profile` is `book-model`'s: type, language, pages N, tier, level, extras, topic, tick, kinds, `orderedAt`; `imageCount` the tier's image count T and `chapterCap` its chapter cap K, admin-set catalog data read by `orders` from `catalog.tier(id)`, `p6-f02-06` AC2: Basic 5 and 7, Premium 10 and 45; the outline holds at most K chapters (01 AC1), and an attempt makes m = max(T, 1 + its outline's chapters) pictures, the cover and every chapter opener first, then section pictures in book order up to m, Risk 18, feature-05 AC21-AC22); `policy` `{maxAttempts, lateAt, endAt}` from the caller (`orders` passes 4): `lateAt`, `endAt` are `Date` objects, and `start` throws, recording nothing, for a missing or invalid time, `lateAt >= endAt` or `maxAttempts < 1` (2026-12-30); `generation` sets no attempt cap of its own, retries are the caller's policy (map A4; 2026-12-30). Inside the caller's `db.tx`: all or nothing |
| `createGeneration({now, jobs, writer, images, layout, render, validator: {judge}, freeChecks})`, `setup()` | A16, as `createBilling`; `validator` is `{judge}` as `createValidator` returns it, and `freeChecks` `validator`'s plain function, passed apart (2026-12-30). It defines `generation.attempts`, `generation.events` and `generation.timers`, and registers nothing else; the worker entry `src/worker/index.ts` (2026-12-30) calls it, then `jobs.start()` |
| `generation.timers` | the `lateAt` and `endAt` delayed entries, on a queue no attempt occupies, so two attempts holding `generation.attempts`' workers never delay an end; the queue runs at least 2 handlers at once, because a late and an end timer can wait on one job's lock together behind its success step, and `tests/f03-generation/deadlines.test.ts` waits for exactly that (2026-12-30, `p6-f03-08` round 2 finding 1; settings not yet in ADR 0002 §Queues: `adr/known-issues-adr.md`) |
| `generation.stop(jobId)` | under the job's lock (Risk 3), for a running job: `library.seal(bookId, jobId)` in that transaction; `kept` marks the job succeeded and publishes `JobSucceeded`, and `stop` answers `succeeded`; `sealed` stops the attempt, starts none and publishes `JobEnded` (`stopped`), and `stop` answers `stopped`; a job already succeeded or ended is left as it is and `stop` answers `succeeded` or `ended` |
| `generation.status(jobId)` | `{state: 'running' \| 'succeeded' \| 'ended', attempt, maxAttempts, stage: 'contents' \| 'chapters' \| 'images' \| 'checking' \| 'files' \| 'ready', chapters: {done, total}, images: {done, total}, late, endedReason?, versionId?}`, `images.total` = m (Risk 18), fixed once the outline is written; at attempt k ≥ 2 the stages and counts start again (D2). **Stage rule** (`p6-f03-08` round 2 finding 4; agrees with feature-03 AC1 and `p6-f03-11` AC5): `checking` covers the render, the free checks and the judge; `files` covers the screen PDF being put in the library; `ready` once the job has succeeded; `p6-f03-10` AC4 and `p6-f03-13` read it here |
| `JobLate` | `{jobId, owner, ownerRef, attempt, lateAt}`, `lateAt` the policy time's `toISOString()`; key `generation:<jobId>:late`; at most once, published under the job's lock only while the job is running (Risk 3); event times are ISO 8601 strings, as the payload crosses the queue as JSON (`p6-f03-08` round 2 finding 2) |
| `JobSucceeded` | `{jobId, owner, ownerRef, bookId, versionId, attempt, at}`; key `generation:<jobId>:succeeded`; published in a `db.tx` that takes the job's lock and finds it running with its version kept: after the save's `addVersion` returned a version, or when an end's `seal` answers `kept` (Risk 3); `at` is an ISO 8601 string (event times are ISO 8601 strings) |
| `JobEnded` | `{jobId, owner, ownerRef, reason: 'attempts-failed' \| 'deadline' \| 'stopped', attempts, at}`; key `generation:<jobId>:ended`; published in the `db.tx` that takes the job's lock, finds it running and gets `sealed` from `library.seal`: the `endAt` timer, `stop`, or the last attempt failing. Per job exactly one of `JobSucceeded` and `JobEnded`; a version and an end are ordered by `library`'s book lock, so a save after the seal answers `sealed` and keeps nothing (D6, AC15, N4); `at` is an ISO 8601 string (event times are ISO 8601 strings) |
| `library.createBook(userId, profile) → bookId` | inside the caller's `db.tx` (f02-14 AC2): a book with no version is a book being made |
| `library.addVersion(bookId, content, files, origin, madeFrom, disclaimerRev, {originRef})` | as map rules 6 and 9: its own short `db.tx`, refused inside a caller's; files put and any re-render (A11) outside its lock; repeated with the same `originRef` (job and attempt) it returns the version kept and puts no second file, checking before any put (Risk 8); its locked step answers `sealed` and keeps nothing once the job is sealed, at every try (Risk 3) |
| `library.seal(bookId, jobId) → {kept: versionId} \| {sealed}` | inside the caller's `db.tx`, database work only (rule 9): takes the book's row lock (rule 6's) and answers `kept` with the version this job's `originRef` made, or records the seal; `library` reads no clock and decides no deadline (Risk 3; a map change, Risk 12) |
| `library.dropUnmade(bookId)` | in the caller's `db.tx`; removes a book with no version and answers `dropped`, or `gone` if already removed; for a book with a version it removes nothing and answers `has-version`, never an error, so the caller's refund transaction still commits (Risk 9) |
| `layout.imagePlaces(type, format) → [{placeRef, widthPx, heightPx}]` | frames at 300 ppi from the theme (Risk 7) |
| `images.make(guide, {placeRef, widthPx, heightPx, description, attempt, references}, costRef)` | → `{bytes, standIn}` or a typed failure |
| `render(content, format) → {bytes, pages, overflows: [{partRef, neededPt, boxPt}]}` | ADR 0003 Decisions 2, 5 |
| `validator.freeChecks(content, pageCounts, overflows, ctx)` | → `{passed, failures: [{partRef, check, detail}]}`; `ctx.createdAt`, the version's `createdAt` from `book-model.versionTime`, is required (missing or malformed, `schema` fails: module map row `validator`, A24, `p6-f02-map-sync-2`); the rest of `ctx`, `results` and the later checks are `plans/feature-04-validator.md` §Validator interface's (f04 plan Risk 8) |
| `validator.judge(content, parts?, costRef, marks?)` | `marks: {[placeRef]: {standIn}}`, each picture's stand-in mark from `make`, so a stand-in is not judged (known-issues-f03 §4 finding 6; f04 plan Risk 8; map A15) → `{passed, chapters: [{partRef, scores: {simplicity, accuracy, repetition, topicFit}, kinds, passed, reason}], images: [{placeRef, result}]}`; `unavailable` never passes |
| `notifications.notify(userId, kind, params, {key})` | the map's; one notice and one email per key |

## Module exclusivity map

| Module key | Cards that touch it | Phases | Collision? |
|---|---|---|---|
| m/book-model, m/writer | 01 | 1 | No — single card |
| m/ai-text | f02-02, 01, 07 | —, 1, 3 | No — 01 depends on f02-02; 07 on 06 on 01 |
| tests/f03-generation, test/helpers/worker-stub-entry.ts | 08 (done), its m1-gathered (this plan's edits and VERIFY.md), 08a | 1, —, 6 | No — 08a depends on 08.m1-gathered; 11 and 12 depend on 08a, and 12 un-pends the suite (`p6-f03-08.m1-gathered`) |
| m/library | 02, 15 | 2, 10 | No — 02 is done; B's f08-04 … -08 follow 15 (`p5-reorder-milestones-b-to-e` round 2) |
| m/blob-store | 02 | 2 | No — single card |
| m/validator | 06, 07 | 2, 3 | No — 07 depends on 06 |
| m/images | 03 | 3 | No — single card |
| ebook-app/package.json | f02-01, f02-02, f02-07, 03 | —, 3 | No — 03 depends on f02-07 (chain 07 → 02 → 01) |
| m/layout | 04 | 4 | No — single card |
| m/languages | B's f05-04 … -07, 15, f08-04 … -06; f02-01 … f02-12, 04, f02-14, f02-15, 13, 14, C's f08-07 | —, 10, —, —, 4, —, 9, 11 | No — 15 after B's f05-07; C's f02-09 after B's f08-06; f08-07 after f09-10, so after 14 (`.f2-f08-07-needs-notifications`); 04 after f02-12; f02-14 after 12 → … → 04 (swap); 13 after f02-15; 14 after 13; f01-04 after 14 (`p5-reorder-milestones-b-to-e` round 2) |
| src/app | 15, B's f08-04 … -06; f02-01 … f02-12, 09, 12, f02-14, f02-15, 13, 14, C's f08-07 | 10, —, —, 4, 8, —, 9, 11 | No — 15 after B's f05-04 → A's f02-17; f02-09 after B's f08-06; f08-07 after f09-10, so after 14 (`.f2-f08-07-needs-notifications`); 09 after f02-12; 12 after 09; f02-14 after 12 (swap); 13 after f02-15; 14 after 13 (`p5-reorder-milestones-b-to-e` round 2) |
| m/notifications | 09 (creates it), 14; then C's f08-07, f04-12 | 4, 11, — | No — 14 → 13 → 12 → 09; f08-07 → f09-10 → … → 14; f04-12 → f08-07 (`.f2-f08-07-needs-notifications`: f08-07 moved B → C, as 09 makes `notify`) |
| m/messaging | 09 | 4 | No — single card |
| m/accounts | f02-01, 09 | —, 4 | No — 09 after f02-12, which follows f02-01 |
| m/render | 05 | 5 | No — single card |
| m/generation | 10, B's f05-09, 11, 12 | 6, —, 7, 8 | No — f05-09 after 10 (through f05-08); 11 after f05-09; 12 after 11 (`p5-reorder-milestones-b-to-e` round 2) |
| m/orders | 15, B's f08-05, -06; f02-01 … f02-15, 13, 14 | 10, —, —, 9, 11 | No — as `src/app` |
| m/ui-kit | 15, B's f08-04 … -06; f02-01, 13, 14 | 10, —, —, 9, 11 | No — as `src/app` |
| tests/f03-e2e | 16 | 12 | No — single card; it follows f03-05a (D: AC2's Hindi order) and f01-06 (the stand-in switch-off) (`p5-reorder-milestones-b-to-e` round 2) |

Checked by script over every card in `todo/`, `in-progress/` and `review/` (61, 2026-12-29), pairs sharing a module key
must reach each other through `depends_on`. Today it reports p6-f02-14 and -15 against 04, 09 and 12 (`languages`,
`src/app`), because f02-14 still waits on the planning card `p5-02`: **with the coordinator's swap of Risk 1 applied,
none remains** (the script run with the swap: 0 collisions among app cards). It also finds 5 pairs among `p0f-53`,
`-54`, `-55`, `-56`, `-57` factory cards (Risk 15), none of this plan's. The other app-repo keys in `todo/`
(`ebook-app/demo`, two prototypes) touch nothing above.

## Feature criteria covered

| AC | Card | Notes |
|---|---|---|
| AC1 | 10 (counts), 13 (page) | "making the four files" is "making the file" in the core (screen PDF only); m = 0 (A6): 10 AC4, 13 AC1; m = max(T, 1 + chapters) (D7, Risk 18): 10 AC1, AC4, 13 AC1 |
| AC2 | 13 | D1: the change to ready and ended too |
| AC3 | 15 (library entry), 13 (page), 12 (runs in the worker) | |
| AC4 | 13 (no control), 12 (no step waits for the user) | |
| AC5, AC9, AC10 | later | free previews: the later previews plan (map §Core-first `orders`, `generation` rows) |
| AC6 | 05, 10 (N to N+2), 11 (version with the screen PDF), 16 (30 minutes) | print interior, wrap cover and EPUBs: feature 08's later slice (map §Core-first `layout`, `render`); downloads: `p5-06` |
| AC6a | 11, 12, 16 | added by this card (known-issues-f03 m1) |
| AC7 | 06, 07, 11 | |
| AC8 | 14 | |
| AC11 | 11 (regenerate twice), 12 (attempts), 13 (attempt k of 4) | D2 |
| AC12 | 12 (`JobLate`), f02-14 (the notice), 13 (page) | D3; one f02-14 criterion asked of the coordinator (Risk 12) |
| AC13 | 12, 14, 16 | |
| AC14 | later | credits returned: feature 09's credits plan (map: `ledger` not in the core) |
| AC15 | 12 (`JobEnded`), f02-15 (refund, with `p5-05`'s `billing.refund`), 16 | |
| AC16 | f02-15 AC2 (nothing in My Library; from 15 on 2026-12-30), 11 (nothing saved), 13 (page), 14 (notice link) | D4, D5 |
| AC17 | 12 (stop, no save commits after the mark), 02 and 11 (the commit fence), 13, 14 (no ready notice) | D6, revised in round 1 |
| AC18 | 16 | |
| AC19 | later | account deletion: feature 01's deletion slice (`account-closure` not in the core) |
| card AC1: the failed book's refund | f02-15 (already cut) | not cut again (f02 plan Risk 5) |
| card AC6: `jobs` known issue §5 finding 1 | f02-07 AC3 | `p5-01`'s plan carries it |

## Known-issues accounting

`find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` re-run 2026-12-29: 18 lists, as seeded;
`known-issues-rule.sh` passes. Modules scheduled: `book-model`, `writer`, `ai-text`, `library`, `blob-store`, `images`,
`layout`, `languages`, `render`, `validator`, `notifications`, `messaging`, `accounts`, `generation`, `orders`, `ui-kit`,
`app`. Step 3 applied literally: any list whose name or header names one of them is loaded whole.

| List | Loaded (step 4) |
|---|---|
| specs/features/known-issues-f03.md | whole (the feature planned) |
| specs/known-issues-spec.md | whole (header: read at every Phase 5 planning card) |
| adr/known-issues-adr.md | whole (§1-§6: every section is tagged with a module scheduled) |
| architecture/known-issues-architecture.md | §3, §4 (seeded; `metering`, `catalog`), §5, §7 (tagged none), §6 (`layout`); §1, §2, §8 skipped: names only features and modules this plan does not touch (`billing`) |
| prototypes/ai-cost/…, prototypes/renderer-bench/… | whole (headers: the generation module; `render`) |
| prototypes/print-files/known-issues-print-files.md | whole (its header names the renderer) |
| specs/features/known-issues-f01, f02, f04, f06, f08, f12 | whole (headers name `accounts`, `order(s)`, `validator`, `images`, `library`, `languages`) |
| specs/features/known-issues-f05.md | §Medium (its INDEX line names images); §Low skipped: names only features and modules this plan does not touch |
| specs/features/known-issues-f07, f09, f10, f11 | skipped: names only features and modules this plan does not touch (headers: editor, payments, fixes and refunds, admin; no tag) |

| Entry | Becomes |
|---|---|
| f03 f1.m1, m6, m7, m11 | spec edits: Data out; AC2's trace on Q7; A6 and AC3 made measurable; AC12 and AC16 in Given/when/then |
| f03 f1.m2, m2, m9, f1.m3, m8 | spec edits D1, D2, D3, D4, D5 (owner-delegated); carded by 13 AC2-AC4, 14 AC3, 16 AC4 |
| f03 m1, m10 | spec edits AC6a and AC12; carded by 12 AC3, 08 AC2-AC3, 16 |
| f03 f1.m4 | spec edit: AC17 says "an attempt not yet finished"; the Glossary entry is the coordinator's (Risk 12) |
| f03 m3, m4 / m5 | dropped: previews / credits, outside the core; they stay for those plans |
| f02 m1, m4, m7, m8; m2; m5 | dropped: previews; credits; feature 02's template |
| f02 m3, m6 | dropped: done by `p5-01` (f02 AC10a, AC5a) |
| f02 m9 (preset style, tagged `orders`, `images`; added 2026-12-29) | criterion: 03 AC1 (a default preset for an order that names none, carried in `jobSpec.presetId`); the form's pick and its feature-02 criterion stay feature 02's (Risk 12) |
| f02 §p5-01 r1 f4, f5 | addressed here: Risk 1 names the swap's card ids; §Generation interface fixes the payloads (Risk 2) |
| f02 §p5-01 r1 f6, f7; r2 f1 | dropped: settled on `p5-01`; feature 02's own cards |
| spec p2-20.m2, m6 | spec edits: AC6 counts the print interior PDF; its trace cites feature-08 Q1 |
| spec p2-15.m1, m2, m3, m5, m6; p2-20.m1, m3, m4, m5, m7-m12; owner-answers.m1 | dropped: SPEC.md, SIGN-OFF, ANSWERS, GLOSSARY, done cards or features 04-12, outside this card's modules (Risk 12); p2-20.m9 and part of p2-15.m2 resolved by the coordinator on 2026-12-29 |
| adr §1 f3 | criterion: 04 AC3, 10 AC1 (the map change, Risk 7) |
| adr §1 f4, f5, f6 | dropped: local timing only, no NFR (16 times the path); ADR structure; a map pointer |
| adr §2 f1 | dropped: the production marker is `p4-07`'s before launch; 03 AC4 keeps Decision 6; nothing here deploys |
| adr §2 f2 | criterion: 10 AC1 (the mark read back after a resumed step); `edits`' read is later |
| adr §3 f3 | criterion: 08 AC4, 12 AC4 |
| adr §3 f5, f8 | carried by f02-11 AC5 and f02-07 AC5 |
| adr §3 f4, f6, f7, f9; r2 f2 | dropped: `account-closure` (not core); demo wording; a cost line; key growth harmless; a backoff sum |
| adr §4 r1 f3 / f4 | criterion: 01 AC3 / 07 AC3 |
| adr §4 r1 f8; fix-card f1 | dropped: no card opens a paying tier (card AC7, Risk 11) |
| adr §4 r1 f2, f5, f6, f7, f9, f10, f11; r2 f2-f6 | dropped: ADR structure, the bar's evidence and cost, metering's off-peak price (F11), B8's figure only seeds a first guess that 10 corrects on real pages |
| adr §5 f1 | criterion: 12 AC4 (one outcome); f02-07 AC3 fences the deletes |
| adr §5 f2, f4, f6 | carried by f02-07 AC4 |
| adr §5 f3 | dropped: a queued notice copies an address `accounts` holds while the account lives; sign-in entries are `p5-07`'s |
| adr §5 f5 | dropped: a table's blank line |
| adr §6 f3 | criterion: 05 AC1, 06 AC3 (map change, Risk 12) |
| adr §6 f6; r2 f1 | criterion: 05 AC5; 04 AC2 and 05 AC3 |
| adr §6 f2, f4, f5, f7; r2 f2 | dropped: rejected alternatives, ADR structure, no NFR at risk, the wrap cover (later), wording |
| arch §6 f1 | criterion: 10 AC2 (the fit limit is a stop) |
| arch §3 f2-f7, §4 f1-f3, §5 f2-f9, §6 f2, §7 f1-f2 | dropped: cost-model wording; gate-packet wording the owner answered (f3 honoured: every list found); a count; a done card's check |
| ai-cost f1-f4 | dropped: README wording; 01 AC4 keeps the best valid answer (B2) |
| print-files f1-f5 | dropped: print files are feature 08's later slice; the screen PDF is sRGB (ADR 0003 D4) |
| renderer-bench f2 / f1, f3, f4 | criterion: 05 AC4 / dropped: cost and other engines (the list holds rows 1-4; its INDEX says 1-5) |
| f01 m7 | carried by f02-01 AC4; 09 AC2 reads that language |
| f01 m1-m6, m8-m14 (Medium m10 included) | dropped: deletion, sign-up, wording; 09 only adds `profile`; `p5-07` takes them |
| f04 m3 | criterion: 06 AC4, 10 AC3 |
| f04 f1.f1.m1, f1.m1, f1.m2, f1.m3, m1, m2, m5, f1.f1.m2, m4 | dropped: feature-04 wording for rewrites, fixes, previews, MCQs; `p5-03` (and `p5-08` for characters) |
| f05 m1, m2, m3, m8, m9 | dropped: picture and case books, print sizes; Course only here (Risk 5); `p5-04` |
| f06 m5 | criterion: 04 AC3 |
| f06 f1.m1, f1.m2, f1.m4, m1-m4, m8, m9; Lows f1.m3, f1.m5, m6, m7, m10 | dropped: uploads, swaps, retired models, captions on rewrite, wording; feature 06's later plan |
| f08 m1-m4, f1.m2, f1.m3, l1 | dropped: print files and download links, `p5-06` and feature 08's later slice; m4: the core makes the screen PDF only |
| f12 m4 (AI-written digits), m5, m6, m8-m13 | dropped: the digit check, editor characters, shaping, set-apart English, Marathi and Urdu: `p5-08`, `p5-03`, later launches |
| f12 m7 | carried by f02-01 AC4 |
| f03 §p5-02-plan-f03-generation round 1, findings 3-9 | this plan's own round-1 findings: 3 applied by this card for the coordinator (f02-13, -14, -15); 4-9 filed in `known-issues-f03.md`, not reworked |

Added by `p6-f03-08-attempt-policy-tests.m1-gathered` (2026-12-30), a four-row edit of this plan: `known-issues-rule.sh` run (ok); the 20 lists found
(`find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'`); the f03 list was accounted whole above and its
sections 4-9 are as already recorded; of the others only the sections whose tag names `generation`, `app` or this plan were read
(`known-issues-adr.md` §7; `known-issues-plans.md` §17 "p5-reorder-milestones-b-to-e round 2, findings 3-9";
`known-issues-architecture-part2.md` §18); every other list or section: skipped, names only features and modules this edit does not touch.

| Entry | Becomes |
|---|---|
| adr §7 f1 (`generation.timers` has no settings in ADR 0002 §Queues) | criterion: 12 AC5 (settings written beside the call, now at least 2 handlers at once); ADR 0002 is accepted and is not edited |
| plans §17 f3 (phase-table row 11 listed `f01-04`) | spec edit made here: row 11 now reads "13"; `p6-f03-14`'s `depends_on` is `p6-f03-13` only |
| plans §17 f4, f6 | dropped: `p6-f05-09`, `p6-f05-11` and the `writer` pair are other cards and `milestones.md`'s, outside this card's modules; they stay on their entry |
| plans §17 f5, f7-f9 | dropped: `milestones.md` and a done card's record |
| architecture-part2 §18 f1, f2 | dropped here: the `src/worker` column and row need a collision check over eight plans, outside this card; row 8's Modules now names `src/worker` (the one row this plan's card `12` declares); the entry stays for the next card holding those plans |

## Cards produced

- `board/todo/p6-f03-01-write-course-book.md` · `p6-f03-02-first-version-in-library.md` · `p6-f03-03-placeholder-pictures.md`
- `board/todo/p6-f03-04-compose-course-book.md` · `p6-f03-05-render-screen-pdf.md` · `p6-f03-06-free-checks-decide.md`
- `board/todo/p6-f03-07-ai-judge.md` · `p6-f03-08-attempt-policy-tests.md` · `p6-f03-09-notify-by-email-and-in-app.md`
- `board/todo/p6-f03-10-attempt-makes-book.md` · `p6-f03-11-save-only-a-passing-book.md` · `p6-f03-12-attempts-to-the-callers-policy.md`
- `board/todo/p6-f03-08a-suite-author-image-total-start-up.md` (added by `p6-f03-08-attempt-policy-tests.m1-gathered`)
- `board/todo/p6-f03-13-progress-page.md` · `p6-f03-14-ready-notice.md` · `p6-f03-15-library-being-made.md` · `p6-f03-16-every-order-ends-e2e.md`

## Risks and open questions

Each choice is owner-delegated 2026-12-28: recommended option (the owner's standing instruction, for the next bulk
review), options weighed.

| # | Risk or choice | Affects | Mitigation / who decides |
|---|---|---|---|
| 1 | **The f02 swap.** f02-14 needs `generation.start` and its events (12), `notifications.notify` (09), `library.createBook` (02); 04, 09 and 12 edit `languages` or `src/app`, which f02-14 and f02-15 edit too. (a) Insert them between f02-12 and f02-14 — **recommended**: one swap, no cycle; (b) after f02-15 — a cycle, f02-14 needs `start`; (c) before f02-05 — edits five f02 cards | f02-14, f02-15; 04, 09, 12 | **Coordinator:** in f02-14 replace `p5-02-plan-f03-generation` with `p6-f03-12-attempts-to-the-callers-policy` (which reaches 02, 04, 09 through its chain). f02-15 keeps `p5-05` for `billing.refund` and reaches 12 through f02-14. Without the swap the script reports the six collisions above |
| 2 | **Payloads before tests** (known-issues-f02 §p5-01 finding 5): §Generation interface fixes them | f02-13, -14, -15 | **Done** in round 1 (handed over by the coordinator): §Generation interface is in the Files to load of f02-13, -14, -15 |
| 3 | **One decider: delivered or refunded** (D6; round 1, High 2; round 2, High 2, fix card `.f2-fence-decides-outcome` and its round 1, High 1). Three cases must each end one way: a version committing at 23:59:59.5 while the `endAt` timer fires; a save step resumed after a crash past the mark; `stop` during a save. Map rule 9 keeps `addVersion` in its own short `db.tx` so no caller stretches its lock, and rule 6 / A11 re-render a raced disclaimer page outside that lock and retry, so the save cannot sit inside `generation`'s transaction. (a) `library`'s fence by a clock fixed at the save's start, read by the end handler — two deciders, and `stop` cannot fence (withdrawn, round 2 of p5-02); (b) `addVersion` inside `generation`'s locked `db.tx` — reverses rule 9, and A11's re-render would run under the lock or fail the attempt (withdrawn, this card's round 1); (c) `generation`'s check as a hook inside `library`'s transaction — a call path the map's allowed calls do not show; (d) `orders` decides — reads `library`'s versions and `generation`'s state, against the map's ranks; (e) decide, then save: under the job's lock `generation` records `delivering` before `endAt`, the timer and `stop` then wait, and `addVersion` runs in its own transaction — the end waits on re-renders and crash resumes, and when the save step finally gives up, nothing can tell whether a sleeping duplicate run's `addVersion` will still commit, so it needs (g)'s seal anyway; (f) a rule 9 exception for `addVersion` — A11's re-render then cannot run, so the caller re-reads and retries, the option A11 rejected; (g) **recommended**: `generation` alone records the outcome, by one transition on its job row under a row lock, taken only while the job runs, and `library.seal` makes an end atomic with the version: the save calls `addVersion` in `library`'s own transaction (rules 6, 9, A11 unchanged) and, on a version, marks the job succeeded under the job's lock; an end (the `endAt` timer, `stop`, the last failed attempt) takes the job's lock and calls `seal(bookId, jobId)` in that transaction, which takes the book's row lock, the one `addVersion`'s locked step takes: `kept` means the version came first, so the end records success instead; `sealed` means the end came first, it publishes `JobEnded`, and every later `addVersion` of the job answers `sealed`. The only clock is the timer's (a pg-boss delayed entry, ≤ one 2 s poll after `endAt`). Walk under (g): case 1, the version is kept at 23:59:59.5; the timer's `seal` answers `kept`, the job is recorded succeeded with `JobSucceeded`, and the save's own success step later finds it no longer running: delivered, one event (had `seal` come first, `addVersion` answers `sealed`: refunded). Case 2, the resumed step's `addVersion` returns the version kept or answers `sealed`, matching what the end recorded. Case 3, `stop` is an end: `kept` → `succeeded`, `sealed` → `stopped`. A job that ended has no version, so `dropUnmade` never meets one, and its `has-version` answer cannot abort a refund (15 AC3). | 02, 08, 11, 12, 15, 16, f02-13, f02-15 | owner-delegated 2026-12-28: recommended option (g), which is feature-03 D6's answer (d); 02, 11, 12 reviewed at Opus 5.5 `xhigh`, authored at Sonnet 5.5 `high`; the map change in Risk 12 lands before 02 is reviewed |
| 4 | **Critical path.** 04 waits for f02-12 because it adds the book's fixed words to `languages`. (a) as written — **recommended**: no other plan's card changes; (b) the coordinator moves 04 before f02-05 (add 04 to f02-05's `depends_on`, drop f02-12 from 04): about four cards less on the path to f02-14, f02-05 waits for 01 and 04 | 04, 05, 10-12 | owner-delegated: (a); (b) is the coordinator's option |
| 5 | **One book type here.** (a) Course / workbook only — **recommended**: the demo's type, and feature 05 owns the types; (b) all four — doubles 01 and 04 and takes `p5-04`'s core | 01, 04, 05, 10 | owner-delegated: (a); `p5-04` adds the other three, its cards depending on 01, 04, 05 |
| 6 | **Modules created here that later plans extend**: `book-model`, `writer`, `layout`, `render` (`p5-04`); `validator` (`p5-03`: other free checks, readability, the disclaimer page, also on `generation` after 11); `library`, `blob-store` (`p5-06`); `notifications`, `messaging`, `accounts` (`p5-07`); `images` (feature 06's later plan) | p5-03..p5-08 | each later card on one of them depends on this plan's last card on it (their AC3) |
| 7 | **Frame sizes** (adr §1 f3): `generation` may not call `layout`. (a) add `layout` to `generation`'s allowed calls and `layout.imagePlaces` — **recommended**, rank 3 under 6, no cycle; (b) `render.places` passing through — a second hop for one value; (c) sizes in `book-model` — themes are `layout`'s | 04, 10 | **Coordinator:** the map change before 10 is reviewed |
| 8 | **A save safe to repeat** (ADR 0002 D4): (a) `addVersion` takes `originRef` and returns the version kept — **recommended**; (b) generation looks the version up first — needs a read call and still races | 02, 11 | **Coordinator:** the map's `addVersion` row |
| 9 | **An ended order leaves no book** (AC16): (a) `library.dropUnmade(bookId)` from `orders` in f02-15's `db.tx`, answering rather than failing so the refund always commits (Risk 3) — **recommended**; (b) `deleteBook` — erasure records and a closing-account refusal for a book never made; (c) the list hides it — `library` cannot ask `orders` (rank) | f02-15 AC2 (15 until 2026-12-30: B's 15 cannot test C's handler) | **Coordinator:** the map's `library` row |
| 10 | **Validator scope here**: (a) create `validator` with the checks that decide delivery and the AI judge — **recommended**; (b) wait for `p5-03`'s cards — the interim-gate problem of f02 §p5-01 finding 4; (c) save unchecked until then — breaks AC7 | 06, 07, 11 | owner-delegated: (a); `p5-03` extends it |
| 11 | **ADR 0004's release bar** (card AC7): every purpose runs on the local setting; no card opens a paying tier; G3's B1-B4 rerun is the owner's. 01 builds B2, B3 (no paid calls) | 01, 07 | the bar stays a named gate before any paying tier |
| 12 | **Edits outside this card's modules, for the coordinator**: module-map rows (`render` returns `overflows`; `freeChecks` takes them; `generation` → `layout`, `imagePlaces`; `library` row and rule 6 for Risk 3 (g), before 02 is reviewed: the row adds "`seal(bookId, originKey) → {kept: versionId} \| {sealed}` (inside the caller's `db.tx`; takes the book's row lock)" and `addVersion(…, {originRef})` with "`\| {refused: 'sealed'}`"; rule 6 adds "The locked step also refuses a version whose `originRef` belongs to a sealed origin, and `seal` takes the same lock, so a version and a seal of one origin are ordered."; rule 9 unchanged; `dropUnmade` and its answers; `images.make`'s request; `generation`'s `status` and event payloads from §Generation interface); SPEC Glossary "running" for orders and attempts (f03 f1.m4); `specs/INDEX.md` row 03's line count (200 → 226); SIGN-OFF's delegated list gets f03 D1-D7 (D6 now answer (d)) and Risk 18; `p6-f03-16` AC1 was edited on the coordinator's word for Risk 3 (g); `cost-model.md` (Risk 18 (e); OQ2 leaves the product's count to feature 06 and `p4-09`): Basic, a 7-chapter Course book makes 8 pictures, leaving ₹4.24 of N1's ₹10 for text at I14's cheapest price, not ₹6.21, so Basic course en breaks N1 at peak (₹4.41 + ₹5.26 + ₹0.50 = ₹10.17); Premium, a 300-page Course book makes up to 46 pictures, ₹30.27-216.66, so it costs up to ₹105.97 to make at I14's cheap end and ₹292.36 at its dear end against the ₹122 price (Hindi; English ₹265.48); `p4-09`'s image-model choice gets the condition ≤ ₹0.85 a picture on C + pictures (less once hosted lines and the fee count), or the admin lowers K and T; module-map §Boundary test adds the chapter cap to `catalog`'s row. The f02-14 edits (D3 in AC3, `jobSpec` in AC2) and f02-15 edits (D5 link in AC3, `JobEnded.reason` in AC2) were **done** in round 1, handed over by the coordinator; f02-06's image count likewise (Risk 18) | map, SPEC | coordinator |
| 13 | **Feature 06 has no Phase 5 card**: 03 carries the core of images (one style guide, presets); uploads, restyle and swaps wait. Feature 11's is now `p5-09-plan-f11-admin` (the admin's not-ended list, N4's check) | 03 | **Coordinator:** seed feature 06's when its later slice comes |
| 14 | **No reordering of p5-03..p5-09** is needed: `p5-03` to `p5-08` already depend on `p5-02`; `p5-03`, `p5-04`, `p5-06`, `p5-07` now read this plan for the modules of Risk 6; `p5-09` (admin) reads `metering` and `orders`, untouched here but for 13-15's screens | p5-03..p5-09 | none to change |
| 15 | The exclusivity script found five pairs among open factory cards (`p0f-53`/`-56`/`-57` on `board-scripts.sh`, `p0f-54`/`-55` on `review-loop.md`, `p0f-54`/`-56` on `release.sh`) with no `depends_on` between them; `claim.sh` still refuses a held module | p0f cards | coordinator |
| 16 | 10 and 12 are at the edge of one day; if either will not finish, the implementer splits by the drift protocol (10: write and illustrate, then fit; 12: attempts, then timers) | 10, 12 | implementer |
| 17 | 16 AC2 makes real DeepSeek calls (two 24-page books, a few rupees) with the owner's key from `.env.local`, never printed; the rest runs on the fake | 16 | owner's standing setting (HANDOFF 2026-12-28) |
| 18 | **How many pictures a book gets** (round 1, High 1; round 2, High 1, fix card `.f1-image-count-per-chapter` and its round 1, High 1). Owner-kept Q11 and feature-05 AC21 require the cover and every course chapter opener in every tier (schema 1.1 requires `openerImage`), so a Course book needs at least 1 + chapters pictures; AC22 fills section places in book order after them. G6 keeps one price per tier (G5: Basic ₹23, Premium ₹122). Weighed on the books each tier is sold at, `p4-08`'s planned chapters (cost-model §Text per book; ai-cost README): Basic 50-page Course 7 (en, hi), Premium 300-page Course 45 (en) and 43 (hi). Make cost = C at peak (Basic course en ₹4.41, hi ₹16.14; Premium en ₹48.82, hi ₹75.70) + pictures at I14's ₹0.658-4.71; hosted lines and the 2.36% fee come on top (Risk 12). (a) a chapter cap with 1 + cap ≤ T (Basic 4, Premium 9): 5 / 10 pictures, ₹3.29-23.55 / ₹6.58-47.10; at the dear end Basic loses (₹27.96-39.69 against ₹23) and Premium Hindi just does (₹122.80); 300 pages in 9 chapters, 5× fewer than planned; (b) 1 + chapters + admin-set extras (4 / 9): Basic 12, ₹7.90-56.52; Premium en 55, ₹36.19-259.05 (₹307.87 to make at the dear end); (c) T as a floor, m = max(T, 1 + chapters), no cap: Basic 8, ₹5.26-37.68; Premium en 46 / hi 44, ₹30.27-216.66 / ₹28.95-207.24; under the price at the cheap end (₹21.40 Basic hi, ₹104.65 Premium hi), ₹53.82 and ₹282.94 at the dear end, and no upper bound, since nothing limits the outline's chapters; (d) (c) plus a per-tier chapter cap sized so the dear end stays under the price: Premium cap 8 with T cut to 9 (hi ₹118.09), 300 pages in 8 chapters; no cap works for Basic Hindi (1 chapter, 2 pictures: ₹25.56), and English needs T cut to 3, below R6's difference; (e) **recommended**: (c) plus an admin-set per-tier chapter cap K in `catalog`, seeded at `p4-08`'s planned chapters (Basic 7, Premium 45), so the outline holds at most K chapters, plus a condition on `p4-09`: its image model costs at most ₹0.85 a picture (Basic Hindi binds, (₹23 − ₹16.14) ÷ 8; Premium alone allows ₹1.00), or else the admin lowers K and T (data, no code) or the price changes; (f) (c) with only that ceiling: the same at today's chapter counts, but a 60-chapter outline stays legal, so no worst case can be stated. **Under (e), the worst case a book**: Basic 8 pictures, ₹5.26 at I14's cheap end, ₹6.80 at the ceiling, ₹37.68 at the dear end; Premium 46 pictures, ₹30.27, ₹39.10, ₹216.66. Make cost on the dearest course (Hindi): Basic ₹21.40 / ₹22.94 / ₹53.82 against ₹23, Premium ₹105.97 / ₹114.80 / ₹292.36 against ₹122. **At I14's dear price both tiers lose money on the worst-case book** (English too: ₹42.09, ₹265.48), as Basic already did with the flat 5 (5 × ₹4.71 = ₹23.55 > ₹23), so the ceiling binds `p4-09` under every option that keeps Q11; at the cheap end neither loses. (e) keeps Q11 and AC21 (feature-05 AC22, A5 and feature-06 AC7 still read T as the book's total: `known-issues-f03.md` §this card's round 1); the price stays one per tier (G6, OQ3 (a)); T and K are admin-set catalog data, never in code: T Basic 5 (G6/D7), Premium 10 (it decides only a book of 9 chapters or fewer); Standard has none until it is for sale; ₹0 locally on placeholders. Cost-model OQ2: Basic's 5 is a planning figure; feature 06 and `p4-09` set the product's count. An owner-kept answer outranks a delegated one: Q11 over the delegated counts | f02-06, f02-14, 01, 10, 13, 16; feature-03 D7 | owner-delegated 2026-12-28: recommended option (e), in feature-03 D7; `p6-f02-06` AC2 seeds T and K; the `p4-09` condition is in Risk 12 |
