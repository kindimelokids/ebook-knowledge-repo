---
id: p4-a22-languages-only
title: "Narrow ADR 0011 to languages per feature, keeping src/app whole, with an edge list diff_up.py proves"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0011-app-route-split.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-choices.md, projects/ebook-generator/architecture/INDEX.md, projects/ebook-generator/prototypes/app-route-split, projects/ebook-generator/prototypes/INDEX.md, projects/ebook-generator/board/todo/p5-milestone-reorder.md]
depends_on: []
milestone: M2
repo: knowledge-repo
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T23:15:00+0530
branch: 
review_round: 1
review_lines: 1
---

# p4-a22-languages-only — ADR 0011: `languages` per feature, `src/app` whole

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-a22-app-route-split.f1-upstream-closure-proven` round 1 finding 1 measured that all of ADR 0011's gain (52 → 47) comes
from splitting `languages` per feature; the `src/app` route split adds re-moduling work and stop-and-release risk for no
chain gain. Coordinator decision 2026-12-29 (owner-delegated, recommended option): narrow ADR 0011, still `proposed`, to
`languages` per feature with `src/app` kept whole, and `ui-kit` whole, so the planner re-modules only the catalogue.

## Acceptance criteria

- [x] AC1 — ADR 0011's route split (Decisions 1-2 and §Route folders) moves to Alternatives rejected, with the measured
      reason and a Revisit trigger; the ADR, `module-map.md` and `module-map-choices.md` A22 say `src/app` stays whole.
- [x] AC2 — Decisions 3-4 (`_wiring` files, the worker's folder read) are kept only if still needed with `src/app` whole;
      otherwise rejected, with the reason.
- [x] AC3 — The edge list and whitelist are re-derived for `languages` per feature with `src/app` whole; `diff_up.py`
      passes on them (and still fails on round 2's list); the chain is stated in ADR E1, the README and `run-output.txt`.
- [x] AC4 — `p5-milestone-reorder`'s ACs carry the M4 → M3 add and the instruction that the re-module card re-derives the
      list with `measure.py -v` and passes `diff_up.py` before applying it; its stale Files to load path is fixed.
- [x] AC5 — `ui-kit` stays whole; the ui-kit option's number is marked as having no closure proof (f1 finding 3).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/adr/0011-app-route-split.md` | the ADR to narrow |
| `projects/ebook-generator/prototypes/app-route-split/` (README, `measure.py`, `diff_up.py`) | the measurement |
| `projects/ebook-generator/board/done/p4-a22-app-route-split.f1-upstream-closure-proven.md` §Review | findings 1-5 |
| `projects/ebook-generator/architecture/module-map.md` §Files no module owns; `module-map-choices.md` A22 | the text to narrow |
| `projects/ebook-generator/board/todo/p5-milestone-reorder.md` | AC4 |

## Out of scope

- Re-moduling any card → the card `p5-milestone-reorder` AC5 seeds.
- The catalogue restructure code card → cut by that planner step.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card and prototype) on 2026-12-29, 3 items
      fixed: the sweep's check described as walking catalogue folders, which `p6-f12-08`'s ACs do not say (now its AC1,
      AC2); E5's round-2 count after the whitelist changed (389); A22's INDEX row still said `src/app` was amended.
      Both scripts run; output identical under two hash seeds; `diff_up.py` exits 0, `--round2` exits 1.

| AC | Evidence |
|---|---|
| AC1 | ADR 0011 Decision 2 (`src/app` whole) and Alternatives row "`src/app` per route folder": 47 / 50 / 25 with or without it (E1), trigger "a tie only through `src/app` on the longest chain, or 2+ cards in the claim-time model"; `module-map.md` §Files no module owns and `module-map-choices.md` A22 say `src/app` stays whole |
| AC2 | Rejected (Alternatives row "Composition in `src/app/_wiring` …"): covered by the `src/app` entry; the folder read saves 1 card in the claim-time model only (51 vs 50, `-a`), 0 on `depends_on` and M1-M3, against four open Mediums |
| AC3 | README §Edge list (drop 3, add 1) and §Whitelist (133 losses on 11 cards) re-derived with `src/app` whole; `diff-output.txt`: exit 0, `--round2` exit 1; chain 52 → 47 (M1-M3 28 → 25; claim-time 54 → 50) in ADR E1, README §Results, `run-output.txt` |
| AC4 | `p5-milestone-reorder` AC2 (fifth edge `p6-f04-12` → `p6-f11-09`, AC1 script run with it), AC5 (re-derive, `diff_up.py` exit 0 first), Files to load path fixed, log line |
| AC5 | Decision 3; Alternatives row "Split `ui-kit` too": 47 with `src/app` whole, 45 only with all three split, "never closure-checked (f1 round 1 finding 3)" |

