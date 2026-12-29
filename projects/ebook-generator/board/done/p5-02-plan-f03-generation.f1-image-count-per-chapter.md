---
id: p5-02-plan-f03-generation.f1-image-count-per-chapter
title: "A book's image count covers its required places: the cover and every chapter opener"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/specs/features/feature-03-generation.md, projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/plans/feature-02-order.md, projects/ebook-generator/board/todo/p6-f02-06-catalog-quote.md, projects/ebook-generator/board/todo/p6-f02-14-deadlines-and-delay-notice.md, projects/ebook-generator/board/todo/p6-f03-01-write-course-book.md, projects/ebook-generator/board/todo/p6-f03-10-attempt-makes-book.md, projects/ebook-generator/board/todo/p6-f03-13-progress-page.md, projects/ebook-generator/board/todo/p6-f03-16-every-order-ends-e2e.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p5-02-plan-f03-generation
depth: 1
source: review of p5-02-plan-f03-generation round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-29T06:42:25+0530
branch: 
review_round: 2
review_lines: 1
---

# p5-02-plan-f03-generation.f1-image-count-per-chapter — fix surviving finding: image-count-per-chapter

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

Paste the reviewer's row and its concrete failure from `p5-02-plan-f03-generation`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

````
| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p6-f02-06-catalog-quote.md:45 (AC2); plans/feature-03-generation.md:55, :226 (Risk 18); board/todo/p6-f03-10-attempt-makes-book.md:39 (AC1); board/todo/p6-f03-16-every-order-ends-e2e.md:40 (AC2); against specs/features/feature-05-book-types.md:130-134 (AC21, AC22, owner Q11), :248 (A5), architecture/book-schema.md:62, :100 (`openerImage` required) | The fix sets each tier's total image count to Basic 5 and Premium 10. A Course book needs at least 1 + its chapter count: feature-05 AC21 and owner-kept Q11 make the cover and every chapter-opener image required, and schema 1.1 requires `openerImage`. A5 says no tier's count may be lower than that. No card limits the outline's chapter count: 01 AC1 allows "as many chapters as the outline". Risk 18 rejects "one per chapter" because of G6's one price per tier, but never weighs Q11 or A5. Owner-kept Q11 outranks the delegated Premium 10. Cost-model OQ2 also calls Basic's 5 only "a planning figure; feature 06 and `p4-09` decide the product's count". | Take a Basic Course order whose outline has 7 chapters, the mean in `p4-08`'s Basic books (58 chapters over 8 books). It needs 8 required images but gets 5. Either card 10 makes 5 pictures, `book-model.validate` refuses content with chapters missing `openerImage` (01 AC1, 06 AC1), and 06 AC4 fails each image place that has no picture. Every attempt then fails the same way and the order is refunded. Or the implementer makes 8 pictures, which breaks 10 AC1, 13's "k of m" and 16 AC2's "5 pictures". A Premium Course book with 10 or more chapters fails every time. 16 AC2's real 24-page DeepSeek run fails whenever the outline has 5 or more chapters. |
````

## Reproduction

```sh
cd knowledge-repo   # any checkout of master after the split commit
grep -n 'AC21\|AC22\|A5 \|^| Q11' projects/ebook-generator/specs/features/feature-05-book-types.md
grep -n 'openerImage' projects/ebook-generator/architecture/book-schema.md
grep -n '5 images\|10 images' projects/ebook-generator/board/todo/p6-f02-06-catalog-quote.md
grep -n 'imageCount\|^| 18 |' projects/ebook-generator/plans/feature-03-generation.md
grep -n 'imageCount\|pictures' projects/ebook-generator/board/todo/p6-f03-10-attempt-makes-book.md projects/ebook-generator/board/todo/p6-f03-16-every-order-ends-e2e.md
grep -n 'as many chapters' projects/ebook-generator/board/todo/p6-f03-01-write-course-book.md
grep -n 'OQ2' projects/ebook-generator/architecture/cost-model.md
```

Observed 2026-12-29: feature-05 AC21/Q11 (owner 2026-12-22) require the cover and every course chapter opener in every tier, A5 says required places ≤ the tier's count T, and schema 1.1 requires `openerImage` on every chapter. Yet f02-06 AC2 seeds a flat 5 (Basic) and 10 (Premium) images, `jobSpec.imageCount` is that flat number (plan :55), card 10 AC1 makes exactly `imageCount` pictures and 16 AC2 expects 5, while card 01 AC1 caps no chapter count. A 7-chapter Basic Course outline needs 8 required pictures, gets 5, and fails every attempt (06 AC1/AC4), so the order is refunded. Risk 18 (plan :226) weighs only G6, not Q11 or A5. Cost-model OQ2 calls Basic's 5 a planning figure.

