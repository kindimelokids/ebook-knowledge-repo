---
id: p2-12-feature-11-admin.m3-credit-kinds
title: "Feature 11: credit kinds after admin grants, returns and refunds"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: []
depends_on: [p2-12-feature-11-admin]
repo: knowledge-repo
severity: Medium
source: p2-12-feature-11-admin review round 1, 2026-12-22 (finding 7)
created: 2026-12-22
---

# p2-12-feature-11-admin.m3-credit-kinds — Feature 11: credit kinds after admin grants, returns and refunds

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

A4 says credits are whole numbers but the glossary it cites does not; A5 covers only AC22; AC23 does not say whether plan-allowance credits returned by an admin refund expire at the monthly reset (R22) or never (R44).

## Acceptance criteria

- [ ] AC1 — A4 cites a source that says it or becomes an owner answer; AC23 states the expiry of every kind of credit it returns, traced.
- [ ] AC2 — Any choice with more than one real answer is asked of the owner (`spec-interview`), never guessed, and
      recorded on this card for `p2-15`; no `TBD`; SPEC.md and TRACEABILITY.md are not edited here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/features/feature-11-admin.md` | the criterion to change |
| `specs/SPEC.md` (F11, and F9/F10 where named) | what it must agree with |
| `specs/TRACEABILITY.md` | the R-ids cited |
| `board/done/p2-12-feature-11-admin.md` | round 1 finding 7, and the owner answers |

## Out of scope

- Every other finding of `p2-12`'s round 1.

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

- 2026-12-22 s-Prashants-MacBook-Pro-6c0b6972: filed by `p2-12-feature-11-admin` (round 1, finding 7, Medium).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/features/known-issues-f11.md. folded into known-issues-f11.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