f1 round 1 Lows 4-5 also fixed here, in files this card holds: `diff_up.py` exits 2 with a re-derive message when an edge
of the list is gone or has a card in done; ADR and README name the same board, `d5a54c65`.

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `medium`
- Round 1: 2026-12-29, a fresh `reviewer-architecture` (Opus 5.5 medium). PASS.

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | adr/0011-app-route-split.md Consequences ("54 → 50") and E1; prototypes/app-route-split/README.md §Results row "the decision" | The decision's claim-time figure of 50 only holds if no card that wires a subscription names the worker entry. That is true only under the folder read, which this ADR rejects. Decision 2 keeps wiring "in the worker entry" (`src/worker`, outside `src/app`), and that is the `-a` row: 47 / **51** / 25. I re-ran it on the board at `d5a54c65` and got 51. The Alternatives row for `_wiring` itself says the folder read is what gives 50. | At the owner's bulk review the claim-time gain reads 54 → 50. For the option actually chosen, the ADR's own measurement gives 54 → 51. The depends_on (47) and M1-M3 (25) figures are not affected. |
| 2 | Medium | adr/0011-app-route-split.md:30-33 (Decision 1) | The `core/` ownership rule is unclear. `core` is said to hold `nav.*`, `notfound.*` and `error.*`. But "a word belongs to the feature of the card that adds it", and the measurement gives `catalogue/core` to `p6-f12-08` only. Nothing says whether a later card may add a `nav.*` or `error.*` key, or which folder it goes in. | An f01 or f08 screen card adds a navigation or error word. Its implementer follows Decision 1's list and puts it in `catalogue/core`, which the card does not hold and `p6-f12-08` does. Either the card has to stop and release, or it edits a folder it never claimed. |
| 3 | Medium | board/todo/p5-milestone-reorder.md:44-47 (AC2, the fifth-edge sentence) | It is unclear which edge "AC1's script is run with that edge added" means. If it is the ADR's add (`f04-12` depends on `f11-09`), AC1 cannot pass, because that edge is itself an M3 card waiting on an M4 card. | The planner applies the ADR's add literally, sees AC1 fail, and uses AC2's escape route of moving `p6-f04-12` to M4. That shrinks M3 instead of re-ordering it. AC5's seeded quote has a similar slip: "this card's re-ordering" inside it would refer to the re-module card, not to `p5-milestone-reorder`. |
| 4 | Medium | board/todo/p6-f02-05-topic-refusal-on-form.m1-gathered.md:40, 52 (AC2) | Not in this card's `modules:`. That card's AC2 assumes ADR 0011 puts composition in `_wiring/orders.ts` and `_wiring/content-policy.ts`, and it cites "Decision 2" as a list of allowed glue files. After this card, Decision 2 means "`src/app` stays whole" and `_wiring` is rejected. | Its implementer works AC2 against a decision that no longer exists, for example by creating `_wiring` files. This goes to known-issues or the coordinator, because the card is outside this one's scope. |
| 5 | Low | plans/milestones.md:272-278 (§Next speed lever); board/HANDOFF.md:229 | Both still describe naming route folders as the planned lever. Neither file is in this card's `modules:`. | A planner reading milestones.md expects screen cards to be re-moduled to route folders. That conflicts with `p5-milestone-reorder` AC5's languages-only re-module. |
| 6 | Low | adr/0011-app-route-split.md E5; README §Whitelist | "The f1 round 1 reviewer read all of them" is not true of `f04-01.m3`, newly lost by `f04-11` and `f12-01`. | Nothing breaks: I read both rows. `f04-01.m3` only names `test/instrumentation.test.ts`, and neither card relies on it. The sentence still overstates what was checked. |
| 7 | Low | prototypes/app-route-split/measure.py:5, 22, 26 | The comments still say "Decision 4's rejected option" for `-a` and "Decision 8" for `-s`. In the narrowed ADR, `-a` is an Alternatives row and `-s` is Decision 4. | A re-module planner who follows a flag to "Decision 8" finds no such decision. |

Notes: Scripts re-run on two scratch copies (d5a54c65 and HEAD 36955a69). At d5a54c65 measure.py matches run-output.txt byte for byte (also under PYTHONHASHSEED=7); diff_up.py exits 0 (11 cards lose 133 upstream, all whitelisted, 0 gained); --round2 exits 1 (389). -a 47/51/25, -s 47/50/25. At HEAD chain still 47 (25 on M1-M3), derived list unchanged. All 11 whitelist cards read; each dropped edge backed only by a languages sentence. Rejected options each have a measured reason and a trigger; shared keys reused with a planned no-duplicate test; three cards name languages index.ts; p0f-65 gate stated; map and A22 agree. Not verified: where the worker entry will live (p6-f03-worker-adapters AC2).
````

- Round 2: not needed

Closure: Passed. Findings 1-7 (4 Medium, 3 Low) to `architecture/known-issues-architecture-part2.md` §p4-a22-languages-only round 1, findings 1-7.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: seeded from the coordinator's decision on f1 round 1 finding 1 (2026-12-29).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: built. ADR 0011 narrowed to `languages` per feature; route split and
  `_wiring`/folder read rejected with measurements; chain 52 → 47 on `depends_on`, 28 → 25 among M1-M3 cards (no change from
  the route split). Folder `prototypes/app-route-split` keeps its name to keep links stable.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-29c28627'. ADR 0011 narrowed to languages per feature; chain 52 -> 47 (M1-M3 28 -> 25); diff_up.py passes
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: round 1 PASS pasted; findings 1-7 to `known-issues-architecture-part2.md`
  and the HANDOFF rows on the coordinator's instruction (files outside `modules:`); closed Passed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to done/, claimed as 's-Prashants-MacBook-Pro-29c28627'. Passed: round 1 VERDICT: PASS
