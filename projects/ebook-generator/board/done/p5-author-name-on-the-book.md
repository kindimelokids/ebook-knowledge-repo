---
id: p5-author-name-on-the-book
title: "Plan whose name is on the book: an author name from the order to cover.author"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/specs/features/feature-02-order.md, projects/ebook-generator/specs/features/feature-05-book-types.md, projects/ebook-generator/specs/INDEX.md, projects/ebook-generator/board/HANDOFF.md, projects/ebook-generator/board/todo/p6-f02-18-author-name-on-the-form.md, projects/ebook-generator/board/todo/p6-f02-17-local-order-makes-the-book.md, projects/ebook-generator/board/todo/p6-f03-17-one-attempt-in-the-worker.md, projects/ebook-generator/board/todo/p6-f03-08-attempt-policy-tests.m1-gathered.md, projects/ebook-generator/board/todo/p6-f02-11-pay-accepts-order.md, projects/ebook-generator/board/todo/p6-f02-12-order-record.md, projects/ebook-generator/board/todo/p6-f01-02-google-sign-in.md, projects/ebook-generator/board/todo/p6-f01-06-sign-in-screens.md, projects/ebook-generator/board/todo/p6-f08-12-download-the-pdf-locally.m1-gathered.md, projects/ebook-generator/board/todo/p6-f02-16-form-refuses-what-a-cannot-make.m1-gathered.md, projects/ebook-generator/specs/features/known-issues-f01.md, projects/ebook-generator/specs/features/known-issues-f02.md]
depends_on: []
milestone: A
repo: knowledge-repo
severity: Medium
source: review of p6-f03-10-attempt-makes-book round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-b497c1a2
claimed_at: 2026-12-30T07:10:11+0530
branch: 
review_round: 1
review_lines: 1
---

