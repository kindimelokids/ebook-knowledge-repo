---
id: p6-f03-17b-rewrite-a-failing-part
title: "A part that fails a check is written again, at most twice with its fit changes, before the attempt fails"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/generation, ebook-app/test/generation-rewrite.test.ts]
depends_on: [p6-f03-17-one-attempt-in-the-worker]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f266b915
claimed_at: 2026-12-30T12:22:57+0530
branch: card/p6-f03-17b-rewrite-a-failing-part
created: 2026-12-30
---

# p6-f03-17b-rewrite-a-failing-part — A failing part is written again before the attempt fails

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

After `p6-f03-17`, one failing check ends the attempt. With this card, a part that fails a free check or the AI judge
is written again with the report's reason and checked again, within the 2 changes a chapter may have (feature-04 AC18,
AC19), so that one weak chapter does not cost the owner the whole book. The failing-check path of A's one attempt, cut
from `p6-f03-17` by data path (task-sizing §Splitting 2).

## Why these dependencies

`p6-f03-17-one-attempt-in-the-worker` runs the checks and the save this card puts a rewrite between (same module,
`generation`). `p6-f02-17` does not wait for this card: its tests run on fakes whose checks pass. `p6-f03-11` (C)
follows it on `generation`.

## Acceptance criteria

- [ ] AC1 — Given a part that fails a free check or the judge, when the attempt goes on, then that part is written again
  with the report's reason, rendered and checked again; the chapter's fit changes (`p6-f03-10` AC2) and these rewrites
  together are at most 2 (feature-04 AC18, AC19); once every check passes, the book is saved as `p6-f03-17` AC2.
- [ ] AC2 — Given a part still failing after its 2 changes, then the attempt fails as `p6-f03-17` AC3 (nothing in the
  library; the record names the check and the part); a judged sensitive kind (`p6-f03-17` AC5) and `unavailable`
  checks are never rewritten.
- [ ] AC3 — Given a rewrite, then `status` shows the stage `checking` with the counts unchanged, and every AI call and
  render of it is recorded by `metering` with the attempt's `costRef`; no step runs inside a `db.tx` (rule 9).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §D. Regeneration and attempts | AC1, AC2 |
| `projects/ebook-generator/plans/feature-03-generation.md` §Generation interface | `status` |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `generation`, `writer`, `validator`), §Rules every module keeps | interfaces, rule 9 |
| `projects/ebook-generator/board/done/p6-f03-17-one-attempt-in-the-worker.md` §Acceptance criteria | the path this card extends |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13 | finding 12: a rebuild of the disclaimer page (C) is not a rewrite |

## Out of scope

- A second attempt after a failed one → `p6-f03-11` (C). The disclaimer page → `p6-f04-05` (C).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f` round 1, finding 3): split out of
  `p6-f03-17` so that neither exceeds a day. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-747442ec (test-writer, `p6-f03-08-attempt-policy-tests` round 2, reviewer note "outside this card"): master's writer `Feedback` is `{targetWords?}` only, but `p6-f03-11` AC2 (and `tests/f03-generation/save.test.ts:34`) pass the judge's reason as feedback, and `p6-f03-11` declares only `generation`. This card (A) rewrites a failing part, so it hits the same gap first; its `modules:` lacks `ebook-app/src/modules/writer`. Not edited here; the planner or coordinator decides. No criterion changed.
- 2026-12-30 coordinator decision (owner-delegated: recommended option): in milestone A the writer stays unchanged. A part that fails the judge or a free check is written again with only the writer's existing `Feedback` (`{targetWords?}`, its fit changes); the judge's reason is not passed to the writer. Carrying that reason into the writer's `Feedback` is `p6-f03-11` (C), which now holds `ebook-app/src/modules/writer`. Reason: `writer` is held by the open `p6-f03-01…m1-gathered` chain (D), and A must not wait on it.
- 2026-12-30 s-Prashants-MacBook-Pro-f266b915: claimed.
