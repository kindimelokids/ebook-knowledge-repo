---
id: p4-a22-app-route-split
title: "Declare src/app per route folder, so screen cards of different features run side by side"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr/0011-app-route-split.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/adr/known-issues-adr.md, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-choices.md, projects/ebook-generator/architecture/known-issues-architecture.md, projects/ebook-generator/prototypes/app-route-split, projects/ebook-generator/prototypes/INDEX.md]
depends_on: []
milestone: M3
repo: knowledge-repo
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T22:06:42+0530
branch: 
review_round: 1
review_lines: 1
---

# p4-a22-app-route-split — `src/app` per route folder (ADR 0011)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Map choice A22 makes `ebook-app/src/app` one module, listed whole. With `languages` and `ui-kit`, which every screen card
also holds, that puts 53 todo cards on one serial chain (`plans/milestones.md` §Next speed lever). Coordinator decision
2026-12-29, owner-delegated: recommended option, for the owner's bulk review: split `src/app` per route to shorten the
chain. This card writes the ADR and the map change. It writes no code, and it re-modules no card.

## Acceptance criteria

- [x] AC1 — `adr/0011-app-route-split.md` (status `proposed`, INDEX first, ≤300 lines) decides the `modules:` entry for a
  screen card: one route folder (`ebook-app/src/app/<route>`) per route it adds or edits, and a file entry for each shared
  glue file it edits (`layout.tsx`, `not-found.tsx`, `error.tsx`, `global-error.tsx`, the A22 helpers). It names every
  route folder that exists or that a todo card creates, and which feature's cards hold it.
- [x] AC2 — The ADR decides the same question for `languages` (the string catalogue) and `ui-kit`: split them (for example
  one string file per feature) or keep them whole, with the reason. It recomputes the longest todo chain under its choice
  (the method of `plans/milestones.md` §Dependency conflicts) and states the before (53) and after.
- [x] AC3 — It states that a folder entry is safe beside file entries inside it only once `p0f-65-claim-prefix-aware-modules`
  is done, and that until the ADR is accepted every card keeps `ebook-app/src/app` whole.
- [x] AC4 — `module-map.md` §Files no module owns and `module-map-choices.md` A22 say the same as the ADR, marked "takes
  effect when ADR 0011 is accepted"; `adr/INDEX.md` gets the row.
- [x] AC5 — The ADR lists, as its Follow-ups, the planner step that re-modules the todo screen cards once it is accepted
  (`p5-milestone-reorder` AC5 seeds it).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/architecture/module-map.md` §Files no module owns, §Modules (row `app`) | the rule to change |
| `projects/ebook-generator/architecture/module-map-choices.md` §A22 | the choice to change |
| `projects/ebook-generator/adr/0010-test-tooling.md` §Decision item 9 | the same per-file pattern for tests |
| `projects/ebook-generator/plans/milestones.md` §Next speed lever, §Dependency conflicts | the chain and the check |
| `factory/standards/claim-protocol.md` §Module exclusivity | how `modules:` is enforced |
| `plans/feature-*.md` phase tables and §Module exclusivity maps | AC1, AC2: the routes and the chain (coordinator note 2026-12-29) |
| the todo cards' `modules:` and `depends_on` front matter, by script, not whole cards | AC2: the chain (coordinator note 2026-12-29) |
| a listing of `ebook-app/src/app` on `origin/master` | AC1: the route folders that exist (coordinator note 2026-12-29) |

## Out of scope

- Any code, and any card's `modules:` → the planner card AC5 names.
- Accepting the ADR → the owner's bulk review.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card, and module-map card for the map part) on
  2026-12-29, 3 items fixed: the chain-link count in §Consequences re-counted from `run-output.txt` `-w`; three dropped
  edges that name a call restored (KEEP); `p6-f12-05`'s three page edges added (ADD); tie-breaking made deterministic (a copy run gave another 37-card path). Re-run from a copy under three hash seeds: identical output.

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-speedup-milestones` round 1 Medium 4): seeded on the
  coordinator's decision (owner-delegated, recommended option; HANDOFF §Decisions). Milestone M3: it must be accepted
  before M3's screen cards are re-moduled.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627 (architect): coordinator note (2026-12-29, owner-delegated) applied: Files to
  load gains the plans' phase tables and exclusivity maps, the todo cards' front matter by script, and the `src/app` listing
  on `origin/master`; ADR 0011 Decision 7 says re-moduling from a folder to route sub-folders is safe only after `p0f-65` is
  done. To map cards to routes the author also read each `src/app` card's Goal and grepped their bodies for screen ids, URL
  paths and "Why these dependencies" (only the eight dropped edges' lines were read). `modules:` gains
  `prototypes/app-route-split` and `prototypes/INDEX.md`, new paths no in-flight card held: the measurement is the ADR's
  evidence (architect.md §Output). Wrote ADR 0011 (proposed), the prototype (`measure.py`: 53 → 37), `adr/INDEX.md` row,
  module-map §Files no module owns and A22's amendment, both marked "takes effect when ADR 0011 is accepted".
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-29c28627'. ADR 0011 proposed; chain 53 -> 37 measured; awaiting reviewer-architecture