# p5-author-name-on-the-book — Whose name is on the book

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Plan](#plan) — where each piece goes
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Gathered: finding 6 (Medium) of `p6-f03-10-attempt-makes-book` round 1 (FAIL, 2026-12-30, a fresh `reviewer-code`, Opus 5.5
at `high`), verbatim below; the verdict is on that card's `## Review`. Milestone A, beside the path: A's book is made with an
empty `cover.author` until this lands. **Recommended option, recorded as owner-delegated (coordinator, 2026-12-30):** the order
form gets an "Author name" field, defaulting to the account's name; `orders` passes it in `jobSpec` (`author`), and
`generation` puts it in `cover.author`. This card decides which existing A cards carry it, and writes their criteria.

## Acceptance criteria

- [x] AC1 — Finding 6 (Medium), verbatim, below. Done when the plan states whose name is on the book (the recommended option
  above, or the owner's answer if one is given), and the spec edit it needs is made or routed (feature-05 AC5, AC6, D8; the
  order form's fields in feature-02).
- [x] AC2 — Done when each existing milestone-A card that carries it (the order form, `orders`' `jobSpec`, `generation`'s
  `cover.author`, the account's name if `accounts` holds none) has a criterion for it, or a new card is seeded, with
  `depends_on` that keeps A's path free of cycles, and the map's `generation` `jobSpec` shape is routed to the map-sync owner.
- [x] AC3 — Done when the choice is in `board/HANDOFF.md` §Decisions as owner-delegated, for the owner's bulk review.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Medium | src/modules/generation/attempt.ts:38 (deviation 4) | `cover.author` is `''`. No module holds the author's name and `jobSpec` has none, so this card cannot fix it. Feature-05 AC5, AC6 and D8 require the name on the cover, title page, copyright page (as holder) and back cover. I found no card that brings it back. | The owner's milestone-A PDF has blank author lines and a copyright line reading "© 2027" with no holder. Needs a planner card: whose name it is, and `orders` passing it in `jobSpec`. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `projects/ebook-generator/plans/milestones.md` §A | which cards are on A and A's path |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` AC5, AC6, D8 | where the name appears |
| `projects/ebook-generator/specs/features/feature-02-order.md` §the order form | where it is asked for |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface (`jobSpec`) | the shape that carries it |
| `projects/ebook-generator/architecture/module-map.md` rows `orders`, `accounts`, `generation` | who may hold and pass it |

## Plan

Whose name: the recommended option, owner-delegated 2026-12-30 (feature-02 D4; HANDOFF §Decisions). Where each piece goes:

| Piece | Card (milestone) | Criterion | Module |
|---|---|---|---|
| the form's "Author name": kept with the draft, refused blank, starts empty in A | `p6-f02-18-author-name-on-the-form` (A, new, beside step 4) | AC1-AC4 | `orders`, `src/app/new`, `languages` |
| `orders` passes it as `jobSpec.author` (local accept) | `p6-f02-17` (A, step 5) | AC1 | `orders` |
| `start` requires it; the attempt sets `cover.author` | `p6-f03-17` (A, step 4) | AC1 | `generation` |
| the paid accept passes it; the record shows it | `p6-f02-11`, `p6-f02-12` (C) | AC2, AC1 | `orders` |
| the account's name (`profile.name`, Google's) and the form's default | `p6-f01-02`, `p6-f01-06` (C) | AC5, AC3 | `accounts`, `orders` |
| the C suite's `jobSpec` | `p6-f03-08…m1-gathered` (C) | AC3 | `tests/f03-generation` |

Why not `p6-f03-10` (review) or `-17b`: 10 is in review and could not carry it (finding 6); `f02-17` depends on 17, not
17b, so the `jobSpec` type must change on 17. Why a new card for the form: `f02-17` already has 5 ACs and is A's last
step; `f02-18` runs beside step 4, so A stays 5 steps. Edges: `f02-17` → `f02-18`; `f02-16…m1`, `f08-12…m1` →
`f02-17`. Spec edits made: feature-02 AC1, AC3, Data in, AC29, D4; feature-05 AC4; the f03 plan's `jobSpec`. Map rows
routed to `known-issues-plans.md` §9 rows 7-9 (the map-sync owner). Left open: the cover-fit cap (feature-07 Q7, not carded).

## Out of scope

- App code. The cards this plan cuts or edits do it.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-30, 2 items fixed (a test file named that
  does not exist in `p6-f03-08…m1` AC3; two side cards on `f02-18`'s modules not behind A, found by the collision script).

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `medium`.
- Round 1: PASS, 2026-12-30 (fresh `reviewer-plan`, Opus 5.5 medium)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | board/todo/p6-f03-17-one-attempt-in-the-worker.md:8 (modules); ebook-app `origin/card/p6-f03-10-attempt-makes-book` test/generation.test.ts:148, :649 | AC1 makes `jobSpec.author` required. `p6-f03-10`'s test file builds `JobSpec` in two places without `author`, and that file is not in `f03-17`'s `modules:`. `tsconfig.json` includes `test/**`. | The `f03-17` implementer adds `author: string` to `JobSpec`, and type-checking (`next build`) fails in `test/generation.test.ts`. The implementer then either edits a file the card does not hold, or makes `author` optional, which weakens AC1. |
| 2 | Medium | board/todo/p6-f02-18-author-name-on-the-form.md AC3; board/todo/p6-f02-17-local-order-makes-the-book.md AC1 | `f02-18` AC3 refuses a blank author "to 'Make my book' now". That button does not exist until `f02-17`, so it can only be tested through `goOn`. `f02-17` AC1 assumes "a complete order" but has no clause saying "Make my book" re-runs the author check, or what the user sees when `start` refuses a blank author inside the `db.tx`. | Take a draft saved before `f02-18`: `f02-18` AC1 reads its author as empty. The owner opens it and chooses "Make my book". `start` throws inside the transaction, and the user gets an unhandled error instead of the author field being named. No test on either card catches this. |
| 3 | Medium | board/todo/p6-f02-18-author-name-on-the-form.md AC2; board/todo/p6-f01-06-sign-in-screens.md AC3 | AC2's "starts with the account's name when `accounts` gives one" cannot be built or observed on `f02-18`. The card adds no `accounts` function, does not hold `accounts`, and A's stand-in user has no name. The same default is also `f01-06` AC3. | The reviewer cannot verify half of the criterion. Or the implementer reaches into `accounts.profile` to satisfy it, which crosses a module boundary on a card that does not hold `accounts`. |
| 4 | Medium | specs/features/feature-01-*.md §Data in / data out (:184-189); specs/features/feature-02-order.md D4 | D4 and `f01-02` AC5 now keep the name Google gives at sign-up (`profile.name`). Feature-01's Data in, Out and Persisted do not mention it. The edit was made only in feature-02, and only the module-map row was routed (known-issues-plans §9 row 7). | `f01-02` is reviewed against feature-01, which lists no stored name. The spec and the code disagree about which personal data `accounts` keeps. Plan AC1 ("the spec edit it needs is made or routed") is only partly met. |
| 5 | Medium | plans/milestones.md (What A leaves out row); specs/features/feature-02-order.md D4; board/todo/p6-f02-18…md §Out of scope | The left-open cover-fit cap on the author name is recorded only in prose. It is in no known-issues list and no card. `layout.fieldLimits` does not exist yet (plans/feature-05-book-types.md:106 leaves it to feature-07's plan), and nothing gives the form side of the cap to an `orders` card. | No planner's find will select it, so C or F ships the form with no cap. On the course cover the author block is full width (book.typ:170), so a long name wraps and pushes the page. That risks spill or failed fit and check runs after the AI money is spent, or a cut-off name. This was not carded: it should at least be an entry in a known-issues list tagged `orders` and `layout`. Not High: A's one user types their own name. |
| 6 | Low | plans/milestones.md:290-293; specs/features/known-issues-f12.md m5 | f12 m5 is dropped as "D's language checks". The new free-text field is a new way, in A, to put a script the theme cannot draw on an English book: the form is offered in Hindi, and Avenir Next and Charter have no Devanagari. | The owner types the name in Devanagari and the A demo PDF shows missing glyphs on the cover and copyright page. The characters-show check is C or D (`f04-11`). |
| 7 | Low | plans/milestones.md:28, :34 | The counts are stale as of the commit: "A 8 (7 code, 1 planning)" and "`f03-17c` in review", total 158. `f03-17c` and `f03-05b` were already done (48023450, d69cc7b7) before cc32eeb9. A had 6 open cards then, and the board has 156 open now. | Phase-level status reports to the owner overstate what A still needs. |
| 8 | Low | specs/features/feature-02-order.md §Assumptions A1; trace rows AC3, AC29 | A1 still lists "topic, type, language, tier and pages" as the required fields, without the author name. The AC3 and AC29 trace rows do not cite D4. | A spec reader checking AC3 against A1 finds the author requirement has no source. |
| 9 | Low | plans/milestones.md:46, :189 (Side track) | d598a0db added the `f03-17` edge to `f03-17a…m1` and `f03-17c…m1`. The Side track table does not list either card in any row, and line 46 still says "Seven side cards". | Whoever plans next reads an incomplete list of side cards held behind A. |
| 10 | Low | board/todo/p6-f03-17a…m1-gathered.md:8; p6-f03-17c…m1-gathered.md:8 | Both side cards hold `src/worker` and `test/worker-entry.test.ts`, are not ordered against each other, and both become claimable when `f03-17` closes. (This predates d598a0db, and `claim.sh` refuses overlap with a card in flight.) | Two sessions race for them. The second claim is refused, so nothing is corrupted, but one session's work is lost. |
| 11 | Low | board/todo/p6-f03-08-attempt-policy-tests.m1-gathered.md:8 | Its module is spelled `plans/feature-03-generation.md`, without the `projects/ebook-generator/` prefix. This card's `modules:` spells the same file with the prefix, so `claim.sh`'s prefix compare sees no overlap. `f03-08…m1` has `depends_on: []`. | While this card is still in review, `f03-08…m1` can be claimed and edit the f03 plan at the same time as a round-2 fix here. |

Notes: Exclusivity script over todo/in-progress/review finds no unordered overlap for f02-18, f02-17, f03-17, f03-10. No cycles; f02-17 → f02-18 is real; d598a0db is correct. Critical path unchanged; f02-18 claimable now. No f03-10 / f03-17 AC1 conflict apart from #1. No TBDs. Every touched doc ≤300 lines; INDEX counts match; known-issues-rule.sh passes. Finding 1's type-check failure is inferred from tsconfig, not observed.
````

Closure: Passed. Findings 1-3, 7, 9 and 11 fixed in the loop (coordinator decision 2026-12-30, a recorded exception to
rule 6: 1 → `p6-f03-17` `modules:` and AC6; 2 → `p6-f02-17` AC1, `p6-f02-18` AC3; 3 → `p6-f02-18` AC2; 7, 9 →
`plans/milestones.md`; 11 → `p6-f03-08…m1` `modules:`). Finding 4 to `specs/features/known-issues-f01.md` §8; 5 and 8
to `specs/features/known-issues-f02.md` §6; 6 and 10 to `plans/known-issues-plans.md` §14.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-1f155ad0: seeded by the implementer of `p6-f03-10-attempt-makes-book` after its round 1
  (FAIL), finding 6 verbatim, by coordinator decision of 2026-12-30. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2 (planner, Opus 5.5 at `high`): claimed and done. Seeded `p6-f02-18`;
  criteria on `p6-f02-17`, `p6-f03-17` (A) and five C cards; spec edits feature-02 (D4), feature-05 AC4, f03 plan `jobSpec`;
  map rows routed (`known-issues-plans.md` §9 rows 7-9); `milestones.md`, INDEX counts and HANDOFF §Decisions updated.
  `known-issues-rule.sh` and the cleanup INDEX drift check pass. Seen, not fixed (outside this card): side cards
  `p6-f03-17a…m1` and `p6-f03-17c…m1` hold `src/worker` and do not wait behind `p6-f03-17`, A's step 4.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: released to review/ (round 1). planning done; pre-flight and plan on the card
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: round 1 PASS; findings 1-3, 7, 9, 11 fixed in the loop (coordinator
  decision), 4, 5, 6, 8, 10 filed verbatim; `modules:` adds `known-issues-f01.md`, `known-issues-f02.md`. Closed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: released to done/. Passed: round 1 VERDICT: PASS
