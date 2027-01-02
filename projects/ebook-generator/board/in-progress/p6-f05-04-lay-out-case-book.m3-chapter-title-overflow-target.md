---
id: p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target
title: "Case book chapter titles: a too-long title is refused or rewritten where it is written, not charged to case 1"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/writer/prompts/case.ts, ebook-app/src/modules/writer/checks.ts, ebook-app/src/modules/writer/index.ts, ebook-app/test/writer-case.test.ts, ebook-app/src/modules/render, ebook-app/test/render-case.test.ts]
depends_on: [p6-f05-04-lay-out-case-book.f1-case-table-shape.f1-label-order-on-page]
milestone: B
repo: ebook-app
severity: Medium
source: review of p6-f05-04-lay-out-case-book round 2, 2026-12-31 (findings 3)
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2027-01-02T08:01:09+0530
branch: card/p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target
created: 2026-12-31
---

# p6-f05-04-lay-out-case-book.m3-chapter-title-overflow-target — Case book chapter titles: a too-long title is refused or rewritten where it is written, not charged to case 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 2 finding 3 of `p6-f05-04-lay-out-case-book`. The band's overflow mark names the chapter's first case (`{kind: 'case', chapter, case: 0}`),
because `PartRef` has no member for an outline's chapter title, so the run's rewrite path writes case 1 again and never shortens
the title. Depends on `p6-f05-04-lay-out-case-book.f1-case-table-shape`, which holds `prompts/case.ts` and `checks.ts` first and is the split chain's last card. If the
route chosen is a `PartRef` member for the outline (book-model, `src/modules/book-model/types.ts`, not the schema), the card
first widens `modules:` by book-model and `generation` and takes `p6-f05-12-app-on-book-schema-2` (which holds book-model) as a
dependency; the length-limit route needs neither.

## Acceptance criteria

- [ ] AC1 — Finding 3 (Medium), verbatim: "| 3 | Medium | book.typ:563 (the band's `<overflow>` mark, `partRef` = the first case's) | The band's mark is bounded but misattributed. PartRef has no chapter-title member, so the run's rewrite path (generation/run.ts `freeVerdict` → `rewrite`) will write case 0 again. That never shortens the title. Each attempt then spends case 0's 2 regenerations and fails, naming "case 1 of chapter 1". It does not loop: REGENERATIONS bounds it, and a later attempt writes a new outline. | Real Typst: the band holds about 91 to 104 English characters (en, 105 characters: overflow neededPt 70.55, boxPt 51.84) and more than 107 Hindi characters with no overflow. So it takes a title over about 100 characters. Acceptable as a known input to p6-f05-09 if it is recorded there. Alternatives are a PartRef for the outline, or a length limit in the outline prompt. Neither is in this card's modules. Follow-up card. |"
  Done when either (a) the case outline prompt sets a length limit on a chapter title that the band holds in its two-line style
  (English and Hindi measured, the limit stated with its evidence), and a writer check refuses a longer one and re-asks the outline,
  with tests that fail on the code as it is; or (b) the outline's chapter title gets its own `PartRef` member, the band's mark
  names it, and the rewrite path rewrites the outline's title, with tests that fail on the code as it is. The card states which
  and why.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f05-04-lay-out-case-book.md` | §Review: the round 2 verdict |
| `ebook-app/src/modules/writer/prompts/case.ts` (`caseOutlinePrompt`), `ebook-app/src/modules/writer/checks.ts` | route (a) |
| `ebook-app/src/modules/render/adapters/typst/book.typ` (`band`), `ebook-app/src/modules/book-model/types.ts` (`PartRef`) | route (b) |
| `board/todo/p6-f05-09-attempt-makes-every-type.md` §Handoff log | the known input recorded there |

## Out of scope

- The running head (`p6-f05-04-lay-out-case-book.m2-running-head-width`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f05-04-lay-out-case-book` round 2 finding(s) 3 (rule 6, code card; coordinator's instruction).
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-865e0122: route (a), owner-delegated 2027-01-02: recommended option (a). Why: route (b) needs a `PartRef` member in book-model plus `generation`'s rewrite path, two modules outside the card, held by `p6-f05-12-app-on-book-schema-2`'s line of work (the cover card `bug-case-cover-long-title-spill` stopped on the same ground); (a) stays in the writer and stops the long title before any render. `modules:` widened, before work started, by `ebook-app/src/modules/writer/index.ts`: the case outline's judge (`caseOutline`'s `ask` callback) lives there, not in `checks.ts`, so the check in `checks.ts` needs one call there (claim-protocol.md §Exit codes, row 0: widen before work starts). No card in `in-progress/` or `review/` holds the writer.
