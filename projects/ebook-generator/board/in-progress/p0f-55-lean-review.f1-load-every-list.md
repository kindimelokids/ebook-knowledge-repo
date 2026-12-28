---
id: p0f-55-lean-review.f1-load-every-list
title: Fix surviving finding — load-every-list
phase: 0
agent: spec-writer
status: in-progress
modules: [factory/skills/plan-feature/SKILL.md, factory/agents/planner.md, factory/agents/reviewer-plan.md, factory/agents/orchestrator.md, factory/standards/review-loop.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p0f-55-lean-review
depth: 1
source: review of p0f-55-lean-review round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-f577650c
claimed_at: 2026-12-29T03:54:32+0530
branch: 
---

# p0f-55-lean-review.f1-load-every-list — fix surviving finding: load-every-list

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p0f-55-lean-review`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/skills/plan-feature/SKILL.md:27-33, :36-40; factory/agents/planner.md:33, :40-43; factory/agents/reviewer-plan.md:41, :54-58; factory/agents/orchestrator.md:55-59; against factory/standards/review-loop.md:237-241 | Round-1 High 1 is only partly fixed. The fix names three fixed paths: `specs/features/known-issues-fNN.md`, `specs/known-issues-spec.md` and `architecture/known-issues-architecture.md`. plan-feature step 1 and reviewer-plan then still say "Nothing else". This card's own rule (review-loop.md:239-241) puts a list "in the directory of the document reviewed", named for "the module" first. So lists the rule produces elsewhere are never loaded, and per-module lists are never loaded either. One such list already exists: `adr/known-issues-adr.md` (5 sections, tagged by module: `jobs`, `images`, `ai-text`, `generation`, `validator`, `messaging`). Its own header and adr/INDEX.md:17 say to read it when that module is planned. `prototypes/ai-cost/known-issues-ai-cost.md` says the same for `generation`. The only thing that carries them to a planner is a dated paragraph in HANDOFF (:41, "Whoever plans the Phase 6 `jobs` card must read finding 1"). Round 1 rejected that kind of carrier. | The planner whose feature schedules `jobs` follows planner.md and plan-feature. It opens the fNN, spec and architecture lists and nothing else, so it never sees ADR 0002 .f1-retention-sweep finding 1 (success-path deletes must be fenced to the active attempt). No code card gets that criterion. The Phase 6 `jobs` code uses a plain `deleteJob`, and after a sleep and wake the guard runs `giveUp` on a book that was made: the attempt is recorded as failed, and the caller pays for the AI calls again or refunds a delivered book. reviewer-plan loads the same three files, and its checklist covers only spec and architecture entries, so it passes the plan. ADR 0005 round 2 finding 2 is lost the same way for the f06 planner (no function reads an existing picture's stand-in mark). |

## Reproduction

```sh
ls projects/ebook-generator/adr/known-issues-adr.md projects/ebook-generator/prototypes/*/known-issues-*.md
grep -n 'known-issues' factory/skills/plan-feature/SKILL.md factory/agents/planner.md factory/agents/reviewer-plan.md factory/agents/orchestrator.md
```

Observed 2026-12-29: lists exist at `adr/known-issues-adr.md`, `prototypes/ai-cost/known-issues-ai-cost.md`, `prototypes/print-files/known-issues-print-files.md` (and `architecture/known-issues-architecture.md`), but the four planning files name only `specs/features/known-issues-fNN.md`, `specs/known-issues-spec.md` and `architecture/known-issues-architecture.md`, then say "Nothing else".

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now showing every planning file (plan-feature, planner,
      reviewer-plan, orchestrator step 6) loading every `known-issues-*.md` the rule can produce, found by a
      rule a planner can follow (e.g. a listed glob or an index of lists), and reviewer-plan's checklist
      requiring each entry tagged with a module the plan schedules to be accounted for.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/skills/plan-feature/SKILL.md`, `factory/agents/planner.md`, `factory/agents/reviewer-plan.md`, `factory/agents/orchestrator.md` | the defect |
| `factory/standards/review-loop.md` §Follow-up cards | where the rule puts lists |
| `projects/ebook-generator/adr/known-issues-adr.md` (INDEX only) | an example of a module list |
| `projects/ebook-generator/board/done/p0f-55-lean-review.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending — **not** a reviewer who graded either round of `p0f-55-lean-review`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: created by split.sh from p0f-55-lean-review round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: filled in (finding verbatim, reproduction, AC1 made specific, files). Reviewer stays `reviewer-spec`: factory document card.
- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: claimed.
