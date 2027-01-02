---
id: p6-f05-09-attempt-makes-every-type
title: "One attempt makes a case, how-to or picture book: its pictures by type and its fit to N to N+2 pages, English or Hindi"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/generation]
depends_on: [p6-f05-08-type-attempt-tests, p6-f05-07-lay-out-picture-book.f1-worksheet-item-text]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-54179e75
claimed_at: 2027-01-02T05:52:36+0530
branch: card/p6-f05-09-attempt-makes-every-type
created: 2026-12-29
---

# p6-f05-09-attempt-makes-every-type — One attempt makes every type

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`generation`'s attempt, built for Course by `p6-f03-10`, makes the other three types: it asks `writer` for the type's
outline and parts, makes m = max(T, R) pictures with R the type's required places, fits a case or picture book to N to
N+2 pages by whole cases or story pages before its pictures are made, and fits a how-to book by words as Course is.
Each new step is a resumable step of `generation`'s own (`step` in `generation/store.ts`, its result kept in `generation_steps`; `jobs` has no `step`: map row `jobs`) that records its stage and counts for `status`. It changes no save, end or
policy path (`p6-f03-11`, `-12`).

## Why these dependencies

`p6-f05-08` (its failing tests). `p6-f05-07` (the last type card: every type's outline, template and `imagePlaces`). No open card is before this one on `generation`: `p6-f03-17b` is done, and C's `p6-f03-11`, `-12`, `p6-f04-05`, `-07` now follow it (`p6-f03-11` waits on this card) (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E).

## Acceptance criteria

- [ ] AC1 — Given `p6-f05-08`'s tests, when this card ends, then each passes, unchanged, and `p6-f03-08`'s still pass.
- [ ] AC2 — Given an order job of any type, when an attempt runs, then it makes m = max(T, R) pictures, R = 1 + cases
  (case), 1 (how-to), 1 + story pages (picture), 1 + chapters (Course, as f03-10), the required places first, then the
  optional ones (how-to steps, Course sections) in book order up to m (feature-05 AC21, AC22, A5), each at the size
  `layout.imagePlaces(type, 'screen')` gives (`known-issues-adr.md` §ADR 0005 round 1, finding 3).
- [ ] AC3 — Given a case or picture book, when it is fitted, then the fit runs before the images stage, on a render with
  its frames empty (plan Risk 6): outside N to N+2 it adds a case or story page through `writePart` or removes the
  last, at most 6 fit renders, else the attempt fails before any picture is made; from the images stage `status`
  shows pictures "k of m" with m fixed (feature-03 AC1, A6).
- [ ] AC4 — Given a how-to book, when it is fitted, then it uses f03-10 AC2's loop (per-chapter word targets, each change
  one of that chapter's 2 regenerations, at most 6 fit renders) and, with the writer biased +75% or −29%, lands in N to
  N+2 or fails the attempt, never saving a book outside; the renders each book took are recorded by `metering`
  (`known-issues-architecture.md` §p4-12-architecture-gate round 2, finding 1; `known-issues-adr.md` §ADR 0002 round 1,
  finding 7).
- [ ] AC5 — Given a crash during the whole-page fit, when the attempt resumes, then the finished step is not run again
  and its result is read back (ADR 0002 Decision 4; `known-issues-adr.md` §ADR 0002 round 1, finding 3); a Hindi book
  of each type completes on the fakes; every AI call, picture and render is recorded against `costRef`, and no step
  runs inside a `db.tx` (map rule 9).
- [ ] AC6 — Given a case book, when the fit (AC3) or any step writes a new case (`writePart({kind: 'case', chapter: c, case: count})`), then
  generation appends `{title}` (the title written) to `spec.outline.chapters[c].cases` before writing the next part, so the writer
  checks the next new case against it (`writeCase`'s JSDoc; `p6-f05-01-write-case-book.m2-case-titles-held` round 1, Medium 1);
  a test shows two cases added to one chapter end up with distinct titles.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Phase table, §Type interface, §Risks rows 2, 4, 5, 6, 8 | m, R, the fit order, overlaps with `p5-03` |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface, §Risks rows 7, 18 | the job spec, status, `imagePlaces`, Course's m |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` §G. Image places, §I. Fit, and what happens when it fails, §Assumptions (A5) | places and fit |
| `projects/ebook-generator/specs/features/feature-03-generation.md` §Acceptance criteria (AC1, AC11), §Assumptions (A6) | stages and counts |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §D. Regeneration and attempts (AC18, AC19) | fit changes as regenerations |
| `ebook-app/src/modules/writer/index.ts` `writeCase`'s JSDoc | AC6: the outline is the book's written titles; generation adds each new case |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `writer`, `images`, `render`, `layout`), §Allowed calls (row `generation`) | interfaces |
| `projects/ebook-generator/adr/0002-hosting-and-jobs.md` §Decision (4, 5) | resumable steps |
| `projects/ebook-generator/prototypes/page-fit/README.md` §A writer biased one way, §AC2: the fit loop | the loop and its stop rule |
| `projects/ebook-generator/specs/features/known-issues-f03.md` INDEX only | every entry is accounted in the plan |
| `projects/ebook-generator/architecture/known-issues-architecture.md` §p4-12-architecture-gate round 2, findings 1-2 | AC4 |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0005 round 1, findings 3-6; §ADR 0002 round 1, findings 3-9; §ADR 0002 fix card .f1-retention-sweep, round 1, findings 1-6 | by the rule (`generation`); AC2, AC4, AC5 |
| `projects/ebook-generator/prototypes/ai-cost/known-issues-ai-cost.md` whole | by the rule (header: the generation module); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule (tagged `generation`); accounted in the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 1, findings 3-10 | by the rule (tagged `generation`); not fixed by the plan |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 2, findings 2-5 | by the rule (tagged `generation`); not fixed by the plan |

Known-issues lists by the rule for `generation` (re-run 2026-12-29): `known-issues-adr.md` §1, §3, §5,
`known-issues-ai-cost.md`, `known-issues-f02.md` §4, and `known-issues-f03.md` (accounted in the plan).

## Out of scope

- The checks, the save and the regeneration of a failing part → `p6-f03-11`; policy, queues, events → `p6-f03-12`.
- The disclaimer page in an attempt → `p6-f04-05` (done before this card; plan Risk 8). Real pictures → `p4-09`. Uploads → feature 06.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high` (page fit, HANDOFF §Decisions 2026-12-27).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-04-plan-f05-book-types` (plan `plans/feature-05-book-types.md`). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e`): depends_on `p6-f04-07` → `p6-f04-05` (the disclaimer fields, and the card before it on `generation`); `p6-f04-07` now follows this card. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): depends_on: `p6-f04-05` dropped (no criterion needs the disclaimer page; it was the card before on `generation`); C's `generation` cards follow this card through `p6-f03-11`. Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (note from `p6-f05-01-write-case-book` round 1, Low 5, coordinator instruction; modules unchanged): `book-model`'s `PartRef` now has `{kind: 'case', chapter, case}` and `{kind: 'extras', chapter}`. `generation`'s two-way checks still type-check but name every non-chapter ref wrongly; when this card passes a case or extras ref, make them name it. Verbatim: | 5 | Low | src/modules/generation/attempt.ts:26, 179 (outside this card's modules; note for p6-f05-09) | Since `PartRef` now includes `case` and `extras`, generation's two-way checks still type-check (`ref.kind === 'chapter' ? … : 'the back cover'`; `leftOf`), but they name every non-chapter ref wrongly. | Once p6-f05-09 passes a `{kind:'case'}` ref, a failure report calls it "the back cover"; `tsc` will not flag it. |
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a (coordinator exception to rule 6, 2026-12-31; from `p6-f05-01-write-case-book.m2-case-titles-held` round 1, Medium 1; modules unchanged): AC6 added and `writer/index.ts` (`writeCase` JSDoc) added to Files to load. Verbatim: | 1 | Medium | projects/ebook-generator/board/todo/p6-f05-09-attempt-makes-every-type.md (AC3, Files to load, Handoff log); architecture/module-map.md:50 (`writer` row); ebook-app src/modules/writer/index.ts:172-179 (JSDoc) | AC2 is only met if `generation` adds each new case's written title to `spec.outline.chapters[c].cases` before it writes the next part. That requirement is written down in two places only: `writeCase`'s JSDoc and this card's Handoff log. Neither p6-f05-09's card, nor p6-f05-08's card, nor the module-map `writer` row mentions it. p6-f05-09's Files to load does not include `writer/index.ts`. The parent's Low 5 was noted on p6-f05-09. This requirement has not been. | p6-f05-09's fit (its AC3) adds two cases to chapter 0 by calling `writePart({kind:'case', chapter:0, case: count})` twice and never adds the first one to the outline. Both prompts are the same and list the same taken titles, so the model can answer "Zebra" both times. The writer accepts both, because it has no state, and the book prints two cases called "Zebra". This is not a defect in this card's code, and the card's Out of scope allows it to describe the expected shape instead of building it. The fix is a note on p6-f05-09 (and the map row) when this card closes. |
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a: from p6-f05-05 round 1: fold StoryRef into PartRef and make module-map.md:39 true (L6); picture plan lands at exactly N in 288/8864 plans, fit must handle it (L7).
- 2026-12-31 s-Prashants-MacBook-Pro-cf9b085a (known input from `p6-f05-01-write-case-book.m1-key-pages-by-kind` round 2, Medium 1, coordinator instruction; modules unchanged): the case plan's answer key (0.20 / 0.13 / 0.27 pages a chapter) is a one-column measure; the real two-column key steps by whole chapters and came to 7 to 10 pages against 8 planned at 38 chapters, MCQs only (Typst, reviewer). The fit must absorb it; follow-up `todo/p6-f05-01-write-case-book.m2-key-column-steps` depends on this card. Verbatim:
  | 1 | Medium | ebook-app `src/modules/writer/case-plan.ts:16` (MCQs only 0.20); the model is knowledge repo `prototypes/page-fit/ac1_key_by_kind.csv` | Page-fit measures the key as one continuous column. The app's `answer-key` (`render/adapters/typst/book.typ`, the same text on master and on `origin/card/p6-f05-04-lay-out-case-book`) sets two balanced columns of about 80 mm and keeps each chapter whole (`together`). A column holds 2 or 3 chapters, so the key's length jumps in steps instead of growing smoothly. I rendered real 38-chapter MCQs-only keys with Typst 0.15.1 on the layout branch's composed input. They came to 7 to 10 pages; the plan reserves 8. That spread (4 page counts) is wider than the N..N+2 band (3), so no fixed per-chapter figure can keep every realistic book inside it. The plan is made before any explanation is written, which makes this the case fit's problem (p6-f05-09) rather than a wrong figure on this card. | N=300, K=45, MCQs only, 38 chapters. The plan gives 301 pages with 8 key pages. Explanations as long as the author's measure (the sample's QnA sentences), with chapter headings 2 or 3 characters longer than "Chapter 12: Stomach, fever and urine" so they wrap, give a 10-page key and a 303-page book (N+3). The same happens at 30 chapters (N=240): 6 key pages planned, 8 real. With the sample's own shorter MCQ explanations the key is 7 pages and the book 300 (N, still in the band). At 25 chapters (N=200) the real key is 6 pages against 5 planned for every heading length I tried: N+2, or N+3 once the judge adds the disclaimer page. |
- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: known input from `p6-f05-04-lay-out-case-book` round 2, finding 3 (Medium), verbatim: "| 3 | Medium | book.typ:563 (the band's `<overflow>` mark, `partRef` = the first case's) | The band's mark is bounded but misattributed. PartRef has no chapter-title member, so the run's rewrite path (generation/run.ts `freeVerdict` → `rewrite`) will write case 0 again. That never shortens the title. Each attempt then spends case 0's 2 regenerations and fails, naming "case 1 of chapter 1". It does not loop: REGENERATIONS bounds it, and a later attempt writes a new outline. | Real Typst: the band holds about 91 to 104 English characters (en, 105 characters: overflow neededPt 70.55, boxPt 51.84) and more than 107 Hindi characters with no overflow. So it takes a title over about 100 characters. Acceptable as a known input to p6-f05-09 if it is recorded there. Alternatives are a PartRef for the outline, or a length limit in the outline prompt. Neither is in this card's modules. Follow-up card. |" A fix is filed as `p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target`; until it closes, a case-book overflow whose `boxPt` equals the band's (`frame.bandMm` in pt) is the chapter title's, not case 1's.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: `p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name` (milestone C) gives Let's talk and play one
  name in `freeChecks`' failures (`counts` names it `'letsTalkAndPlay'`, `schema` `'body'`); pick the name `generation` rewrites it by here, and it follows.
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0 (from `p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name` round 1, Low 2): `generation`'s `isPart`, `nameOf`, `partName` and `Rewrite.partRef` types must widen to `PartRef | StoryRef`, so that the string `'lets-talk-and-play'` `validator` now names Let's talk and play by can be mapped to `{kind: 'lets-talk-and-play'}` and sent to `writer.writePart`.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75 (from `p6-f05-07-lay-out-picture-book` round 1, Medium 3; owner-delegated 2027-01-02: recommended option): a known input for this card. `render`'s overflow `partRef` for a picture book is a string: `body.parts[p].pages[q]` (a story page's text box) or `body.parts[p].title` (a part's tab or running head), indexes from 0 (layout's `StoryPlace`, `render.ts` `STORY_PLACE`). Today generation's `run.ts` `freeVerdict` treats any string `partRef` as final, so an over-long story page would fail the whole attempt after its pictures are made. This card maps either string to `{kind: 'story-part', part: p, pages}` in `run.ts`, so that the page's part is rewritten, not final; the same mapping covers a title. The section's id is `lets-talk-and-play`, the validator's name. See `p6-f05-07`'s handoff log, 2027-01-01.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75 (from `p6-f05-07-lay-out-picture-book` round 2, Medium 2, folded by its fix card `.f1-worksheet-item-text` as a coordinator exception to rule 6, 2027-01-02): a known input. In the writer's shape (tip headings, the worksheet's instructions, every extra ordered) "Let's talk and play" takes 4 pages, not the 3 `writer/picture-plan.ts:10` counts (2.59 of a page, rounded up): tips, worksheet, quiz and questions each end on their own page. So `picturePlan` is one page short whenever all four extras are ordered: an N=24 order plans 16 story pages for a 25-page book (N+1) and the renderer makes 26 (N+2), inside N to N+2 with no slack left, so any further growth costs a fit render. This card's plan or fit takes the 4 pages into account.
- 2027-01-02 s-Prashants-MacBook-Pro-54179e75: claimed.
