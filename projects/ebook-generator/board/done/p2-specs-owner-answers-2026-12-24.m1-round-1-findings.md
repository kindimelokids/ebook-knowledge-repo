---
id: p2-specs-owner-answers-2026-12-24.m1-round-1-findings
title: "Specs: the editor-answer wording"
phase: 2
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: [projects/ebook-generator/specs/features/feature-07-editor.md, projects/ebook-generator/specs/features/feature-05-book-types.md]
depends_on: [p2-specs-owner-answers-2026-12-24]
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-24
---

# p2-specs-owner-answers-2026-12-24.m1-round-1-findings — Specs: the editor-answer wording

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p2-specs-owner-answers-2026-12-24` passed with 1 Medium and 1 Low (quoted on its done card). Run near the Phase 4 gate with the owner's answer on part counts.

## Acceptance criteria

- [ ] AC1 — feature-07 AC8 scopes the rule to the owner's words (an edit adds or removes no section, step, case or page) and no longer says 'text only' unscoped, so image swaps (AC7, AC23) stay valid.
- [ ] AC2 — feature-05's Q1 row notes the course intro added by the owner on 2026-12-24, or the card records why it stays as the 2026-12-22 answer.
- [ ] AC3 — If the owner has answered the part-count question at the Phase 4 gate, AC8 states it, traced 'owner <date>'; INDEX counts exact; no TBD.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `projects/ebook-generator/board/done/p2-specs-owner-answers-2026-12-24.md` | the findings |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions |

## Out of scope

- Other features.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Review — outcome: FOLDED into projects/ebook-generator/specs/known-issues-spec.md

Folded, not reviewed: its content is in projects/ebook-generator/specs/known-issues-spec.md.

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p2-specs-owner-answers-2026-12-24`'s round-1 PASS.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/ as folded into projects/ebook-generator/specs/known-issues-spec.md. folded into known-issues-spec.md (p0f-55 AC4, rule from p0f-55; script p0f-56)