## Acceptance criteria

- [x] AC1 — Given a Basic Course order whose outline has 7 chapters and a Premium one with 12, when the plan's
      cards are followed, then each book gets every required picture (cover plus one opener per chapter, feature-05
      AC21, Q11, A5, schema 1.1 `openerImage`) and optional pictures only up to the tier's figure, so no attempt fails
      for a missing required picture. The plan records the choice as a delegated row (in feature-03's table, or Risk
      18 rewritten) that weighs the owner-kept Q11, feature-05 AC21-AC22 and A5 against G6's one price per tier, with
      at least these options: (a) a per-tier chapter cap held in `catalog` so that 1 + cap ≤ the tier's count; (b)
      count = 1 + chapters + the tier's extra pictures, the extras admin-set in `catalog`; (c) the tier's count as a
      floor, raised to 1 + chapters when the outline needs more. Each option shows its cost per book from cost-model I14
      and C, notes cost-model OQ2 (Basic's 5 is a planning figure; feature 06 and `p4-09` set the product's count), and
      the pick is marked "owner-delegated 2026-12-28: recommended option". An owner-kept answer outranks a delegated one.
      Then `p6-f02-06` AC2, `p6-f02-14` AC2, `jobSpec` (plan §Generation interface), `p6-f03-01` AC1 (if a cap is
      picked), `p6-f03-10` AC1/AC4, `p6-f03-13` AC1 and `p6-f03-16` AC2 all state the same rule, each card still ≤5 ACs,
      and the figure is admin-set catalog data, never in code.
- [x] AC2 — The **class** is addressed, not only this instance: every other book type in the core-first slice (only
      Course, plan Risk 5) and every card that names a picture count (`grep -n 'imageCount\|pictures\|k of m'` over the
      `p6-f03-*` and `p6-f02-*` cards) is checked against A5; what was found is written in this card's Pre-flight.
