---
id: p4-02-book-schema
title: "The book schema: one JSON Schema for every book, its parts, versions and languages"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/book-schema.json, projects/ebook-generator/architecture/book-schema.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T02:25:12+0530
branch: 
created: 2026-12-23
review_round: 2
review_lines: 1
---

# p4-02-book-schema — The book schema: one JSON Schema for every book, its parts, versions and languages

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The writer, the validator, the editor, the renderer and the library all read one book. A schema fixed now keeps them in step.

## Acceptance criteria

- [x] AC1 — `architecture/book-schema.json` (JSON Schema 2020-12) describes a book of each of the four types with every part and extra feature-05 names, images (generated, uploaded, kept or restyled), captions, the copyright page, the disclaimer page, back cover and wrap cover text, versions, and the language with its script direction.
- [x] AC2 — One sample book per type and the Hindi and Urdu samples of `design/book-themes/` are written as JSON and validate against it; a broken copy of each fails (the command and its output in `book-schema.md`).
- [x] AC3 — `book-schema.md` traces every field to the feature criterion that needs it, and names each editable field with its limit (the back-cover description's character cap, owner 2026-12-23).
- [x] AC4 — No field names a vendor or a library.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/specs/features/feature-05-book-types.md` | parts, extras, page sizes |
| `projects/ebook-generator/specs/features/feature-07-editor.md` | editable fields and limits |
| `projects/ebook-generator/specs/features/feature-08-library.md` | versions, files |
| `projects/ebook-generator/design/book-themes/INDEX.md` | the samples to write as JSON |

## Out of scope

- The database schema of accounts and payments (module map and later ADRs).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-24, 3 items fixed (extras optional made explicit, Paragraphs and Lines traced, page bounds traced to R11).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: FAIL (0 Critical, 1 High, 6 Medium, 2 Low), reviewer-architecture, 2026-12-24, pinned da2957c
  ```
  VERDICT: FAIL
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | High | book-schema.json:108-153 (Profile); .md:208-209 (C2) | Profile omits the topic, the order-time "not medical, legal or financial" confirmation and the kinds the topic check found (f04 Data in); a rewrite or AI check cannot get them (edits/generation cannot call orders; validator.judge takes only content): breaks f04 AC16, AC24-26, f07 AC20, AC29 |
  | 2 | Medium | .json:213-218; .md:226-228 (C12) | back-cover description accepts 1-4 paragraphs; f05 AC6 says 3 or 4; whether a user may change a count is the owner's Q2 |
  | 3 | Medium | .json:14 vs .md:194-196 | JSON promises every 1.x schema accepts every 1.x document; additionalProperties:false makes 1.0 reject 1.1 |
  | 4 | Medium | .md:136-146 | several cross-part rules within one BookContent are expressible (if/then, contains): extras vs extrasOrdered, letsTalkAndPlay, Mcq.answer within options, one wording per kind |
  | 5 | Medium | .md:144-146 | cross-version rules (and the disclaimer keeping its order-time wording) have no owner module or card; library.addVersion takes no madeFrom |
  | 6 | Medium | .json:73-87 | the free preview (contents + chapter 1) has no shape and is not deferred |
  | 7 | Medium | .json:30-33 (Text) | "^[^\r\n]*$" accepts a trailing \n under Python re.search; U+2028 and U+0085 pass |
  | 8 | Low | .md:224 (C10) | a paid AI image swap labelled "edit"; f07 treats it as a paid AI action; no rejected alternative |
  | 9 | Low | .md:19 | INDEX entry 10 has no "when" clause |
  Validation run reproduced; 48 own broken books fail, 13 legal edge cases pass; C1-C16 labelled; no vendor names; the JSON is data, not a document; INDEX exact.
  ```
Fixes before round 2:

| # | Finding | Fix | Reproduced? | Verified by |
|---|---|---|---|---|
| 1 | High: Profile omits the topic, the order-time not-sensitive confirmation and the topic-check kinds | Profile gains required `topic`, `sensitiveTick`, `confirmedNotSensitive`, `topicCheckKinds`, and `orderedAt` (f04 AC12 wording in force at order time), each traced; three in-Profile rules enforced; six samples updated; sweep table §Order facts later versions read | yes: a rewrite path had no source for them | §Validation run re-run with jsonschema 4.26.0: 6 samples valid, 8 broken copies fail (2 new: topic removed; case book unticked with medical found and no confirmation) |

- Round 2: PASS (0 Critical, 0 High, 1 Medium, 0 Low), reviewer-architecture, 2026-12-24, pinned b5ad09d
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | 1 | Medium | book-schema.md:140-152; .json:73-107 | three new profile-to-disclaimerPage rules (ticked book has a page; confirmed book has none; addedBecause "tick" only when sensitiveTick) are neither in the schema nor in §What the schema does not check |
  Round-1 High closed; validation run reproduced (6 valid, 8 broken fail); own tests: 23 broken fail, 19 legal pass; sweep rows spot-checked; no regression; INDEX exact.
  ```

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): wrote `architecture/book-schema.json` (1029 lines; schema lines 1-601, then six sample books in `examples`) and `book-schema.md` (256 lines); pre-flight against reviewer-architecture §Schema card, 3 fixed; AC1, AC3, AC4 met; AC2 waits for a JSON Schema validator (none on this Mac, none installed; command and interim subset-check output in `book-schema.md` §Validation run); owner questions Q1-Q3 and a cross-version-check gap for the module map in `book-schema.md`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (orchestrator): AC2 run with jsonschema 4.26.0 (owner's yes to install, scratch venv): 6/6 samples valid, 6/6 broken copies fail; output pasted into §Validation run, replacing the interim UNVERIFIED result. architecture/INDEX.md rows added.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Owner questions Q1-Q3 in book-schema.md go to the owner at review.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to in-progress/. round 1 FAIL: fix the High
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): round-1 High fixed: Profile gains topic, orderedAt, sensitiveTick, confirmedNotSensitive, topicCheckKinds (traced, rules on tick/confirm/kinds and case headings in the schema); six samples updated; §Validation run re-run with jsonschema 4.26.0, 6/6 valid, 8/8 broken copies fail (two new); new §Order facts later versions read (sweep). book-schema.json 1127 lines (schema 1-664), book-schema.md 292 lines.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 2). round-1 fixes made; round 2 next
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: round 2 PASS; the Medium added to `p4-02-book-schema.m1-round-1-mediums` as AC3. Owner questions Q1-Q3 (and C12's paragraph count) asked next.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 2)
