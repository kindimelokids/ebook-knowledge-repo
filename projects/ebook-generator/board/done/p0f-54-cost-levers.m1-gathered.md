---
id: p0f-54-cost-levers.m1-gathered
title: "Cost levers: enforce the evidence table, align reviewer files, follow-up ids, effort for any tool"
phase: 0
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: [factory/standards/review-loop.md, factory/templates, factory/agents, factory/skills/review/SKILL.md, factory/INDEX.md, factory/scripts/release.sh, factory/scripts/split.sh]
depends_on: [p0f-55-lean-review]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T07:25:13+0530
branch: 
created: 2026-12-28
review_round: 1
review_lines: 1
---

# p0f-54-cost-levers.m1-gathered — Cost levers: enforce the evidence table, align reviewer files, follow-up ids, effort for any tool

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p0f-54-cost-levers` round 1 (PASS), findings 1-7, verbatim on its done card. Runs
after `p0f-55-lean-review`, which edits the same files; drop any finding `p0f-55` makes moot, and say so.

## Acceptance criteria

- [x] AC1 — Finding 1 (Medium): the card skeletons (`task-card.md`, `fix-card.md`, `bug-card.md`, `split.sh`'s cards)
  carry the AC-to-evidence table, and `release.sh` (or the reviewer's checklist) checks it is there.
- [x] AC2 — Finding 2 (Medium): every `reviewer-*.md` "What you load" and `skills/review/SKILL.md` state the scoped
  follow-up review.
- [x] AC3 — Finding 3 (Medium): the follow-up ids the scoped rule covers are defined (`.fN`, `.mN`, `.lN`, gathered cards).
- [x] AC4 — Finding 4 (Medium): `factory/INDEX.md` (or the agent headings) gives each agent's effort level to tools that
  ignore front matter.
- [x] AC5 — Findings 5-7: the search used to check citing files is named on this card; the "adds, removes or reorders
  sections" exception is either sourced from an owner decision or removed; `orchestrator.md`'s exception list matches
  HANDOFF's model and effort table, or only points to it.
- [x] AC6 — Every changed document ≤300 lines with an exact INDEX; `any-tool.sh` and `board-scripts.sh` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `board/done/p0f-54-cost-levers.md` | §Review: the seven findings |
| `factory/standards/review-loop.md` | §Pre-flight, §Reviewer constraints |

## Out of scope

- Anything `p0f-55` already decided.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (factory document card part) on 2026-12-31, 2 items fixed
  (`reviewer-plan.md`'s "Run the collision check first" reworded so the new first item does not contradict it;
  `review-loop.md` compressed back to 300 lines). Line counts re-run 2026-12-31 (Grep count of `^`).

None of findings 1-7 is moot after `p0f-55` and `p0f-68`; each was re-checked against the current file:
1. `release.sh:340` still checks only the ticked line; `task-card.md:68`, `fix-card.md:91`, `bug-card.md:74`,
   `split.sh:166,283` had no table. 2. `reviewer-*.md` "What you load" and `skills/review/SKILL.md:27-33` had no
   scoped rule. 3. `review-loop.md:98` still said only "`.mN` or `.fN`", undefined. 4. `factory/INDEX.md:21` still
   said "take the role's tier from its heading", no effort. 6. `review-loop.md:100-101` still held the structure
   exception. 7. `orchestrator.md:74-79` listed three exceptions (dated "2026-12-27" for the 2026-12-28 row) and
   omitted the 2026-12-27 row's Sonnet `high` for payment, refund, deletion and page-fit code.

Search used to check citing files (finding 5), over the whole checkout except `board/` cards:
`grep -rn -E 'scoped|AC-to-evidence|\.mN|follow-up card.s review|from its heading|ticks the line under|sections added, removed|collision check first'`,
plus `grep -n -E '^## |Nothing else' factory/agents/reviewer-*.md`, `grep -n 'Checked against\|Pre-flight' factory/scripts/tests/*.sh`
(no test pins the changed text) and `grep -n '^effort:' factory/agents/*.md` (11 high, 5 medium, 2 low: matches the tiers).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | Table skeleton: `factory/templates/task-card.md:70-72` (and :77-79, code cards delete it after `pre-review.sh --write`), `fix-card.md:93-95`, `bug-card.md:76-78`, `split.sh:168-170` (risk card), `:289-291` (fix card). Who checks: `review-loop.md:72-75` (release.sh checks only the tick; the reviewer checks the table) and the first checklist item of each `reviewer-{architecture,code,design,plan,research,spec}.md` (`:54`, `:80`, `:51`, `:54`, `:53`, `:55`); `skills/review/SKILL.md:46-48` | yes |
| AC2 | Scoped-review paragraph in "What you load": `reviewer-architecture.md:45-47`, `reviewer-code.md:70-73` (documents scoped; diff, tests, tier runs and CI unchanged), `reviewer-design.md:42-44`, `reviewer-plan.md:45-47`, `reviewer-research.md:44-46`, `reviewer-spec.md:46-48`; `skills/review/SKILL.md:35-39` | yes |
| AC3 | `review-loop.md:97-99`: `.f<n>-<slug>`, `.m<n>-<slug>`, `.l<n>-<slug>`, `.m<n>-gathered`, at any depth; `risk-` cards keep the full review | yes |
| AC4 | `factory/INDEX.md:21` (tier and default effort from §Agents, by tier), `:35-44` (Default effort column, high / medium / low, and how a tool without front matter applies it) | yes |
| AC5 | Search named above (finding 5). Structure exception removed (finding 6): `review-loop.md:97-101`, the scoped rule now holds only the owner's lever 3 words. `orchestrator.md:72-77` only points to HANDOFF's model and effort rows and `review-loop.md` §Review depth, lists no level (finding 7) | yes |
| AC6 | Lines: review-loop 300, reviewer-code 205, reviewer-research 128, task-card 135, INDEX.md 123, reviewer-architecture 123, fix-card 119, bug-card 111, SKILL 109, reviewer-plan 103, orchestrator 95, reviewer-design 93, reviewer-spec 92; no section added or renamed, so every INDEX stays exact. `any-tool.sh` 158 ok, 0 failures; `board-scripts.sh` 957 ok, 0 failures (both /bin/bash 3.2, run by the coordinator 2026-12-31, the author agent having no shell) | yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/standards/review-loop.md:72-75 | The evidence-table check is only a checklist item in reviewers' files. Nothing in a script fails a card with no table or a row missing. The text does say who checks it, so this meets the document-card gate. | An author ticks the Pre-flight line and omits the table. The reviewer must catch it as a finding, and a lazy reviewer misses it. It costs a round at worst. |
| 2 | Low | factory/agents/reviewer-plan.md:54-57 | The plan reviewer's table check is worded "a glance". The others say "first". The next line says "Then the collision check, before anything else". The two read slightly against each other, but they no longer contradict. | Minor ambiguity about which check a plan reviewer runs first. No wrong grade follows. |

Notes:
- Findings 1-7 all resolved against the files (skeleton tables in task-card, fix-card, bug-card and both split.sh heredocs; scoped paragraph in all six reviewer files and SKILL.md; follow-up ids defined in review-loop.md:97-99; per-tier default effort in INDEX.md:35-44 matching the agent files; search named in the Pre-flight; structure exception gone; orchestrator.md only points to HANDOFF).
- Author decisions sound: checklist placement is a trade-off, not a defect; the unsourced exception is rightly removed; the pointer cannot drift.
- Generated cards show the table skeleton correctly. Tests taken from the card (158 ok any-tool, 957 ok board-scripts).
- Not verified: no shell, so lost content in the trimmed review-loop.md was checked by reading all 300 lines; anchors intact.
````

  Low 2 folded (coordinator exception to rule 6, 2026-12-31): reviewer-plan.md now says "before every other check". Low 1 filed as `p0f-54-cost-levers.m1-gathered.l1-release-checks-evidence-table`.

## Handoff log

- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: filed from `p0f-54-cost-levers` round 1 findings 1-7.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851 (spec-writer agent): findings 1-7 written, none moot (Pre-flight says
  why, file by file). Finding 1's check is the reviewer's checklist, not `release.sh`, so no script fixture changes;
  finding 6's exception removed rather than sourced (the owner's lever 3 words only). UNCOMMITTED: the agent had no
  shell, so `any-tool.sh`, `board-scripts.sh`, the commit, `release.sh ... review` and the push are still to do.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). 
- 2026-12-31 coordinator: round 1 PASS; Low 2 folded; Low 1 -> follow-up card. Closed by the coordinator (the author agent had no shell).
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 1 PASS; Low folded; 1 follow-up
