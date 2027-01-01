---
id: p6-f08-04-download-a-version.m2-link-retention
title: "Delete expired library_links rows by a retention rule, tested"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/library, ebook-app/test/library-link-retention.test.ts]
depends_on: [p6-f08-04-download-a-version]
milestone: C
repo: ebook-app
source: review of p6-f08-04-download-a-version round 1, 2027-01-02
created: 2027-01-02
claimed_by:
claimed_at:
branch:
---

# p6-f08-04-download-a-version.m2-link-retention — Delete expired library_links rows by a retention rule, tested

## INDEX
1. [Goal](#goal)
2. [The findings, verbatim](#the-findings-verbatim)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

`library_links` keeps every expired row until its version is deleted, and any number of links may be asked for (feature 08 AC8, D2), so the table grows without bound (round 1 Medium 4). This card adds a retention rule in `library` (a new migration if a column or index is needed) that deletes rows whose `expires_at` has passed, on `library`'s injected clock, never the database's `now()`, and tests it.

This is a follow-up card (`.m<n>`, `review-loop.md` §Follow-up cards) of `p6-f08-04-download-a-version` round 1 (PASS, 2027-01-02; the verdict is on that card's `## Review`). It is not a member of a split-code chain: its branch starts from main.

## The findings, verbatim

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | `src/modules/library/links.ts:67`, `migrations/005-links.sql:4` | `library_links` has no retention rule. Expired rows stay until their version is deleted, and AC8/D2 allow any number of requests. | A signed-in script posting once a second adds about 86,400 permanent rows a day. Nothing in the plan, the map or account-deletion removes expired rows. |

## Acceptance criteria

- [ ] AC1 — Finding 4 (Medium) closed: a `library` call (and, if needed, a new migration under `src/modules/library/migrations/`) deletes every `library_links` row whose `expires_at` is at or before `library`'s clock, and no other row; a link still in its 15 minutes keeps opening; the call and who runs it (the worker's schedule or an existing sweep) are named in the handoff log and the module map's `library` row.
- [ ] AC2 — Tests: rows before, at and after the 900 s edge; 10,000 expired rows deleted in one call within a stated bound; a live link untouched; the database's own time never used (a mocked clock far from the real date).
- [ ] AC3 — Every new test fails first; `tsc --noEmit`, `npm test` and `npm run build` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `projects/ebook-generator/board/done/p6-f08-04-download-a-version.md` §Review (round 1), §Handoff log | the findings and what the link built |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface rows 1-3 | the link's shape |
| `projects/ebook-generator/architecture/account-deletion.md` | links go with the user's or the book's versions |

## Out of scope

- The direct route → `p6-f08-04-download-a-version.m1-retire-direct-route`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: filed by `p6-f08-04-download-a-version` at its close, on the coordinator's instruction (2027-01-02). Not claimed.