- [x] AC3 — A regression check fails without the fix: the reproduction's greps, re-run, show no card or plan row
      that fixes a flat picture count below 1 + chapters; on the parent's tree (`99c6e56`) the same check finds
      f02-06 AC2's flat 5/10 and 16 AC2's "5 pictures".

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p5-02-plan-f03-generation.md` §Review (round 2) | the parent's round-2 verdict |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface, §Risks rows 5, 18 | `jobSpec.imageCount`; Course only; the flat count |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §Acceptance criteria (AC21, AC22), §Assumptions (A5), §Open questions (Q11) | the owner-kept required places |
| `projects/ebook-generator/architecture/book-schema.md` §How to read the schema (image places), §Field trace (the `CourseBody.chapters` row) | `openerImage` required |
| `projects/ebook-generator/architecture/cost-model.md` §The other lines per book, §Basic's image count and text budget, §Owner questions (OQ2) | picture price I14, C, and OQ2 |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Open questions (the delegated choices table), §Acceptance criteria (AC1, AC6) | where a delegated choice is recorded; "k of m" |
| `projects/ebook-generator/board/todo/p6-f02-06-catalog-quote.md` §Acceptance criteria | the seeded counts |
| `projects/ebook-generator/board/todo/p6-f02-14-deadlines-and-delay-notice.md` §Acceptance criteria (AC2) | builds `jobSpec` |
| `projects/ebook-generator/board/todo/p6-f03-01-write-course-book.md` §Acceptance criteria (AC1) | the outline's chapter count |
| `projects/ebook-generator/board/todo/p6-f03-10-attempt-makes-book.md` §Acceptance criteria (AC1, AC4) | makes `imageCount` pictures |
| `projects/ebook-generator/board/todo/p6-f03-13-progress-page.md` §Acceptance criteria (AC1) | "k of m" |
| `projects/ebook-generator/board/todo/p6-f03-16-every-order-ends-e2e.md` §Acceptance criteria (AC2) | "5 pictures" |
| `projects/ebook-generator/plans/feature-02-order.md` §Phase table (row 06) | the catalog card's row |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | the parent's round-1 and round-2 Mediums near this finding |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Finding 2 (the fence and the job's end): `p5-02-plan-f03-generation.f2-fence-decides-outcome`, which waits for this card.
- The parent's Mediums and Lows (`known-issues-f03.md`); feature-05's own text (owner-kept, not edited here).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist (one kind: a planning card's plan and the cards it wrote) on 2026-12-29, 1 item fixed (f02-14 AC2 named the rule only by reference; it now states max(T, 1 + chapters)).
- [x] Round 1 fix, 2026-12-29: checked again against the same checklist after fixing High 1; 0 more items. Options re-weighed on the books each tier is sold at (`p4-08`: Basic Course 7 chapters, Premium 300-page Course 45 en / 43 hi), at both ends of I14, against C and G5's prices; combined options (d), (e) and the ceiling-only (f) added; the pick changed from (c) to (e). Mediums 2-3 and Low 4 filed verbatim in `known-issues-f03.md` §p5-02-plan-f03-generation.f1-image-count-per-chapter round 1, findings 2-4 (coordinator's word); Low 4 fixed below (m9).

**The rule chosen** (plan Risk 18 (e), feature-03 D7, owner-delegated 2026-12-28: recommended option): a book gets
m = max(T, 1 + chapters) pictures and its outline holds at most K chapters; T is the tier's image count and K its
chapter cap, both admin-set `catalog` data (Basic 5 and 7, Premium 10 and 45, K seeded at `p4-08`'s planned chapters).
The cover and every chapter opener come first (feature-05 AC21, owner-kept Q11, schema 1.1 `openerImage`), then section
pictures in book order up to m (AC22). Condition on `p4-09`: an image model at most ₹0.85 a picture, or the admin lowers
K and T. Worst case a book: Basic 8 pictures, ₹5.26-37.68; Premium 46, ₹30.27-216.66 (I14). At I14's dear price both
tiers lose money on that book (Basic ₹53.82 against ₹23, Premium ₹292.36 against ₹122, Hindi course C); at the cheap end
neither does (₹21.40, ₹105.97). Options weighed in Risk 18: (a) cap with 1 + cap ≤ T, (b) extras on top, (c) floor
alone, (d) floor + cap sized to the dear price, (e) floor + cap at planned chapters + `p4-09` ceiling, (f) floor +
ceiling only; OQ2 noted. The price stays one per tier (G6).

| AC | Evidence |
|---|---|
| AC1 | 7-chapter Basic: max(5, 8) = 8 pictures, cover + 7 openers, no optional (7 ≤ K 7); 12-chapter Premium: max(10, 13) = 13 (12 ≤ K 45). Plan Risk 18 rewritten (options (a)-(f) on `p4-08`'s sold sizes, ₹ per book at both ends of I14 against C and G5, OQ2, Q11 over the delegated counts, worst case per tier and the loss at the dear price) and feature-03 D7 likewise; Risk 12 carries the Basic and Premium cost-model impacts and the `p4-09` condition. The rule is stated in plan §Generation interface (`jobSpec.imageCount` = T, `jobSpec.chapterCap` = K, `status.images.total` = m) and §Feature criteria covered (AC1 row), plan feature-02 row 06, `p6-f02-06` AC2/AC4 (seeds and setters for T and K), `p6-f02-14` AC2, `p6-f03-01` AC1 (outline ≤ K), `p6-f03-10` AC1/AC4, `p6-f03-13` AC1, `p6-f03-16` AC2. Each card 5 ACs (`grep -c '^- \[ \] AC'`). T and K are seed data and admin setters, never code |
| AC2 | Class: only Course is in the slice (plan Risk 5). `grep -n -i -E 'imageCount\|pictures\|k of m\|image count\|[0-9]+ images'` over `p6-f03-*`, `p6-f02-*` (31 cards) and both plans: besides the cards above, f03-03 (one picture per place request), f03-04 AC3 (places from the template), f03-07 (stand-in marks) and f02-08 (the map's "Basic's image count" boundary row) name no count, so none breaks A5. For `p5-04`'s case and picture books (no optional places, known-issues-f05 m9) the same rule reads m = max(T, required places), with K per type: listed for the coordinator |
| AC3 | An extended `grep -n -E` over the six files edited in round 0 (f02-06, f02-14, 10, 13, 16, plan feature-03) for each flat-count phrase: "5 images, at", "10 images, at", "makes `imageCount` pictures", "image count of pictures (5", "m = `imageCount`;", "m = the tier's `imageCount` from `catalog`", ": Basic 5, Premium 10, Risk 18)". This tree: 0 lines (re-run after the round 1 fix). `99c6e56` (`git show`): 7 lines, f02-06 AC2's 5 and 10, 10 AC1 and AC4, 13 AC1, 16 AC2's "(5", plan :55 |

Checks, 2026-12-29 (re-run after the round 1 fix): exclusivity over all 62 open cards (parent and child paths shared; a scratch script, not committed): 0 missing deps, 0 cycles, 0 app-card collisions; 14 factory/planning pairs, all with `p0f-53`..`-57`, the class of the parent's round-1 Low 8 (this card and `.f2` share modules, ordered by `.f2`'s `depends_on`). `any-tool.sh` exit 0; `known-issues-rule.sh` exit 0, 18 lists. Plan 226 lines, feature-03 225, known-issues-f03 218.

Known-issues lists (review-loop §Finding every list, step 1 found 18): whole: `known-issues-f03.md` (names feature 03), `known-issues-f02.md` (names feature 02, whose plan row 06 is edited), `specs/known-issues-spec.md` (read at every planning card), `prototypes/ai-cost/known-issues-ai-cost.md` (names the generation module); sections: `architecture/known-issues-architecture.md` §3, §4 (`catalog`, the cost model); every other list's INDEX and tags read, skipped: names only features and modules this card does not touch. Entries that bear on this finding: f03 §p5-02 round 2 finding 7 (f02-14 loads no `catalog` row) — fixed in passing, f02-14 now loads the map's `catalog` row, so the entry can close (coordinator); f05 m3 and m9 (Q11 vs N1 for picture and case books; T for types with no optional places) — not this slice (Risk 5), the rule above is their answer's shape for `p5-04` (this card's round 1, Medium 2, notes m3's tension now reaches Basic course en); arch §3-4, spec list, f02 list, ai-cost list: no entry on a picture count — unchanged, each still accounted in its plan.

**For the coordinator** (outside this card's modules; plan Risk 12 holds the plan's list): `specs/INDEX.md` row 03's line count is 225, and the `known-issues-f03.md` row's is now 218 (was 199); SIGN-OFF's delegated list gets f03 D7; `cost-model.md`: Basic, a 7-chapter Course book makes 8 pictures, leaving ₹4.24 of N1's ₹10 for text, and course en breaks N1 at peak (₹10.17); Premium, a 300-page Course book makes up to 46 pictures, ₹30.27-216.66, up to ₹292.36 to make at the dear end against ₹122; `p4-09`'s model choice gets the ≤ ₹0.85-a-picture condition; module-map §Boundary test adds the chapter cap to `catalog`'s row; feature-05 AC22, A5 and feature-06 AC7 read T as the book's total (this card's round 1, Medium 3); close `known-issues-f03.md` §p5-02 round 2 finding 7.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper: review depth by risk, HANDOFF §Decisions
  2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | plans/feature-03-generation.md:221 (Risk 18, option (c) costs and the Premium 10 reason); :214 (Risk 12, coordinator list); specs/features/feature-03-generation.md:200 (D7, "costs in plan Risk 18"); against architecture/cost-model.md:85, :89 (Premium course units 45 and 43), prototypes/ai-cost/README.md:31 (units are chapters, 335 planned) | Risk 18 costs the chosen rule on a 12-chapter Premium book: 13 pictures, ₹8.55-61.23. It takes Basic's mean chapter count from `p4-08` but does not do the same for Premium. In `p4-08` the 300-page Premium Course books plan 45 chapters (en) and 43 (hi). Under m = max(T, 1 + chapters) those books make 44-46 pictures, ₹29-217 at I14. In the same cell, Risk 18 keeps Premium's T at 10 because 20 pictures "costs up to ₹94.20, 1.6× C". The rule it picks gives more than twice those 20 pictures, up to 3.7× C (₹216.66 / ₹58.11). Risk 12 sends only Basic's ₹4.24 to the coordinator. The Premium impact goes to no one, not even the cost-model update. | At the bulk review the owner approves D7 believing a Premium book's pictures cost at most ₹61.23. A real 300-page Premium Course makes about 46 pictures. At I14's dear price that book costs ₹48.82 (C, en course) + ₹216.66 ≈ ₹265 to make, against the owner's ₹122 Premium price (G5), so every such sale loses money. The cost model and ADR 0004's bar are then built on the understated figure. The (a)/(b)/(c) weighing never compared the options on the book size the tier is sold at. |
| 2 | Medium | plans/feature-03-generation.md:186 (f05 m3 dropped: "picture and case books ... Course only here"); :214 (Risk 12, ₹4.24); against architecture/cost-model.md:76, :205-211 (course en C ₹4.41; budget formula), specs/features/known-issues-f05.md:41-47 (m3, Q11 vs N1) | Under (c) a 7-chapter Basic book makes 8 pictures, which leaves ₹10 − 8 × 0.658 − 0.50 = ₹4.24 for text. Basic course en, the slice's only type and the one Course type G6's ₹6.21 budget let through, costs ₹4.41 at peak. Risk 12 records ₹4.24, but nowhere says that course en now breaks N1 at peak (₹4.41 + ₹5.26 + ₹0.50 = ₹10.17). The plan still drops f05 m3 (Q11 vs N1) as being about picture and case books only, but the fix has brought that tension into Course. | ADR 0004's release bar is checked against G6's ₹6.21 and passes Basic English Course, while the real text budget for its mean book is ₹4.24, which that book misses. Nothing in the slice breaks, because pictures cost ₹0 locally and no paying tier opens (Risk 11). The plan stays buildable. The cost model needs the update, with the N1 breach stated. |
| 3 | Medium | plans/feature-03-generation.md:221 ("(c) keeps ... A5 (T never below the required places)"); :214 (Risk 12); against specs/features/feature-05-book-types.md:132-135 (AC22 "until the book holds T images in all ... and no more"), :248-250 (A5), specs/features/feature-06-images.md:59-61 (AC7 "holds T's number of images") | As written, (c) does not keep A5: with T = 5, a 7-chapter book has 8 required places, more than T. The fix changes what a book holds from T to m. Feature-05 AC22, A5 and feature-06 AC7 still say the book holds T. Only the card's Pre-flight gives the coordinator a note, and only for A5. Risk 12, the plan's list of edits for the coordinator, has nothing for AC22 or f06 AC7. | A later planner (`p5-03` validator, or feature 06's later plan) writes a check from f06 AC7 or AC22's "and no more": a Basic book holds the tier's 5 images. Every 7-chapter Basic book that card 10 makes, with 8 pictures, then fails that check. Within this slice, no card states that check today. |
| 4 | Low | board/review/p5-02-plan-f03-generation.f1-image-count-per-chapter.md, Pre-flight, known-issues paragraph | The Pre-flight cites "f05 m3 and m4" and describes m4 as T for types with no optional places. That entry is m9. m4 is `m4-n5-template-values`. | Someone closing or tracing the f05 entries follows m4 and lands on an unrelated entry about template values. |

Notes: Reviewed 010ee65 at HEAD 8b51979. All option arithmetic re-checked and correct; finding 1 is about which Premium book they were priced on. The rule meets Q11, AC21, AC22 for every chapter count. G6's one price per tier holds. All six named cards state max(T, 1 + chapters), each keeps 5 ACs. Interface jobSpec.imageCount = T, status.images.total = m coherent for 10, 13, 16. AC3 regression greps: 7 lines on 99c6e56, 0 at HEAD. Exclusivity over 62 open cards (parent/child shared): 0 missing deps, 0 cycles, 0 app collisions; 14 pairs all p0f-53..57, predating this card. known-issues-rule.sh exits 0 over 18 lists. Plan buildable (₹0 placeholders, no paying tier); Basic needs only a cost-model update; the Premium impact makes this a FAIL. Not verified: I14's dear price for p4-09's eventual model.
````
- Round 2: PASS, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | specs/features/feature-03-generation.md:200 (D7, "must cost at most ₹0.85 an image"); plans/feature-03-generation.md:226 (Risk 18 (e), "(₹23 − ₹16.14) ÷ 8"), :220 (Risk 12, "less once hosted lines and the fee count", no figure); against architecture/cost-model.md:171, :192 (fee 2.36% in the price formula), :115, :206 (render ₹0.50) | The ₹0.85 ceiling is worked out on C plus pictures only. Risk 12 says the true figure is lower once the fee and hosted lines count, but gives no number. D7, the row the owner bulk-reviews, gives ₹0.85 with no qualifier. Including the 2.36% fee (₹0.54 on ₹23), the ceiling that keeps Basic Hindi's worst-case book from losing money is (23 − 0.54 − 16.14) ÷ 8 ≈ ₹0.79. With the hosted render added it is ≈ ₹0.73. | `p4-09` picks a model at ₹0.84 a picture, which meets the stated condition. A 7-chapter Basic Hindi Course then costs 16.14 + 8 × 0.84 + 0.54 = ₹23.40 to make against the ₹23 price, so it loses money even locally, and ₹23.90 hosted. The owner approves D7 believing ₹0.85 is break-even. |
| 2 | Medium | board/review/p5-02-plan-f03-generation.f1-image-count-per-chapter.md:130 (Pre-flight AC2 row, "with K per type: listed for the coordinator"); :137 ("For the coordinator"); plans/feature-03-generation.md:220 (Risk 12); board/todo/p6-f02-06-catalog-quote.md:45 (K is per tier); against architecture/cost-model.md:77, :79, :86-88 (Basic case and picture books plan 8 units; Premium case 50 and picture 51) | K is a per-tier value in `catalog`, seeded from Course chapter counts. The Pre-flight says a per-type K is "listed for the coordinator". It is not: neither the coordinator paragraph nor Risk 12 contains it. | `p5-04` adds case and picture books on `writer` (plan Risk 6, Risk 14) and reuses 01 AC1's outline cap with Basic K = 7. The outline of an 8-case Basic case book is refused three times, every attempt fails, and the order is refunded. Outside this slice (Course only, Risk 5), so `p5-04`'s own planning may catch it. Nothing routes it there. |
| 3 | Low | board/review/p5-02-plan-f03-generation.f1-image-count-per-chapter.md:114 (Pre-flight, "Round 1 fix") | The fix is written as a prose line. It has no `Finding / Reproduced? / Change / Verified by` table (review-loop §What the author may fix), and no reproduction from before the fix is recorded. | A later reader cannot tell from the card whether High 1 was reproduced before it was changed. Round 2 found the fix only through the diff. |

Notes: Scoped review of 2648aa5 at HEAD 0a9a4c0. Round-1 High 1 fixed: Risk 18 weighs (a)-(f) on p4-08's sold sizes at both ends of I14 against C and G5; dear-end loss stated in Risk 18 (bold) and D7; Risk 12 carries the Premium impact and the p4-09 condition. Every figure re-derived and matching (ceiling (23 − 16.14) ÷ 8 = 0.8575 → ₹0.85; Premium (122 − 75.70) ÷ 46 = 1.007; make costs 21.40/22.94/53.82, 105.97/114.80/292.36; options a-d figures; ₹4.24, ₹10.17). Q11, AC21, schema openerImage hold for every allowed chapter count. Card 01's outline cap buildable/testable via writer.outline and ai-text's fake. f02-06, f02-14, 01, 10, 13, 16: 5 ACs each, same rule. Files INDEX-first, ≤300 lines. Exclusivity over 69 open cards: 0 missing deps, 0 cycles, 0 app collisions; 14 factory pairs (p0f-53..57). known-issues-rule.sh exits 0 over 18 lists. p4-09 card does not carry the condition yet — depends on the coordinator acting on Risk 12. Not verified: I14 price of p4-09's eventual model. Round-1 Mediums 2-3 / Low 4 not re-raised; no worse.
````

Closure: Passed. Findings 1-3 to `specs/features/known-issues-f03.md`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: created by split.sh from p5-02-plan-f03-generation round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: filled in (severity, modules, finding verbatim, reproduction, ACs, reviewer) from the parent's round-2 verdict, finding 1.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: rule (c) m = max(T, 1 + chapters) recorded in plan Risk 18 and feature-03 D7; six cards, the plan interface and feature-02 row 06 state it; pre-flight done. Ready for review.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 1). rule (c) m = max(T, 1 + chapters); Risk 18, D7; six cards state it
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to in-progress/. round 1 FAIL: fix High 1
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: round 1 fix: High 1, pick (e) floor + admin-set chapter cap + `p4-09` ceiling, re-weighed on sold sizes; Mediums 2-3, Low 4 filed in known-issues-f03; Low 4 fixed. Ready for review.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to review/ (round 2). round 1 fix: High 1, pick (e) floor + chapter cap + p4-09 ceiling
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: round 2 PASS recorded; findings 1-3 filed in `known-issues-f03.md` §p5-02-plan-f03-generation.f1-image-count-per-chapter round 2, findings 1-3. Closed.
- 2026-12-29 s-Prashants-MacBook-Pro-f266b915: released to done/. Passed: round 2 VERDICT: PASS
