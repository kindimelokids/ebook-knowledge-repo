---
id: p2-06-feature-05-book-types
title: "Feature file 05: Lay out a book by its type"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-01-spec, p2-14-spec-leftovers, p2-16-spec-leftovers-2, p2-17-spec-leftovers-3, p2-18-spec-leftovers-4, p2-19-spec-leftovers-5]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-68a4addf
claimed_at: 2026-12-22T10:37:21+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-06-feature-05-book-types — Feature file 05: Lay out a book by its type

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`specs/features/feature-05-book-types.md` holds the acceptance criteria for flow F5 of `specs/SPEC.md`, so a
test-writer can write failing tests from it without asking anyone.

## Acceptance criteria

- [x] AC1 — The file follows `factory/templates/feature.md`, and covers every step, success state and failure
      mode of F5 in SPEC.md, and every requirement (R-id) and NFR that F5 names.
- [x] AC2 — Every criterion is `Given / when / then` and observable; at least one is an error path.
- [x] AC3 — Every criterion traces to SPEC.md's R-ids, KICKOFF, a citable research claim, or an owner answer with
      its date. Anything SPEC.md leaves open is asked of the owner (`spec-interview`), never guessed; no `TBD`.
- [x] AC4 — No implementation choice. SPEC.md and `specs/INDEX.md` are not edited here (`p2-15` does it).
      A gap SPEC.md leaves is asked of the owner and recorded on this card for `p2-15` to carry into SPEC.md.

### What changed, per criterion

