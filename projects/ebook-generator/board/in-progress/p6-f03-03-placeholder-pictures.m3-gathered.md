---
id: p6-f03-03-placeholder-pictures.m3-gathered
title: "Placeholder pictures: a vertical tab or form feed between drawn words is refused although the picture would draw it"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
severity: Low
modules: [ebook-app/src/modules/images/adapters/placeholder/draw.ts, ebook-app/test/images.test.ts]
depends_on: []
milestone: side
repo: ebook-app
source: review of p6-f03-03-placeholder-pictures.m2-gathered round 1, 2026-12-30 (finding 1)
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-30T20:13:36+0530
branch: card/p6-f03-03-placeholder-pictures.m3-gathered
created: 2026-12-30
---

# p6-f03-03-placeholder-pictures.m3-gathered — Placeholder pictures: a separator `\v` or `\f` is refused although it is never drawn

Implementer effort: Sonnet high. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p6-f03-03-placeholder-pictures.m2-gathered` round 1 (PASS), Low 1, word for word (review-loop.md §Follow-up cards).

## Acceptance criteria

- [ ] AC1 — Finding 1 (Low), verbatim below. Done when white space between the drawn words is not checked (only the words themselves are), with a test that `'a\u000Bb'` and `'a\u000Cb'` are drawn; the m1 test that expects `description: 'a\u000Cb'` to be refused is then changed (owner-delegated 2026-12-30: recommended option, accept separators that are never drawn; coordinator).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/images/adapters/placeholder/draw.ts:36 | `drawnText` keeps the whitespace between the first 8 words, so `\v` and `\f` used as separators are still checked. But `overlaySvg` (line 113) draws `trim().split(/\s+/)…join(' ')`, so separators never reach the SVG. The card's pre-flight says this is deliberate, and AC2 says only the drawn words should be checked. | The description `'a\u000Bb'` (or `'a\u000Cb'`) is refused as a typed failure. In a probe, `drawPicture` drew it without error. The refusal is conservative and typed, so no harm results. This is the same class of finding as the original Low 4. |

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/images/adapters/placeholder/draw.ts` | AC1 |
| `ebook-app/test/images.test.ts` | AC1 |

## Out of scope

- The NUL check on the whole description: Postgres refuses it, so it stays.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: pending

## Handoff log

- 2026-12-30 coordinator: filed from `p6-f03-03-placeholder-pictures.m2-gathered` round 1 (PASS) Low 1.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
