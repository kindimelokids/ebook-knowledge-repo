---
id: p6-f05-06-lay-out-how-to-book.m3-achieve-box-long-list
title: "How-to: a long 'what you will achieve' or 'what you need' runs across pages without leaving its box"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/render]
depends_on: [p6-f05-06-lay-out-how-to-book]
milestone: side
repo: ebook-app
severity: Low
source: review of p6-f05-06-lay-out-how-to-book round 1, 2026-12-31 (finding 4)
claimed_by: 
claimed_at: 
branch: card/p6-f05-06-lay-out-how-to-book.m3-achieve-box-long-list
created: 2026-12-31
---

# p6-f05-06-lay-out-how-to-book.m3-achieve-box-long-list — How-to: a long 'what you will achieve' or 'what you need' runs across pages without leaving its box

## INDEX
1. [Goal](#goal)
2. [The finding](#the-finding)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Gathered: Low 4 of `p6-f05-06-lay-out-how-to-book` round 1. The achieve box is given a height measured before layout, so an achieve text or a needs list far beyond the fit rule's length breaks badly across pages. Milestone side: only content of about 400 words, far beyond the fit rule's 30, shows it, and nothing is clipped or lost.

## The finding

Verbatim, from `p6-f05-06-lay-out-how-to-book` round 1 (its §Review):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | ebook-app/src/modules/render/adapters/typst/book.typ:968-977 | The "what you will achieve" box is given a fixed height, measured before layout. When it runs past a page, its last line falls outside the tinted box. A long "what you need" list leaves empty tinted boxes across 3 pages. | Only with about 400 words, far beyond the fit rule's 30. Nothing is clipped or lost. |

## Acceptance criteria

- [ ] AC1 — Given a how-to chapter whose "what you will achieve" or "what you need" runs past a page, when it is rendered with the real engine, then every line of the achieve text is drawn inside its tinted box and no empty tinted box is drawn on any page, with a real-Typst test that fails on the code as it is.
- [ ] AC2 — Given the how-to sample, then its pages are unchanged (25 pages, chapters on 5, 11 and 17; `render-how-to.test.ts` passes unchanged).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/board/done/p6-f05-06-lay-out-how-to-book.md` §Review | the round 1 verdict |
| `ebook-app/src/modules/render/adapters/typst/book.typ` (`howto-chapter`, the two columns) | the box |
| `ebook-app/test/render-how-to.test.ts` | the tests to extend |
| `projects/ebook-generator/design/book-themes/how-to-guide/style-spec.md` §Chapter pages | `.cols` |

## Out of scope

- The fit rule's lengths (`writer`, `p6-f05-09`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-54179e75: filed from `p6-f05-06-lay-out-how-to-book` round 1 finding 4 (coordinator's instruction).
