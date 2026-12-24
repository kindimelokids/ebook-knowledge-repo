---
id: p4-02-book-schema
title: "The book schema: one JSON Schema for every book, its parts, versions and languages"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/architecture/book-schema.json, projects/ebook-generator/architecture/book-schema.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T02:25:12+0530
branch: 
created: 2026-12-23
review_round: 1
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
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (architect): wrote `architecture/book-schema.json` (1029 lines; schema lines 1-601, then six sample books in `examples`) and `book-schema.md` (256 lines); pre-flight against reviewer-architecture §Schema card, 3 fixed; AC1, AC3, AC4 met; AC2 waits for a JSON Schema validator (none on this Mac, none installed; command and interim subset-check output in `book-schema.md` §Validation run); owner questions Q1-Q3 and a cross-version-check gap for the module map in `book-schema.md`.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9 (orchestrator): AC2 run with jsonschema 4.26.0 (owner's yes to install, scratch venv): 6/6 samples valid, 6/6 broken copies fail; output pasted into §Validation run, replacing the interim UNVERIFIED result. architecture/INDEX.md rows added.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. Owner questions Q1-Q3 in book-schema.md go to the owner at review.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
