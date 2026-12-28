---
id: p2-12-feature-11-admin.f1-rewrite-credits-twice.m1-user-told-no-return
title: "Feature 11: what the user is told when a fix ends with nothing to pay back"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-12-feature-11-admin.f1-rewrite-credits-twice]
repo: knowledge-repo
severity: Medium
source: p2-12-feature-11-admin.f1-rewrite-credits-twice review round 1, 2026-12-22 (finding 2)
created: 2026-12-22
---

# p2-12-feature-11-admin.f1-rewrite-credits-twice.m1-user-told-no-return — Feature 11: what the user is told when a fix ends with nothing to pay back

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

AC33 of `feature-11-admin.md` lets a fix end unfixed with nothing returned because the thing was already paid back, but only AC25 (an admin-triggered fix of a refunded book) says what the user is told. After `.f1`'s round-1 fix (AC34) the case may be reachable only through AC25; confirm, or state the message.

## Acceptance criteria

- [ ] AC1 — Every way a fix can end unfixed with nothing returned is listed, and for each the file states what the user is told, consistent with feature-10's failure notice.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-11-admin.md` | the criterion to change |
| `specs/SPEC.md` (F11, and F9/F10 where named) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-12-feature-11-admin.f1-rewrite-credits-twice.md` | its round 1 finding 2 |

## Out of scope

- Every other finding of `p2-12-feature-11-admin.f1-rewrite-credits-twice`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Review — outcome: FOLDED into projects/ebook-generator/specs/features/known-issues-f11.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/features/known-issues-f11.md.

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: filed by `p2-12-feature-11-admin.f1-rewrite-credits-twice` (round 1, finding 2, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f11.md. folded into known-issues-f11.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
