---
id: p5-reorder-milestones-b-to-e
title: "Re-order the shared-module chains so no B-E card waits on a card of a later milestone"
phase: 5
agent: planner
reviewer: reviewer-plan
status: in-progress
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/plans/feature-01-accounts.md, projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/plans/feature-04-validator.md, projects/ebook-generator/plans/feature-05-book-types.md, projects/ebook-generator/plans/feature-08-library.md, projects/ebook-generator/plans/feature-11-admin.md, projects/ebook-generator/plans/feature-12-languages.md, projects/ebook-generator/board/todo/p6-f08-01-download-link-tests.md, projects/ebook-generator/board/todo/p6-f05-09-attempt-makes-every-type.md, projects/ebook-generator/board/todo/p6-f04-11-characters-show.md, projects/ebook-generator/board/todo/p6-f03-15-library-being-made.md, projects/ebook-generator/board/todo/p6-f08-03-version-rules-tests.md, projects/ebook-generator/board/todo/p6-f04-12-passed-and-disclaimer-shown.md, projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md, projects/ebook-generator/board/todo/p6-f05-02-shared-front-pages.md, projects/ebook-generator/board/todo/p6-f12-02-book-text-in-its-language.md, projects/ebook-generator/board/todo/p6-f01-06-sign-in-screens.md, projects/ebook-generator/board/todo/p6-f12-05-public-pages-in-my-language.md, projects/ebook-generator/board/todo/p6-f05-04-lay-out-case-book.md, projects/ebook-generator/board/todo/p6-f12-08-every-word-in-english-and-hindi.md, projects/ebook-generator/board/todo/p5-a22-remodule-screens.md, projects/ebook-generator/board/todo/p6-f04-02-disclaimer-page-drawn.md, projects/ebook-generator/board/todo/p6-f04-07-version-validation-record.md, projects/ebook-generator/board/todo/p6-f03-14-ready-notice.md, projects/ebook-generator/board/todo/p6-f11-01-admin-gate.md, projects/ebook-generator/board/todo/p6-f03-16-every-order-ends-e2e.md, projects/ebook-generator/board/todo/p6-f11-09-admin-billing-country.md, projects/ebook-generator/board/todo/p6-f04-13-validator-e2e.md, projects/ebook-generator/board/todo/p6-f08-10-admin-files-not-made.md]
depends_on: [p5-replan-milestones-a-f]
milestone: B
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-30T13:05:03+0530
branch: 
created: 2026-12-30
---

# p5-reorder-milestones-b-to-e — B before C before D before E on the shared-module chains

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The feature plans chained every card on `src/app`, `languages`, `ui-kit`, `validator`, `layout` and `package.json` in
feature order (f02, f03, f01, f09, f11, then f08, f04, f12). Under milestones A-F (owner, 2026-12-30) eleven
`depends_on` edges make a card wait on a card of a later milestone (`plans/milestones.md` §Dependency conflicts), so B
(book types, library) cannot finish before C, and D before E. This card re-orders those chains with the same
exclusivity. It is the successor of `p5-milestone-reorder` (M3 before M4), folded 2026-12-30, and carries its
re-module seed. It runs beside A: it edits only the board.

## Acceptance criteria

- [ ] AC1 — Given the board after this card, then no `todo/` card with milestone X depends, directly or through its
  dependencies, on a card of a later milestone (A < B < C < D < E < F; `side` is not ordered); a script run recorded in
  the handoff log shows it, with the count before and after.
- [ ] AC2 — Given each of the eleven edges in `plans/milestones.md` §Dependency conflicts, then it is removed or
  replaced: a replacement keeps the dependent card behind the last earlier card on every module the two share, and its
  `## Why these dependencies` says so; where an edge is a real test need, not serialisation, the card says why and the
  dependent card's milestone moves instead, recorded in `plans/milestones.md`. Only cards in `modules:` are edited; one
  more is a re-cut (claim-protocol §Module exclusivity).
- [ ] AC3 — Given every module, then no two cards that can be claimable at once share it (the collision check, run and
  recorded), and each affected feature plan's §Module exclusivity map and phase table match the new `depends_on`; no
  card's acceptance criteria change, and each edited card gets a dated log line.
- [ ] AC4 — Given `plans/milestones.md`, then §Dependency conflicts lists only the edges AC2 kept, the B-E critical paths
  and chain lengths are measured again, the file stays at most 300 lines, and `plans/INDEX.md`'s row is current.
- [ ] AC5 — Given `plans/known-issues-plans.md` §p5-milestone-reorder, folded and §4-§7, then every entry is accounted
  (applied here, or dropped with a reason); and `board/todo/p5-a22-remodule-screens.md` is seeded as that section
  words it (depends on `p4-a22-languages-only`; first criterion "ADR 0011 is `accepted`, or the card is released
  untouched"; the edge list re-derived with `measure.py -v` and applied only when `diff_up.py` exits 0).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `factory/skills/plan-feature/SKILL.md` §Module exclusivity | the collision rule |
| `projects/ebook-generator/plans/milestones.md` | milestones, §Dependency conflicts |
| `projects/ebook-generator/plans/known-issues-plans.md` §4-§7 and §p5-milestone-reorder, folded | AC5 |
| `projects/ebook-generator/architecture/module-map.md` §Files no module owns | exact module strings |
| `projects/ebook-generator/prototypes/app-route-split/README.md` §Edge list | the re-module seed's method |
| the front matter and `## Why these dependencies` of each card in `modules:` and of each card an edge points at | AC2 |
| each feature plan in `modules:`, §Phase table and §Module exclusivity map | AC3 |

## Out of scope

- Re-moduling `languages` per feature (ADR 0011, proposed) → `p5-a22-remodule-screens`, seeded here, after the owner accepts it.
- A's path → done by `p5-replan-milestones-a-f`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high`. Author: `planner`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): seeded as B's first card, the
  successor of `p5-milestone-reorder` under milestones A-F. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (`p5-replan-milestones-a-f` round 1, finding 5): `modules:` adds the waited-on side of each of the eleven edges (`f04-02`, `f04-07`, `f03-14`, `f11-01`, `f03-16`, `f11-09`, `f04-13`, `f08-10`; `f04-12` and `f04-11` were already in), so a reversed edge can be written on both cards.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f.f2-english-only-in-a`; coordinator decision, owner-delegated: recommended option): milestone A refuses any book language but English at the form (`p6-f02-16` AC2). Give the lift of that refusal to a D card that holds `orders` (as `p6-f02-10` and `p6-f05-11` lift the other two), after `p6-f03-05a-render-hindi`, and record it in `plans/milestones.md` §A's "What A leaves out".
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73: claimed.
