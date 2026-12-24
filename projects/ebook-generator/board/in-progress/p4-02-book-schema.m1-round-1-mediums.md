---
id: p4-02-book-schema.m1-round-1-mediums
title: "Book schema: the round-1 Mediums and Lows"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/book-schema.json, projects/ebook-generator/architecture/book-schema.md]
depends_on: [p4-02-book-schema]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:53:47+0530
branch: 
created: 2026-12-24
---

# p4-02-book-schema.m1-round-1-mediums — Book schema: the round-1 Mediums and Lows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-02-book-schema` round 1 had 6 Medium and 2 Low findings (quoted on its done card). Rule 6 makes each a card. Finding 2 waits on the owner's answer to the schema's Q2.

## Acceptance criteria

- [ ] AC1 — Findings 2, 3, 4, 6, 7, 8 and 9 of `p4-02-book-schema`'s round 1 are closed in the schema and its doc, each shown by a broken or legal book run through the installed validator (`scratchpad/venv-js`).
- [ ] AC2 — The §Validation run is re-run and its output replaced; architecture/INDEX.md counts exact.
- [ ] AC3 — Round-2 Medium of `p4-02-book-schema` (quoted on its done card): the three profile-to-disclaimerPage rules are enforced in the schema or listed in §What the schema does not check, each shown by a book the validator rejects or the list names.
- [ ] AC4 — book-schema.md no longer calls the cross-version rules a module-map gap (its lines ~150-153, 167): the module map (after p4-01…m1) gives them to `library.addVersion`; point there.
- [ ] AC5 — The owner's answers of 2026-12-24 (HANDOFF §Decisions) are in the schema and doc: captions editable (Q1); text-only editing, so every part count is fixed at the ordered shape and the editor refuses adding or removing parts (Q2); a per-chapter intro field for the course type as schema 1.1 (Q3); the back-cover description 1-4 paragraphs (C12, owner-confirmed). Q1-Q3 move from questions to decisions, credited to the owner.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-02-book-schema.md` | the findings |

## Out of scope

- Cross-version rules (on p4-01…m1).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-02-book-schema`'s round-1 FAIL (its Mediums and Lows).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
