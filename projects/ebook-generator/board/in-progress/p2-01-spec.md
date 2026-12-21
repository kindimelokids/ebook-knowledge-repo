---
id: p2-01-spec
title: Write SPEC.md from the verified research and the owner's answers
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p1-08-research-index]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T00:05:34+0530
branch: 
created: 2026-12-22
---

# p2-01-spec — Write SPEC.md from the verified research and the owner's answers

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Phase 2 starts from one document that says what v1 of the ebook generator does, for whom, and how each
requirement will be checked. Every product decision the research could not make has been asked of the owner and
answered; nothing is guessed. The feature files follow on their own cards, one per feature this spec lists.

## Acceptance criteria

- [ ] AC1 — Every open product question is asked of the owner (`spec-interview` skill, up to 4 at a time), and
      every answer is recorded in SPEC.md's Traceability table as `owner <date>`. Nothing in KICKOFF §3, or in
      HANDOFF's decisions since KICKOFF, is asked again.
- [ ] AC2 — `specs/SPEC.md` follows `factory/templates/spec.md`: scope (in and out of v1), roles, the main flows,
      and the list of features, each with the feature file it will get.
- [ ] AC3 — Every NFR has a number and a way to verify it. Every requirement traces to a KICKOFF §3 or §6 line,
      a research claim that `research/INDEX.md` lets a spec cite (a `PARTIAL` one only in its safe form), or an
      owner answer with its date.
- [ ] AC4 — No `TBD`, no open question, and no implementation choice (no library, provider or service named as
      the way to build it). Anything Phase 4 must decide is listed as such, with the research row it rests on.
- [ ] AC5 — One card per feature file is filed in `board/todo/`, and `board/HANDOFF.md` gives the next action.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/skills/spec-interview/SKILL.md` | how to ask |
| `factory/templates/spec.md` | the shape |
| `KICKOFF.md` §3, §6 | settled; never asked again |
| `board/HANDOFF.md` §Decisions made since KICKOFF | settled since |
| `research/INDEX.md` | what may be cited; the risks; the open questions |

## Out of scope

- The feature files themselves → one card each, filed under AC5.
- Prices in rupees: KICKOFF §3 sets them from measured costs in Phase 4.
- Choosing providers, libraries or hosting set-ups → Phase 4 ADRs.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-312bee73: card created; Phase 2 started at the owner's request ("Start Phase 2").
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
