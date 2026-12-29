# Milestones M1-M5 — the board in delivery order

> Written by `p5-speedup-milestones` (2026-12-29) on the owner's request of 2026-12-29: faster delivery without lowering
> quality, delivered in increments. Coordinator decision, owner-delegated: recommended option. Every todo card carries
> `milestone: M1..M5`; this file says what each milestone delivers, its cards in dependency order, its demo, and its
> hardening pass. A milestone is done only when its critical path **and** its hardening pass are in `done/`.

## INDEX
1. [Milestones at a glance](#milestones-at-a-glance) — what each delivers, card counts
2. [M1 Order and pay (local)](#m1-order-and-pay-local)
3. [M2 First real book](#m2-first-real-book)
4. [M3 Full product local](#m3-full-product-local)
5. [M4 Admin and launch-ready](#m4-admin-and-launch-ready)
6. [M5 Live](#m5-live)
7. [Dependency conflicts](#dependency-conflicts) — four edges make M3 wait on M4; `p5-milestone-reorder` fixes them
8. [Test files per card](#test-files-per-card) — AC1: `ebook-app/test` replaced by exact files; the collision check
9. [Claim-time check](#claim-time-check) — AC2: `claim.sh` compares exact strings
10. [Side track](#side-track) — factory and gate-packet cards: carry M1, gate nothing
11. [Next speed lever](#next-speed-lever) — `src/app` is one serial chain of 53 cards
12. [Decisions and accounting](#decisions-and-accounting)

Card ids drop the `p6-` prefix below. "In flight" = in `review/` on 2026-12-29, not edited by this card.

## Milestones at a glance

| Milestone | Delivers | Critical path (cards) | Beside the path | Hardening pass | Side track | Total open |
|---|---|---|---|---|---|---|
| M1 | Order form, topic check, price, sensitive tick, fake payment, order accepted | 6 | 1 (`f04-01.m2`) | 13 | 17 | 37 |
| M2 | A paid order becomes a validated course-book PDF stored in the library | 7 | 8 | 4 | — | 19 |
| M3 | All four book types, sign-in, library versions and downloads, refunds, quality checks, Hindi | 60, incl. `p4-a22` | — | 1 | — | 61 |
| M4 | Admin screens, every end-to-end suite, monitoring | 17 | — | 3 | — | 20 |
| M5 | Live on the owner's accounts | 2 prototypes; the rest not yet carded | — | — | — | 2 |
| | | | | | | **139** |

The longest chain in the whole board is 53 cards, all on the `src/app` / `languages` chain ([§Next speed lever](#next-speed-lever)).

## M1 Order and pay (local)

**Critical path** (each needs the one before it): in review `f02-05b-refused-topics-read` →
`f02-05-topic-refusal-on-form` → `f02-08-form-complete-and-pages` →
`f02-09-price-shown-and-held` → `f02-10-sensitive-tick-or-confirm` → `f02-11-pay-accepts-order`. `f02-11` also needs
in-flight `f02-07-per-book-payment` and `f04-01-dated-disclaimer-wording.m2-gathered`. Claim `p0f-65` first among the
hardening cards (safety, High); `f02-07.m1` waits for `f02-07`.

| Step | Cards (`(H)` hardening pass, `(S)` side track; same step = claimable together, `claim.sh` permitting) |
|---|---|
| 1 | `f02-05-topic-refusal-on-form`, `f04-01-dated-disclaimer-wording.m2-gathered`, `f02-01-order-form.m2-gathered` (H), `f02-02-topic-check.m3-gathered` (H), `f02-03-quote-tests.m1-gathered` (H), `f02-04-pay-tests.m1-gathered` (H), `f02-05a-order-draft-kept.m1-gathered` (H), `f02-06-catalog-quote.m1-gathered` (H), `f02-07-per-book-payment.m1-gathered` (H), `f02-map-test-file-rows` (H), `f02-migrations-path-bundles.m1-gathered` (H), `f02-pending-test-suites.m2-gathered` (H), `f02-shared-test-postgres` (H), `f02-tsconfig-tests.m1-gathered` (H), `p0f-26-merge-policy-for-split-code-cards.m2-gathered` (S), `p0f-46-quoted-markers-and-kept-copies.m2-gathered` (S), `p0f-49-claude-lists-skills-in-app` (S), `p0f-50-any-tool-doc-leftovers` (S), `p0f-51-router-check-other-claude-files` (S), `p0f-53-index-counts-leftovers` (S), `p0f-54-cost-levers.m1-gathered` (S), `p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest.m1-gathered` (S), `p0f-55-lean-review.m2-gathered` (S), `p0f-56-fold-release.m1-gathered` (S), `p0f-57-board-test-folded-cards.m1-gathered` (S), `p0f-58-self-tests-any-defect` (S), `p0f-61-claim-respects-open-chains.m1-gathered` (S), `p0f-63-test-first-branches-merge-with-implementer` (S), `p0f-64-closers-merge-in-own-worktree.m2-gathered` (S), `p3-13-design-gate-packet.m1-round-1-mediums` (S) |
| 2 | `f02-08-form-complete-and-pages`, `p3-13-design-gate-packet.m2-round-2-mediums` (S) |
| 3 | `f02-09-price-shown-and-held` |
| 4 | `f02-10-sensitive-tick-or-confirm` |
| 5 | `f02-11-pay-accepts-order` |

Step = the card's depth in the todo dependency graph (1 = nothing open in `todo/` before it; in-flight cards not counted).
The steps are a snapshot (2026-12-29, after round 1): they move as cards close, so recompute before picking by them.

**Demo** (this Mac, local mode, stand-in user): `npm run dev` in `ebook-app`, open `/new`.
1. A refused topic is stopped with its reason and a link to the public refused-topics list, in English and in Hindi.
2. An empty field, a page count of `30.5`, or one above the tier's maximum is refused with the field or range named.
3. A complete course book shows its per-book price in rupees; reopening the order shows it as entered.
4. A medical topic asks for the sensitive tick or the confirmation before payment is offered.
5. Pay on the fake provider: success accepts the order; a failed payment leaves it as entered, to try again.
6. `npm test` is green with `tests/f02-quote` and `tests/f02-pay` no longer listed in `tests/PENDING`.

## M2 First real book

**Critical path:** `f02-11` (M1) → `f02-12-order-record` → `f03-04-compose-course-book` →
`f03-05-render-screen-pdf` → `f03-10-attempt-makes-book` → `f03-11-save-only-a-passing-book` →
`f03-12-attempts-to-the-callers-policy` → `f02-14-deadlines-and-delay-notice` (7 cards after M1). Steps 1-2 need nothing
from M1's path and can run during M1 (`f03-03` and `f03-08` wait for in-flight `f02-07`). `p5-milestone-reorder` must be
done before M2 closes, so M3's later steps are re-ordered before they are reached.

| Step | Cards (`(H)` hardening pass, `(S)` side track; same step = claimable together, `claim.sh` permitting) |
|---|---|
| 1 | `f03-03-placeholder-pictures`, `f03-07-ai-judge`, `f03-08-attempt-policy-tests`, `demo-01-course-workbook.m1-gathered` (H), `f03-01-write-course-book.m1-gathered` (H), `f03-book-model-version-time.m1-gathered` (H) |
| 2 | `p5-milestone-reorder` (H) |
| 6 | `f02-12-order-record`, `f02-13-deadline-tests` |
| 7 | `f03-04-compose-course-book`, `f03-09-notify-by-email-and-in-app` |
| 8 | `f03-05-render-screen-pdf` |
| 9 | `f03-10-attempt-makes-book`, `f03-worker-adapters` |
| 10 | `f03-11-save-only-a-passing-book` |
| 11 | `f03-12-attempts-to-the-callers-policy` |
| 12 | `f02-14-deadlines-and-delay-notice` |

**Demo:** pay for a course book as in M1 with the worker running. Within 30 minutes the order's book has a version in
`library` whose PDF is in the local blob folder, passed the free checks and the AI judge; open the PDF. One attempt
uses the local AI key (one book's text). Stop the worker mid-book: after 30 minutes the delay notice is in the local
mail log. `npm test` is green with `tests/f03-generation` no longer pending.

## M3 Full product local

60 cards on the path (with `p4-a22-app-route-split`) and 1 in the hardening pass. Its last 22 cards (from `f08-01` on) wait on M4 cards today
([§Dependency conflicts](#dependency-conflicts)); `p5-milestone-reorder` pulls them ahead of M4.

| Step | Cards (`(H)` hardening pass, `(S)` side track; same step = claimable together, `claim.sh` permitting) |
|---|---|
| 1 | `p4-a22-app-route-split`, `f05-01-write-case-book`, `f09-01-refund-tests`, `p3-12-indian-language-samples.m4-index-method` (H) |
| 2 | `f05-03-write-how-to-book` |
| 3 | `f05-05-write-picture-book` |
| 4 | `f12-03-writer-keeps-the-book-language` |
| 6 | `f09-02-duplicate-and-pending-tests` |
| 8 | `f01-01-sign-in-tests` |
| 9 | `f01-02-google-sign-in`, `f04-02-disclaimer-page-drawn` |
| 10 | `f01-03-owner-is-admin`, `f05-02-shared-front-pages` |
| 12 | `f04-03-disclaimer-tests` |
| 13 | `f04-04-disclaimer-check`, `f09-03-refund-decided-and-issued` |
| 14 | `f02-15-failed-order-refund`, `f04-05-disclaimer-page-added`, `f04-06-named-content-checks` |
| 15 | `f03-13-progress-page`, `f04-08-readability-check` |
| 16 | `f03-14-ready-notice`, `f04-09-template-check` |
| 17 | `f03-15-library-being-made`, `f04-07-version-validation-record`, `f04-10-readability-calibration` |
| 18 | `f01-04-email-link-sign-in`, `f03-16-every-order-ends-e2e`, `f08-02-remake-tests` |
| 19 | `f01-05-limits-on-link-requests` |
| 20 | `f01-06-sign-in-screens` |
| 21 | `f01-07-refusals-and-sign-out` |
| 22 | `f09-04-refund-sweep-and-stop` |
| 23 | `f09-05-owner-resolves-refund`, `f09-06-public-prices` |
| 24 | `f09-07-receipt` |
| 25 | `f09-08-billing-country` |
| 26 | `f09-09-duplicate-payment-refunded` |
| 27 | `f09-10-pending-and-extra-payment-failed` |
| 29 | `f08-01-download-link-tests` |
| 36 | `f04-11-characters-show` |
| 37 | `f04-12-passed-and-disclaimer-shown`, `f12-01-language-check-tests` |
| 38 | `f05-11-case-and-picture-off-sale`, `f08-03-version-rules-tests` |
| 39 | `f05-04-lay-out-case-book`, `f12-02-book-text-in-its-language` |
| 40 | `f05-06-lay-out-how-to-book` |
| 41 | `f05-07-lay-out-picture-book` |
| 42 | `f05-08-type-attempt-tests`, `f08-04-download-a-version`, `f12-04-theme-fonts-draw-every-character` |
| 43 | `f05-09-attempt-makes-every-type`, `f08-05-book-page` |
| 44 | `f08-06-my-library-list` |
| 45 | `f08-07-remake-a-missing-file` |
| 46 | `f08-08-rules-across-versions` |
| 48 | `f12-05-public-pages-in-my-language` |
| 49 | `f12-06-change-app-language` |
| 50 | `f12-07-titles-in-their-own-script` |
| 51 | `f12-08-every-word-in-english-and-hindi` |

**Demo:** sign up by the email link (local mail log) and by the Google stand-in; order a course book, a how-to book, a
case book and a picture book (the last two held off sale outside local mode, `f05-11`); watch each on its order page;
download each PDF from My Library, with its disclaimer page where the topic is sensitive; force a failure and see the
refund at once beside the order record; switch the app to Hindi and order a Hindi book. `f03-16` passes.

## M4 Admin and launch-ready

17 cards on the path; the hardening pass is the three money-admin design leftovers the
admin screens read (do them before `f11-03`).

| Step | Cards (`(H)` hardening pass, `(S)` side track; same step = claimable together, `claim.sh` permitting) |
|---|---|
| 1 | `p3-05-direction-1-money-admin-screens.m4-sample-coverage` (H), `p3-06-direction-2-money-admin-screens.m5-gathered` (H), `p3-07-direction-3-money-admin-screens.m3-sample-depth` (H) |
| 24 | `f11-02-admin-refund-tests` |
| 28 | `f09-11-pay-and-refund-e2e`, `f11-01-admin-gate` |
| 29 | `f11-03-tier-prices-and-limits` |
| 30 | `f11-04-orders-and-order-page` |
| 31 | `f11-05-admin-refunds-a-book` |
| 32 | `f11-06-owner-refund-calls` |
| 33 | `f11-07-overdue-orders` |
| 34 | `f11-08-book-cost` |
| 35 | `f11-09-admin-billing-country` |
| 36 | `f11-10-admin-e2e` |
| 38 | `f04-13-validator-e2e` |
| 44 | `f05-10-every-type-e2e` |
| 46 | `f08-09-admin-downloads` |
| 47 | `f08-10-admin-files-not-made` |
| 48 | `f08-11-library-e2e` |
| 52 | `f12-09-hindi-end-to-end` |

**Demo:** sign in as the owner, open the admin screens: change a tier's price and limits, find an order, refund a book,
answer an owner refund call, see overdue orders, a book's cost, and the billing country. Then one `npm test` run with
every suite under `tests/` out of `tests/PENDING` (f03, f04, f05, f08, f09, f11, f12 end-to-end) is green.

## M5 Live

| Step | Cards (`(H)` hardening pass, `(S)` side track; same step = claimable together, `claim.sh` permitting) |
|---|---|
| 1 | `p4-07-vercel-pdf`, `p4-09-image-consistency` |

**Cards:** `p4-07-vercel-pdf` (does Chrome on Vercel finish a 200-page book), `p4-09-image-consistency` (which image model
holds one style; the owner's image-price question). The rest is not carded yet: the owner's payment-provider, Google
sign-in, email-sending, image-model and hosting accounts (ADR 0002) and the switch from fakes to them. The coordinator
seeds those cards with the owner when M4's critical path is half done, so they do not wait. Features 06 (images), 07
(editor) and 10 (fixes and refunds) are not in M1-M5: core first (owner, 2026-12-23).

**Demo:** a real payment on the live site buys a book that arrives in My Library within 30 minutes.

## Dependency conflicts

Milestone = the scope a card delivers. Four `depends_on` edges, all shared-module serialisation (each card's "Why these
dependencies" says so), make an M3 card wait on an M4 card:

| M3 card | waits on (M4) | Why the edge exists |
|---|---|---|
| `f04-11-characters-show` | `f11-09-admin-billing-country` | last open card on `languages` |
| `f08-01-download-link-tests` | `f11-01-admin-gate` | first card whose tests make a visitor |
| `f12-02-book-text-in-its-language` | `f04-13-validator-e2e` | after every validator card |
| `f12-05-public-pages-in-my-language` | `f08-10-admin-files-not-made` | tail of every `src/app` card |

Through them 22 M3 cards (M3's table from `f08-01` on) cannot start before admin work. `claim.sh` enforces `depends_on`, so nothing
is unsafe; only the delivery order is wrong. `p5-milestone-reorder` (M2 hardening) re-orders the chains. Its check: for
every todo card, no card in its dependency closure has a later milestone (the script that found these four is the AC1
check of that card). Each of the four cards has a log note.

## Test files per card

AC1. Rule: a card names (a) the new test file it creates, (b) every existing test file and `test/helpers/` file its
ACs, Files to load or log say it edits, and (c) for a screen card (holds `ebook-app/src/app`), the test files of every
source module it already holds, plus the shared `KNOWN` / drive files (`test/helpers/conditionals.ts`, `explore.ts`,
`rendered.ts`, `test/rendered-words.test.ts`). (c) costs no parallelism: those cards already share `src/app`. Paths are
under `ebook-app/test/`; `+S` = the four shared screen files; `+O` = `orders-draft`, `orders-form`, `order-form-app`
`.test.ts`; `+L` = `languages.test.ts`; `+U` = `ui-kit.test.ts`.

| Card | Test files named |
|---|---|
| `f01-06-sign-in-screens` | `accounts-sign-in-screens.test.ts` (new), `accounts.test.ts`, +O +L +U +S |
| `f01-07-refusals-and-sign-out` | `accounts-refusals-sign-out.test.ts` (new), `accounts.test.ts`, +L +U +S |
| `f02-05-topic-refusal-on-form` | `orders-topic-refusal.test.ts` (new), `helpers/server.ts` (its AC3: `next build` + `next start`), +O +L +S |
| `f02-08-form-complete-and-pages` | `orders-form-complete.test.ts` (new), +O +L +S |
| `f02-09-price-shown-and-held` | `orders-price.test.ts` (new), +O +L +S |
| `f02-10-sensitive-tick-or-confirm` | `orders-sensitive.test.ts` (new), +O +L +S |
| `f02-11-pay-accepts-order` | `orders-pay.test.ts` (new), `instrumentation.test.ts`, `startup-refusal.test.ts`, `helpers/server.ts`, +O +L +S |
| `f02-12-order-record` | `orders-record.test.ts` (new), +O +L +S |
| `f02-14-deadlines-and-delay-notice` | `orders-deadlines.test.ts` (new), +O +L +S |
| `f02-15-failed-order-refund` | `orders-failed-refund.test.ts` (new), +O +L +S |
| `f03-13-progress-page` | `orders-progress-page.test.ts` (new), +O +L +U +S |
| `f03-14-ready-notice` | `notifications-ready.test.ts` (new), +O +L +U +S |
| `f03-15-library-being-made` | `library-being-made.test.ts` (new), +O +L +U +S |
| `f02-01-order-form.m2-gathered` | `helpers/conditionals.ts`, `helpers/explore.ts`, `helpers/rendered.ts`, `helpers/tsx-hooks.ts`, `helpers/tsx-register.ts`, `conditionals.test.ts`, `explore.test.ts`, `rendered-words.test.ts`, `tsx-modules.test.ts`, `package-scripts.test.ts` |
| `f02-02-topic-check.m3-gathered` | `schema-check.test.ts` |
| `f02-05a-order-draft-kept.m1-gathered` | `helpers/server.ts`, `server-helper.test.ts`, `start-up-database-app.test.ts`, `start-up-database.test.ts`, `instrumentation.test.ts` |
| `f02-05b-refused-topics-read` | `content-policy-refused-topics.test.ts` (new; its AC4: no helper changes) |
| `f02-06-catalog-quote.m1-gathered` | `catalog.test.ts` |
| `f02-07-per-book-payment.m1-gathered` | `billing.test.ts`, `db.test.ts`, `jobs.test.ts` |
| `f03-01-write-course-book.m1-gathered` | `writer.test.ts`, `helpers/course-book.ts` |
| `f03-book-model-version-time.m1-gathered` | `book-model.test.ts` |
| `f03-worker-adapters` | `worker-adapters.test.ts` (new) |
| `f04-01-dated-disclaimer-wording.m2-gathered` | `content-policy-disclaimer.test.ts`, `instrumentation.test.ts`, `startup-refusal.test.ts` |

**Collision check** (every test path named by two or more todo cards, and what else holds them apart):

| Path (under `ebook-app/test/`) | Cards | Also share |
|---|---|---|
| the four +S files, +O, +L, +U | the 13 screen cards and (+S) `f02-01.m2` | `src/app` (the screen cards are also chained by `depends_on`) |
| `package-scripts.test.ts` | `f02-01.m2`, `f02-pending-test-suites.m2` | the file itself; before this card they did **not** collide (folder vs file string) |
| `instrumentation.test.ts`, `startup-refusal.test.ts` | `f02-05a.m1`, `f04-01.m2`, `f02-11` | `src/instrumentation.ts` |
| `helpers/server.ts` | `f02-05`, `f02-05a.m1`, `f02-11` | `f02-05` and `f02-05a.m1`: `src/modules/orders`; `f02-05` and `f02-11`: `depends_on` (and `src/app`); `f02-05a.m1` and `f02-11`: `src/instrumentation.ts` |

Cards that now run beside each other and beside the screen chain: `f02-02.m3`, `f02-06.m1`, `f02-07.m1`, `f03-01.m1`,
`f03-book-model-version-time.m1`, `f02-05b`, `f03-worker-adapters`, `f02-shared-test-postgres`, and `f02-05a.m1` beside
`f02-01.m2`. In flight: `f02-07-per-book-payment` (review) still holds `ebook-app/test` whole; its files (`billing`,
`db`, `jobs` tests, `package.json`) are named only by `f02-07.m1`, which depends on it, and by `package.json` holders, so
the gap of [§Claim-time check](#claim-time-check) cannot bite it. `f02-migrations-path-bundles` (review) names no test
file; every todo card that could touch its tests shares a source module with it.

## Claim-time check

AC2. `module_holder` (`factory/scripts/lib.sh:259`, `[ "$m" = "$t" ]`) and the split-code chain guard
(`lib.sh:1045`, a `case " <mods> " in *" $m "*` word match) compare module entries as **exact strings**. A card holding a folder and
a card holding a file inside it can both be in flight. Found on the board on 2026-12-29: `p0f-54-cost-levers.m1-gathered`
holds `factory/agents` while `p0f-26.m2`, `p0f-50`, `p0f-55.m2` and `p0f-63` hold files in it; this card holds
`projects/ebook-generator/plans` while `p0f-55-lean-review.m2-gathered` holds `plans/known-issues-plans.md`.
Seeded: `p0f-65-claim-prefix-aware-modules` (High, M1 hardening, first). Until it lands, a new card that touches
`ebook-app/test` names exact files, never the folder (HANDOFF §Milestone order). `module-map.md` §Files no module owns
still says "list `ebook-app/test`"; `p6-f02-map-test-file-rows` makes it say "name the file", as ADR 0010 Decision 9 does.

## Side track

The 15 `p0f-` factory cards and `p3-13-design-gate-packet.m1-round-1-mediums` / `.m2-round-2-mediums` change no app
behaviour, so no product demo depends on them. They carry `milestone: M1` (run them now, in free slots) but are not in
M1's hardening pass and do not gate it: a factory leftover such as `p0f-26.m2` (it waits for the owner) must not hold back
the product milestone.

## Next speed lever

The 53-card chain from `f02-05b` to `f12-09` is one line because map choice A22 makes `ebook-app/src/app` a single
module and every screen card also shares `languages` and `ui-kit`. Once `p0f-65` lands, naming route folders
(`ebook-app/src/app/admin`, `ebook-app/src/app/library`) and per-feature string files would let f08, f09 and f11 screens
run side by side. Coordinator decision 2026-12-29, owner-delegated (recommended option, for the owner's bulk review;
HANDOFF §Decisions): split it. `p4-a22-app-route-split` (M3) writes ADR 0011 and the map change; the screen cards are
re-moduled only after the ADR is accepted, by the card `p5-milestone-reorder` AC5 seeds.

## Decisions and accounting

- Milestone field = the scope a card delivers, not the earliest it can start; conflicts are listed, not hidden.
- Order of work: the current milestone's path first, then its hardening pass. A later milestone's card whose
  dependencies are done (the first steps of M2 and M3) may take a free slot; it never displaces the current path.
- Same step, same module: some cards of one step share a module string (e.g. `f02-05a.m1` and `f04-01.m2` on
  `src/instrumentation.ts`; many `p0f-` cards on `lib.sh`). `claim.sh` holds identical strings apart (exit 3), so they
  run one after the other in either order; this card changes no `depends_on`. Only the folder/file case is unsafe.
- New test file names follow the existing `<module>-<behaviour>.test.ts` pattern; an implementer who needs another name or
  file releases the card per claim-protocol §Module exclusivity.
- Known-issues: `known-issues-architecture.md` §p6-f02-tooling-adr-and-map-rows finding 1 (the map says `ebook-app/test`,
  ADR 0010 says the file) is the only entry tagged with the test files this card schedules; carried by
  `p6-f02-map-test-file-rows` AC1-AC3. No feature is planned here and no card's criteria change, so no feature list is
  loaded.
- Counts: 133 todo cards on 2026-12-29 plus 4 seeded = 137, each with one `milestone:` line; after round 1, 139 open
  cards (`p4-a22-app-route-split` seeded, `p6-f02-migrations-path-bundles.m1-gathered` filed by its closer with M1).
