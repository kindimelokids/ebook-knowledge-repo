---
id: p2-q4-practice-mix-by-type.f1-book-schema-practice
title: "Fix surviving finding — book-schema-practice: the changes table leaves out the book schema and book-model"
phase: 2
agent: spec-writer
status: done
modules: [projects/ebook-generator/specs/features/feature-05-practice.md, projects/ebook-generator/specs/features/known-issues-f05.md, projects/ebook-generator/specs/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p2-q4-practice-mix-by-type
depth: 1
source: review of p2-q4-practice-mix-by-type round 2, 2026-12-31
created: 2026-12-31
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-31T01:01:33+0530
branch: 
review_round: 1
review_lines: 1
---

# p2-q4-practice-mix-by-type.f1-book-schema-practice — fix surviving finding: book-schema-practice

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

Paste the reviewer's row and its concrete failure from `p2-q4-practice-mix-by-type`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/specs/features/feature-05-practice.md:136-151 (Changes other files need); known-issues-f05.md:184-186 (Modules tag) vs architecture/book-schema.md:46-48, :97-99, architecture/book-schema.json:379-382, and the built ebook-app/src/modules/book-model/book-schema.json:381 | The changes table is not complete. It leaves out the book schema and the `book-model` module. book-schema.md:47 says the extras' counts "3 tips, 1 worksheet, 5 MCQs, 3 QnA, 4 checklist statements" never change, in any version. The schema, both in architecture and already built in the app, fixes `mcqs` at minItems 5 / maxItems 5 and `qna` at 3/3. It also has nowhere to put an assertion-reason, short-answer, numerical, case-based or long-answer item, a mark value, a case passage, or a worked example's five labelled parts (a section holds only paragraphs, a figure and Tip/Key point callouts). `writer/schemas.ts` copies these definitions. The known-issues section's Modules tag leaves out `book-model`, so §Finding every list does not send this section to any `book-model` planning card. | A planner works from the table and the list, and schedules writer, validator and layout cards. Take the demo-sized book, N=62, c=8, s=7. AC32 asks for 7 MCQs, but the built `book-model.validate` and the writer's strict schema allow exactly 5. So either every such attempt fails AC8/AC41 and the order is refunded, or the writer card stops halfway because module rules keep it out of `book-model` and a schema version bump has to be re-planned. Every course, case or how-to book with s ≥ 6 is affected, and so is every curriculum book whatever its s, because its new formats have no field. |

Round 2 verdict: `p2-q4-practice-mix-by-type`'s §Review, Round 2 (2026-12-31, a fresh `reviewer-spec`, Opus 5.5 high).

**Direction (owner-delegated 2026-12-31: recommended option, the coordinator's):** add rows for the book schema
(`architecture/book-schema.md`, `book-schema.json`) and `book-model` to feature-05-practice.md §Changes other files
need, saying what the schema needs: the extras' counts set per book by AC32 to AC34 and AC37, not fixed (no
`minItems`/`maxItems` of 5 and 3); one item kind per exam format (MCQ, assertion-reason, short answer, numerical,
case-based, long answer), each carrying its marks; a case-based item's passage; and a worked example's five labelled
parts (Given, Formula, Substitution, Answer, Check) in a section. Note that this needs a book-schema version bump,
made through an architecture card (Phase 4 kind, `reviewer-architecture`), not by this spec card. Add `book-model` to
the known-issues-f05.md section's Modules tag and its INDEX line, so §Finding every list sends the section to a
`book-model` planning card.

## Reproduction

```sh
cd /Users/prashantkumar/projects/ebook/knowledge-repo   # or any board checkout
grep -n "book-schema\|book-model" projects/ebook-generator/specs/features/feature-05-practice.md
sed -n '/^## p2-q4-practice-mix-by-type/,/^1\. /p' projects/ebook-generator/specs/features/known-issues-f05.md | grep -n "Modules:"
grep -n "minItems\|maxItems" projects/ebook-generator/architecture/book-schema.json | sed -n '1,40p'
```

Observed 2026-12-31: the first grep prints nothing (no schema or `book-model` row in the changes table); the Modules
line names no `book-model`; book-schema.json fixes `mcqs` at 5 and `qna` at 3 items (:379-382, per the verdict).

## Acceptance criteria

- [x] AC1 — Given the reproduction, when it is run, then the first grep prints the new schema and `book-model` rows of
      feature-05-practice.md §Changes other files need, which name: counts set per book by AC32 to AC34 and AC37,
      not fixed; one item kind per exam format, each with its marks; a case-based passage; a worked example's five
      labelled parts; and the book-schema version bump through an architecture card.
- [x] AC2 — The second command's Modules line names `book-model`, the section's INDEX line names it too, and
      `factory/scripts/tests/known-issues-rule.sh` passes.
- [x] AC3 — The class: every module whose schema or stored shape fixes a practice count or lacks a field the
      practice file needs (at least `writer/schemas.ts`, which copies the schema's definitions, per the verdict) is
      checked and named in the table or stated as unaffected, with the file read.
- [x] AC4 — The practice file stays at or under 300 lines; anything that will not fit goes into known-issues-f05.md;
      specs/INDEX.md's line counts match the files.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/specs/features/feature-05-practice.md` §Changes other files need, AC32 to AC38 | the defect |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p2-q4-practice-mix-by-type | the Modules tag |
| `projects/ebook-generator/architecture/book-schema.md` (:40-:100) and `book-schema.json` (extras definitions) | what the schema fixes today |
| `ebook-app/src/modules/writer/schemas.ts` (read only) | AC3's class check |
| `projects/ebook-generator/board/done/p2-q4-practice-mix-by-type.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- The schema change itself and its version bump → an architecture card, which the coordinator seeds; this card only
  records the need.
- Code in `ebook-app`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-31, 1 item fixed (the unaffected
      paragraph had split the changes table in two; moved below it).

| AC | Evidence | Met |
|---|---|---|
| AC1 | feature-05-practice.md §Changes other files need: new rows "architecture/book-schema.md and book-schema.json (`book-model`)" (counts per book by AC32 to AC34 and AC37, no 5/3 `minItems`/`maxItems`; one item kind per exam format with marks; case passage; worked example's five parts; version bump through an architecture card, `reviewer-architecture`) and "`book-model`"; the reproduction's first grep prints both | yes |
| AC2 | known-issues-f05.md §p2-q4-practice-mix-by-type: Modules line and INDEX line 7 name `book-model` (and `render`); bullets 10 and 11 added; `factory/scripts/tests/known-issues-rule.sh` prints "the rule, every list and the four planning files agree" | yes |
| AC3 | Read at app master `2282d2b`: `writer/schemas.ts` (copies `$defs`; `howToSchema` keeps only step `title`/`text`), `writer/prompts/shared.ts:45-46` ("exactly 5" MCQs, "exactly 3" QnA), `book-model` (`book-schema.json:381`, `schema-check.ts`, `types.ts`), `layout/types.ts` `Extra`/`Section`/`WorksheetItem`, `render` book.typ: named in the table. `orders/form-model.ts`, `validator`, `generation/fit.ts`: stated unaffected below the table. Also found: `WorksheetItem` has no answer and no matching/graph kind, `Profile` no curriculum or exam formats: in the book-schema row | yes |
| AC4 | feature-05-practice.md 255 lines, known-issues-f05.md 221; specs/INDEX.md rows 05b and 05 say 255 and 221 | yes |

Architecture card filed: `board/todo/p4-book-schema-practice-fields.md` (architect, `reviewer-architecture`, depends on
this card).

## Review

- Reviewer agent: `reviewer-spec`, Opus 5.5 at `high`. Author: `spec-writer`, Opus 5.5 at `high`.
- Round 1: PASS, 2026-12-31 (a fresh `reviewer-spec`, not a grader of `p2-q4-practice-mix-by-type`)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | specs/features/feature-05-practice.md:155; known-issues-f05.md:218-221 (bullet 11) vs ebook-app/src/modules/layout/types.ts:122-123 | AC3 asks for every stored or composed shape that lacks a field the practice needs. The `layout` row and bullet 11 name `Extra`, `Section` and `WorksheetItem`. They leave out the answer-key page type, which holds only `mcqs` answers and `qna.modelAnswer`. It has no place for worksheet-task answers, the new formats' answers or a numerical's five parts. | A layout card planned from the row and bullet 11 gives the new items a place in chapters, but the answer key still shows only MCQ and QnA answers. The validator checks the answers in the content, not on the page, so the book passes and ships with AC38's answers missing (the I7 problem again). The plan's AC38 mapping would probably catch this, so it is Medium. |
| 2 | Medium | board/todo/p4-book-schema-practice-fields.md:8, :50-52, :54-62 vs architecture/book-schema-notes.md:12, :31 | The new architecture card's `modules` and Files to load leave out `book-schema-notes.md`, which holds the validation run and its broken books. Its must-fail case "chapter 1 has 4 MCQs" starts passing once `minItems` 5 is removed. AC5 also says "the samples include a document the new schema refuses", but `examples` samples must all be valid (notes :12). Refused documents are the notes file's broken books. | The architect's validation run fails on the "4 MCQs" case. Fixing it, or adding AC5's refused document where it belongs, needs a file outside the card's `modules`. That means a module violation or a re-plan, and AC5 as worded asks for something that contradicts the notes file. |
| 3 | Medium | specs/features/feature-05-practice.md:152 (book-schema row) vs architecture/book-schema.json:757-777 (`ExtrasMatchOrder`), :184 (C6) | The row lifts `.qna`'s 3/3 but does not mention `ExtrasMatchOrder`. That rule requires `qna` in every chapter when QnA is ordered and forbids it otherwise. AC33 says a curriculum book with QnA ordered holds no plain QnA but exam-format items instead. The row also does not cite C6 (book-schema.md:184, "AC19's counts (3, 1, 5, 3, 4) ... in the schema"), which states the fixed counts as a choice. | The architect adds exam-format kinds outside `qna`. A curriculum book must then still carry a `qna` array (empty, or plain QnA that AC33 forbids). Also, exam items in a book with QnA not ordered are not forbidden, so AC41's "format the order did not ask for" is left to the validator. `reviewer-architecture` would probably catch this. |
| 4 | Medium | specs/features/feature-05-practice.md:154, :160-163 vs ebook-app/src/modules/writer/case-plan.ts:10, howto-plan.ts:12, :24 | AC3's class check names `writer` schemas.ts and shared.ts. It does not name the case and how-to planners' per-extra sizing constants, which are sized for 5 MCQs and 3 QnA (`EXTRA_WORDS` mcqs: 179, `EXTRA_HUNDREDTHS` mcqs: 95/47). The "unaffected" paragraph names only `generation`'s fit.ts as the sizing that bullet 9's card measures. | A writer card updates the strict schema and the prompt, but the case and how-to page plans still budget for 5 MCQs. With s = 30 (15 MCQs, 8 QnA), chapters overrun their planned pages, and AC27 (N to N+2) fails, leading to a refund. Bullet 9's sizing card is tagged `writer` and may catch this, so it is Medium. |
| 5 | Medium | specs/features/feature-05-practice.md:160 ("`orders` ... unaffected") vs ebook-app/src/modules/orders/profile.ts:19-38 | `orders` is stated unaffected on the strength of form-model.ts alone. But `profileOf` builds the `Profile`, and the book-schema row says the Profile must gain the curriculum and its exam formats with marks. | Once the bump adds those Profile fields, `profileOf` never fills them. Every curriculum book then reaches the writer and validator as a non-curriculum book and silently gets AC35's plain fallback: no exam formats and no marks. A planner who trusts "unaffected" schedules no `orders` change. |
| 6 | Low | board/todo/p4-book-schema-practice-fields.md:48-50 vs adr/0014-drawn-diagrams.md:53, :102 (status proposed) | The architecture card does not mention that ADR 0014 already proposes schema 1.2, which adds `diagram`. ADR 0014 also notes that `writer/schemas.ts` copies section fields automatically. | Both bumps claim "1.2", or one decides minor/major without the other. Module exclusivity on book-schema.json serialises the edits, so this costs a rework of the version notes, not data. |

Notes:
- The book-schema and `book-model` rows match the files they cite; AC1 reproduction grep matches lines 152 and 153.
- AC2: the Modules line and INDEX line 14 list the same ten modules, including `book-model` and `render`.
- AC4: line counts 255 and 221 match INDEX.md.
- The new architecture card follows the template, with observable ACs and an error path.
- Product document card: Mediums and the Low go into known-issues-f05.md.
````

- Folded, as a coordinator exception to rule 6 (2026-12-31), owner-delegated recommended option; nothing left over to copy:
  M1, the `answer-key` page type in feature-05-practice.md's `layout` row and known-issues-f05 bullet 11; M3,
  `ExtrasMatchOrder` and C6 in the book-schema row (exam-format items in place of `qna` when QnA is ordered, forbidden
  when not); M4, the case and how-to planners' sizing constants in the `writer` row and bullet 11; M5, a new `orders`
  row for `profileOf`, `orders` out of "unaffected", bullet 11; M2 and L6 on `p4-book-schema-practice-fields`
  (book-schema-notes.md in its modules and Files to load, AC5's refused documents in the notes file's broken books,
  the ADR 0014 1.2 note). feature-05-practice.md 256 lines, known-issues-f05.md 223; specs/INDEX.md matches;
  `known-issues-rule.sh` passes.
- Closure: Passed (round 1 `VERDICT: PASS`, five Mediums and one Low folded by the spec-writer), 2026-12-31. No app code.

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: created by split.sh from p2-q4-practice-mix-by-type round 2 (depth 1).
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926 (spec-writer): AC1-AC4 met as the Pre-flight shows; filed
  `p4-book-schema-practice-fields`. Next: round 1, `reviewer-spec`.
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: released to review/ (round 1). AC1-AC4 met; filed p4-book-schema-practice-fields
- 2026-12-31 s-Prashants-MacBook-Pro-ab3cb2d4: released to done/. round 1 PASS