| AC | Change | Checked by |
|---|---|---|
| AC1 | `specs/features/feature-05-book-types.md` (274 lines) from `factory/templates/feature.md`: F5's trigger (every version, intro), steps (AC1–AC26: covers, contents, chapters in type order, extras, images, disclaimer page; the four templates in B–E), success (AC27; N3, N5) and both failure modes (AC28 generated/rewritten/fixed, AC29 user's edit); R3, R18, R6, R46, R33, N3, N5 cited | each F5 clause mapped to an AC in the Traceability table |
| AC2 | 31 criteria, all Given/when/then; error paths AC28–AC31 | read each AC |
| AC3 | Traceability row per AC: SPEC R-ids, KICKOFF §3/§6, `book-design` claims (PARTIAL ones in safe form), owner 2026-12-22 (Q1–Q12), owner-delegated 2026-12-22 (D1–D9); assumptions A1–A7 kept apart; no TBD | grep TBD: none |
| AC4 | No library, schema or API; theme values left to Phase 3, words per page and image counts to Phase 4; SPEC.md, TRACEABILITY.md, INDEX.md untouched; gaps listed below for `p2-15` | `git diff --stat` shows only the feature file and this card |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/templates/feature.md` | the shape |
| `specs/SPEC.md` | F5, its R-ids, NFRs and constraints |
| `specs/TRACEABILITY.md` | the R-ids the flow cites, with their sources |
| `KICKOFF.md` §3, §6 | settled decisions the criteria trace to |
| `research/book-design.md` C3.3, C5, C6.1, C7.2, C8, C9 | the template research and the rows F5 and N5 cite; read the matching `verification-*.md` verdicts |

## Out of scope

- Other flows' feature files; prices as numbers (Phase 4).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-23, 3 items fixed (AC2 contradicted feature-08's blank last print page; AC28 lacked feature-07 AC21's rewritten-part-only rule; AC13 relied on a topic-check result nobody records).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-01-spec` (AC5).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: load list and AC4 changed by `p2-14` (round 1 finding 13 of `p2-01`).
- 2026-12-22 s-Prashants-MacBook-Pro-68a4addf: claimed.
- 2026-12-23 s-Prashants-MacBook-Pro-68a4addf: wrote `feature-05-book-types.md` after 12 owner questions in 3
  `AskUserQuestion` calls (2026-12-22); a fourth call was stopped, and the owner then told the coordinating
  session to go ahead with the recommended approach, so D1–D9 are delegated.

  **Owner answers for p2-15** (Q1–Q12 owner 2026-12-22; each in the feature file's Open questions). What each
  changes outside this file:
  - Q1–Q4 — The four section templates (course: opener page, numbered sections, Tip / Key point boxes, summary;
    case book: one page per case, seven parts; how-to: achieve, need, steps, mistakes, check; picture book: one
    picture and 1–3 sentences per page, titled parts). → SPEC F5 steps, glossary "Book type".
  - Q5 — Case books on non-medical topics use the same seven slots with neutral names. → SPEC F5, KICKOFF §3's
    medical seven parts generalised (record in HANDOFF decisions).
  - Q6 — Picture-book extras come once, at the end ("Let's talk and play"). → SPEC F2 step 2 ("after each
    chapter" is not so for picture books), R2.
  - Q7 — Extras order tips, worksheet, MCQs, QnA, checklist; all answers in one answer key at the back. → SPEC F5
    steps, R33.
  - Q8 — Every book has a title page and a copyright page. → SPEC F5 steps (the parts list), KICKOFF §6 list.
  - Q9 — The disclaimer page is its own page after the copyright page. → SPEC F5 steps, C6.
  - Q10 — Chapters start on the next page; no blank page is ever added. → N3 / F5.
  - Q11 — Required image places (cover, course chapter opener, case photo, picture-book page) in every tier;
    optional ones up to the tier's count, no gap. → R6, F6, Left to Phase 4 ("image counts per tier" must be at
    least the required places, A5).
  - Q12 — One fixed theme per type. → N5, glossary ("Theme").

  **Owner answers for p2-15, continued: delegated** (recorded as "owner-delegated 2026-12-22: recommended
  option"; the owner reviews them at the Phase 2 sign-off):
  - D1 (delegated) — Back cover. Weighed: (a, recommended) title, a 3–4 paragraph description written with the
    book, author, barcode area clear; (b) also an author bio from a new F2 field; (c) title and author only.
    Chose (a): matches the covers seen (`book-design` C5.7) with no new field. → SPEC F5 steps. **Gap:**
    feature-07 AC7 does not let the user edit the description (nor does KICKOFF §3's editable list); `p2-15`
    should ask the owner whether it is editable.
  - D2 (delegated) — Case grouping. Weighed: (a, recommended) chapters by category, title bar on the first case
    page, extras after each chapter; (b) one A to Z run, extras once at the end. Chose (a): keeps "extras after
    each chapter" (F2) for every text type. → SPEC F5.
  - D3 (delegated) — A user's edit that overflows a fixed-size place. Weighed: (a, recommended) cannot be saved
    until it fits; (b) saves with a warning, type set smaller. Chose (a): (b) breaks N5. → SPEC F7 failure modes
    and R28 (a second save-blocking check besides the page count).
  - D4 (delegated) — Extras per chapter. Weighed: (a, recommended) fixed 3 tips, 1 worksheet, 5 MCQs, 3 QnA,
    4 checklist statements; (b) scaled to chapter length; (c) set by tier. Chose (a): one number per extra is what
    feature-04 AC8 can check, and the page use is predictable. → SPEC F2 step 2, R2.
  - D5 (delegated) — Page size per type. Weighed: (a, recommended) A4 course and case book, 6×9 in how-to,
    8.5×8.5 in picture book; (b) A4 for all; (c) letter size. Chose (a): the sizes the research names per kind
    of book (`book-design` C4.2, C6.1). IngramSpark's support for A4 and 8.5×8.5 is `UNVERIFIED` (A6). → SPEC
    F5, a new R-id; Phase 4 check.
  - D6 (delegated) — Which case headings a book gets. Weighed: (a, recommended) the order-time topic check
    records medical or not, kept for every version; (b) the AI judge's finding; (c) a field on the order form.
    Chose (a): settled before writing and stable across versions, no new field. → SPEC glossary "Topic check"
    and F2 (it must record "medical" on its own for case books).
  - D7 (delegated) — Captions. Weighed: (a, recommended) section and step images only; (b) every image; (c) none.
    Chose (a): images that explain need a caption; covers, openers, case photos and picture pages do not. → SPEC
    F6.
  - D8 (delegated) — Copyright page. Weighed: (a, recommended) ©, year, author as holder, title, nothing of the
    app; (b) also "made with" the app. Chose (a): R21, the user owns and sells the book. → SPEC F5.
  - D9 (delegated) — Case book contents page. Weighed: (a, recommended) chapters and every case; (b) chapters
    only. Chose (a): a reference book is looked up by case. → SPEC F5.
- 2026-12-23 s-Prashants-MacBook-Pro-68a4addf: released to review/ (round 1). AC1: F5 trigger, steps, success, failures and R3/R6/R18/R46/N3/N5 in AC1-AC31, templates in B-E; AC2: all GWT, error paths AC28-AC31; AC3: traceability row per AC, Q1-Q12 owner 2026-12-22, D1-D9 delegated, no TBD; AC4: no implementation, SPEC untouched, gaps recorded for p2-15
