---
id: p4-a24-app-route-split-remeasured
title: "Re-measure src/app per route on today's board and decide it in ADR 0013, so C, D and E run in parallel"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0013-app-route-split-per-route.md, projects/ebook-generator/adr/0011-app-route-split.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-choices.md, projects/ebook-generator/architecture/INDEX.md, projects/ebook-generator/prototypes/app-route-split, projects/ebook-generator/prototypes/INDEX.md, projects/ebook-generator/board/todo/p5-a22-remodule-screens.md]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-30T14:52:59+0530
branch: 
created: 2026-12-30
---

# p4-a24-app-route-split-remeasured — `src/app` per route, decided on today's board

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Owner, 2026-12-30, in chat: revise the dependency graph "so the work can be parallized at max without compromising
product quality"; answered "Both splits (Recommended)": ADR 0011 (`languages` per feature) accepted, and `src/app` per
route re-measured and proposed as a new ADR for the owner's acceptance.

ADR 0011 rejected the route split on 2026-12-29 because it "changes no number" on the board of `d5a54c65`. Since then
`p5-reorder-milestones-b-to-e` re-ordered every shared chain B → C → D → E, and the coordinator's upper bound on the board
at `2474af52` (drop every `depends_on` edge whose only shared modules are the split ones) is:

| Lever | Edges dropped (upper bound) | B | C | D | E |
|---|---|---|---|---|---|
| today | 0 | 10 | 33 | 38 | 51 |
| `languages` per feature (ADR 0011) | 5 | 7 | 25 | 20 | 33 |
| + `src/app` per route | 15 | 7 | 19 | 18 | 24 |
| + shared test files, `ui-kit` per component | 17 | 7 | 19 | 18 | 24 |

46 of the 50 links on the C, D, E longest paths share `languages` (34) or `src/app` (32). These are upper bounds: an edge
that shares only these modules may still be a real need (the downstream card uses what the upstream one builds). This
card settles the real figure and the decision. Quality bar: no card's acceptance criteria, tests or review level change;
only which files a card claims, and the edges that existed only to keep two cards off the same file.

## Acceptance criteria

- [ ] AC1 — Given the board as this card finds it, `prototypes/app-route-split/measure.py` (updated, not replaced) gives
  the B-E longest chains for: today; ADR 0011 alone; ADR 0011 + `src/app` per route; + `ui-kit` per component; + shared
  test files per feature. It counts **only edges a card does not rely on** (each dropped edge checked against the
  downstream card's ACs, Why and Files to load, as `diff_up.py` and README §Whitelist do), and it models `claim.sh`'s
  claim-time holds too. The command, its output and the board commit are in the README.
- [ ] AC2 — `adr/0013-app-route-split-per-route.md` (template `factory/templates/adr.md`), `proposed`: route folders as
  module entries (how a card names one; where `layout.tsx`, `globals.css`, middleware and other glue go; what a card
  does when it finds it needs a route it did not name), with the rejected alternatives and their triggers, and the AC1
  numbers as evidence. If AC1 shows the route split gains fewer than 3 cards on E, the ADR records that and recommends
  rejecting it, and AC3-AC4 shrink to ADR 0011 alone.
- [ ] AC3 — ADR 0011's A22 amendment and ADR 0013's decision are reflected in `architecture/module-map.md` and
  `module-map-choices.md` (A22's row), marked "ADR 0013 pending the owner" for the route part.
- [ ] AC4 — `board/todo/p5-a22-remodule-screens.md` is updated so one re-module pass applies ADR 0011 now and the route
  split once ADR 0013 is accepted: its first criterion, its edge list method (`measure.py -v`, `diff_up.py` exit 0), the
  code card it must cut first (catalogue to `catalogue/<fNN>/`, and the route-folder convention if 0013 passes), and its
  `modules:` list re-derived on today's board. Only that card is edited on the board.
- [ ] AC5 — The owner's question is written for the bulk review: accept ADR 0013 or not, with the AC1 numbers side by
  side, in the ADR's own §Decision header and in the handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/adr/0011-app-route-split.md` | accepted 2026-12-30; §Consequences, §Alternatives rejected, §Evidence |
| `projects/ebook-generator/prototypes/app-route-split/README.md` | §Edge list, §Whitelist, the method |
| `projects/ebook-generator/prototypes/app-route-split/measure.py`, `diff_up.py` | update, do not replace |
| `projects/ebook-generator/plans/milestones.md` §Dependency conflicts, §Next speed lever | the board after the reorder |
| `projects/ebook-generator/architecture/module-map.md` §`src/app`, §Files no module owns; `module-map-choices.md` A22 | the entries |
| `factory/standards/claim-protocol.md` §Module exclusivity | what a module entry must guarantee |
| `projects/ebook-generator/board/todo/p5-a22-remodule-screens.md` | AC4 |

## Out of scope

- Splitting `orders`, `billing` or `admin` (domain modules; ADR 0011 §Alternatives rejected).
- Editing any card but `p5-a22-remodule-screens`; the re-module itself is `p5-a22`'s.
- Changing any acceptance criterion, test or review level.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (coordinator, owner's "Both splits (Recommended)"): seeded with the
  upper-bound table above (script over front matter, `depends_on` and `modules:` overlap by whole path segment).
  ADR 0011 accepted the same day.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73: claimed.
