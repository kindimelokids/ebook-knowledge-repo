# Known issues — feature 05, book types

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 11 open `p2-06-feature-05-book-types.…` follow-up cards, under
> `factory/standards/review-loop.md` §Follow-up cards. One entry per card: its id, severity, source, title, Goal and
> acceptance criteria, copied word for word. "This card" in a criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 05
2. [Medium](#medium) — 5 entries; each can change a criterion of `feature-05-book-types.md`, two touch cost and images
3. [Low](#low) — 6 entries; traces, terms, table columns, card records
4. [p5-04-plan-f05-book-types round 1, findings 3-10](#p5-04-plan-f05-book-types-round-1-findings-3-10) — `catalog`, `metering`, `writer`, `generation`, `admin`, `orders`, `book-model`, `layout`, `render`: C quoted as a floor, the free bias runs on no card, card 08's Course test against its AC5, two Course-only image-count texts, the heading set with no ordering; Lows: a test suite on the generation row, f08 m1 unaccounted, the render line left out of the make cost
5. [p5-04-plan-f05-book-types round 2, findings 2-5](#p5-04-plan-f05-book-types-round-2-findings-2-5) — `generation`, `app`, `orders`, `catalog`, `billing`, `ai-text`: known-issues-f04 §4 unaccounted, the pay-again path and books with no quote unrouted, card 11's earlier groups, its tests against DoD; Low: the topic check spent on an off-sale type
6. [p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth round 1, findings 1-2](#p5-04-plan-f05-book-typesf1-off-sale-card-payment-depth-round-1-findings-1-2) — `orders`, `billing`, `catalog`: the Phase-table preamble still says no payment code and Sonnet `medium`; card 11 cites a parallel card's AC5 and pins its `todo/` path
7. [p2-q4-practice-mix-by-type: changes other files need](#p2-q4-practice-mix-by-type-changes-other-files-need) — `validator`, `ai-text`, `writer`, `generation`, `layout`, `admin`, `orders`, `edits`, `book-model`, `render`: feature-05's practice rules (D13 to D19) that SPEC, GLOSSARY, feature-02, -03, -04 and -07 do not yet carry
8. [p6-f05-07-lay-out-picture-book round 1, finding 5](#p6-f05-07-lay-out-picture-book-round-1-finding-5) — `layout`, `render`, the picture theme's STYLE.md: a story page's text over 4 lines is clipped and reported, not run on

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 05, beside
  [feature-05-book-types.md](feature-05-book-types.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card or a spec edit the planning card makes, citing its
  card id; one that no longer applies is dropped with a line why, on the planning card. No card is filed per entry.
  The rule, and who grades a spec edit: `factory/standards/review-loop.md` §Follow-up cards.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F01-F06.md](../ANSWERS-F01-F06.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.

## Medium

### m1-picture-extras-per-book
`p2-06-feature-05-book-types.m1-picture-extras-per-book` · Medium · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 3, Medium)
**Feature 05: picture-book extras per book vs feature-04 AC8**

AC17 and AC19 put a picture book's extras once per book, but feature-04 AC8 checks extras in every chapter, and feature-02 AC6/AC7 offer extras "after each chapter" to picture books too; the handoff names neither file.

- [ ] AC1 — The conflict with feature-04 AC8 and feature-02 AC6/AC7 is resolved: feature-05 states how the per-chapter check applies to a picture book, and the change each sibling file and SPEC F2/R2 needs is recorded for `p2-15`. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m2-page-size-bleed-files
`p2-06-feature-05-book-types.m2-page-size-bleed-files` · Medium · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 4, Medium)
**Feature 05: page size vs bleed, wrap cover and fixed EPUB**

AC24 gives "any of its PDFs" exactly the type's page size, but feature-08 AC18 adds 0.125 in bleed to a print interior with art to the edge, the wrap cover is a PDF sized by its spine, and a fixed-layout EPUB has no page size in inches.

- [ ] AC1 — AC24 names the trim size per file: screen PDF, print interior (trim plus feature-08 AC18's bleed where art reaches the edge), the wrap cover excluded (feature-08 AC19), and what a fixed-layout EPUB keeps (the page shape). Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m3-required-images-vs-n1
`p2-06-feature-05-book-types.m3-required-images-vs-n1` · Medium · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 5, Medium)
**Feature 05: required images per page vs N1's Basic cost**

Q11 makes every picture-book page and every case photo a required image in every tier, so a 50-page Basic picture or case book needs about 40 to 45 images, while N1 caps a Basic book at ₹10 including images; the handoff does not tell `p2-15` or the owner.

- [ ] AC1 — The tension between Q11 and N1 / C8 is stated in feature-05 and recorded for `p2-15` (and Phase 4's cost model), with the owner asked (or owner-delegated) whether Basic picture and case books are exempt, priced apart, or left to Phase 4's measurement. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m8-overflow-continuation-page
`p2-06-feature-05-book-types.m8-overflow-continuation-page` · Medium · review of p2-06-feature-05-book-types round 2, 2026-12-23 (finding 1, Medium)
**Feature 05: a saved overflow's continuation page vs AC12, AC15, AC21**

AC30/D3 let a user's edit saved past its warning run a case over two pages or continue a picture-book page onto the next page, but the preamble applies AC12 (one page per case), AC15 (a picture on every content page) and AC21 (every required place filled) to every version, the user's edits included; whether a continuation page needs a picture is unstated.

- [ ] AC1 — feature-05 states which criteria a continuation page made by AC30 is exempt from, and whether it is a content page needing a picture (a free text edit cannot make an AI image). Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m9-tier-count-fixed-place-types
`p2-06-feature-05-book-types.m9-tier-count-fixed-place-types` · Medium · review of p2-06-feature-05-book-types round 2, 2026-12-23 (finding 2, Medium)
**Feature 05: tier image count for types with no optional places**

A5 bounds the tier's count T by required + optional places, but case books and picture books have no optional places, so T would have to equal a required count that changes with N and the number of cases and is the same in every tier; the handoff passes on only the lower bound.

- [ ] AC1 — feature-05 says how the tier's image count applies to case books and picture books (with the owner, or owner-delegated, where it is a choice), and the rule is recorded for `p2-15` and Phase 4 alongside feature-06 AC7. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

## Low

### m4-n5-template-values
`p2-06-feature-05-book-types.m4-n5-template-values` · Low · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 6, Low)
**Feature 05: AC9 checks N5 only book against book**

AC9 compares two books with each other, never with the template's values, and N5's reflowing-EPUB half is not pointed to feature-04 AC14.

- [ ] AC1 — AC9 compares pages with the template's values and points to feature-04 AC14 for N5, the reflowing-EPUB half included. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m5-research-trace-wording
`p2-06-feature-05-book-types.m5-research-trace-wording` · Low · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 7, Low)
**Feature 05: traces that lean on research beyond its safe form**

AC6 cites C5.7 for "3 or 4 short paragraphs" though C5.7's safe form says four; D5 cites C4.2 for 8.5×8.5 in picture books though C4.2 names colouring and art activity books; AC8 cites C5.5 without "(not followed)".

- [ ] AC1 — Each trace cites research only in its safe form and marks where the choice (D1, D5, Q9) is the real source. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m6-subtitle-content-page
`p2-06-feature-05-book-types.m6-subtitle-content-page` · Low · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 8, Low)
**Feature 05: subtitle, 'content page' and picture-book answer key**

AC5 always requires a subtitle while AC4 says "when there is one"; a picture book's "content page" is undefined (title, copyright, "Let's talk and play", answer-key pages?); AC20 groups answers under each chapter's title, which does not fit a picture book's single set of extras.

- [ ] AC1 — AC5 shows the subtitle only when there is one; "content page" is defined in Terms; AC20 says how a picture book's answer key is grouped. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m7-open-questions-columns
`p2-06-feature-05-book-types.m7-open-questions-columns` · Low · review of p2-06-feature-05-book-types round 1, 2026-12-23 (finding 9, Low)
**Feature 05: Open questions table columns**

The Open questions table drops the template's "Asked of Amit on <date>" column and puts the date inside each answer.

- [ ] AC1 — The table has the template's columns, each date in its own column. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m10-card-line-count
`p2-06-feature-05-book-types.m10-card-line-count` · Low · review of p2-06-feature-05-book-types round 2, 2026-12-23 (finding 3, Low)
**Feature 05: card records 274 lines, file has 281**

The card's What changed table gives the file as 274 lines; after the round-1 fixes it is 281.

- [ ] AC1 — The card's record matches the file's line count. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

### m11-d3-date
`p2-06-feature-05-book-types.m11-d3-date` · Low · review of p2-06-feature-05-book-types round 2, 2026-12-23 (finding 4, Low)
**Feature 05: D3's delegation date**

D3 was re-chosen in the round-1 fix on 2026-12-23 but carries "owner-delegated 2026-12-22".

- [ ] AC1 — D3's label carries the date it was chosen, and the trace rows match. Any choice with more than one real answer goes to the owner (spec-interview), or is recorded as "owner-delegated" if delegated.
- [ ] AC2 — Any owner answer, and any change another feature file or SPEC.md needs, is recorded on this card for `p2-15`.

## p5-04-plan-f05-book-types round 1, findings 3-10

Source: `board/*/p5-04-plan-f05-book-types.md` §Review, round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high,
FAIL on High 1, fixed on the card), on `plans/feature-05-book-types.md` and the cards `p6-f05-01` to `-10`. Copied word
for word; not fixed by that card. Line numbers are of the round-1 text.
Modules: `catalog`, `metering`, `writer`, `generation`, `admin`, `orders`, `book-model`, `layout`, `render`
(`module-map.md`; finding 3 `catalog`, `metering`; 4 `writer`, `generation`; 5 and 8 `generation`; 6 `catalog`, `admin`;
7 `orders`, `book-model`; 9 `layout`, `render`; 10 `catalog`, `render`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | plans/feature-05-book-types.md:202 ("C is `UNVERIFIED` (a floor beyond +25%)") | Risk 4 quotes cost-model §3's C as a floor beyond +25% writer bias. `known-issues-architecture.md` §4 finding 1 (skipped under step 3, though its header says "Read before quoting §3's C column") shows that floor is unsupported, because I5 does not rise steadily with bias. | Someone picking an image price from the ₹0.46-0.48 Basic picture break-even can still lose money once C is higher at the measured +74% bias. "Loses at every listed price" still holds, even at C = 0. |
| 4 | Medium | plans/feature-05-book-types.md:200 (Risk 2) | The free `fit_bias.py` runs are to happen "before 09", but no card carries them and 09 depends on nothing that does. HANDOFF:70 lists them as "Owner, not blocking". The fix Risk 2 names if they miss (ADR 0004 B3 length control) lands in `writer`, built by `p6-f03-01` and card 03 phases earlier, so "before 09" is too late for the runs to change any card. 09 AC4 passes either way ("lands ... or fails the attempt"). | The runs happen after 03 closes and show the loop missing at +50% or +75%. Every real DeepSeek how-to order (measured +74%) then fails its fit and is refunded. 08, 09 and 10 all pass on fakes, so nothing on the board shows it. |
| 5 | Medium | board/todo/p6-f05-08-type-attempt-tests.md AC1 vs AC5 | AC1 asks for "a 7-chapter Basic Course 8 (unchanged, f03-10)", which passes on `p6-f03-10`'s code as soon as it is written. AC5 says every test in the suite fails. | The test-writer cannot meet both: either the Course check is dropped or AC5 is false. Review fails the card on a contradiction the plan wrote in. |
| 6 | Medium | plans/feature-05-book-types.md:207 (Risk 9) | The coordinator list leaves out two open cards that state the Course-only rule as every book's rule: `p6-f02-06` AC2 ("a book of at most K chapters gets max(T, 1 + chapters) pictures") and `p6-f11-03` AC5, where the admin's image-count field says exactly that. | The admin page tells the admin that a picture book gets max(T, 1 + chapters) pictures. The admin sets T and prices on that reading, while a 50-page picture book makes about 46 pictures. |
| 7 | Medium | plans/feature-05-book-types.md:205 (Risk 7); board/todo/p6-f02-14-deadlines-and-delay-notice.md AC2 | Every case book needs `profile.caseHeadingSet` (book-schema.json:198 requires it for a case book). It depends on a line that is not yet on `p6-f02-14`, and that card has no ordering against this plan. | `p6-f02-14` is claimed and closed before the coordinator adds the line. `jobSpec.profile` then has no heading set, `book-model.validate` refuses every case book, each order is refunded, and 10 AC2 fails. A new `orders` card is needed after the fact. |
| 8 | Low | plans/feature-05-book-types.md:72 | The exclusivity map lists `f03-08` on `m/generation`; its module is `ebook-app/tests/f03-generation`. | A coordinator re-pointing `generation` dependencies under Risk 8 treats a test suite as a `generation` card. |
| 9 | Low | plans/feature-05-book-types.md:144 vs board/todo/p6-f05-02-shared-front-pages.md (Files to load) | The accounting marks `known-issues-f08.md` as skipped, yet card 02 loads its m1 and Risk 9 cites "f08 m1 AC2". The entry used is not accounted for. | The f08 planner cannot tell from this plan whether m1 is settled (G8) or still open. |
| 10 | Low | plans/feature-05-book-types.md:202 | Risk 4's make cost leaves out the hosted render line (Typst ₹0.12-0.18, cost-model :115), which `p4-09`'s Course condition counts. | Break-even per picture is slightly too high, and the figures do not match `p4-09`'s formula when the coordinator copies them. |

## p5-04-plan-f05-book-types round 2, findings 2-5

Source: `board/*/p5-04-plan-f05-book-types.md` §Review, round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high,
FAIL on High 1, split to `p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth`), on the round-1 fix (`88100726`).
Copied word for word; not fixed by that card. Line numbers are of the round-1-fix text.
Modules: `generation`, `app`, `orders`, `catalog`, `billing`, `ai-text`
(`module-map.md`; finding 2 `generation`, `app`, `orders`; 3 `orders`, `billing`, `catalog`, `app`; 4 `orders`, `catalog`;
5 `ai-text`, `orders`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | plans/feature-05-book-types.md:153 ("known-issues-f04 … skipped … no section tagged"); board/todo/p6-f05-11-case-and-picture-off-sale.md Files to load (note "The f01, f04 and f11 sections tagged `app` or `orders` belong to cards this one follows") | `known-issues-f04.md` §4 (`p5-03` round 1, findings 4-13; it landed at `cbb612e`, 16 s before the fix commit) is tagged `app`, `generation` and `orders`. The plan schedules all three: `generation` since round 1, `app` and `orders` from card 11. Its row still says "no section tagged", and none of the ten entries is accounted for. Card 11 also leaves out, by its own reading rather than the rule, the f01 §4/§5/§7, f04 §4, f11 §4 and f03 sections tagged `catalog`/`orders`/`app`, and arch §3-§4. The rule selects by module, not by "cards this one follows". | No failure scenario identified for the f05 code. The nearest is f04 §4 f6 (`freeChecks`' 4th argument `ctx` against `costRef`), which card 09's attempt passes through. Even so, step 4 is unmet for 10 entries, and a checker re-running step 3 finds a section the plan says does not exist. |
| 3 | Medium | board/todo/p6-f05-11-case-and-picture-off-sale.md AC3 ("the routes behind `p6-f02-09` and `p6-f02-11`"); plans/feature-05-book-types.md:223 (Risk 9) | The refusal is required at two named routes only. `p6-f09-10` AC2 (upstream of 11) adds "pay again while pending, each a new provider order of the held quote". No criterion of 11 names that path. The later ways to a book without a quote, the admin's free books (f11 AC19, later) and the free sign-up credits, are not routed in Risk 9 to honour `typeForSale`. | The owner turns picture books off while a user's payment is pending. The user taps "pay again" on the pending page. If `p6-f09-10` built that as its own route, a new provider order starts and its capture is accepted. 11's tests, which call only the two named routes, pass. Later, a credits order of a case book is accepted with no check at all. |
| 4 | Medium | board/todo/p6-f05-11-case-and-picture-off-sale.md AC5 | (a) AC5 calls `p6-f09-11`, `p6-f11-10` and `p6-f04-13` "earlier groups", but none of them is upstream of 11. All three are parallel to it (dependency closure over the 109 open cards), so "passes unchanged when this card ends" cannot be checked. (b) The reason given, "`p6-f03-10` writes Course only", is about attempts. It does not cover `p6-f02-03` (quote) or `-04` (pay), whose fixtures may use any type, because the price does not depend on type. (c) "Left unedited, coordinator told" conflicts with DoD §Code's "Full test suite passes locally". | `p6-f02-03`'s test writer picks a reference / case book for AC2's fixture. After 11 that test fails with `type-not-for-sale`. AC5 says leave it and DoD says the suite must pass, so 11 cannot close under either rule. |
| 5 | Low | board/todo/p6-f05-11-case-and-picture-off-sale.md AC2 | The card does not say whether the topic check runs before an off-sale type is refused. `p6-f02-09` AC2 shows the summary only after the topic check, so going on to the summary of an off-sale draft still spends one `ai-text` call. | Each attempt to price a case book costs a topic-check AI call for a book that cannot be bought (₹0 locally, real at launch). |

## p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth round 1, findings 1-2

Source: `board/*/p5-04-plan-f05-book-types.f1-off-sale-card-payment-depth.md` §Review, round 1 (2026-12-29, a fresh
`reviewer-plan`, Opus 5.5 high, PASS), on `cb7b6aa4`. Copied word for word; not fixed by that card.
Modules: `orders`, `billing`, `catalog`
(`module-map.md`; both findings are about card `p6-f05-11`: its grade as payment code and its `PaymentConfirmed` rule).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/plans/feature-05-book-types.md:27-29 ("`reviewer-code` at Opus 5.5 `high` (no payment, refund or deletion code here); authors Sonnet 5.5 `medium`, `high` for page fit (08, 09)") vs :36 (row 11 "implementer (high) \| xhigh (payment code …)") | The fix regraded row 11 but left the Phase-table preamble unchanged. That preamble still says the plan has no payment code and that authors run at Sonnet `medium`. The plan now contradicts itself on the exact point the High was about. | A coordinator or next planner reads the preamble as the plan's grading rule ("no payment … code here") and takes row 11's `xhigh` for a typo, or copies the preamble into a later plan. Card 11's own §Review (line 106) is correct and is what governs the claim, so the fix still holds. This will confuse the next session but breaks nothing. |
| 2 | Low | projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md:58-59 ("… refund-owed (`p6-f09-11` AC5) …"), :85 (Files to load `board/todo/p6-f09-11-pay-and-refund-e2e.md`) | `p6-f09-11` is not in card 11's transitive depends_on (closure walked: 70 cards, f09-11 absent; it hangs off f09-10). It runs in parallel with card 11. AC3 cites it only as the source of the rule, and the test itself is defined without it. But the Files-to-load path pins `board/todo/`, while every other upstream card is cited at `board/done/`. This is the same class as known-issues-f05 §5 finding 4(a). | When card 11 is claimed, f09-11 may already be in `in-progress/`, `review/` or `done/`, and the path fails to resolve. An `xhigh` reviewer could also read "always ends delivered, refunded or refund-owed (f09-11 AC5)" as asking for f09-11's end-of-run count, which card 11 cannot run. That costs one round of dispute. It is not a money-loss path. |

## p2-q4-practice-mix-by-type: changes other files need

Source: `p2-q4-practice-mix-by-type` (2026-12-31; round 1 fix the same day), which rewrote feature-05 AC19 and AC20 and
added [feature-05-practice.md](feature-05-practice.md) (AC32 to AC41, D13 to D19). Its modules held no other feature
file, so the changes below are recorded here for the planners and for each file's next spec edit; the full table is
feature-05-practice.md §Changes other files need. Not review findings; no severity, except the sizing card (round 1
finding 7, Medium), folded here by the coordinator's exception to rule 6 (2026-12-31).
Modules: `validator`, `ai-text`, `writer`, `generation`, `layout`, `admin`, `orders`, `edits`, `book-model`, `render`
(`module-map.md`; bullets 1-4 `validator`, 4 also `ai-text`; 5 `admin`; 6 `writer`, `generation`; 7 `orders`; 8 `edits`;
9 `writer`, `layout`, `generation`; 10 `book-model`; 11 `writer`, `layout`, `render`, `orders`).

1. feature-04 AC8 defers to "the number its type's template sets (feature-05)", so its words need no new number; its
   check needs s (from N and c), the exam formats with their marks, and AC37's exactly 1 worksheet a chapter when
   ordered, 0 when not.
2. feature-04 AC9 is to check AC36's worked examples and their five parts, and AC39's dropped layout text.
3. feature-04 AC10 is to check an answer for each new format: an assertion-reason item has exactly one of its four
   letters marked; a short- or long-answer item a model answer that is not empty; a numerical a number (with its unit
   if any) set out in AC36's five parts; a case-based item an answer to each of its questions; a worksheet task an
   answer. feature-04 AC16a's judge is to read assertion-reason, short-answer, numerical, case-based and long-answer
   items as it reads MCQs, QnA and worksheet tasks.
4. feature-04-book-wide AC34's solver is to compute each worked example's and numerical's Substitution (AC36).
5. feature-02-order-curriculum AC41's syllabus list is to record its board's exam formats, of feature-05-practice's six,
   each with its marks (short answer at one or two values), citing a source, the board's sample paper first.
6. feature-03's writer is to be given s, the exam formats with marks and AC36's five parts.
7. SPEC.md F2 step 2 alone still states D4's numbers; it is to point to feature-05 AC19. feature-02 AC6 gives no
   numbers, and its "worksheets after each chapter" stands (D19). ANSWERS-F01-F06.md's D4 row is to record D4 as
   superseded 2026-12-31 by D13 to D19 for course, case and how-to books, kept for the picture book.
8. feature-07, R47 and GLOSSARY "Part": a curriculum book's exam formats are its QnA part; GLOSSARY is to gain
   feature-05-practice.md's terms.
9. **Sizing card the planner needs (round 1 finding 7, Medium).** Before the writer cards, measure whether a small
   curriculum book fits N to N+2 (feature-05 AC27) with AC32 to AC37's practice and AC36's worked examples: N = 24,
   c = 7 (s = 3), each chapter 5 MCQs (2 assertion-reason), 3 short answers, 2 numericals, 1 case-based, 1 long answer,
   a worksheet, and a worked example in every formula section. Concrete failure if skipped: the book overruns N+2,
   fails AC27, and the order is refunded, with nothing on the board to see it before launch. If it does not fit, the
   floors (D13) or feature-02 D9's page figures change, by a spec edit with the owner.
10. The book schema and `book-model` (`p2-q4-practice-mix-by-type.f1-book-schema-practice`, 2026-12-31): the schema
   fixes `mcqs` at 5 and `qna` at 3 (architecture and the built copy) and has no field for the exam formats, their
   marks, a case passage, a worked example's five parts, AC37's matching and graph tasks or a task's answer, nor for a
   curriculum book's formats in `Profile`. The full need is feature-05-practice.md §Changes other files need's
   book-schema row; it is a book-schema version bump through the architecture card `p4-book-schema-practice-fields`,
   which the `book-model` planning card follows (its built copy, and the upgrade if the bump is major).
11. After that bump: `writer`'s strict schemas ask for each book's counts and exam-format items, `howToSchema` keeps a
   step's worked example, `prompts/shared.ts` stops saying "exactly 5" MCQs and "exactly 3" QnA, and the case and
   how-to planners' sizing constants (case-plan.ts:10, howto-plan.ts:12, :24) follow the new counts; `layout`'s `Extra`,
   `Section` and `WorksheetItem`, and `render`, give each exam format, its marks, AC36's parts and AC37's task kinds a
   place, and its `answer-key` page every AC38 answer (worksheet tasks', each new format's, a numerical's five parts);
   `orders`' `profileOf` fills the new `Profile` fields (round 1 findings 1, 4, 5, folded 2026-12-31).

## p6-f05-07-lay-out-picture-book round 1, finding 5

Folded 2027-01-02 by `p6-f05-07-lay-out-picture-book` (coordinator exception to rule 6, 2027-01-02). The finding, verbatim:

> | 5 | Medium | `design/book-themes/picture-book/STYLE.md` §Story page | STYLE.md says text over 4 lines "continues onto the next page". The code clips it and reports it (card AC2, ADR 0003 D5). | Two texts disagree (class 8). The next session reading STYLE.md expects the book to run on. The code is right; STYLE.md or a known-issues entry needs aligning. |

Resolution: STYLE.md §Story page's "continues onto the next page" is superseded by `p6-f05-07` AC2 and ADR 0003 Decision 5. A story
page's text taller than its 4-line box is clipped to the box and listed in `overflows` as `body.parts[p].pages[q]`, and generation
rewrites that page (`p6-f05-09`); the page count never changes for it. The design file is not edited (an approved design); read it with
this entry.
