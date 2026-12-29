---
id: p5-milestone-reorder
title: "Re-order the shared-module chains so no M3 card waits on an M4 admin card"
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/board/todo/p6-f04-11-characters-show.md, projects/ebook-generator/board/todo/p6-f08-01-download-link-tests.md, projects/ebook-generator/board/todo/p6-f12-02-book-text-in-its-language.md, projects/ebook-generator/board/todo/p6-f12-05-public-pages-in-my-language.md, projects/ebook-generator/board/todo/p6-f11-01-admin-gate.md, projects/ebook-generator/board/todo/p6-f11-09-admin-billing-country.md, projects/ebook-generator/board/todo/p6-f04-13-validator-e2e.md, projects/ebook-generator/board/todo/p6-f08-09-admin-downloads.md, projects/ebook-generator/board/todo/p6-f08-10-admin-files-not-made.md, projects/ebook-generator/board/todo/p5-a22-remodule-screens.md, projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/feature-04-validator.md, projects/ebook-generator/plans/feature-08-library.md, projects/ebook-generator/plans/feature-11-admin.md, projects/ebook-generator/plans/feature-12-languages.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md, projects/ebook-generator/board/todo/p6-f11-02-admin-refund-tests.md, projects/ebook-generator/board/todo/p6-f11-03-tier-prices-and-limits.md, projects/ebook-generator/board/todo/p6-f04-12-passed-and-disclaimer-shown.md, projects/ebook-generator/board/todo/p6-f12-06-change-app-language.md, projects/ebook-generator/board/todo/p6-f12-07-titles-in-their-own-script.md, projects/ebook-generator/plans/feature-05-book-types.md, projects/ebook-generator/plans/phase-5-gate.md, projects/ebook-generator/board/todo/p6-f12-09-hindi-end-to-end.md, projects/ebook-generator/board/todo/p6-f08-03-version-rules-tests.md]
depends_on: [p5-speedup-milestones, p0f-55-lean-review.m2-gathered, p5-speedup-milestones.f1-reorder-files-complete]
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
  card says why and moves the dependent card's milestone instead. Only the cards in `modules:` are edited; one more
  needed is a re-cut (claim-protocol §Module exclusivity). A fifth edge is handled the same way: ADR 0011's edge list
  (`prototypes/app-route-split/README.md` §Edge list) replaces `p6-f04-11` → `p6-f11-09` with `p6-f04-12` → `p6-f11-09`
  (M3 on M4: `p6-f04-12`'s Why names `p6-f11-09` for `orders` and `ui-kit`), so this card orders `p6-f04-12` before
  `p6-f11-09` on those modules too, and AC1's script is run with that edge added to show no M3 card then waits on M4.
- [ ] AC3 — The collision check still holds: for every module, two cards that can be claimable at once never share it
  (each affected plan's §Module exclusivity map updated). No card's acceptance criteria change; each edited card gets a
  dated log note.
- [ ] AC4 — `plans/milestones.md` §Dependency conflicts is emptied or lists only the edges AC2 kept; its step tables are
  recomputed; the affected feature plans' phase tables match the new `depends_on`.
- [ ] AC5 — Seeds `board/todo/p5-a22-remodule-screens.md`, a planner card that `depends_on` `p4-a22-languages-only`
  and `p0f-65-claim-prefix-aware-modules` and re-modules every todo card's `languages` entry to the catalogue folder ADR
  0011 names (`src/app` and `ui-kit` stay whole), once the owner has accepted it. Its first criterion is "ADR 0011 is
  `accepted`, or the card is released untouched"; its second, "before changing any `depends_on`, re-derive README
  §Edge list and §Whitelist with `measure.py -v` on the board as it then stands, apply no edge this card's re-ordering
  already removed or replaced, and apply the list only when `diff_up.py` exits 0 (exit 2: the board moved, re-derive)".

## Files to load

| Path | Why |
|---|---|
| `factory/agents/planner.md` | role |
| `factory/skills/plan-feature/SKILL.md` | the collision check |
| `projects/ebook-generator/plans/milestones.md` | milestones, conflicts, the check |
| `projects/ebook-generator/adr/0011-app-route-split.md` §Follow-ups; `projects/ebook-generator/prototypes/app-route-split/README.md` §Edge list | what AC5's card waits for and applies; AC2's fifth edge |
| `projects/ebook-generator/plans/feature-11-admin.md` §Phase table, §Module exclusivity map | the admin chain |
| `projects/ebook-generator/plans/feature-08-library.md` §Phase table, §Module exclusivity map | f08-01, f08-09, f08-10 |
| `projects/ebook-generator/plans/feature-04-validator.md` §Phase table, §Module exclusivity map | f04-11, f04-13 |
| `projects/ebook-generator/plans/feature-12-languages.md` §Phase table, §Module exclusivity map | f12-02, f12-05 |
| `board/todo/p6-f04-11-characters-show.md`, `p6-f08-01-download-link-tests.md`, `p6-f12-02-book-text-in-its-language.md`, `p6-f12-05-public-pages-in-my-language.md` | the four edges |
| `projects/ebook-generator/board/done/p5-speedup-milestones.f1-reorder-files-complete.md` §Pre-flight (the walk) | every card whose closure each edge removal changes, and the texts that rely on it |
| `projects/ebook-generator/plans/feature-05-book-types.md` §Module exclusivity map (rows m/languages, m/catalog, m/orders + src/app), §Risks and open questions row 3 | rows that say f05-11 is held apart "through f04-12 → f04-11 → f11-09" |
| `projects/ebook-generator/board/todo/p6-f05-11-case-and-picture-off-sale.md` §Why these dependencies, §Acceptance criteria (AC5) | AC5 re-runs `p6-f11-02`'s group, which must stay in its closure (move `p6-f11-02` upstream, or keep the edge and move f05-11's milestone) |
| `projects/ebook-generator/board/todo/p6-f11-02-admin-refund-tests.md`, `p6-f11-03-tier-prices-and-limits.md` front matter | the group AC5 names; the last card on `catalog` before f05-11 |
| `projects/ebook-generator/board/todo/p6-f04-12-passed-and-disclaimer-shown.md`, `p6-f12-06-change-app-language.md`, `p6-f12-07-titles-in-their-own-script.md` §Why these dependencies | each loads `done/` cards (f03-13, f03-14; f01-02, f01-07, f03-09) that leave its closure when an edge goes |
| `projects/ebook-generator/board/todo/p6-f12-09-hindi-end-to-end.md` §Why these dependencies, §Acceptance criteria (AC5) | AC5 runs `tests/f04-e2e` (`p6-f04-13`) unedited; edge 3's removal takes `p6-f04-13` out of its closure, so keep it upstream (its `depends_on`) |
| `projects/ebook-generator/board/todo/p6-f08-03-version-rules-tests.md` §Why these dependencies | its only reason is that its closure holds `p6-f03-15` (`library`); edge 1's removal takes `p6-f03-15` out, so keep it upstream (its `depends_on`) |
| `projects/ebook-generator/plans/phase-5-gate.md` §1 item 28, §3 No overlapping tasks (grep -n `WALK VIOLATIONS`) | it records f05-11 AC5's closure and 0 walk violations: re-run and update if the reorder changes either |

## Out of scope

- Deciding what is split → ADR 0011 (`p4-a22-languages-only`: `languages` per feature only); re-moduling the cards →
  the card AC5 seeds.
- Any card's acceptance criteria.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Review — outcome: FOLDED into projects/ebook-generator/plans/known-issues-plans.md

Folded, not reviewed: its content is in projects/ebook-generator/plans/known-issues-plans.md.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` AC3): seeded in M2's hardening pass; it
  must be done before M2 closes, so M3's later steps are re-ordered before they are reached.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (`p5-speedup-milestones` round 1 High 2, Medium 4): `modules:` narrowed from the `plans` and `board/todo` folders to the exact files (the four edges' cards, the M4 chain ends they may re-point, AC5's new card, the plans, `known-issues-plans.md` for this card's own Mediums); `depends_on` gains `p0f-55-lean-review.m2-gathered`, which holds `known-issues-plans.md` (it is claimable now, so M1 is not held). AC5 added (A22 split, coordinator decision); old AC5 folded into AC3.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (`p5-speedup-milestones` round 2 split): `depends_on` gains `p5-speedup-milestones.f1-reorder-files-complete`, which completes this card's `modules:` and Files to load (round 2 High 1); do not claim this card before it. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (`p5-speedup-milestones.f1-reorder-files-complete`): `modules:` and Files to load completed from the closure walk (round 2 High 1): `plans/feature-05-book-types.md`, `plans/phase-5-gate.md`, and the cards `p6-f05-11`, `p6-f11-02`, `p6-f11-03`, `p6-f04-12`, `p6-f12-06`, `p6-f12-07`. No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (`p5-speedup-milestones.f1-reorder-files-complete` round 1 Highs 1-2): `modules:` and Files to load gain `p6-f12-09` (AC5 runs `tests/f04-e2e`) and `p6-f08-03` (closure holds `p6-f03-15`). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627 (architect, `p4-a22-languages-only`, coordinator decision on
  `p4-a22-app-route-split.f1-upstream-closure-proven` round 1 finding 2): AC2 gains ADR 0011's M4 → M3 edge
  (`p6-f04-12` → `p6-f11-09`); AC5's card now re-modules `languages` only and re-derives and checks the edge list with
  `diff_up.py` first; Files to load's stale `board/todo/p4-a22-app-route-split.md` (now in `done/`) replaced by the ADR's
  Follow-ups and the README's §Edge list. `p6-f04-12` is already in `modules:`.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3: released to done/ as folded into projects/ebook-generator/plans/known-issues-plans.md. folded into known-issues-plans.md: superseded by milestones A-F (owner, 2026-12-30); carried by p5-reorder-milestones-b-to-e
