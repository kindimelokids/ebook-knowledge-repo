---
id: p4-02-book-schema
title: "The book schema: one JSON Schema for every book, its parts, versions and languages"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/book-schema.json, projects/ebook-generator/architecture/book-schema.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T02:25:12+0530
branch: 
created: 2026-12-23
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

- [ ] AC1 — `architecture/book-schema.json` (JSON Schema 2020-12) describes a book of each of the four types with every part and extra feature-05 names, images (generated, uploaded, kept or restyled), captions, the copyright page, the disclaimer page, back cover and wrap cover text, versions, and the language with its script direction.
- [ ] AC2 — One sample book per type and the Hindi and Urdu samples of `design/book-themes/` are written as JSON and validate against it; a broken copy of each fails (the command and its output in `book-schema.md`).
- [ ] AC3 — `book-schema.md` traces every field to the feature criterion that needs it, and names each editable field with its limit (the back-cover description's character cap, owner 2026-12-23).
- [ ] AC4 — No field names a vendor or a library.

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

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
