---
id: p5-milestone-reorder
title: "Re-order the shared-module chains so no M3 card waits on an M4 admin card"
phase: 5
agent: planner
reviewer: reviewer-plan
status: todo
modules: [projects/ebook-generator/board/todo, projects/ebook-generator/plans]
depends_on: [p5-speedup-milestones]
milestone: M2
repo: knowledge-repo
created: 2026-12-29
claimed_by:
claimed_at:
branch:
---

# p5-milestone-reorder — M3 before M4 on the shared-module chains

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The feature plans chained every card on `src/app`, `languages`, `ui-kit`, `accounts` and `package.json` in feature order
(f02, f03, f01, f09, f11, then f08, f04, f12). Four of those serialisation edges make an M3 card wait on an M4 admin card,
so 22 M3 cards cannot start until admin work is done (`plans/milestones.md` §Dependency conflicts). Re-ordering the
chains, with the same exclusivity, lets M3 (full product, local) ship before M4 (admin).

## Acceptance criteria

- [ ] AC1 — No todo card with `milestone: Mk` depends, directly or through its dependencies, on a card with a later
  milestone; a script run recorded in the card shows it (the check in `milestones.md` §Dependency conflicts).
- [ ] AC2 — The four edges are gone or replaced: `p6-f04-11` → `p6-f11-09`, `p6-f08-01` → `p6-f11-01`, `p6-f12-02` →
  `p6-f04-13`, `p6-f12-05` → `p6-f08-10`; each replacement keeps a card behind the last earlier card on every shared
  module it touches, and its "Why these dependencies" says so. Where an edge is a real test need, not serialisation, the
  card says why and moves the dependent card's milestone instead.
- [ ] AC3 — The collision check still holds: for every module, two cards that can be claimable at once never share it
  (each affected plan's §Module exclusivity map updated).
- [ ] AC4 — `plans/milestones.md` §Dependency conflicts is emptied or lists only the edges AC2 kept, and the affected
  feature plans' phase tables match the new `depends_on`.
- [ ] AC5 — No card's acceptance criteria change; each edited card gets a dated log note.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `factory/skills/plan-feature/SKILL.md` | the collision check |
| `projects/ebook-generator/plans/milestones.md` | milestones, conflicts, the check |
| `projects/ebook-generator/plans/feature-11-admin.md` §Phase table, §Module exclusivity map | the admin chain |
| `projects/ebook-generator/plans/feature-08-library.md` §Phase table, §Module exclusivity map | f08-01, f08-09, f08-10 |
| `projects/ebook-generator/plans/feature-04-validator.md` §Phase table, §Module exclusivity map | f04-11, f04-13 |
| `projects/ebook-generator/plans/feature-12-languages.md` §Phase table, §Module exclusivity map | f12-02, f12-05 |
| `board/todo/p6-f04-11-characters-show.md`, `p6-f08-01-download-link-tests.md`, `p6-f12-02-book-text-in-its-language.md`, `p6-f12-05-public-pages-in-my-language.md` | the four edges |

## Out of scope

- Splitting `src/app` into per-route modules (map choice A22 lists it whole) → none yet; `milestones.md` §Next speed lever.
- Any card's acceptance criteria.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC3): seeded in M2's hardening pass; it
  must be done before M2 closes, so M3's later steps are re-ordered before they are reached.
