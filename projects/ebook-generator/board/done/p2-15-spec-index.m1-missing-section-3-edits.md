---
id: p2-15-spec-index.m1-missing-section-3-edits
title: "p2-15: edits the feature cards asked for that SIGN-OFF.md §3 leaves out"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-15-spec-index]
repo: knowledge-repo
severity: Medium
source: p2-15-spec-index review round 1, 2026-12-23 (finding 4)
created: 2026-12-23
---

# p2-15-spec-index.m1-missing-section-3-edits — p2-15: edits the feature cards asked for that SIGN-OFF.md §3 leaves out

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

SIGN-OFF.md §3 is p2-20's edit list, but some edits the feature cards' notes for p2-15 asked for are not on it: (a) feature-05: the print title page, the blank last page and the wrap cover with its spine; feature-12: which side of the Urdu wrap cover the front is on (p2-09…f1-print-interior-covers); (b) feature-02: the preview is kept in the order's version only; feature-10: a whole-book fix may regenerate previewed parts (p2-05…f1.f1-previewed-vs-not-rewritten); (c) feature-04 AC4 or SPEC F7: an unshowable character blocks a save (p2-05…f1-preview-free-checks); (d) R49's wording (p2-05-feature-04-validator, assumption A1); (e) feature-05 Q5 into HANDOFF's decisions (p2-06).

## Acceptance criteria

- [ ] AC1 — Each of (a) to (e) is in SIGN-OFF.md §3 (or §2 if two answers clash), with its source card.
- [ ] AC2 — Every card's "Owner answers for p2-15" and "Notes for p2-15" is checked again against §2 and §3, and any other gap added.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SIGN-OFF.md` | named in the goal |
| `the done cards named in the goal` | named in the goal |
| `board/done/p2-15-spec-index.md` | round 1 finding 4 |

## Out of scope

- Every other finding of `p2-15`'s reviews. Behaviour in SPEC.md and feature-file criteria (that is `p2-20`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Review — outcome: FOLDED into projects/ebook-generator/specs/known-issues-spec.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/known-issues-spec.md.

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-15-spec-index` round 1 (finding 4, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
