---
id: p2-01-spec
title: Write SPEC.md from the verified research and the owner's answers
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p1-08-research-index]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T00:05:34+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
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

- [x] AC1 — Every open product question is asked of the owner (`spec-interview` skill, up to 4 at a time), and
      every answer is recorded in SPEC.md's Traceability table as `owner <date>`. Nothing in KICKOFF §3, or in
      HANDOFF's decisions since KICKOFF, is asked again.
- [x] AC2 — `specs/SPEC.md` follows `factory/templates/spec.md`: scope (in and out of v1), roles, the main flows,
      and the list of features, each with the feature file it will get.
- [x] AC3 — Every NFR has a number and a way to verify it. Every requirement traces to a KICKOFF §3 or §6 line,
      a research claim that `research/INDEX.md` lets a spec cite (a `PARTIAL` one only in its safe form), or an
      owner answer with its date.
- [x] AC4 — No `TBD`, no open question, and no implementation choice (no library, provider or service named as
      the way to build it). Anything Phase 4 must decide is listed as such, with the research row it rests on.
- [x] AC5 — One card per feature file is filed in `board/todo/`, and `board/HANDOFF.md` gives the next action.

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

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 2 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | 21 questions asked in 6 rounds of `AskUserQuestion`, each with options and a recommendation; nothing in KICKOFF §3 or the HANDOFF decisions re-asked (KICKOFF's restyling of uploads was kept, with a "keep original" exception asked). Every answer is an R-id with "owner 2026-12-22" | Traceability table: R3–R27 |
| 2 | SPEC.md on the template: scope in and out, three roles, flows F1–F12, feature index | Read against `factory/templates/spec.md` |
| 3 | N1–N7 each with a number and a way to verify; R1–R27 each with a source; research cited only as `CONFIRMED` or in its safe form (C4.2, C1.3, C5.2) | Each cited id looked up in its verification file |
| 4 | No `TBD`; no library or provider named (grep); Phase 4 decisions listed in §Left to Phase 4 with what they rest on | `grep -iE 'TBD|razorpay|stripe|chrome|…'` finds nothing |
| 5 | Cards `p2-02` to `p2-13`, one per feature file; `specs/INDEX.md`; HANDOFF state, next action, board | `cleanup.sh`: findings 0 |

Pre-flight fixed: the template's "amit <date>" is written "owner 2026-12-22" (the glossary says who that is), and
the per-type default reader levels are left to the book-types feature file, not guessed here.


- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-312bee73: card created; Phase 2 started at the owner's request ("Start Phase 2").
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed in the new checkout `knowledge-repo-spec` (the main checkout held another session's uncommitted work). Interview done, SPEC.md written, evidence recorded. Next: independent review by `reviewer-spec`.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). evidence per criterion
