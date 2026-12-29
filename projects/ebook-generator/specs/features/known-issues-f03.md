# Known issues — feature 03, generation

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 15 open `p2-04-feature-03-generation.…` follow-up cards
> (`.f1-retry-after-ended-order.m*` included), under `factory/standards/review-loop.md` §Follow-up cards. One entry per
> card: its id, severity, source, title, Goal and acceptance criteria, copied word for word (a wrapped line joined).
> "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 03
2. [Medium](#medium) — 9 entries; each can change a criterion of `feature-03-generation.md`
3. [Low](#low) — 6 entries; terms, traces, Given / when / then form
4. [p5-02-plan-f03-generation round 1, findings 4-9](#p5-02-plan-f03-generation-round-1-findings-4-9) — `render`, `blob-store`, `app`, `images`, `validator`, `generation`, `book-model`, `library`: render and blob-store adapters unwired, card 03's Files to load, the judge's stand-in marks, the `Profile` type; Lows: factory collisions, the time type
5. [p5-02-plan-f03-generation round 2, findings 3-7](#p5-02-plan-f03-generation-round-2-findings-3-7) — `library`, `blob-store`, `generation`, `db`, `orders`, `catalog`: a refused save's orphan file, card 02's review depth (carried by fix card f2 AC4), fixtures and the database clock; Lows: f02-13's Goal, f02-14's catalog load
6. [p5-02-plan-f03-generation.f1-image-count-per-chapter round 1, findings 2-4](#p5-02-plan-f03-generationf1-image-count-per-chapter-round-1-findings-2-4) — `catalog`, `metering`, `images`, `validator`, `generation`: Basic course en breaks N1 at peak under m = max(T, 1 + chapters); feature-05 AC22, A5 and feature-06 AC7 still say a book holds T; Low: an f05 entry cited as m4, not m9
7. [p5-02-plan-f03-generation.f1-image-count-per-chapter round 2, findings 1-3](#p5-02-plan-f03-generationf1-image-count-per-chapter-round-2-findings-1-3) — `catalog`, `writer`: the ₹0.85 image-price ceiling leaves out the fee and hosted lines (≈ ₹0.79 / ₹0.73); a per-type chapter cap K for `p5-04` not routed; Low: the round 1 fix has no Finding / Reproduced? table
8. [p5-02-plan-f03-generation.f2-fence-decides-outcome round 1, findings 2, 4-6](#p5-02-plan-f03-generationf2-fence-decides-outcome-round-1-findings-2-4-6) — `library`, `blob-store`, `generation`: `putFiles` before the lock orphaned files on every resume (undone by the round 1 fix); two lists left out of the accounting; Lows: `stop`'s answers, a stray backtick and two letters for one pick
9. [p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5](#p5-02-plan-f03-generationf2-fence-decides-outcome-round-2-findings-1-5) — `generation`, `library`, `jobs`: the `endAt` timer's queue and bound vs AC15/Q9; `seal` and `addVersion` must read after the lock; a kept version with no success lets a later attempt save again; Lows: Risk 12's `seal` text, the map's `stop` row

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 03, beside
  [feature-03-generation.md](feature-03-generation.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card or a spec edit the planning card makes, citing its
  card id; one that no longer applies is dropped with a line why, on the planning card. No card is filed per entry.
  The rule, and who grades a spec edit: `factory/standards/review-loop.md` §Follow-up cards.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F01-F06.md](../ANSWERS-F01-F06.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### f1.m1-data-out-delayed-notice
`p2-04-feature-03-generation.f1-retry-after-ended-order.m1-data-out-delayed-notice` · Medium · p2-04-feature-03-generation.f1-retry-after-ended-order review round 1, 2026-12-23 (finding 1)
**Feature 03: Data out's delayed-notice sentence matches refunded orders**

Data out still says a notice goes out "at 30 minutes when not yet delivered"; an order refunded before minute 30 is also not yet delivered, so the sentence contradicts AC12.

- [ ] AC1 — Data out describes the 30-minute notice only for a running order, in agreement with AC12.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### f1.m2-ac2-final-transition-freshness
`p2-04-feature-03-generation.f1-retry-after-ended-order.m2-ac2-final-transition-freshness` · Medium · p2-04-feature-03-generation.f1-retry-after-ended-order review round 1, 2026-12-23 (finding 2)
**Feature 03: AC2's 10-second rule and the last change (ready, or ended)**

AC2 now covers "a running order's progress page"; the change to "ready" (delivery) and the change to "ended" (AC16/AC17) happen as the order stops running, so whether they must show within 10 seconds without a reload is unclear.

- [ ] AC1 — A criterion states the freshness of the page's change to ready and to ended; any choice is the owner's (or owner-delegated).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m1-success-on-any-attempt
`p2-04-feature-03-generation.m1-success-on-any-attempt` · Medium · p2-04-feature-03-generation review round 1, 2026-12-23 (finding 2)
**Feature 03: success state for a book delivered on a retry before 30 minutes**

AC6 asserts the success state (three files, N to N+2 pages, progress page ready) only when the first attempt passes, and AC13 only for a delayed order; a book delivered on attempt 2–4 before the 30-minute mark is held to no criterion.

- [ ] AC1 — A criterion holds every delivered book, on any attempt and at any time before 24 hours, to F3's success state; traced.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m2-progress-on-new-attempt
`p2-04-feature-03-generation.m2-progress-on-new-attempt` · Medium · p2-04-feature-03-generation review round 1, 2026-12-23 (finding 3)
**Feature 03: what the progress page shows when a new attempt starts**

Nothing says whether stages and counts reset when "attempt k of 4" appears, or whether a previewed order's contents and chapter 1 still show done (AC5); AC2 covers only a count going up.

- [ ] AC1 — A criterion states the progress page's stages and counts at the start of attempt 2–4, including for a previewed order; any choice is the owner's.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m3-q4-narrows-r45
`p2-04-feature-03-generation.m3-q4-narrows-r45` · Medium · p2-04-feature-03-generation review round 1, 2026-12-23 (finding 4)
**Feature 03: Q4 narrows R45; previewed contents that fail the validator**

The Q4 answer (a previewed chapter 1 that fails the validator is regenerated) narrows R45 / SPEC F2 step 4 ("the paid book keeps them as previewed"), but the file cites R45 for AC10 without saying it narrows it; previewed contents that fail the validator have no expected outcome.

- [ ] AC1 — The feature file says Q4 narrows R45 and records it for `p2-15`; a criterion gives the outcome when the validator fails the previewed contents page; any choice is the owner's.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m4-preview-after-failed-order
`p2-04-feature-03-generation.m4-preview-after-failed-order` · Medium · p2-04-feature-03-generation review round 1, 2026-12-23 (finding 5)
**Feature 03: does a free preview survive a failed order**

AC16's "a free preview included, is changed or removed" is traced only to Q2, which is about what the user keeps from the failed run; whether the preview survives a failed order, and whether it can be reused without counting against R45's 3 a month, is a product choice nobody made.

- [ ] AC1 — The preview's fate after a failed order, and its effect on R45's monthly limit, is an owner answer (or owner-delegated) and traced in AC16.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m5-a2-returned-credit-kind
`p2-04-feature-03-generation.m5-a2-returned-credit-kind` · Medium · p2-04-feature-03-generation review round 1, 2026-12-23 (finding 6)
**Feature 03: what kind returned allowance credits come back as**

A2 treats "credits return as the kind they were spent as" as single-answer from R44, but R44's "like pack credits" could mean they come back as pack credits; with the plan paused (R37) the two readings differ in what the user sees and spends.

- [ ] AC1 — AC14 states what kind returned allowance credits come back as, as an owner answer (or owner-delegated), not an author assumption; consistent with feature-09 and feature-11's handling of credit kinds.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m6-ac2-c96-trace
`p2-04-feature-03-generation.m6-ac2-c96-trace` · Medium · p2-04-feature-03-generation review round 1, 2026-12-23 (finding 7)
**Feature 03: drop C9.6 from AC2's trace**

AC2 cites `pdf-rendering` C9.6 (idle HTTP connections closed), which does not support "within 10 seconds" and points toward streaming, an implementation choice; Q7 already traces AC2.

- [ ] AC1 — AC2's trace rests on Q7 alone, or C9.6 is cited only in a way that implies no implementation.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m9-delayed-notice-inside-the-minute
`p2-04-feature-03-generation.m9-delayed-notice-inside-the-minute` · Medium · p2-04-feature-03-generation review round 2, 2026-12-23 (finding 2)
**Feature 03: an order that ends inside AC12's 1-minute window**

AC12 decides at the 30-minute mark whether a delayed notice is due, and allows 1 minute to send it, but does not say what happens if the order ends by AC14/AC15 inside that minute; the exclusion covers only orders that ended before the mark.

- [ ] AC1 — AC12 states the outcome for an order that ends by AC14/AC15 within the minute after the 30-minute mark: no delayed notice after a 'could not be made' notice, and the page shows one state; traced.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Low

### f1.m3-ac17-frozen-stages
`p2-04-feature-03-generation.f1-retry-after-ended-order.m3-ac17-frozen-stages` · Low · p2-04-feature-03-generation.f1-retry-after-ended-order review round 1, 2026-12-23 (finding 3)
**Feature 03: does an ended order's page keep its stage list**

AC17 says the page shows "only that the order ended (AC16)"; AC16 adds "what was returned"; neither says whether the frozen stage list stays on the page.

- [ ] AC1 — AC16/AC17 state what an ended order's progress page shows, with one reading; any choice is the owner's (or owner-delegated).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### f1.m4-running-in-glossary
`p2-04-feature-03-generation.f1-retry-after-ended-order.m4-running-in-glossary` · Low · p2-04-feature-03-generation.f1-retry-after-ended-order review round 1, 2026-12-23 (finding 4)
**Feature 03: 'running' for orders and attempts in SPEC's Glossary**

"Running" (of an order) is defined only in feature-03, not in SPEC.md's Glossary; AC17 also uses it for an attempt, a sense not defined; F1 and F10 use "still running" too.

- [ ] AC1 — The term is defined once for orders and attempts, or AC17 avoids the undefined sense; a Glossary entry is recorded for `p2-15` (this card does not edit SPEC.md).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m7-ac1-ac3-trace-and-observable
`p2-04-feature-03-generation.m7-ac1-ac3-trace-and-observable` · Low · p2-04-feature-03-generation review round 1, 2026-12-23 (finding 8)
**Feature 03: AC1's m = 0 rule untraced; AC3's 'did not slow' unobservable**

AC1's "a book with m = 0 shows no images stage" is untraced and not an assumption; AC3's "did not stop or slow because the user left" has no measurable threshold.

- [ ] AC1 — AC1's m = 0 rule is traced or listed as an assumption; AC3's claim is stated so a tester can measure it (or removed).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m8-ended-order-path
`p2-04-feature-03-generation.m8-ended-order-path` · Low · p2-04-feature-03-generation review round 1, 2026-12-23 (finding 9)
**Feature 03: how the user reaches an ended order's progress page**

After a final failure the library holds nothing from the order (AC16), so AC3's "being made" entry is gone, yet the progress page "shows that the order ended" with no criterion saying how the user reaches it; no notice must link to it.

- [ ] AC1 — A criterion gives the user a path in the app (or in the notice) to an ended order's outcome; any choice is the owner's.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m10-no-delayed-notice-after-delivery
`p2-04-feature-03-generation.m10-no-delayed-notice-after-delivery` · Low · p2-04-feature-03-generation review round 2, 2026-12-23 (finding 3)
**Feature 03: no delayed notice for a book delivered before 30 minutes**

AC12 forbids a delayed notice only for an order refunded before minute 30; no criterion forbids one for a book delivered before minute 30.

- [ ] AC1 — A criterion says a book delivered before the 30-minute mark gets no delayed notice; traced (N4).
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

### m11-ac12-ac16-when-clause
`p2-04-feature-03-generation.m11-ac12-ac16-when-clause` · Low · p2-04-feature-03-generation review round 2, 2026-12-23 (finding 4)
**Feature 03: AC12 and AC16 lack a 'when' clause**

AC12 and AC16 have no 'when' clause, but the parent card's AC2 says every criterion is Given / when / then.

- [ ] AC1 — AC12 and AC16 are in Given / when / then form, with no change of meaning.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## p5-02-plan-f03-generation round 1, findings 4-9

Source: `board/*/p5-02-plan-f03-generation.md` §Review, round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high,
FAIL on Highs 1-2, fixed on the card), on `plans/feature-03-generation.md` and the cards `p6-f03-01` to `-16` at
`359e38e`. Copied word for word; not fixed by that card (`review-loop.md` §Follow-up cards). Finding 3 was applied by
that card for the coordinator.
Modules: `render`, `blob-store`, `app`, `images`, `validator`, `generation`, `book-model`, `library`
(`module-map.md`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | board/todo/p6-f03-05-render-screen-pdf.md:43 (AC5 "Given start-up"); p6-f03-12 AC5; p6-f03-02 AC5 | Only `images`' adapter gets wired: card 12 does it, and card 3 AC4 points there. No card wires `render`'s Typst adapter or `blob-store`'s local-folder adapter into the worker (map row `app`: "adapters chosen by configuration"). Card 05's start-up check has no declared entry point. Card 05 declares only `m/render` and has no ordering against 09 (`src/app`) or 03 (`package.json`). | Card 05's implementer hooks the start-up check or a PDF page-count library into `src/app` or `package.json`, outside its modules, while 09 or 03 holds them. Or card 16 finds a worker with neither `blob-store` nor `render` configured, and the fix lands in no card. |
| 5 | Medium | board/todo/p6-f03-03-placeholder-pictures.md:61 (Files to load) | `known-issues-f02.md` §Medium is tagged `images` (f02:9, :64), but card 03's Files to load leaves it out. The card's own note ("the three above") is wrong by the rule, which breaks planning-card AC5. | Card 03's implementer never loads the m9 text that AC1 cites, nor the rest of that section, which the rule assigns to `images`. |
| 6 | Medium | plans/feature-03-generation.md:68; board/todo/p6-f03-11-save-only-a-passing-book.md:40; p6-f03-07 AC3 | `validator.judge(content, parts?, costRef)` has no way to receive the pictures' stand-in marks. `validator` may not call `images` (map §Allowed calls), and book schema 1.1 has no `standIn` field. Card 11 still passes "each picture's `standIn` mark", and 07 AC3 depends on it. | 07 builds a judge that cannot tell a stand-in picture, or adds a parameter that 11 and the plan's "exact" interface do not name. The contract the cards build to drifts. |
| 7 | Medium | board/todo/p6-f03-02-first-version-in-library.md:35; plan :55, :61 | Card 02, `jobSpec.profile` and `createBook(userId, profile)` all depend on a `book-model` `Profile` type. Card 01's criteria do not create it, the map's `book-model` row does not list it, and Risk 12's map edits do not add it. | 02 has to add `Profile` to `book-model` (not its module; 01 is done by then) or define it inside `library`. f02-14 then builds `jobSpec.profile` against no shared type. |
| 8 | Low | plans/feature-03-generation.md:222 (Risk 15) | Risk 15 counts 5 factory collisions and says none is this plan's. Counting parent and child paths, `p0f-55-lean-review.m1-gathered` (module `projects/ebook-generator/specs`) also overlaps p5-02 itself, which still holds the feature file in review, and p5-03 to p5-09: 13 pairs in all. | p0f-55.m1 can be claimed while round-1 fixes to this card edit `feature-03-generation.md`. |
| 9 | Low | plans/feature-03-generation.md:51 | "Times are absolute" does not say which type (ISO string, Date or epoch ms). 08 AC2 and 12 AC4 assert "exactly the fields". | f02-13's fake events and 12's published events can differ in the type of `at`/`lateAt` and fail a strict equality. *Note 2026-12-30: settled by coordinator decision D2 (`p5-generation-interface-decisions`): policy times are `Date` objects (plan §Generation interface).* |

## p5-02-plan-f03-generation round 2, findings 3-7

Source: `board/*/p5-02-plan-f03-generation.md` §Review, round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high,
FAIL on Highs 1-2, split into `p5-02-plan-f03-generation.f1-image-count-per-chapter` and
`.f2-fence-decides-outcome`), on `67c4688`. Copied word for word; not fixed by that card.
Modules: `library`, `blob-store`, `generation`, `db`, `orders`, `catalog`
(`module-map.md`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | specs/features/feature-03-generation.md:116 (AC17 "nothing of it stays"); board/todo/p6-f03-02-first-version-in-library.md:40-41 (AC2 puts the file, AC3 "no file reference") | A save refused by the fence keeps its file. `blob-store.put` runs before the version commits, under a key never reused, and 02 AC3 only drops the reference. | Every save refused at the 24-hour mark leaves the user's full screen PDF in the blob folder after the refund. Nothing points to it, so account deletion (map rule 8) never finds it. A reviewer reading 02 against AC17's "nothing of it stays" fails 02. |
| 4 | Medium | board/todo/p6-f03-02-first-version-in-library.md:74 | The fence in `addVersion` now decides whether an order is delivered or refunded, yet 02 is still reviewed at Opus `high` with a Sonnet `medium` author. Card 12 is `xhigh` because its event decides a refund. The review-depth rule (HANDOFF 2026-12-28) asks `xhigh` for refund code. | Suppose 02's fence checks Postgres `now()` (the time the transaction started) instead of the time at commit. A save whose transaction starts before the mark then commits after it, which is the case finding 2 depends on, and a `high` review is less likely to catch it. |
| 5 | Medium | board/todo/p6-f03-08-attempt-policy-tests.md:41 (fixture "save still under way at 24 hours", injected clock); board/todo/p6-f03-16-every-order-ends-e2e.md:39 (injected or accelerated clock); plan :62 ("by the database clock") | The fence reads the database clock, but the fixtures that test it advance an injected app clock. No card says how a fixture reaches Postgres's clock or makes `endAt` past by it. | The test writer advances the app clock to 24 h while Postgres shows real time, so `addVersion` commits and the fixture fails against a correct fence. Or the implementer compares `notAfter` with the app clock, which contradicts the interface. |
| 6 | Low | board/todo/p6-f02-13-deadline-tests.md:34 | The Goal still says the suite is "written against module-map's interfaces", but the card now loads the plan's §Generation interface for exact payloads. | The test writer follows the Goal and uses the map rows, which have no payloads. That is the drift round-1 finding 3 meant to close. |
| 7 | Low | board/todo/p6-f02-14-deadlines-and-delay-notice.md (AC2; Files to load) | AC2 reads `imageCount` from `catalog.tier` (`p6-f02-06` AC2), but Files to load lists neither f02-06 nor the map's `catalog` row. | The implementer looks for `tier(id)`'s return shape in the code, or guesses the field name. |

**Status at the split** (2026-12-29): finding 4 is carried by `p5-02-plan-f03-generation.f2-fence-decides-outcome` AC4
(card 02 at Opus 5.5 `xhigh`, author Sonnet 5.5 `high`). Findings 3, 5, 6, 7 are open, for the fix cards' authors and the build
sessions.

## p5-02-plan-f03-generation.f1-image-count-per-chapter round 1, findings 2-4

Source: `board/*/p5-02-plan-f03-generation.f1-image-count-per-chapter.md` §Review, round 1 (2026-12-29, a fresh
`reviewer-plan`, Opus 5.5 high, FAIL on High 1, fixed in that card's round 1 fix), on `010ee65`. Copied word for word;
not fixed by that card, but for finding 4 (below).
Modules: `catalog`, `metering`, `images`, `validator`, `generation`
(`module-map.md`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | plans/feature-03-generation.md:186 (f05 m3 dropped: "picture and case books ... Course only here"); :214 (Risk 12, ₹4.24); against architecture/cost-model.md:76, :205-211 (course en C ₹4.41; budget formula), specs/features/known-issues-f05.md:41-47 (m3, Q11 vs N1) | Under (c) a 7-chapter Basic book makes 8 pictures, which leaves ₹10 − 8 × 0.658 − 0.50 = ₹4.24 for text. Basic course en, the slice's only type and the one Course type G6's ₹6.21 budget let through, costs ₹4.41 at peak. Risk 12 records ₹4.24, but nowhere says that course en now breaks N1 at peak (₹4.41 + ₹5.26 + ₹0.50 = ₹10.17). The plan still drops f05 m3 (Q11 vs N1) as being about picture and case books only, but the fix has brought that tension into Course. | ADR 0004's release bar is checked against G6's ₹6.21 and passes Basic English Course, while the real text budget for its mean book is ₹4.24, which that book misses. Nothing in the slice breaks, because pictures cost ₹0 locally and no paying tier opens (Risk 11). The plan stays buildable. The cost model needs the update, with the N1 breach stated. |
| 3 | Medium | plans/feature-03-generation.md:221 ("(c) keeps ... A5 (T never below the required places)"); :214 (Risk 12); against specs/features/feature-05-book-types.md:132-135 (AC22 "until the book holds T images in all ... and no more"), :248-250 (A5), specs/features/feature-06-images.md:59-61 (AC7 "holds T's number of images") | As written, (c) does not keep A5: with T = 5, a 7-chapter book has 8 required places, more than T. The fix changes what a book holds from T to m. Feature-05 AC22, A5 and feature-06 AC7 still say the book holds T. Only the card's Pre-flight gives the coordinator a note, and only for A5. Risk 12, the plan's list of edits for the coordinator, has nothing for AC22 or f06 AC7. | A later planner (`p5-03` validator, or feature 06's later plan) writes a check from f06 AC7 or AC22's "and no more": a Basic book holds the tier's 5 images. Every 7-chapter Basic book that card 10 makes, with 8 pictures, then fails that check. Within this slice, no card states that check today. |
| 4 | Low | board/review/p5-02-plan-f03-generation.f1-image-count-per-chapter.md, Pre-flight, known-issues paragraph | The Pre-flight cites "f05 m3 and m4" and describes m4 as T for types with no optional places. That entry is m9. m4 is `m4-n5-template-values`. | Someone closing or tracing the f05 entries follows m4 and lands on an unrelated entry about template values. |

**Status** (2026-12-29): finding 4 is fixed in that card's own Pre-flight (it now cites f05 m9). Finding 2's figures
are in plan Risk 12's cost-model item; findings 2 and 3 are open, for the coordinator (cost model; feature-05 AC22, A5
and feature-06 AC7) and for `p5-03`'s and feature 06's planners.

## p5-02-plan-f03-generation.f1-image-count-per-chapter round 2, findings 1-3

Source: `board/*/p5-02-plan-f03-generation.f1-image-count-per-chapter.md` §Review, round 2 (2026-12-29, a fresh
`reviewer-plan`, Opus 5.5 high, PASS), on `2648aa5`. Copied word for word; not fixed by that card.
Modules: `catalog`, `writer`
(`module-map.md`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | specs/features/feature-03-generation.md:200 (D7, "must cost at most ₹0.85 an image"); plans/feature-03-generation.md:226 (Risk 18 (e), "(₹23 − ₹16.14) ÷ 8"), :220 (Risk 12, "less once hosted lines and the fee count", no figure); against architecture/cost-model.md:171, :192 (fee 2.36% in the price formula), :115, :206 (render ₹0.50) | The ₹0.85 ceiling is worked out on C plus pictures only. Risk 12 says the true figure is lower once the fee and hosted lines count, but gives no number. D7, the row the owner bulk-reviews, gives ₹0.85 with no qualifier. Including the 2.36% fee (₹0.54 on ₹23), the ceiling that keeps Basic Hindi's worst-case book from losing money is (23 − 0.54 − 16.14) ÷ 8 ≈ ₹0.79. With the hosted render added it is ≈ ₹0.73. | `p4-09` picks a model at ₹0.84 a picture, which meets the stated condition. A 7-chapter Basic Hindi Course then costs 16.14 + 8 × 0.84 + 0.54 = ₹23.40 to make against the ₹23 price, so it loses money even locally, and ₹23.90 hosted. The owner approves D7 believing ₹0.85 is break-even. |
| 2 | Medium | board/review/p5-02-plan-f03-generation.f1-image-count-per-chapter.md:130 (Pre-flight AC2 row, "with K per type: listed for the coordinator"); :137 ("For the coordinator"); plans/feature-03-generation.md:220 (Risk 12); board/todo/p6-f02-06-catalog-quote.md:45 (K is per tier); against architecture/cost-model.md:77, :79, :86-88 (Basic case and picture books plan 8 units; Premium case 50 and picture 51) | K is a per-tier value in `catalog`, seeded from Course chapter counts. The Pre-flight says a per-type K is "listed for the coordinator". It is not: neither the coordinator paragraph nor Risk 12 contains it. | `p5-04` adds case and picture books on `writer` (plan Risk 6, Risk 14) and reuses 01 AC1's outline cap with Basic K = 7. The outline of an 8-case Basic case book is refused three times, every attempt fails, and the order is refunded. Outside this slice (Course only, Risk 5), so `p5-04`'s own planning may catch it. Nothing routes it there. |
| 3 | Low | board/review/p5-02-plan-f03-generation.f1-image-count-per-chapter.md:114 (Pre-flight, "Round 1 fix") | The fix is written as a prose line. It has no `Finding / Reproduced? / Change / Verified by` table (review-loop §What the author may fix), and no reproduction from before the fix is recorded. | A later reader cannot tell from the card whether High 1 was reproduced before it was changed. Round 2 found the fix only through the diff. |

**Status** (2026-12-29): open. The coordinator carries finding 1's corrected ceiling to `p4-09` and the cost model;
finding 2 is for `p5-04`'s planner (a chapter cap K per type in `catalog`, read by `writer`); finding 3 is a record gap
on a closed card.

## p5-02-plan-f03-generation.f2-fence-decides-outcome round 1, findings 2, 4-6

Source: `board/*/p5-02-plan-f03-generation.f2-fence-decides-outcome.md` §Review, round 1 (2026-12-29, a fresh
`reviewer-plan`, Opus 5.5 high, FAIL on High 1), on `1267b49`. Copied word for word.
Modules: `library`, `blob-store`, `generation`
(`module-map.md`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | board/todo/p6-f03-02-first-version-in-library.md:40-41 (AC2 `putFiles` before the transaction; AC3 "returns the version already kept and adds none", where the old text said "makes no second version or file"); plan:62 | This makes known-issues-f03 §p5-02 round 2, finding 3 (orphan file) worse. Before, only a refused save left a blob, and a repeat with the same `originRef` explicitly made no second file. Now `putFiles` runs before the lock on every run. So a step resumed after its transaction committed, and every duplicate run from a monitor retry (11 AC4, 08 AC4), each puts a fresh full set of files under new keys, and nothing refers to them. | A Mac sleep during the save step: the step reruns, puts a second screen PDF, then `addVersion` returns the kept version. The first PDF set stays in `library/` with no version pointing at it. Per finding 3, account deletion (map rule 8) never finds it. This now happens on ordinary resumes, not only at the 24-hour mark. |
| 4 | Medium | board/review/p5-02-plan-f03-generation.f2-fence-decides-outcome.md:153-157 (known-issues accounting) | The accounting says every other list was skipped because it "names only features and modules this card does not touch". But `specs/features/known-issues-f08.md` has a header that names `library` (02 and 15 are edited here), and `adr/known-issues-adr.md` §ADR 0005 round 1 is tagged `generation`. Both were skipped and neither is named. | No failure scenario identified. Their entries cover print files and image frame sizes, which the parent plan already accounted for, and none bears on the job's end. |
| 5 | Low | plans/feature-03-generation.md:56 vs board/todo/p6-f03-12-attempts-to-the-callers-policy.md:41 | The plan says `stop` answers `succeeded` or `ended`. 12 AC3 states only `succeeded`. | The account-closure caller (p5-07) builds against 12 and has no case for `ended`. |
| 6 | Low | plans/feature-03-generation.md:220, :211 | Line 220 has a stray backtick (``` ``library.putFiles` ```) that breaks the code spans in the Risk 12 cell. Risk 3 calls the pick (b), feature-03 D6 calls it (d), and Risk 3's decision column says "(b), in feature-03 D6". | The coordinator copying the map rows gets broken markdown, and the SIGN-OFF entry may record the wrong letter. |

**Status** (2026-12-29, that card's round 1 fix): finding 2's regression is gone with `putFiles` (plan Risk 3 (g):
`addVersion` is again the map's, and a repeat checks for a kept version before any put); the orphan of a refused or
concurrent duplicate save (§p5-02-plan-f03-generation round 2, finding 3) stays open. Finding 4 is corrected in that
card's Pre-flight. Findings 5 and 6 are fixed (12 AC3 names every `stop` answer; Risk 12's backtick; Risk 3 names
its pick (g) as D6's (d)).

## p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5

Source: `board/*/p5-02-plan-f03-generation.f2-fence-decides-outcome.md` §Review, round 2 (2026-12-29, a fresh
`reviewer-plan`, Opus 5.5 high, PASS), on `4c1f5f0`. Copied word for word; not fixed by that card.
Modules: `generation`, `library`, `jobs`
(`module-map.md`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | plans/feature-03-generation.md:212 (Risk 3 (g): "The only clock is the timer's (a pg-boss delayed entry, ≤ one 2 s poll after `endAt`)"); board/todo/p6-f03-12-attempts-to-the-callers-policy.md:40, :43 (AC2 timers "delayed entries, ADR 0002 §Queues"; AC5 defines only `generation.attempts` and `generation.events`); board/todo/p6-f03-08-attempt-policy-tests.md:41 ("a save step resumed past the mark: the kept version or `sealed`, as the end recorded"); specs/features/feature-03-generation.md:115-117 (AC17), :200 (D6 (a) rejected) | The fix removed every clock from the save path, so the mark is now the moment the `endAt` handler runs, not `endAt` itself. Nothing makes the "≤ one 2 s poll" bound true. No card names the timer's queue. 12 AC5 allows only two queues, and `generation.attempts` has 2 workers held by attempts for up to 3,600 s. After a restart, the resumed save step and the timer race. A save kept after `endAt` but before the handler runs is delivered. That is D6's rejected option (a) again, whose own reason was that it breaks AC15 ("at that moment"), Q9 (owner-kept) and N4. 08 AC3's "resumed past the mark … as the end recorded" gives no expected outcome when the save runs first. | Two orders hold both `generation.attempts` workers at hour 24. Order J's `endAt` entry sits on that queue. J's attempt 4 passes and is kept at 24h+20min, then the timer's `seal` answers `kept`: delivered 20 minutes after AC15 required a refund. Or the owner's Mac wakes after the mark (ADR 0002 P3) and the resumed `addVersion` beats the timer: delivered, where the round-0 design refused it. Each order still ends one way, so no money is lost. *Note 2026-12-30: coordinator decision D5 (`p5-generation-interface-decisions`) gives the timers a third queue, `generation.timers`, which no attempt occupies; `p6-f03-12` AC2 and AC5 now name it (map row `generation`).* |
| 2 | Medium | board/todo/p6-f03-08-attempt-policy-tests.md:41 (AC3 fixtures "kept just before the `endAt` timer's seal" / "the seal first"); board/todo/p6-f03-02-first-version-in-library.md:41 (AC3 "under the book's row lock it answers `kept` … or records the seal") | The design is only correct if `seal` and `addVersion`'s locked step read the versions or seals in a statement **after** the lock is granted (READ COMMITTED, fresh snapshot). No criterion says so. 08's fixtures put the save and the seal one after the other and never overlap them, so the one interleaving that decides the outcome is untested: `seal` blocked on the book lock while `addVersion`'s locked step commits. | An implementer writes `seal` as one `SELECT … FROM library_books b LEFT JOIN library_versions v … FOR UPDATE OF b`. After the lock wait, Postgres re-checks only the locked book row, and the join still reads the old snapshot. `seal` misses the version that just committed, records `sealed` and publishes `JobEnded`. The refund runs, `dropUnmade` answers `has-version` (15 AC3 alerts), and the book stays in My Library: both outcomes. Every 08 test passes. |
| 3 | Medium | board/todo/p6-f03-11-save-only-a-passing-book.md:41 (AC3: success under the job's lock, no seal); board/todo/p6-f03-12-attempts-to-the-callers-policy.md:40-41 (AC2 next attempt "while the job runs"; AC3 `kept` records success, no seal); plans/feature-03-generation.md:63 (`seal` "answers `kept` … or records the seal") | Introduced by the fix. A version and the job's success are now two transactions, and success, on either path, records no seal. So a version can sit kept while the job still runs and the attempt is recorded failed, and a later attempt's `addVersion` (new `originRef`) is never refused. Under round 0, save and success were one transaction. | Attempt 2's `addVersion` keeps v1, then its success step fails on every crash retry (a DB blip), and `giveUp` records attempt 2 failed. Attempt 3 starts, makes a whole second book (AI spend against N1's ₹10 again) and keeps v2. Either 3's success or the end's `seal` (`kept`, which version?) announces one of them. The user's book shows a version 2 no one ordered. |
| 4 | Low | plans/feature-03-generation.md:221 (Risk 12: "`seal(bookId, originKey)`", "`\| {refused: 'sealed'}`") vs :63, :62 and 02 AC3 (`seal(bookId, jobId)`, "answers `sealed`") | The map text the coordinator is told to copy word for word does not match the plan row or card 02 (argument name and return shape). | Card 02's code reviewer checks against a map row whose signature and refusal shape differ from the card's AC3, and one of the two gets reworked. |
| 5 | Low | architecture/module-map.md:51 (`generation` row: "`stop(JobId)` (… `JobEnded` follows)") vs plans/feature-03-generation.md:56; Risk 12 (:221) lists `status` and event payloads but not `stop` | Under (g), `stop` can now answer `succeeded` and publish `JobSucceeded`, but Risk 12 does not ask for the map's `stop` text to change. 12 loads that row. | p5-07's account-closure planner builds from the map and waits for a `JobEnded` after `stop` that never comes for a job whose version was kept. |

**Status** (2026-12-29): open. Findings 1-3 decide whether an order can end two ways or late, so `p6-f03-02`, `-08`,
`-11`, `-12` (and `-16` for finding 1) load this section: their author and reviewer settle finding 2 (`seal` and
`addVersion`'s locked step read versions and seals in a statement after the lock is granted) and finding 1 (the queue
the `endAt` timer runs on, and its bound against AC15 and owner-kept Q9). Findings 4-5 are map text, for the
coordinator (plan Risk 12). For the orchestrator, per the reviewer: if the owner reads Q9 strictly, finding 1 is a High.
