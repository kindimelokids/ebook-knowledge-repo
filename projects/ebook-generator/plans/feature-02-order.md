# Plan — feature-02-order (core-first slice)

## INDEX
1. [Phase table](#phase-table) — the plan: which card, when, on which modules
2. [Module exclusivity map](#module-exclusivity-map) — the collision check, against the cards already in `todo/` too
3. [Feature criteria covered](#feature-criteria-covered) — every AC of the feature file: a card, or later with its carrier
4. [Known-issues accounting](#known-issues-accounting) — every list found, and every entry loaded
5. [Cards produced](#cards-produced)
6. [Risks and open questions](#risks-and-open-questions) — owner-delegated choices, cross-plan dependencies, edits for the coordinator

Source spec: `specs/features/feature-02-order.md` (AC5a and AC10a added by this card, from known-issues-f02 m6 and m3)
Planned: 2026-12-29 by s-Prashants-MacBook-Pro-f266b915 (card `p5-01-plan-f02-order`)
Slice: core first (HANDOFF §Decisions 2026-12-23), local stand-ins only (2026-12-28): sign-in by a local test user,
text AI by setting (DeepSeek default) with a fake in tests, the fake payment provider, email to a local log.
Module keys: `ebook-app/src/modules/<name>` for a module-map module, `ebook-app/src/app` for `app`'s route files,
`ebook-app/src/worker` for its worker entry and subscriptions (`p5-generation-interface-decisions` D1), `ebook-app/package.json` for a card that adds a dependency, and
`ebook-app/tests/<suite>` for a test-first suite. Below, `m/<name>` abbreviates `ebook-app/src/modules/<name>`.

## Phase table

Cards in one phase are parallel-safe. A later phase starts when every card of the earlier phases is in `done/`.
Re-cut 2026-12-29 by `p6-f02-recut-05` (Risk 15): 05a and 05b inserted, later phases renumbered, `test` and
`src/instrumentation.ts` added to the modules columns. From then a card starts once its own `depends_on` are in `done/`
and `claim.sh` finds its modules free, as 07 did (it shares no module with 05a or 05b).
All cards are `repo: ebook-app`, `phase: 6`. Review per HANDOFF §Decisions 2026-12-27 and 2026-12-28.

| Phase | Card id | Behaviour (one line) | Agent (author effort) | Reviewer | Modules touched | Depends on | Files to load (beyond the agent file) |
|---|---|---|---|---|---|---|---|
| 1 | p6-f02-01-order-form | A signed-in user opens the order form (book language English or Hindi); a visitor is sent to sign in | implementer (Sonnet 5.5 medium) | reviewer-code, Opus 5.5 high | package.json, src/app, m/ui-kit, m/languages, m/accounts, m/orders | — | f02 AC1, AC2, AC6, AC7; f12 AC1, AC2; map rows; ADR 0002 §Decision 1, ADR 0007 §Decision 5; A07, A01, tokens; KI f01, f12 |
| 2 | p6-f02-02-topic-check | The topic check judges a topic refused, sensitive (kind) or clear, and fails closed | implementer (Sonnet 5.5 medium) | reviewer-code, Opus 5.5 high | package.json, m/db, m/metering, m/ai-text, m/content-policy | 01 | f02 AC10, AC10a, AC11, AC13; ADR 0004 §Decision, §Settings; ADR 0006 §Decision; adr KI §ADR 0004 |
| 2 | p6-f02-03-quote-tests | Failing tests: a quote by tier and page range, and how long it holds | test-writer (Sonnet 5.5 medium) | reviewer-code, Opus 5.5 high | tests/f02-quote | 01 | f02 AC14-AC17; map `catalog`, rule 5; cost-model §Prices |
| 2 | p6-f02-04-pay-tests | Failing tests: a per-book payment confirmed once accepts its order once | test-writer (Sonnet 5.5 high) | reviewer-code, Opus 5.5 xhigh | tests/f02-pay | 01 | f02 AC16, AC26, AC28; map `billing`, `orders`, `jobs`; ADR 0001, 0002; adr KI §ADR 0002 ×2 |
| 3 | p6-f02-06-catalog-quote | Quote a per-book price from the admin's prices for a tier and page range; hold each tier's image count T (Basic 5, Premium 10) and chapter cap K (7, 45): a book of at most K chapters gets max(T, 1 + chapters) pictures, f03 plan Risk 18 (amended for p5-02 round 1 and its fix card f1) | implementer (Sonnet 5.5 medium) | reviewer-code, Opus 5.5 high | m/catalog | 02, 03 | f02 AC14-AC16; map `catalog`; cost-model §Prices, §Basic's image count; f03 plan Risk 18; arch KI §3, §4; adr KI §ADR 0004 |
| 3 | p6-f02-05a-order-draft-kept | **The orders base** (re-cut): an order's draft is kept with its topic-check outcome; `createOrders`, `setup`, `orders_orders` and its erasure; the web start-up connects `db` and runs each `setup()` | implementer (Sonnet 5.5 high) | reviewer-code, Opus 5.5 high | m/orders, src/instrumentation.ts, next.config.ts, test | 01, 02 | f02 AC10, AC10a; map `db`, `content-policy`, `orders`, rules 2, 4, 8, 9; account-deletion `orders_`; provider-calls §The rule; arch KI part2 §rulings AC1; ADR 0002 §Decision 1, 6; both `support.ts` |
| 4 | p6-f02-07-per-book-payment | Take a per-book payment on the local fake provider and confirm it exactly once | implementer (Sonnet 5.5 high) | reviewer-code, Opus 5.5 xhigh | package.json, m/db, m/jobs, m/billing | 02, 04, 06 | ADR 0001 §Decision; ADR 0002 §Decision, §Queues; job-runner README; adr KI §ADR 0002 ×2; arch KI §1, §2, §8 |
| 4 | p6-f02-05b-refused-topics-read | `content-policy.refusedTopics(lang)`: the refused-topics list in English or Hindi, the one read of it (re-cut) | implementer (Sonnet 5.5 medium) | reviewer-code, Opus 5.5 high | m/content-policy, test | 02 | map `content-policy` (its rejected alternatives); surface §Routes `/refused-topics` |
| 5 | p6-f02-05-topic-refusal-on-form | A refused topic is refused on the form with its reason, and the public list is readable by anyone (re-cut by `p6-f02-recut-05`) | implementer (Sonnet 5.5 medium) | reviewer-code, Opus 5.5 high | src/app, m/languages, m/orders, test | 01, 02, 05a, 05b | f02 AC10, AC10a; A07 `#s-recov`; map `orders` (`draft`), `content-policy` (`refusedTopics`); surface §Routes
| 6 | p6-f02-08-form-complete-and-pages | A missing field or a page count out of range is refused; the draft is kept | implementer (Sonnet 5.5 medium) | reviewer-code, Opus 5.5 high | src/app, m/languages, m/orders, test | 05, 06 (05a through 05) | f02 AC3-AC5a, AC6, AC8; f12 AC9; A07 `#s-shape`, `#s-recov`; KI f12 |
| 7 | p6-f02-09-price-shown-and-held | See the per-book price before paying, held while the order is unchanged | implementer (Sonnet 5.5 medium) | reviewer-code, Opus 5.5 high | src/app, m/languages, m/orders, test | 03, 08, f02-17, f08-06 | f02 AC14-AC17; A08 `#s-summary` |
| 8 | p6-f02-10-sensitive-tick-or-confirm | A topic judged sensitive needs the tick or a confirmation before pay | implementer (Sonnet 5.5 medium) | reviewer-code, Opus 5.5 high | src/app, m/languages, m/orders, test | 09 | f02 AC11-AC13; SPEC N7, C6; A08 `#s-summary` |
| 9 | p6-f02-11-pay-accepts-order | Pay on the pay screen: the order is accepted, or kept as entered if payment fails | implementer (Sonnet 5.5 high) | reviewer-code, Opus 5.5 xhigh | src/app, m/languages, m/orders, test, src/instrumentation.ts | 07, 10, `p6-f04-01…m2` | f02 AC16, AC26, AC28; map `orders` subscriptions; B05, A08 `#s-recov`; adr KI §ADR 0002 r1 |
| 10 | p6-f02-12-order-record | See an accepted order's full record | implementer (Sonnet 5.5 medium) | reviewer-code, Opus 5.5 high | src/app, m/languages, m/orders, test | 11 | f02 AC29; A10 record (F2.29) |
| 10 | p6-f02-13-deadline-tests | Failing tests: an order's deadlines, its delay notice and its refund | test-writer (Sonnet 5.5 high) | reviewer-code, Opus 5.5 xhigh | tests/f02-deadlines | 11 | SPEC F3; map `orders`, `generation`, `billing`; provider-calls §The rule; cost-model §Refunds |
| 11 | p6-f02-14-deadlines-and-delay-notice | An accepted order starts its making with its deadlines; a late one sends the delay notice | implementer (Sonnet 5.5 high) | reviewer-code, Opus 5.5 xhigh (payment path) | src/app, m/languages, m/orders, test | 12, 13, **p5-02** (interim, Risk 4) | SPEC F3; map `orders`, `generation`, `library`; ADR 0002 §The core-first slice |
| 12 | p6-f02-15-failed-order-refund | A failed order is refunded at once and leaves no book (AC2, from f03-15 on 2026-12-30); its page shows the record beside the refund | implementer (Sonnet 5.5 high) | reviewer-code, Opus 5.5 xhigh | src/app, m/languages, m/orders, test | 13, 14, **p5-05** (interim, Risk 4) | SPEC F3; provider-calls §The rule, §Refunds; A10 `#s-fatal`; cost-model §Refunds; f03 Risk 9, f03-15 |

Test-first pairs: 03 → 06 and 09 (quote hold); 04 → 07 and 11 (payment exactly once); 13 → 14 and 15 (deadlines and
refund). Every other implementer card writes its own failing tests first. Ids are written short (`01` =
`p6-f02-01-order-form`); `p5-02` = `p5-02-plan-f03-generation`, `p5-05` = `p5-05-plan-f09-payments`.

## Module exclusivity map

| Module key | Cards that touch it | Phases | Collision? |
|---|---|---|---|
| ebook-app/package.json | 01, 02, 07 | 1, 2, 4 | No — different phases |
| ebook-app/src/app | 01, 05, 08, 09, 10, 11, 12, 14, 15 | 1, 5, 6, 7, 8, 9, 10, 11, 12 | No — one per phase; 09 also follows A's f02-17 and B's last screen card f08-06 (`p5-reorder-milestones-b-to-e` round 2; f08-07 moved to C's tail, after f09-10, by `.f2-f08-07-needs-notifications`) |
| m/orders | 01, 05a, 05, 08, 09, 10, 11, 12, 14, 15 | 1, 3, 5, 6, 7, 8, 9, 10, 11, 12 | No — one per phase |
| m/languages | 01, 05, 08, 09, 10, 11, 12, 14, 15 | 1, 5, 6, 7, 8, 9, 10, 11, 12 | No — one per phase |
| m/ui-kit | 01 | 1 | No — single card |
| m/accounts | 01 | 1 | No — single card |
| m/db | 02, 07 (`db.raw`, `p6-f02-map-sync-2`) | 2, 4 | No — different phases |
| m/metering | 02 | 2 | No — single card |
| m/ai-text | 02 | 2 | No — single card |
| m/content-policy | 02, 05b | 2, 4 | No — different phases; `p6-f04-01…m2-gathered` (f04) also holds it: `claim.sh` keeps it apart from 05b |
| ebook-app/src/instrumentation.ts | 05a, 11 | 3, 9 | No — different phases; `p6-f04-01…m2-gathered` holds it too, depends on 05a, and 11 depends on it |
| ebook-app/next.config.ts | 05a | 3 | No — single card (only `serverExternalPackages`, if Next needs it for `embedded-postgres`) |
| ebook-app/test | 05a, 05b, 05, 08, 09, 10, 11, 12, 14, 15 | 3, 4, 5, 6, 7, 8, 9, 10, 11, 12 | No — one per phase; held by other plans' cards too, see the safe order below |
| ebook-app/tests/f02-quote | 03 | 2 | No — single card |
| ebook-app/tests/f02-pay | 04 | 2 | No — single card |
| m/catalog | 06 | 3 | No — single card |
| m/jobs | 07 | 4 | No — single card |
| m/billing | 07 | 4 | No — single card |
| ebook-app/tests/f02-deadlines | 13 | 10 | No — single card |

Against `board/todo/` (2026-12-29): the only other app-repo keys are `ebook-app/demo` (demo-01…m1),
`projects/ebook-generator/prototypes/vercel-pdf` (p4-07) and `…/prototypes/image-consistency` (p4-09); none is above.
Cards 14 and 15 call `generation`, `notifications`, `library` and `billing.refund` but edit none of them.

**Re-cut check, 2026-12-29 (`p6-f02-recut-05`).** In flight: `p6-f02-07` (package.json, m/db, m/jobs, m/billing) and
`p6-f03-book-model-version-time` (m/book-model, test). 05a and 05b share no module with 07, so either may run beside it.
Ready cards holding `ebook-app/test`, which `claim.sh` runs one at a time: `p6-f02-06…m1` (+catalog), `p6-f03-01…m1`
(+writer), `p6-f02-02…m3` (+ai-text, book-model), `p6-f04-01…m2` (+content-policy, instrumentation.ts),
`p6-f02-01…m2` (+src/app, orders, ui-kit), 05a, 05b. Two more hold one file each under it: `p6-f02-tsconfig-tests.m1-gathered` (`ebook-app/test/tsconfig-include.test.ts`)
and `p6-f02-pending-test-suites.m2-gathered` (`ebook-app/test/package-scripts.test.ts`, + package.json). *When this
paragraph was written `claim.sh` compared entries as exact strings, so those two did not conflict with `ebook-app/test`
and could run beside the cards above; that is the state before `p0f-65`.* `claim.sh` now compares by prefix on whole
path segments ([claim-protocol.md §Module exclusivity](../../../factory/standards/claim-protocol.md#module-exclusivity)):
each of the two holds a path under `ebook-app/test`, so it conflicts with the cards in the line above that name
`ebook-app/test` whole (05a, 05b, 05) and `claim.sh` refuses the pair (exit 3), though neither file is one those cards
edit (05a's Out of scope). The two are siblings, which are two modules, so they do not conflict with each other and
may run together. *Restated 2026-12-30 by `p0f-65…m3-citing-files`, owner-delegated
2026-12-30: recommended option.* **Safe order on `ebook-app/test`** (owner-delegated 2026-12-29:
recommended option): when `p6-f03-book-model-version-time` leaves review, (1) 05a (it unblocks the f02 chain and
`p6-f04-01…m2`); (2) 05b; (3) `p6-f04-01…m2` (after 05a by `depends_on`; never beside 05b, `content-policy`);
(4) `p6-f02-01…m2` (before 05: both edit the form); (5) `p6-f02-06…m1`, `p6-f03-01…m1`, `p6-f02-02…m3` in any order
(`…m3` after `p6-f03-book-model-version-time`, `book-model`); (6) 05, then 08 onward by `depends_on`. A session that
finds the next one held takes the following one: `claim.sh` refuses every unsafe pair, so the order is a preference.

## Feature criteria covered

| AC | Card | Notes |
|---|---|---|
| AC1 | 01 | book language English and Hindi only in the core; the other seven with their launch under feature 12 (Risk 13); uploads and the preset image style not here (AC9; Risk 7) |
| AC2 | 01 | |
| AC3 | 08 | the price path; the preview path is later with AC18 |
| AC4, AC5, AC5a | 08 | AC5a added by this card (known-issues-f02 m6) |
| AC6 | 01 (offered), 08 (recorded) | uploaded images later: feature 06's plan |
| AC7 | 01 | |
| AC8 | 08 | |
| AC9 | later | uploads: feature-06 (`images`, F6 in the map's later column) |
| AC10, AC10a | 02 (judge), 05a (kept with the draft), 05b (the list's read), 05 (form) | the preview path later; AC10a added by this card (m3) |
| AC11, AC13 | 02 (kind), 10 (gate) | |
| AC12 | 10 (tick recorded) | the disclaimer page in the book: feature-04 and feature-05 (p5-03, p5-04) |
| AC14 | 06, 09 | money in ₹; the price in credits later (F9 credits, `ledger`); $ by billing country: p5-05 |
| AC15 | 06, 09 | |
| AC16 | 06, 09 (held), 11 (charged) | |
| AC17 | 09 | |
| AC18-AC24 | later | free previews: a later feature-02 planning card (`orders` previews and `generation` preview jobs, map §Core-first `orders` row) |
| AC25, AC27 | later | paying with credits, packs, the plan: after feature 09's `ledger` cards (map: `ledger` not in the core) |
| AC26 | 11 (accepted), 14 (making starts) | the receipt: p5-05 (feature-09) |
| AC28 | 11 | |
| AC29 | 12; 15 (failed order) | "previewed" and "credits" fields later with AC18 and AC25; the admin's view: feature 11 (Risk 6) |
| card AC1: deadlines, delay notice, refund | 14, 15 | SPEC F3 failure modes, owned by `orders` (map); owner 2026-12-24 for the record beside the refund |

## Known-issues accounting

`find projects/ebook-generator -name 'known-issues-*.md' -not -path '*/board/*'` re-run 2026-12-29: 18 lists, as seeded;
`factory/scripts/tests/known-issues-rule.sh` passes. Modules scheduled: `orders`, `catalog`, `content-policy`, `ai-text`,
`metering`, `db`, `jobs`, `billing`, `accounts`, `languages`, `ui-kit`, `app`. Round 1 (finding 2) added the two
lists whose headers name `accounts` and `languages`: 109 entries loaded in all.

| List | Loaded (step 4) |
|---|---|
| specs/features/known-issues-f02.md | whole |
| specs/known-issues-spec.md | whole (header: read at every Phase 5 planning card) |
| adr/known-issues-adr.md | §3, §4, §5 (`jobs`; `ai-text`, `metering`, `catalog`; `jobs`); §1, §2, §6 skipped: names only features and modules this plan does not touch |
| architecture/known-issues-architecture.md | §1, §2, §8 (`billing`); §3, §4 (`catalog`, `metering`); §5, §7 (tagged `none`, loaded so nothing is ruled out); §6 skipped: names only features and modules this plan does not touch (`layout`) |
| prototypes/ai-cost/known-issues-ai-cost.md | skipped: names only features and modules this plan does not touch (header: `generation`) |
| prototypes/print-files/…, prototypes/renderer-bench/… | skipped: names only features and modules this plan does not touch (`prototypes/print-files`; `render`) |
| specs/features/known-issues-f01.md, known-issues-f12.md | whole (their headers name `accounts` and `languages`, modules this plan schedules; added after round 1, finding 2) |
| specs/features/known-issues-f03 to f11 | skipped: names only features and modules this plan does not touch (each header names its own feature and no module scheduled here; no `Module:` tag). Read for context: f05 m1 and f09 m7 mention f02 (Risk 8) |

| Entry | Becomes |
|---|---|
| f02 m3 topic check unavailable | spec edit: AC10a (owner-delegated 2026-12-28: recommended option; D3 in the feature file); carded by 02, 05 |
| f02 m6 page count not a whole number | spec edit: AC5a; carded by 08 |
| f02 m1, m4, m7, m8 | dropped: about free previews, outside the core-first slice; they stay in the list for the later previews plan |
| f02 m2 part credits, part money | dropped: credits are outside the core (map: `ledger` not in the core); stays for the credits plan |
| f02 m5 template order | dropped: no behaviour; the Phase 2 sign-off kept the file's layout, and Assumptions is where A1-A7 live |
| spec p2-15.m1 | dropped: its f02 part (b) is previews (later); (a), (c)-(e) are SIGN-OFF.md and features 04, 05, 10, 12 |
| spec p2-15.m2 | dropped: ANSWERS and SPEC "Changed by" bookkeeping, outside this card's modules; listed for the coordinator (Risk 9) |
| spec p2-20.m9 | dropped: SPEC F2 step 2's numbers and F5's answer key are in SPEC.md, outside this card's modules; the form records each extra on or off, so no card changes; listed for the coordinator (Risk 9) |
| spec p2-20.m12 | dropped: the admin's free orders are feature 11, not carded here; N4 and f10 AC32 are outside this card's modules |
| spec p2-20.m1, m2, m3, m4, m5, m6, m7, m8, m10, m11; owner-answers.m1; p2-15.m3, m5, m6 | dropped: each touches SPEC.md, SIGN-OFF, ANSWERS, GLOSSARY, a done card, or features 03-12, not feature 02's core; their own planning cards or the coordinator take them |
| adr §3 finding 3 (Mac sleep mid-job) | dropped: its harm is §5 finding 1's case, a criterion of 07; a sleep itself is a hosting matter (`p4-07`) |
| adr §3 finding 5 (no worker restart) | criterion: 11 AC5 |
| adr §3 finding 8 (Q5/Q6 settings unshown) | criterion: 07 AC5 |
| adr §3 findings 4, 6, 7, 9; round 2 finding 2 | dropped: `account-closure` (not core), demo and render-cost wording, key growth harmless at this scale (the finding says so), a backoff sum nothing depends on |
| adr §4 round 1 finding 3 (strict-mode schema) | criterion: 02 AC5 |
| adr §4 round 1 finding 8 (catalog cannot check the bar) | dropped: no tier takes real money in the local slice; the record is the launch gate's, before a paying tier (ADR 0004 Decision 5; Risk 3) |
| adr §4 round 1 findings 2, 4, 5, 6, 7, 9, 10, 11; round 2 findings 2-6; fix-card finding 1 | dropped: ADR structure and wording, the release bar's evidence and cost, image input and the judge (feature 04), cost per book (feature 11) and the writer's metering (p5-02); none is code this plan cuts |
| adr §5 finding 1 (fenced success deletes) | criterion: 07 AC3 (card AC7: 07 is this plan's first `jobs` card) |
| adr §5 findings 2, 4, 6 | criterion: 07 AC4 |
| adr §5 findings 3, 5 | dropped: contacts in `messaging` queues (p5-02/p5-07's `messaging` cards); an ADR table's blank line |
| arch §1 findings 2-5; §2 findings 1-2; §8 findings 2-5 | dropped: the refund machinery, the owner's close and the sweep are `billing.refund`'s, planned by p5-05, which must read them; 15 only calls `billing.refund` |
| arch §3 findings 2-7; §4 findings 1-3 | dropped: cost-model wording, addressed in its round-1 fix or `UNVERIFIED`; the seed takes G5's planning prices (owner 2026-12-29) |
| arch §5 findings 2-9 | dropped: gate-packet wording the owner answered; finding 3 is honoured here (every list found); G8/G12 amendments are p5-04's and p5-06's |
| arch §7 findings 1-2 | dropped: a check on a done card; nothing here merges it |
| f12 m4 native digits | criterion: 08 AC3 (a page count typed in a script's own digits is read as that number, shown in 0-9; Risk 14); the entry's second half (digits the AI writes) stays for p5-08 |
| f12 m7 browser language list | criterion: 01 AC4 (first offered language in the list, else English; Risk 14) |
| f12 m5, m6, m10, m11, m9, m13 | dropped: characters an edit may hold, shaping checks, set-apart English, AC27's and AC22a's wording are the editor's, validator's and feature 12's text; p5-03, p5-08 take them |
| f12 m8, m12 | dropped: Marathi and Urdu are not offered in the core (Risk 13); they stay for those languages' launches |
| f01 m7 account language without picking | criterion: 01 AC4 (the language the page was shown in; Risk 14); p5-07 states it in feature 01 |
| f01 m1, m2, m3, m5, m10, m11 | dropped: account deletion, previews, credits and mandates, none in this plan (map: `account-closure`, `ledger` not core); p5-07 takes them |
| f01 m4, m6, m8, m9, m12, m13, m14 | dropped: sign-up and sign-in screens, terms and pointers; card 01 builds only a local stand-in for `session`; p5-07 takes them |
| f02 §p5-01-plan-f02-order round 1, findings 4-7 | this plan's own round-1 Mediums, filed there after the plan; not reworked, except finding 6, fixed under card AC5 (14 reviewed at `xhigh`) |

**Re-cut accounting, 2026-12-29 (`p6-f02-recut-05`).** `find … -name 'known-issues-*.md' -not -path '*/board/*'` re-run:
20 lists (new since the plan: `architecture/known-issues-architecture-part2.md`, `plans/known-issues-plans.md`). Modules
the re-cut schedules: `orders`, `content-policy`, `src/instrumentation.ts` (start-up, `app`'s), `test`. Loaded: part2
whole (its INDEX names `orders`, `content-policy`, `app`); `known-issues-architecture.md` §11, §12 (name `orders`), §14
(names `app`); `known-issues-plans.md` §p5-11 round 2 (names `orders`); `known-issues-f02.md` INDEX (unchanged, its
entries accounted above). Round 1 of this card (finding 2) found that sentence false: the sections below, tagged
`orders`, `app` or `test`, were then loaded too; each is accounted in the second table. `known-issues-f01.md` and
`-f12.md` are whole above; their later planning-round sections are in that table as well.

| Entry | Becomes |
|---|---|
| arch part2 §rulings AC1 (`contentPolicy`, `draft` runs the check) | criterion: 05a AC1, AC2, AC3 |
| arch part2 §rulings AC4 and open item 1 (start-up calls `draftsInForce`) | `p6-f04-01…m2` now depends on 05a, whose AC4 connects `db` and runs `setup()` first; the worker half is 11's (its log) |
| arch part2 §rulings AC2, AC3, AC5, AC7, AC8; open items 2-5; round 1 finding 5; §p6-f02-06 round 2 finding 4 | dropped: `billing`, `jobs`, `db.raw`, `book-model`, `catalog`, `listFor`, card texts of f03, f04, f08; each already on its own card (07, 11, the f03/f04 cards) or accepted by the coordinator |
| arch §11 rows 5, 7, 19 (`createOrders`' arguments; `orders.setup()` after `db.connect`) | criterion: 05a AC1, AC4 |
| arch §11 rows 1-4, 6, 8-18 | dropped: `summary`/`held` (09), `accept` and the handlers (11), `billing` and `jobs` (07); on those cards already |
| arch §12 findings 5-7, 10-12 | dropped: map wording for `billing`, `accounts`, `messaging`, `metering`, `ai-text`; finding 11 (rule 10's loader) is settled by `p6-f02-01…m1` AC20's loader, which 05a's tests use |
| arch §14 finding 1 (`modules:` string for `test/helpers/`) | criterion: 05a §Out of scope and 05b AC4: they list `ebook-app/test`, never a file under it, so `claim.sh` sees the overlap |
| plans KI §p5-11 round 2 findings 1-5 | dropped: the gate packet, factory cards and `p6-f05-11`'s log text; no `orders` code |

| Section (round 1 fix: every section tagged `orders`, `app`, `content-policy` or `test`) | Becomes |
|---|---|
| f05 §p5-04 round 2, finding 5 (topic check spent on an off-sale type) | criterion: 05a AC2 (the check is `draft`'s last step) and `p6-f05-11` AC2 (`type-not-for-sale` before the check); map row `orders` (owner-delegated 2026-12-29: recommended option) |
| f05 §p5-04 round 2, findings 2-4; round 1, findings 3-10; §…f1 round 1, findings 1-2 | dropped: f05's accounting, off-sale routes, test groups, costs and grades; carried by `p6-f05-…` cards, no `draft` or start-up text |
| arch §9 (p5-10 round 1) finding 3 (build cards do not load the surface) | honoured: 05, 05a and 05b load `module-map-surface.md` for the rows they use |
| arch §9 findings 2, 4-9; §10 (p5-10 round 2) findings 1-4 | dropped: owner-alert and notice payloads, HANDOFF gaps, `generation`/`layout` rows, cost-model citations, SIGN-OFF rows; none is `draft`, the list or start-up |
| arch §15 (adr-0010 pending runner) findings 3, 5 | dropped: `tsconfig` and `tests/PENDING` parsing, carried by `p6-f02-tsconfig-tests…` and `p6-f02-pending-test-suites…` |
| f03 §p5-02 round 1, findings 4-9; round 2, findings 3-7 | dropped: worker adapters, the save fence, image marks, `Profile`, times and f02-13/-14 texts; f03's and 13/14's cards; finding 4 (wiring `render`'s and `blob-store`'s adapters into the worker) has no carrier in this plan: neither 11 nor `p6-f03-16` names it; filed with `p6-f02-recut-05` round 2 finding 7 in known-issues-f02, and noted on 11 |
| f04 §p5-03 round 1, findings 4-13; round 2, findings 3-6 | dropped: disclaimer page rules, `costRef`, the calibration CLI's wiring (f04-10's own entry), notices and counts; f04's cards |
| f08 §p5-06 round 1, findings 1-14 | dropped: remakes, links, raced versions, blob signing; `library` cards; no `orders` text here |
| f09 §p5-05 round 1, findings 2-10; round 2, findings 11-15 | dropped: refunds, receipts, alerts; finding 13 (`OWNER_ALERT_EMAIL` refused at start-up in every mode) is `p6-f09-03`'s own setting, not the database, though Risk 15's local rule is the precedent |
| f11 §p5-09 round 1, findings 1-7 | dropped: admin refunds and the stand-in session in tests; finding 3 (open orders reach `adminRefund`) is `p6-f11-05`'s, which must refuse 05a's open drafts |
| f01 §p5-07 round 1 findings 4-6, round 2 findings 3-6, §…f1 round 2 findings 1-3, §…f2 round 1 findings 1-6 | dropped: sign-in records, queues and tests (`accounts`); no `orders` or start-up change |
| f12 §p5-08 round 1 findings 3, 6-9, 12-13; round 2 findings 1-7 | dropped: the language check's rules and `POST /api/lang` (f12's cards) |

## Cards produced

- `board/todo/p6-f02-01-order-form.md` · `p6-f02-02-topic-check.md` · `p6-f02-03-quote-tests.md` · `p6-f02-04-pay-tests.md`
- `board/todo/p6-f02-05-topic-refusal-on-form.md` · `p6-f02-06-catalog-quote.md` · `p6-f02-07-per-book-payment.md`
- `board/todo/p6-f02-08-form-complete-and-pages.md` · `p6-f02-09-price-shown-and-held.md` · `p6-f02-10-sensitive-tick-or-confirm.md`
- `board/todo/p6-f02-11-pay-accepts-order.md` · `p6-f02-12-order-record.md` · `p6-f02-13-deadline-tests.md`
- `board/todo/p6-f02-14-deadlines-and-delay-notice.md` · `p6-f02-15-failed-order-refund.md`
- Re-cut 2026-12-29 (`p6-f02-recut-05`): `board/todo/p6-f02-05a-order-draft-kept.md` · `p6-f02-05b-refused-topics-read.md`;
  edited with a dated log note: `p6-f02-05`, `-07` (AC4 note), `-08`, `-11`, and f04's `p6-f04-01-dated-disclaimer-wording.m2-gathered`

## Risks and open questions

Each choice below is owner-delegated 2026-12-28: recommended option (the owner's standing instruction; reviewed in the
owner's next bulk review), with the options weighed.

| # | Risk or choice | Affects card | Mitigation / who decides |
|---|---|---|---|
| 1 | **Sign-in before feature 01 is planned.** (a) 01 creates `accounts` with `session(req)` only, on a local stand-in (a fixed local test user, local mode only; start-up refuses it otherwise) — **recommended**: every order card is testable now, and p5-07 replaces the stand-in with email link and Google behind the same `session`; (b) move p5-07 first — delays the whole core by a plan, and f01 needs f02's and f03's notices anyway; (c) no gate until f01 — leaves AC2 untested | 01; p5-07 | owner-delegated 2026-12-28: recommended option (a). p5-07's cards on `accounts` depend on 01 |
| 2 | **Standard has no maximum pages or price** (SPEC §Left to Phase 4; cost-model §Answers). (a) catalog says Standard is not for sale until the admin sets both, and the form offers what catalog sells — **recommended**: invents no number; (b) seed a guessed maximum and price — a number nobody chose; (c) show Standard with no price — a dead end on the form | 06, 08 | owner-delegated 2026-12-28: recommended option (a); the owner sets Standard in the admin view (feature 11) |
| 3 | **Prices are planning prices** (G5: Basic ₹23 / $0.96, Premium ₹122 / $2.14; G4: final once `p4-07` is measured), and ADR 0004's bar must be cleared before any tier takes real money | 06 | seed data only, never code (06 AC2); the launch gate checks the bar (adr KI §4 r1 finding 8) |
| 4 | **Cards 14 and 15 need cards no plan has cut yet**: 14 needs `generation.start`, `JobLate`/`JobSucceeded`/`JobEnded`, `notifications.notify` and `library.createBook` (p5-02's plan, or p5-06's for `library`); 15 needs `billing.refund` (p5-05's). (a) cut them now, gated on the planning cards p5-02 and p5-05, and the coordinator swaps in the real card ids when those plans land — **recommended**: the plan holds the deadlines and the refund (card AC1), and a planning card in `depends_on` keeps them unclaimable until then; (b) leave them to p5-02 — splits `orders`' deadlines across plans; (c) create those modules here — takes over f03's and f09's core | 14, 15; p5-02, p5-05 | owner-delegated 2026-12-28: recommended option (a). **Coordinator:** when p5-02 and p5-05 are done, replace `p5-02-plan-f03-generation` in 14 and `p5-05-plan-f09-payments` in 15 with the ids of the cards that create those interfaces. Each card says: if they are missing, release it, never build them |
| 5 | **No reorder of p5-02 to p5-08 is needed**: their order already plans f03 (generation, notifications) and f09 (refund) before 14 and 15 can start. For p5-02: delay and refund notices are cut here (14, 15), not again; the ready notice and the progress page are p5-02's, after 14; 07 already carries adr KI §5 finding 1 (p5-02 AC6) | p5-02..p5-08 | none to change |
| 6 | **Feature 11 (admin) has no Phase 5 planning card**, though the core needs the admin's prices (f02 AC15-AC17, SPEC §Scope), the not-ended list, cost per book, refunds and the disclaimer wording (map §Core-first `admin` row). 06 gives catalog's setters with no screen; the admin's view of an order (AC29) waits | 06, 12 | **Coordinator:** seed a `p5-…-plan-f11-admin` (core part). Done: `p5-09-plan-f11-admin`; the admin's view of an order is `p6-f11-04-orders-and-order-page` (f11 plan Risk 10) |
| 7 | **SPEC F2 step 1 names "an image style from the presets"; feature-02 has no criterion for it** (drawn on A07 as F2.08; presets are core `images`) | 01 | **Coordinator:** a spec card adds the criterion, or p5-02 / feature 06's plan takes it; not carded here |
| 8 | known-issues-f05 m1 may change f02 AC6/AC7's "after each chapter" for picture books; f09 m7 points f09 AC4 at f02's price hold (Q6). The form records extras on or off, so no card changes | 01, 08 | p5-04 and p5-05 read them |
| 9 | **Edits outside this card's modules, for the coordinator**: `specs/INDEX.md` row 02's line count (250 → 262 after AC5a, AC10a, D3); SPEC F2 step 2's extras numbers and F5's answer key (spec p2-20.m9); ANSWERS f02 D1's N7 (spec p2-15.m2); SIGN-OFF's list of delegated answers gets f02 D3; feature-12 AC1 and AC9 and feature-01 AC3 to state Risk 14's choices (p5-08, p5-07) | — | coordinator |
| 10 | **Currency**: locally every quote is in ₹ (09); the user's billing country and the $ quote are `billing.currencyFor`, feature 09's (f02 Out of scope) | 09 | p5-05 cuts it, then edits `orders` after 15 |
| 11 | A second payment confirmed for an order already accepted is refunded through `billing.refundUnclaimed` (map `orders` row): not built here, as it is a refund | 11 | p5-05's refund cards; 11 records it unclaimed |
| 12 | 07 creates `jobs` from the prototype (ADR 0002, `prototypes/job-runner/`) and `billing` in one card; if it will not finish in a day, the implementer splits by the drift protocol (jobs-and-events, then pay) rather than pushing on | 07 | implementer |
| 13 | **Book languages in the core: English and Hindi only.** The owner's slice is "order, pay, download the PDF, in English and Hindi" (HANDOFF §Decisions 2026-12-23, core first; native readers "Hindi before the core launch; Urdu before Urdu ships"), and the map's core `languages`, `validator` and `layout` cover the two. 01 offers only them; 08 refuses any other sent by a crafted request. The other seven come with their launch under feature 12 (p5-08 plans English and Hindi; each later language its own card) | 01, 08 | owner decision 2026-12-23, no choice taken here |
| 14 | **Language choices from known-issues f12 m4, m7 and f01 m7.** m4: (a) a page count typed in a script's own digits is read as that number and shown back in 0-9 — **recommended**: owner 2026-12-22 keeps 0-9 on screens, and a Hindi keyboard user is not told "not a whole number"; (b) refuse it with "type 0-9" — correct but hostile; (c) refuse as not a whole number — a wrong message. m7: (a) the first language of the browser's ordered list the app offers, else English — **recommended**: follows the user's own order; (b) the first entry only, else English — a French-then-Hindi browser gets English. f01 m7: (a) the language the page was shown in — **recommended**, as the entry itself suggests; (b) always English; (c) ask at first sign-in — an extra step | 01, 08 | owner-delegated 2026-12-28: recommended option, each. p5-07 and p5-08 write them into features 01 and 12 (Risk 9) |
| 15 | **The orders base had no card** (`p6-f02-05` stopped 2026-12-29: no `content-policy` read of the list, and no `createOrders`, `draft`, `orders_orders` or start-up database). (a) re-cut: 05a builds the base and the web start-up's database and `setup()` calls, 05b adds `content-policy.refusedTopics(lang)`, 05 keeps the screens and depends on both — **recommended**: each fits one session, cut by behaviour, and 05a shares no module with 07; (b) widen 05 to hold `content-policy` and `src/instrumentation.ts` too — over one session, and it would hold two keys `p6-f04-01…m2` needs; (c) leave the base to 07 or 11 — 07 is billing and in flight, 11 comes after 08-10, which need `draft`. **Start-up database** (accepted ADR 0002 D1 "one command", D6 "`embedded-postgres` … started by the same command; any Postgres 17 reached by `DATABASE_URL` works in its place"): (a) refuse without `DATABASE_URL` in every mode — rejected (round 1 finding 1): breaks D1 and D6, a fresh checkout or card worktree (no `.env.local`) cannot open the form, and `p6-f04-01…m2`'s "local work is never blocked" fails; (b) under `APP_MODE=local` start `embedded-postgres` (`LOCAL_PG_DIR`, `LOCAL_PG_PORT`), refuse without `DATABASE_URL` in any other mode — **recommended**, coordinator decision 2026-12-29; a server already on the port is reused only when its `data_directory` is this checkout's `LOCAL_PG_DIR`, else start-up refuses naming `LOCAL_PG_PORT` (round 2 finding 1: reusing any server on the port would let two worktrees share one database, one branch's migrations landing in the other's, and Ctrl-C in one stop the other's; a free port per checkout was the alternative, rejected as the default must stay one known port for the worker to find); tests never reach a developer's database (`startApp` clears `DATABASE_URL`); (c) start with no database and warn — the form then fails at its first request with "not connected", later and vaguer than (b). `register` closes its pool after the `setup()` calls and `app`'s composition connects from `DATABASE_URL`, so no route depends on Next sharing module state with `instrumentation.ts` (UNVERIFIED; proven by 05 AC3). **`draft`'s answers**: (a) `{refused: 'topic', category, reason, orderId}`, `{refused: 'check-unavailable', orderId}`, `{refused: 'not-found'}` — **recommended**: string codes like the map's other refusals (`'quote'`, `'type-not-for-sale'`), and the `orderId` lets the next try update the kept draft; (b) the map's earlier `{refused: reason}` with no `orderId` — a retry after a refusal opens a second open order; (c) `{orderId, check: TopicCheck}` and the route decides — puts a domain rule in `app`, the route-side check A26 rejected. **Order of refusals**: the topic check last, so a missing field (08) or a type off sale (`p6-f05-11`) spends no `ai-text` call (known-issues-f05 §p5-04 r2 f5); the other order spends one call per try on a book that cannot be bought. Also: the page `/refused-topics` with each `reason` in the app language, no translated description (map `content-policy` lists its rejected alternatives); `p6-f02-07` goes on, as its billing and jobs tests build no `orders` (its log) | 05, 05a, 05b, 07, 08, 11; `p6-f04-01…m2`, `p6-f05-11` | owner-delegated 2026-12-29: recommended option (a), and each recommended choice above. `p6-f04-01…m2` depends on 05a; 11 depends on `p6-f04-01…m2` and its AC5 names `src/instrumentation.ts` (`billing.setup()`, the `web` `jobs`, the worker entry). If 05a's leak-probe check fails, its implementer stops after AC1-AC3 and reports to the coordinator, who cuts AC4-AC5 to a new card and adds it to the `depends_on` of 05 and `p6-f04-01…m2` before 05a closes |
