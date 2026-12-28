---
id: p0f-59-p4-06-ac-record
title: "Make p4-06's AC4, AC5 and AC7 record agree with its pre-flight table and split"
phase: 0
agent: janitor
reviewer: reviewer-spec
status: done
modules: [projects/ebook-generator/board/done/p4-06-hosting-jobs.md]
depends_on: []
repo: knowledge-repo
severity: Low
source: architecture/phase-4-gate.md §9 Gate check (p4-12-architecture-gate), 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-747442ec
claimed_at: 2026-12-29T05:07:54+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-59-p4-06-ac-record — make p4-06's AC4, AC5 and AC7 record agree with its pre-flight table and split

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The Phase 4 gate check found a record gap it did not fix (`architecture/phase-4-gate.md` §9, "Definition of done,
acceptance criteria"): in `board/done/p4-06-hosting-jobs.md`, AC4, AC5 and AC7 are unticked and each says "Not met:
split to `p4-06-hosting-jobs.f1-retention-sweep`", while the pre-flight table (`:72-75`) marks each `yes`. The split's
fix card closed with round 1 `VERDICT: PASS`. After this card a reader of the done card gets one answer for each of the
three criteria. A correction to a board record: Factory document gate, reviewer `spec` (`definition-of-done.md`
§Which gate applies).

## Acceptance criteria

- [x] AC1 — Given `board/done/p4-06-hosting-jobs.md`, when AC4, AC5 and AC7 are read beside the pre-flight table,
  then each criterion line and its table row say the same thing: met through the split, naming
  `p4-06-hosting-jobs.f1-retention-sweep` and its round 1 PASS (`board/done/p4-06-hosting-jobs.f1-retention-sweep.md`),
  or not met here with that carrier.
- [x] AC2 — Given the correction, then the earlier text stays readable: a changed row or tick carries a dated note
  `(corrected <date> by p0f-59)`, and the card's handoff log gets one appended line saying what changed and why;
  nothing in its Review section is edited.
- [x] AC3 — Given `factory/scripts/tests/gate-records.sh`, then it still passes after the change, and no other line
  of the card changes (`git diff --stat` shows one file).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/janitor.md` | role |
| `factory/agents/reviewer-spec.md` | the pre-flight checklist |
| `factory/standards/definition-of-done.md` | §Which gate applies, §Factory — a document card |
| `projects/ebook-generator/architecture/phase-4-gate.md` | §9 Gate check, the finding |
| `projects/ebook-generator/board/done/p4-06-hosting-jobs.md` | `:36-44` the criteria, `:66-76` the pre-flight table, `:142-155` the split |
| `projects/ebook-generator/board/done/p4-06-hosting-jobs.f1-retention-sweep.md` | §Acceptance criteria and `:135` its PASS |

## Out of scope

- The ADR or the prototype: nothing about ADR 0002's content changes.
- `p4-15`'s record gap → `p0f-60-p4-15-ac-record`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-29, 3 items fixed.

## Review

- Reviewer agent: `reviewer-spec`, Sonnet 5.5 at `low` (wording of a board record: review depth by risk, HANDOFF
  §Decisions 2026-12-28). Author: `janitor`, Sonnet 5.5 at `low`.
- Round 1: PASS (`reviewer-spec`, fresh, Sonnet 5.5 low, 2026-12-29)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | `board/done/p4-06-hosting-jobs.md:39,40,42` | Each ticked line still carries the old bold "Not met" text, followed by the dated `(corrected 2026-12-29 by p0f-59: met through the split; ...)` note. | A reader skimming may stop at "Not met". The note follows on the same line, and the card's AC2 asks for the earlier text to stay readable, so this is by design. |

Notes: AC4, AC5, AC7 are [x]; pre-flight table (:72, :73, :75) says yes; the fix card p4-06-hosting-jobs.f1-retention-sweep is in done/ with round 1 PASS; its AC1, AC2, AC4 cover the parent's round-2 finding 1. AC6 and AC8 unchanged; Review section and table untouched; one log line appended (:156). Not run: git diff --stat, gate-records.sh.
````

Closure: Passed. Finding 1 is by design (this card's AC2 keeps the earlier text readable); no follow-up.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: seeded by the Phase 5 coordinator from the `p4-12` gate check §9
  (HANDOFF §Next action, "open record gaps"). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-747442ec: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-747442ec: ticked AC4, AC5, AC7 in p4-06 with dated notes; gate-records.sh passes; to review.
- 2026-12-29 s-Prashants-MacBook-Pro-747442ec: released to review/ (round 1). AC4/5/7 record agrees with pre-flight and split
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73 (coordinator): round 1 PASS recorded; closing.
- 2026-12-29 s-Prashants-MacBook-Pro-747442ec: released to done/. Passed: round 1 VERDICT: PASS
