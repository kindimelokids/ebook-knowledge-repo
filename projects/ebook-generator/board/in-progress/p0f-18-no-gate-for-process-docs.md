---
id: p0f-18-no-gate-for-process-docs
title: Add a definition-of-done gate for factory and process documents
phase: 0
agent: spec-writer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0h-02 round 1, 2026-12-19 (finding 9)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:48:12+0530
branch: 
---

# p0f-18 — Add a definition-of-done gate for factory and process documents

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`definition-of-done.md` requires that "the universal gate **and** its artifact gate
are both fully satisfied" before a card reaches `done/`, but the gate list covers
only research, spec, design, architecture, plan and code. Nothing covers a card
whose artifact is a **factory standard, agent file, skill, template, or script** —
which is what every `p0f-*`, `p0h-*` and `p0-00` card actually produced.

The gap was pre-existing, but the new framing ("apply the gate for the kind of
card") makes it load-bearing: a reviewer looking for the applicable gate now finds
none, and the done-clause is unevaluable for that whole class of card.

## Acceptance criteria

- [ ] AC1 — A gate exists for a factory/process-document card, and a reviewer
      grading `p0h-02` or any `p0f-*` card can name which gate applies.
- [ ] AC2 — It covers at minimum: the rule is enforced rather than only described;
      every file that cites it agrees with it; the change is verified by reading
      the file rather than a record of the change.
- [ ] AC3 — A gate exists, or is explicitly pointed at, for a **script** card —
      scripts are tested differently from prose and `syntax OK` is not a gate.
- [ ] AC4 — The three governing rules still hold: no circular gate, a gate applies
      only to what the card produced, and a card producing several kinds satisfies
      several gates.
- [ ] AC5 — No card kind in use anywhere on the board is left with no applicable gate;
      enumerate the board and show the mapping.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the gate list and the three rules |
| `factory/standards/index-first.md` | what a document gate should require |
| `projects/ebook-generator/board/todo/` | the card kinds actually in use |

## Out of scope

- Re-reviewing cards already closed under the universal gate alone.
- The gate splits delivered by `p0h-02`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 sess-p0h02: filed from round 1 of `p0h-02`. Medium findings are never
  fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
