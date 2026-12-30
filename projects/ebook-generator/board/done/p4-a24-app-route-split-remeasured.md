---
id: p4-a24-app-route-split-remeasured
title: "Re-measure src/app per route on today's board and decide it in ADR 0013, so C, D and E run in parallel"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0013-app-route-split-per-route.md, projects/ebook-generator/adr/0011-app-route-split.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/module-map-choices.md, projects/ebook-generator/architecture/INDEX.md, projects/ebook-generator/prototypes/app-route-split, projects/ebook-generator/prototypes/INDEX.md, projects/ebook-generator/board/todo/p5-a22-remodule-screens.md]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-30T14:52:59+0530
branch: 
created: 2026-12-30
review_round: 1
review_lines: 1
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

- [x] AC1 — Given the board as this card finds it, `prototypes/app-route-split/measure.py` (updated, not replaced) gives
  the B-E longest chains for: today; ADR 0011 alone; ADR 0011 + `src/app` per route; + `ui-kit` per component; + shared
  test files per feature. It counts **only edges a card does not rely on** (each dropped edge checked against the
  downstream card's ACs, Why and Files to load, as `diff_up.py` and README §Whitelist do), and it models `claim.sh`'s
  claim-time holds too. The command, its output and the board commit are in the README.
- [x] AC2 — `adr/0013-app-route-split-per-route.md` (template `factory/templates/adr.md`), `proposed`: route folders as
  module entries (how a card names one; where `layout.tsx`, `globals.css`, middleware and other glue go; what a card
  does when it finds it needs a route it did not name), with the rejected alternatives and their triggers, and the AC1
  numbers as evidence. If AC1 shows the route split gains fewer than 3 cards on E, the ADR records that and recommends
  rejecting it, and AC3-AC4 shrink to ADR 0011 alone.
- [x] AC3 — ADR 0011's A22 amendment and ADR 0013's decision are reflected in `architecture/module-map.md` and
  `module-map-choices.md` (A22's row), marked "ADR 0013 pending the owner" for the route part.
- [x] AC4 — `board/todo/p5-a22-remodule-screens.md` is updated so one re-module pass applies ADR 0011 now and the route
  split once ADR 0013 is accepted: its first criterion, its edge list method (`measure.py -v`, `diff_up.py` exit 0), the
  code card it must cut first (catalogue to `catalogue/<fNN>/`, and the route-folder convention if 0013 passes), and its
  `modules:` list re-derived on today's board. Only that card is edited on the board.
- [x] AC5 — The owner's question is written for the bulk review: accept ADR 0013 or not, with the AC1 numbers side by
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

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-30, 5 items fixed: (1) the board
  moved under a run (`.f2` landed mid-measurement): every figure re-taken on a `git archive` copy of `board/` at
  `78f3ffb2`; (2) a relied-on edge (`f03-12` → `f03-13`, `status`) was dropped when transitively implied: a relied-on edge
  is now never a candidate; (3) ADR 0013's loss count read 37 cards, `diff_up.py` says 47; (4) "39 of 41 cards name no
  `src/app` path" was ADR 0011's figure, today it is 36; (5) the composition links were miscounted (five; seven share
  `composition.ts`) and one verdict's reason (`f09-06` → `f09-07`) was misstated.
  ADR items: one decision, as a statement; Alternatives rejected 7 rows, each with a measured reason and a trigger; every
  number measured and committed, the one unmeasured (stop-and-release rate) `UNVERIFIED` with a Revisit trigger;
  prototype re-run, identical under `PYTHONHASHSEED` 1 and 7; ADR 0011 not silently contradicted (its own "Revisit when"
  fired; 0013 replaces its Decision 2 only on acceptance, 0011 left untouched); no new abstraction (no folder read, no
  per-module composition files). Map items: no responsibility or interface changes, only how a card names `src/app`;
  no vendor type. Prototype items: the threshold (fewer than 3 cards on E → reject) was committed in this card at
  `eb22fdf1`, before any result; the answer follows from the raw output; the prototype decides nothing, ADR 0013 does.

| AC | Evidence |
|---|---|
| AC1 | `prototypes/app-route-split/measure.py` (updated: A-F milestones, chains B-E, five levers, `ordering`, the seed's upper bound, the claim-time model per lever); README §Results (B/C/D/E: today 9/33/38/51; ADR 0011 7/29/33/46; + route split 7/26/30/42; + `ui-kit` 42; + test files 42), §Upper-bound edges (each of the 15 edges judged), §Commands; `run-output.txt` (board `78f3ffb2`); `diff-output.txt` (`diff_up.py` exit 0, `--0013` exit 0, `--upper` exit 1) |
| AC2 | `adr/0013-app-route-split-per-route.md` (proposed): Decision 1 route folders, 2 root files by name (`layout.tsx`, glue, `composition.ts`, `proxy.ts`), 3 `src/app` whole and the sweep, 5 an unnamed route; 7 alternatives with triggers; E1-E7. The gain is 4 cards on E (≥ 3), so it recommends acceptance |
| AC3 | `architecture/module-map.md` §Files no module owns and the `app` row ("ADR 0013 pending the owner"); `module-map-choices.md` A22: the ADR 0011 bullet (accepted) and a new ADR 0013 bullet (pending the owner); indexes `adr/`, `architecture/`, `prototypes/` |
| AC4 | `board/todo/p5-a22-remodule-screens.md`: AC1 (which ADRs apply), AC2 (`measure.py -v`; `diff_up.py` or `--0013` exit 0), AC3 (route entries), AC6 (code card `p6-languages-catalogue-per-feature`, with the root-files test if 0013 passes), `modules:` re-derived at `78f3ffb2` (47 cards). No other card edited |
| AC5 | ADR 0013 §Decision opens with the owner's question and the numbers side by side; the handoff log below repeats it |

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | prototypes/app-route-split/measure.py:18-19 (`R['f08-07']`) | `f08-07` maps to `library` and `composition.ts` only. But module-map-surface §Routes gives `POST /api/library/download` to `p6-f08-04` and `-07`, and `f08-07` AC2 has "the route" answer `202 {remaking}`. So `api/library` is missing. | `p5-a22` AC3 starts from `R`, so `f08-07` would be re-moduled without `api/library`. Its builder then finds an unnamed route and must stop and release (ADR 0013 Decision 5), which also counts toward the Revisit limit. The chain numbers are not affected: `f08-04`, the other holder, is upstream through `library`. |
| 2 | Medium | adr/0013-app-route-split-per-route.md:38-45; measure.py:21-23 | `f11-01` AC4 says each later admin card (prices, orders, owner refunds, overdue) adds its own link to the admin home (B11). Decision 1 and `R` give `f11-03`, `-04`, `-06` and `-07` only their sub-folders, and their own criteria never mention the home. So the derivation in Decision 5 ("from its criteria") names no `admin/page.tsx` for them. | Up to four admin cards stop and release on the home file. The `admin` module keeps them in order, so no two edit it at once, but this is a stop-and-release we can predict now, and it eats into the "more than 2 of the first 10" Revisit trigger (E7). |
| 3 | Medium | adr/0013-app-route-split-per-route.md:7-8, 52-55, 106 | The supersession covers ADR 0011 Decision 2 only. Decision 3 here also replaces ADR 0011 Decision 4's sentence "`p6-f12-07` and `p6-f12-08` hold `src/app` whole". Follow-ups plan only "Decision 2 superseded by 0013" on ADR 0011's status. | After acceptance, a planner who reads ADR 0011 §Decision (it is on `p5-a22`'s Files to load) is still told that both sweep cards hold `src/app` whole. That contradicts ADR 0013 Decision 3, and the E admin cards would queue behind D again. |
| 4 | Medium | adr/0013-app-route-split-per-route.md:52-55; measure.py:63-65 (`SWEEP`) | The sweep cards name only route folders and root files that some open A-D card holds. Existing screens that no open card holds fall outside `f12-07` and `-08`: `refused-topics/`, `not-found.tsx`, `error.tsx`, `global-error.tsx`, `error-screen.tsx`, `client-lang.ts` (ebook-app `c969741`). | `f12-08`'s every-screen walk finds a word to fix in one of them, for example the not-found or error screen, and has to stop and release instead of fixing it. |
| 5 | Low | prototypes/app-route-split/measure.py:97 (`NEEDW`) | `ordering()` treats a span as order-only when it has an ordering phrase and none of the `NEEDW` verbs. `NEEDW` lacks "creates", "adds", "holds" and "exists", so a span like "the card before this one on `x`, which creates `y`" would count as order only. No failure scenario identified: none of the 9 drops depends on it (all checked), and `diff_up.py` shows every loss. | A future re-derivation could drop an edge that carries a real need, phrased with one of those verbs. |
| 6 | Low | architecture/module-map.md:77 | "never one file in it" was removed from the current `src/app` rule while ADR 0013 is still pending. | This loosens A22 before acceptance. Prefix compare still holds the entries apart, so it is wording drift only. |
| 7 | Low | prototypes/app-route-split/README.md:42 | "(33 → 32 since `.f2`)" explains E only. D also moved, 20 → 19. | A reader comparing against the seed table cannot account for D. |

Notes: Scope: the card, its 6 commits (only declared modules plus `p5-a22` changed, and no other card or AC text). ADR 0011 was not edited after the owner's `status: accepted` at `eb22fdf1`. I read ADR 0013, README, measure.py, diff_up.py, outputs, module-map and A22, and `p5-a22`.
I re-ran the prototype on a `git archive` copy of `board/` at `78f3ffb2` with HEAD's prototype; measure.py and diff_up.py are unchanged since `78f3ffb2`.
- `measure.py -v -w -d` (seed 3) is byte-identical to run-output.txt's first section. `-c` matches.
- AC1 (B/C/D/E): today 9/33/38/51; route split alone 9/31/36/49; ADR 0011 7/29/33/46; ADR 0011 + 0013 7/26/30/42, the same with `ui-kit`, with test files and with `-c`. The claim-time model gives the same figures. The upper bound is 7/17/18/24, and 40 on E with holds.
- `diff_up.py` exits 0 (22 cards, 95 losses); `--0013` exits 0 (47 cards, 149); `--upper` exits 1 (1,296 losses).
I read all 9 dropped edges against the downstream cards' Goal, ACs, Why and Files to load, and grepped the whitelist rows for semantic ties (`f05` layouts, `f02-12`, `f12-04`, the billing line, `f01-07`, `f05-11`). None is a reliance.
- The ordering-only method is conservative: an order phrase must appear and no need verb may. Still-shared entries are caught by the overlap check, and every loss is listed.
- `claim.sh` (`module_overlap`, whole segments) enforces Decisions 1-2. Root files are named by path, so they are held apart; an unnamed route is a stop-and-release.
- E3 was checked by `git ls-tree c969741 src/app`. `p5-a22` `modules:` equals the 47 todo cards holding `languages` or `src/app` whole at `78f3ffb2`, plus the code card.
Not verified: the NFR text of SPEC.md (not loaded; this decision changes no runtime behaviour).
````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (coordinator, owner's "Both splits (Recommended)"): seeded with the
  upper-bound table above (script over front matter, `depends_on` and `modules:` overlap by whole path segment).
  ADR 0011 accepted the same day.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (architect): done; to review. **Owner's question for the bulk review:
  accept ADR 0013 (`src/app` named per route folder)?** Chains to finish B / C / D / E on the board at `78f3ffb2`: today
  9 / 33 / 38 / 51; ADR 0011 alone (accepted) 7 / 29 / 33 / 46; **ADR 0011 + 0013 7 / 26 / 30 / 42** (recommended: E −4,
  C −3, D −3, no criterion, test or review level changed); the seed's upper bound 7 / 17 / 18 / 24 was not real (it drops
  six relied-on edges; with `claim.sh` holds it is 40 on E). `ui-kit` per component, shared test files per feature and
  composition per module gain nothing (42). If accepted: `p5-a22` applies both in one pass; if not, ADR 0011 alone.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73: released to done/. 
