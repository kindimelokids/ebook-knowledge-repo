---
id: p2-15-spec-index.m2-changed-by-gaps
title: "p2-15: Changed-by entries that miss a flow or NFR"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-15-spec-index]
repo: knowledge-repo
severity: Medium
source: p2-15-spec-index review round 1, 2026-12-23 (finding 5)
created: 2026-12-23
---

# p2-15-spec-index.m2-changed-by-gaps — p2-15: Changed-by entries that miss a flow or NFR

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Some ANSWERS "Changes in SPEC.md" entries, and so SPEC.md's "Changed by" lines, miss items they change: N4 lacks feature-11 #13 (SIGN-OFF.md §3 edits N4 for it); N5 lacks feature-04 D4's X11 link; F10 lacks feature-10 O2 (it narrows R50, worded in F10's failure modes); feature-04 D4 leaves out F5 (its success line requires every page to match the template); feature-02 D1 drops the N7 its card listed.

## Acceptance criteria

- [ ] AC1 — Each entry named in the goal names the missing item, and SPEC.md's "Changed by" lines are rebuilt from the ANSWERS columns.
- [ ] AC2 — Every ANSWERS row's "Changes" column is checked against the SPEC.md items its card names.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/ANSWERS-F01-F06.md` | named in the goal |
| `specs/ANSWERS-F07-F12.md` | named in the goal |
| `specs/SPEC.md` | named in the goal |
| `board/done/p2-15-spec-index.md` | round 1 finding 5 |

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

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-15-spec-index` round 1 (finding 5, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
