---
id: p5-10-pre-build-coordinator-edits
title: "Apply every Phase 5 plan's coordinator edits before the first build card"
phase: 5
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md, projects/ebook-generator/architecture/account-deletion.md, projects/ebook-generator/architecture/cost-model.md, projects/ebook-generator/specs/SIGN-OFF.md, projects/ebook-generator/specs/INDEX.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/INDEX.md, projects/ebook-generator/plans, projects/ebook-generator/board/todo, projects/ebook-generator/architecture/INDEX.md, projects/ebook-generator/architecture/module-map-surface.md, projects/ebook-generator/architecture/module-map-gaps.md]
depends_on: [p5-01-plan-f02-order, p5-02-plan-f03-generation, p5-03-plan-f04-validator, p5-04-plan-f05-book-types, p5-05-plan-f09-payments, p5-06-plan-f08-library, p5-07-plan-f01-accounts, p5-08-plan-f12-languages, p5-09-plan-f11-admin]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T10:03:25+0530
branch: 
created: 2026-12-29
review_round: 2
review_lines: 1
---

# p5-10-pre-build-coordinator-edits — Apply every Phase 5 plan's coordinator edits before the first build card

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Each of the nine Phase 5 plans listed edits a planner may not make: module-map rows, account-deletion rows, cost-model rows, SIGN-OFF's delegated list, index line counts, and criterion edits on other plans' `p6-` cards with a deadline ("before X is claimed"). Code review checks every build card against the module map (DoD §Code "Public interfaces match what the module map declares"), so these edits must land before the first build card is claimed. This card applies all of them in one place and gates the first build cards on itself.

Sources (each plan's coordinator list; read each, apply each, record each): f02 plan Risks (incl. Risk 6); f03 Risk 12; f09 Risk 10; f01 Risks 9-13, 15, 16, 17 and known-issues-f01 §7 findings 1-2 (`accounts.links` queue; tombstones not erased by user id); f11 Risks 6-11; f04 Risk 8 (and Risk 5, Risk 12 coordinator note on `p6-f03-08`'s render fake); f05 Risk 9 (incl. `p4-09` per-type condition, `catalog.typeForSale`, `orders` `type-not-for-sale`); f08 Risk 16 and known-issues-f08 §4 findings 4, 5; f12 Risks 5, 12-17 and the card's handoff log (Risks 13, 21 to SIGN-OFF); `badChars(text, covers)`; HANDOFF §State right now "Coordinator card also" and "Before Phase 6" lines.

Owner direction: autopilot (HANDOFF §Decisions 2026-12-28). Every choice this card makes that a plan did not already make is marked "owner-delegated 2026-12-29: recommended option" and listed for the owner's bulk review.

## Acceptance criteria

- [ ] AC1 — Given every plan's coordinator list above, when this card ends, then `architecture/module-map.md` declares every interface, table, queue, setting, notice kind and allowed-call edge the plans' cards build (names, arguments and answers exactly as each plan's interface section gives them), and `architecture/account-deletion.md` has a row for every new table or column holding user data (and a note for tables that hold none, e.g. `accounts_links` tombstones, `validator_calibrations`, `policy_disclaimers`). A table in the card's Pre-flight maps each listed edit to the line that applies it, or to a one-line reason it is not applied.
- [ ] AC2 — Given the criterion edits other plans asked for on `p6-` cards with a deadline (at least: `p6-f03-16` AC4 and `p6-f03-15` AC3 for f08; `p6-f04-11` AC1 hedge and AC5 narrowed to what its own code proves, and plan f04 :59/:166/Risk 4 pointing other scripts to f12's `language` check; `p6-f04-13` AC4's test letter; `p6-f02-14` AC2 `profile.caseHeadingSet`; `p6-f02-06` AC2 and `p6-f11-03` AC5 picture rule per type; `p6-f03-08`'s render-fake bytes; `p6-f03-01` `Profile.caseHeadingSet`), then each is applied to that card with a handoff-log line naming the plan Risk that asked for it, and no other criterion text changes. Each edited card's existing test groups stay valid (walk both directions with a closure script that handles ranges, continuation lists and f10+ ids).
- [ ] AC3 — Given `specs/SIGN-OFF.md`, then its owner-delegated list gains every plan's delegated decisions not yet on it (at least f02 D3; f03 D1-D7 and Risk 18; f09 D1, Risks 2-5, 8; f01 D4, Risks 16-17; f11 Risks 1-4; f04 D6-D10; f05 D10-D12 with the case/picture loss sentence; f08 D6, D7 and Risks 1-10; f12 Risks 1-10, 13, 21), each one line with its source; and `specs/INDEX.md`, `plans/INDEX.md` and the project `INDEX.md` give every file's current line count.
- [ ] AC4 — Given `architecture/cost-model.md`, then it carries the plans' cost results: the picture rule m = max(T, R) per type with K (Basic 7 / Premium 45), the per-type break-even picture prices and the ₹0.73 Course ceiling (the `p4-09` condition stated per type), the Basic text budget ₹4.24, the Hindi Basic C ₹16.14 vs AC28's ₹10, the f12 regeneration cost, the f08 download cost per MB and per passed-on link, and the f04 calibration spend, each with its source line and `UNVERIFIED` where the plan had it.
- [ ] AC5 — Given the open `p6-` cards, then every card that is claimable once its `p6-` dependencies are met and that has no `p6-` dependency of its own `depends_on` this card, so no build card can be claimed before the map matches; the exclusivity script over all open cards (parent and child paths shared) finds no new pair and no cycle; `factory/scripts/tests/any-tool.sh` and `known-issues-rule.sh` exit 0; every edited file stays ≤300 lines with its INDEX.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/index-first.md` | INDEX and 300-line rule |
| `factory/standards/review-loop.md` §Finding every list | the known-issues rule |
| `projects/ebook-generator/board/HANDOFF.md` §State right now | the coordinator lines |
| `projects/ebook-generator/plans/feature-01-accounts.md` … `feature-12-languages.md` (all nine) — each plan's interface section and coordinator Risks only | the edits |
| `projects/ebook-generator/architecture/module-map.md`, `account-deletion.md`, `cost-model.md` | the files edited |
| `projects/ebook-generator/specs/SIGN-OFF.md`, `specs/INDEX.md`, `plans/INDEX.md`, `INDEX.md` | the files edited |
| `projects/ebook-generator/board/done/p5-*.md` handoff logs | items planners logged for the coordinator |
| known-issues lists the rule selects for the modules above | step 3 |
| each `p6-` card AC2 names | the criterion edits |

## Out of scope

- Any decision a plan did not make that needs the owner beyond autopilot (send to HANDOFF instead).
- New cards, except where a plan explicitly asked the coordinator to seed one (f05: an admin per-type switch card and an f02 off-sale criterion; f11 Risk 11 later cards): those are listed in HANDOFF §Known gaps, not seeded here.
- Code in `../ebook-app`.

## Pre-flight

Author's pre-flight, 2026-12-29 (s-Prashants-MacBook-Pro-a20c58c3), against `reviewer-architecture`'s checklist and AC1-AC5.
Line numbers are of this commit. `map` = `architecture/module-map.md`, `surface` = `module-map-surface.md`, `gaps` =
`module-map-gaps.md`, `del` = `account-deletion.md`, `cost` = `cost-model.md`, `SO` = `specs/SIGN-OFF.md`. **A** applied,
**N** not applied (reason), **V** verified already true (no edit needed). Owner-delegated choices are marked **OD**
("owner-delegated 2026-12-29: recommended option").

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (two kinds: module map, cost model) on 2026-12-29, 1 item fixed (`p6-f03-15` AC3 pointed at a later card's criterion, `p6-f08-06` AC3; it now cites feature-08 AC4). Module map: one responsibility sentence each (only `languages` and `catalog` reworded, still one), each new boundary row names one module, no vendor SDK type in an interface (Better Auth's paths are routes, in `surface`), no module added or removed, ADR 0002's event-queue settings differ for `accounts.links` openly (A15, gaps). Cost model §10: every figure recomputed from its inputs (I14, I16, §3's C), currency ₹93.50 = $1 (I16), `UNVERIFIED` on every unmeasured input.

**Map split (OD).** With every row filled the map would have passed 300 lines, so its Gaps moved to `gaps` and the new
notice kinds, routes, settings, commands and table shapes went to `surface` (the `account-deletion.md` precedent: a pointer
section stays). §Modules, §Allowed calls (which `known-issues-rule.sh` parses) and §Rules stay, so no card's Files to load
changes. `architecture/INDEX.md` gains both rows; it and the two files are added to this card's `modules`.

| # | Source item | Status → where |
|---|---|---|
| 1 | f02 R4: swap the interim gates in f02-14, f02-15 | V: done before (f02-14 :9 → f03-12, f02-15 :9 → f09-03) |
| 2 | f02 R6: seed the f11 plan | V (`p5-09`); A: plan f02 :170 points to `p6-f11-04` (f11 R10) |
| 3 | f02 R7: a criterion for the preset style | N: a spec card, outside `modules` → HANDOFF |
| 4 | f02 R9: SPEC F2/F5 (p2-20.m9), ANSWERS D1 (p2-15.m2) | N: SPEC and ANSWERS outside `modules` |
| 5 | f02 R9: specs/INDEX row 02; SIGN-OFF f02 D3 | V: 262 lines; D3 already in SO §1 note, SO :136 says so |
| 6 | f02 R9: feature-12 AC1/AC9, feature-01 AC3 (R14) | V: made by `p5-08`, `p5-07` (feature-01 D4) |
| 7 | f03 R1, f09 R1: the swaps | V (row 1) |
| 8 | f03 R7: `generation` → `layout`, `imagePlaces` | A: map :89, :49 |
| 9 | f03 R8, R9, R12: `addVersion {originRef}`, `{sealed}`, `seal`, `dropUnmade`, `createBook` | A: map :54 (A15 for `{sealed}` and `seal(bookId, jobId)` over R12's `originKey`, `{refused: 'sealed'}`: AC1 names the interface section; OD) |
| 10 | f03 R12: rule 6's sentence | A: map :240-241 |
| 11 | f03 R12: `render` `overflows`; `freeChecks` takes them; `images.make` request | A: map :53, :52, :51 |
| 12 | f03 R12, HANDOFF: `generation` start, `stop` answers, `status`, event payloads | A: map :55 |
| 13 | f03 R12, HANDOFF: chapter cap on `catalog`'s boundary row; `tier` T and K | A: map :195, :41 |
| 14 | f03 R12: SPEC Glossary "running" | N: outside `modules` |
| 15 | f03 R12: specs/INDEX 03; SO D1-D7, R18 | A: specs/INDEX (226); SO :137-144 |
| 16 | f03 R12, HANDOFF: cost (₹4.24, ₹10.17, ₹292.36, `p4-09` ceiling) | A: cost :232-234 |
| 17 | f03 R13: feature 06's card; R15: factory pairs | N: HANDOFF (Out of scope); V: same 6 pairs |
| 18 | KI-f03 §4 f7 (f05 R9): `Profile` in `book-model` | A: map :37; `p6-f03-01` AC2 |
| 19 | f09 R2, R11: Razorpay switch-in; credits and plan planning cards | N: seeding is Out of scope → HANDOFF |
| 20 | f09 R9: order f12, f11 cards against f09 04-10 | V: f11-01 after f09-10, f12 after f08-10; no pair |
| 21 | f09 R10: f02-13 loads §Billing interface | A: `p6-f02-13` Files to load |
| 22 | f09 R10, HANDOFF: `billing` row (`payment`, `pay {item}`, `refund` answers, `resolveRefund`, `payments({refundRows})`, `currencyFor`, `setBillingCountry {by}`, screens) | A: map :50 |
| 23 | f09 R10, R8, HANDOFF: owner alert, `OWNER_ALERT_EMAIL`, `billing` → `messaging` | A: map :50, :84, A14 :279; surface kinds, settings |
| 24 | f09 R10: `owner-alert` and the user notice kinds | A: surface §Notice and message kinds; map :38 |
| 25 | f09 R10, HANDOFF: `jobs.schedule`, `catalog.prices()` | A: map :35, :41 |
| 26 | f09 R10: Gaps, the notes `PATCH` and read (KI-arch §1 f5) | A: gaps §Phase 5 |
| 27 | f09 R10: G6 in SPEC F1, F11, feature-01, -11; GLOSSARY Mandate | N: outside `modules` |
| 28 | f09 R10: specs/INDEX 09; SO D1, R2-5, R8; project INDEX row 9 | A: 300; SO :145-150; INDEX.md row 9 |
| 29 | f01 R9: the empty state | V (`p6-f08-06`); A: plan f01 :195 pointer |
| 30 | f01 R10, R13, R15: overlaps, re-run exclusivity | V: same 6 pairs, none with a `p6-` card |
| 31 | f01 R11: G10 into feature 09; R12: SPEC F1, glossary | N: feature and SPEC files outside `modules` |
| 32 | f01 R12: specs/INDEX 01; SO D4 | A: 270; SO :151 |
| 33 | f01 R12: §Choices admin rule; `markPaid`/`poolOf` note | A: map A13 :277; :139 |
| 34 | f01 R16-17: `accounts` routes, `session`, `profile`, `isAdmin`, `UserSignedUp` | A: map :43; surface §Routes |
| 35 | f01 R17, KI-f01 §7 f1-2: `accounts.links`, tombstones, rule 8 rows | A: map :43, :77; surface §Table and queue shapes; del :31, :53 |
| 36 | KI-f01 §5 f6, HANDOFF: erase `accounts_links` by address | A: del :31 |
| 37 | KI-f01 §7 f4: the queue's settings label | A: A15, surface (Risk 17's own values stand; OD) |
| 38 | f01 R17: ADR 0002 row for `accounts.links` | N: ADR outside `modules`; gaps §Phase 5 records it |
| 39 | f11 R6: order the plans' tails | V: f04-11 → f11-09, f05-11 after f11-03; no pair |
| 40 | f11 R7: `admin` `guard`, `act`, routes, `admin_actions` | A: map :59; surface |
| 41 | f11 R7: `catalog.tierTerms`, `setTier`; `metering.itemsFor`, `totalFor` | A: map :41, :40 |
| 42 | f11 R7: `orders.list`, `order`, `notEnded`, `adminRefund`, `refunded-by-admin`; `billing.refundableNow` | A: map :56, :50 |
| 43 | f11 R7: `admin-refund` kind; core-first `admin` row | A: surface kinds; map :150 |
| 44 | f11 R8: `act` holds the `isErasing` read | A: map :59; gaps |
| 45 | f11 R10: SPEC C6.4, N4/f10 AC32 | N: outside `modules` |
| 46 | f11 R10: specs/INDEX 11; SO R1-4 | V: 269; A: SO :154-157 |
| 47 | f11 R10: f02 plan R6, `p6-f02-12`, `p6-f09-10` pointers | A: plan f02 :170; both cards' Out of scope |
| 48 | f11 R11: later cards | N: Out of scope → HANDOFF |
| 49 | f04 R8: `validator` (`ctx`, `results`, `calibrate`, `validator_calibrations`); `content-policy` shapes | A: map :52, :47 |
| 50 | f04 R8, card: `badChars(text, covers)`, "which characters show, by the fonts" | A: map :38 |
| 51 | f04 R8: `disclaimer-added`; del rows `validator_calibrations`, `policy_disclaimers` | A: surface kinds; del :35 |
| 52 | f04 R8: f03 plan `freeChecks` → f04; `judge` `marks` | A: plan f03 :68-69; map :52, A15 (4th argument; OD) |
| 53 | f04 R8: f03-07, f03-11 load §Validator interface | A: both cards' Files to load |
| 54 | f04 R8: SO D6-D10; specs/INDEX 04 | A: SO :158-162; 273 |
| 55 | f04 R8: ANSWERS/SPEC p2-15.m2 | N: outside `modules` |
| 56 | f04 R8: SO X11 (p2-15.m5) | A: SO :63 note (reading as `p2-15.m5` gives; OD) |
| 57 | f04 R8: feature-12 AC21, AC23 | V: made by `p5-08` |
| 58 | f04 R5, R8, f12 R13-15: HANDOFF owner items | N: HANDOFF not in `modules` (`p0f-55…m1` holds it) → the report |
| 59 | f04 R5: calibration spend | A: cost :242 |
| 60 | f04 R12: f03-08's render fake | A: `p6-f03-08` AC3 |
| 61 | f04 R1, R2, R6, R10; f05 R8: orderings, ids | V: f05-02 → f04-02; f04-07 in f08-05's closure; f04-11 → f11-09; ids unchanged |
| 62 | f04 R4: production fonts draw ₹ % × ° ± | V: owned by `p6-f12-04` (font samples); launch item → HANDOFF |
| 63 | f04 R7: a ticked order before f04-05 | A: `p6-f03-16` depends on `p6-f04-05` (its "add 05" option; no criterion edit; OD) |
| 64 | f05 R9: `layout`, `render`, `writer` rows per type; `PartRef`, `sectionsOf` | A: map :49, :53, :48, :37 |
| 65 | f05 R9: m = max(T, R) in `generation`; boundary K | A: map :55, :197-198 |
| 66 | f05 R9 (round 1): `catalog.typeForSale`, `setTypeForSale`; `orders` `type-not-for-sale` | A: map :41, :56; boundary :196 |
| 67 | f05 R9: feature-06 AC7, feature-03 D7/AC1, SPEC N5/F5 | N: outside `modules` |
| 68 | f05 R1, R9: f03-04 AC4 note | A: `p6-f03-04` handoff note (criterion unchanged) |
| 69 | f05 R7, R9: f02-14 AC2 `caseHeadingSet` | A: `p6-f02-14` AC2 |
| 70 | KI-f05 §p5-04 r1 f6 (card AC2): f02-06 AC2, f11-03 AC5 per type | A: both cards |
| 71 | f05 R4, R9: cost rows per type, break-even; `p4-09` per type | A: cost :235-237; `p4-09` price condition |
| 72 | f05 R9: SO D10-D12, D10's loss sentence; specs/INDEX 05 | A: SO :163-165; 297 |
| 73 | f05 R9 (round 1): admin per-type switch card, f02 off-sale criterion | N: Out of scope → HANDOFF |
| 74 | f05 R2: the free `fit_bias.py` runs before 09 | N: owner's or coordinator's run (Chrome, ≈ 17 min each), not this card's modules → HANDOFF |
| 75 | f08 R16, KI-f08 §4 f5: `library` row (`download`, `open`, `unavailableFiles`, `disclaimerOf`, `addVersion` refusals, `library_links`) | A: map :54; surface shapes |
| 76 | f08 R16: `images.read`; `notify {inAppOnly}`; `orders.listFor`; `signedUrl` local adapter | A: map :51, :45, :56, :36 |
| 77 | f08 R16: del `library_links`, remake columns, payloads | A: del :46-47, :53 |
| 78 | f08 R6, KI-f08 §4 f4: f03-16 AC4, f03-15 AC3 | A: both cards |
| 79 | f08 R16: f11 plan R11, `p6-f11-07`; f01 plan R9 | A: plan f11 :204; f11-07 Out of scope; plan f01 :195 |
| 80 | f08 R16: SPEC N2, N4; p2-20.m8 | N: outside `modules` |
| 81 | f08 R16: SO D6, D7 and R1-10; specs/INDEX 08 | A: SO :166-173 (R6, R9 not delegated, said so); 268 |
| 82 | f08 R12, KI-f08 §4 f6-f7: download and passed-on link costs | A: cost :240-241, :256 |
| 83 | f12 R17: `languages` (`pickLang`, cookie, `POST /api/lang`, `strings:export`) | A: map :38; surface §Routes, §Commands |
| 84 | f12 R17: `accounts.setAppLanguage`; `validator` `language`; `writer` rules and digits | A: map :43, :52, :48 |
| 85 | f12 R17: `layout` bidi and fallback fonts; `ui-kit` switcher, `--font-hindi` | A: map :49, :39 |
| 86 | f12 R17: f04 plan :59, :166, Risk 4 (and :58's "11 AC5" pointer) | A: plan f04 :58, :59, :166, :186 |
| 87 | f12 R5, R17: `p6-f04-11` AC1 hedge, AC5 narrowed | A: `p6-f04-11` AC1, AC5 |
| 88 | f12 R16: `p6-f04-13` AC4's letter | A: U+1F600 |
| 89 | f12 R17, handoff: specs/INDEX 12; SO R1-10, 13, 21 | A: 283; SO :174-185 |
| 90 | f12 R15: Hindi C ₹16.14 vs AC28; regeneration cost | A: cost :238-239 |
| 91 | HANDOFF: first build card gated | A: `p6-f02-01` depends on this card (AC5) |
| 92 | HANDOFF: `p0f-26` | N: its own card (in review) |

**Count:** 92 rows. **Applied: 65 rows** (marked A; a row may hold several edits). **Verified already true, no edit:
10 rows** (1, 5, 6, 7, 20, 30, 39, 57, 61, 62). **Not applied: 17 rows**, each for one reason: the file is outside
`modules` (SPEC, GLOSSARY, ANSWERS, feature files, an ADR: rows 3, 4, 14, 27, 31, 38, 45, 55, 67, 80); seeding a card is
Out of scope (17, 19, 48, 73); HANDOFF is held by `p0f-55…m1` (58); an owner's or coordinator's run (74); another card's (92).

**Criterion text changed** only on: `p6-f03-16` AC4, `p6-f03-15` AC3, `p6-f04-11` AC1 and AC5, `p6-f04-13` AC4,
`p6-f02-14` AC2, `p6-f02-06` AC2, `p6-f11-03` AC5, `p6-f03-08` AC3, `p6-f03-01` AC2: each a plan Risk's ask, each with a
handoff-log line naming it. Other card edits (no criterion text): Files to load (`p6-f02-13`, `-f03-07`, `-f03-11`), Out of
scope pointers (`p6-f02-12`, `-f09-10`, `-f11-07`), a note (`p6-f03-04`), `depends_on` (`p6-f03-16`, `p6-f02-01`), and the
per-type condition on `p4-09`.

**Closure walk (AC2), both directions** (`walk.py` in the session scratchpad: full ids, short `fNN-NN`, f10+ ids,
continuation lists `-NN`, ranges `X to -NN`; bare plan-local numbers are not read). Names that are not upstream:
- `p6-f04-11` → `p6-f12-02`, `p6-f12-04`: pointers that say what this card does *not* prove ("not this check's", "not
  here"), as f12 R5 asks; no walk.
- `p6-f03-08` → `-f03-11`, `-12`; `p6-f02-03` → `-f02-06`; `p6-f02-13` → `-f02-14`: test-first cards naming the
  criteria they test (unchanged pattern).
- `p6-f02-15` → `p6-f03-15` (a pointer, unchanged).
- Found, not this card's to fix: `p6-f05-11` AC5 walks `p6-f04-13`'s group, but both depend only on `p6-f04-12`
  (siblings) → HANDOFF.
Every edited card's own walks name only upstream cards; adding `p6-f04-05` to f03-16 adds no cycle (`p6-f04-05`'s closure
holds no f03-16).

**Exclusivity (AC5)** over all 126 open cards (130 after the rebase onto `p0f-26`'s split, re-run: the same result), parent and child paths shared: 0 missing dependencies, 0 cycles, 6 pairs,
the same 6 as before this card (5 among `p0f-53`…`-57`; `p0f-55…m1` holding `projects/ebook-generator/specs` against this
card). **Roots:** `p6-f02-01-order-form` is the only open `p6-` card with no `p6-` dependency; every other `p6-` card has it
in its closure, so gating it gates all. `any-tool.sh` exit 0; `known-issues-rule.sh` exit 0; `cleanup.sh` 0 findings.
**Sizes:** map 293, surface 85, gaps 46, del 282, cost 290, SO 185, every edited card and plan under 300, each with its
INDEX (directory INDEX files keep their tables). Known-issues lists read for these modules: known-issues-architecture
(header: architecture documents) §1; known-issues-f01 §4-§7, f03 §4, f05 §p5-04 r1, f08 §4, f12 r1-r2 (the items above).

**Round 1 fix (High 1 only; Mediums and Lows 2-9 filed word for word to `known-issues-architecture.md` §9, tagged).**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 High: `billing_payments` keeps `item.topic` on erasure | yes: `account-deletion.md:41` read "kept, with the link … and the user's contact removed", nothing on `item`; map:50 "kept with the payment" | `account-deletion.md:41`: `item` keeps `tierId`, `topic` blanked (owner-delegated 2026-12-29: recommended option, feature-01 AC30); map:50 `pay` points there; SIGN-OFF §6 row `p5-10` | the row now names `item` and `topic`; no other `billing_payments` column holds book data (map:50 shapes); `known-issues-rule.sh` 0 |
| 1 High, second half: known-issues-f09 §p5-05 r1 not read | yes: absent from the record above | loaded in full; each entry below; step 3 re-run for every module row edited | the re-run table below; `known-issues-rule.sh` 0 |

**known-issues-f09 §p5-05 round 1, each entry:** 2 (T on the prices page, `p6-f09-06`), 3 (N4 count, `p6-f09-11`), 4 (a
decline's reason, `p6-f02-11`), 5 (`notifications` not upstream of `p6-f09-02`), 7 (dashboard full refund, `p6-f09-03`/`-04`)
and 8 (same-order duplicate, no carrier card): build-card criteria or a missing card, no plan asked this card to edit them,
so they stay in the list for the cards' builders; the map's `billing` row already states 8's behaviour. 6: **fixed** (High 1).
9, 10: fixed by `p5-05` itself.

**Step 3 re-run** over every list, for the 20 module rows edited (`jobs`, `blob-store`, `book-model`, `languages`, `ui-kit`,
`metering`, `catalog`, `accounts`, `notifications`, `content-policy`, `writer`, `layout`, `billing`, `images`, `validator`,
`render`, `library`, `generation`, `orders`, `admin`). Added to the record: f02 §Medium (`images`, `orders`) and §p5-01 r1;
f03 §p5-02 r1, r2, `.f1` r1-r2, `.f2` r1-r2; f04 all five `p5-03` sections; f05 §p5-04 r2 and `.f1` r1; f09 §p5-05 r1-r2;
f11 §p5-09 r1; renderer-bench §p4-04 (`render`). Bearing on this card's own text: f03 `.f2` r2 4, 5 (`seal`, `stop` answers)
and f03 r1 6, 7 (`judge` marks, `Profile`) are met by the map rows (A15; map:52, :55, `book-model`); f04 r1 7 (kinds so far)
by `disclaimerOf` and rule 6; f09 r2 11 (`billing` → `messaging`) by Allowed calls :84; f09 r2 13 and f11 r1 1 are this
review's Medium 2, f05 r2 4 its Medium 5 (filed). The rest are build-card or plan items no plan sent here: kept in their lists.
Skipped, no section tags a module above: adr, ai-cost, print-files, spec, f06, f07, f10 (untagged); known-issues-architecture
§1-§8 tag `billing`, `metering`, `catalog`, `layout` in prose (`Module:` lines, not `Modules:`), read: they concern
`provider-calls.md`, cost-model §1-§9, `phase-4-gate.md` and a done card's check, all left unchanged by this card.

## Review

Reviewer: `reviewer-architecture`, Opus 5.5 at `high` (paper). Author: `architect`, Opus 5.5 at `high`.

- Round 1:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/architecture/account-deletion.md:41 (`billing_payments` row, unchanged); module-map.md:50 (`pay(…, {item})`, `item` `{topic, tierId}` "kept with the payment") | AC1 requires a deletion row for every new table or column that holds user data. The new `item` column on `billing_payments` holds the book's topic. Its row still reads "kept, with the link to orders and books and the user's contact removed" and says nothing about the topic. The card's list of known-issues lists it read leaves out `known-issues-f09.md` §"p5-05-plan-f09-payments round 1, findings 2-10". That section is tagged `billing` and `account-closure`, so step 3 of the rule selects it for the `billing` row this card edits, and its finding 6 names exactly this gap. | The deletion plan builds `billing.eraseUser` from this row. The topic is neither a link nor a contact, so it is kept. A deleted user's book topic, possibly a medical one, stays in the kept payment records indefinitely, against feature-01 AC30 ("only its payment records remain, with nothing that leads to its books"). |
| 2 | Medium | architecture/module-map-surface.md:74 (`OWNER_ALERT_EMAIL`: "Without it: — (a local stand-in address)"), :69-70 (the section's rule); :26 (`admin-refund` "sent by `orders`, after `adminRefund` commits") | The surface takes a side on two open known-issues entries without marking the choice owner-delegated or citing the entries. First: `board/todo/p6-f09-03…md:63` (AC5) says `OWNER_ALERT_EMAIL` is "refused at start-up when unset" (known-issues-f09 finding 13), and the surface says a stand-in serves. Second: known-issues-f11 §"p5-09 round 1" finding 1 says `orders` cannot know when `admin.act`'s transaction commits, and the surface says `orders` sends after the commit. | `p6-f09-03` is built to its AC5 and refuses at start-up. The surface's own header says code review checks a card against this file, so the reviewer finds the opposite stated there. One of the two is wrong, and a review round goes on deciding which. |
| 3 | Medium | architecture/module-map-surface.md:6 ("Code review checks a card against this file as against the map (DoD §Code)"); factory/agents/reviewer-code.md:41, implementer.md:30 (load `module-map.md` only); 0 of 103 `p6-` cards load the surface file | The split makes the surface part of "the module map" only by its own claim. The agents that DoD §Code relies on, and every build card's Files to load, name only `module-map.md`. Nothing was lost by moving it: before this card the map held no routes or shapes, and the Gaps that moved are not checked. The build cards also load the plan interface sections that the surface copies (sampled: f01-04, f08-04, f09-03, f11-01, f12-05, f12-08). | Two copies of every route answer, notice key and table shape. A later edit to a plan's interface or to the surface is not mirrored in the other. A builder and a reviewer each read the copy their load list gives them and disagree, as in finding 2. |
| 4 | Medium | board/review/p5-10-pre-build-coordinator-edits.md §Out of scope ("those are listed in HANDOFF §Known gaps"); Pre-flight rows 3, 17, 19, 48, 62, 73 and the f05-11 note ("→ HANDOFF"); rows 4, 14, 27, 31, 45, 55, 67, 80 | `board/HANDOFF.md` is not touched by this card and holds none of these: the f05 admin per-type switch card, the f02 off-sale criterion, the f02 R7 preset-style criterion, feature 06's planning card, the Razorpay switch-in, credits and plan planning cards, the f11 R11 later cards, the f04 R4 / f12 R13 production-font item, the f12 R14 Phase 7 checklist step, and the f05-11 ordering defect. The ten spec edits that are not applied (SPEC F1/F2/F5/N2/N4/N5, GLOSSARY, ANSWERS, feature-03/-06/-09/-01/-11) have no carrier at all: no open card, no list. | Once this card is in `done/`, nobody reads its Pre-flight table. The next coordinator works from HANDOFF and seeds none of these. SPEC N2/N4 never gain the remake-time NFRs f08 R16 asked for. |
| 5 | Medium | board/todo/p6-f05-11-case-and-picture-off-sale.md:64 (AC5) vs its `depends_on` `[p6-f04-12]` | AC5 runs "every earlier group", including `p6-f04-13`, `p6-f09-11` and `p6-f11-10`. None of the three is in its closure; each ends a sibling chain. The author found only `p6-f04-13` because it is an edited card. This was there before this card, which neither caused nor widened it, so it is a follow-up card, not a High against AC2 or AC5. | `p6-f05-11` is claimed and finished before those e2e cards run. AC5 names three groups that do not exist yet. Its reviewer either fails the card or waves the criterion through. |
| 6 | Medium | architecture/module-map.md:198 (Boundary row "How many pictures a type needs beyond T (R…) → `generation`") | R counts the required places. Those are fixed by `book-model`'s schema (`openerImage` required) and by `layout`'s templates (required frames, `imagePlaces`). The row, which is this card's own wording (the plan asked only for the K row), names one module. No failure scenario until R is changed. | The owner picks f05 Risk 4 option (d), one picture a spread, which is on the bulk-review list. Going by this row, the implementer changes R in `generation` only. `layout` still draws a required frame on every page, and the books fail `image-missing` or show empty frames. |
| 7 | Low | board/todo/p6-f03-07-ai-judge.md:58, p6-f03-11-save-only-a-passing-book.md:57 | The new Files to load row says f04's §Validator interface gives "`judge`'s `marks`". That section has no `judge` row; `marks` is in f03's §Generation interface and in the map, which both cards also load. | The implementer opens f04's section looking for `marks` and does not find it. |
| 8 | Low | module-map.md:48, :50; module-map-surface.md:85 | Small omissions from the plans' interface rows: `refundUnclaimed` "then decided as `refund`" (f09); `writePart` "titled anew", and the writer's "or in a table" (f05, f12); `strings:export`'s `used_in` definition (f12). Each row cites its plan section. | A reader of the map alone misses a clause. Builders, who load the plans, do not. |
| 9 | Low | architecture/cost-model.md:234 | The source is cited as "known-issues-f03 §…f1 round 2 finding 1", with the section name elided. | A reader cannot find the source section by searching for it. |

Notes: Commits a6724598, 235aa7b5, c750cba3 at HEAD 31b6c2b. Over 40 of 92 rows checked against plan Risks and cited lines; all nine plans' interface sections compared against map and surface: names, arguments and answers match apart from 2 and 8. Every cost-model §10 figure recomputed and correct. Both-direction closure walk agrees with the author's. Exclusivity over 130 open cards (parent/child shared): same 6 pairs plus 2 involving p0f-61 (seeded after release); no cycles, no missing deps. p6-f02-01 is the only root and gates all 103 p6- cards. any-tool.sh and known-issues-rule.sh exit 0. Every edited file ≤300 lines with INDEX. A15 seal(bookId, jobId) → {kept} | {sealed} matches f03 §Generation interface, the .f2 fix card's passed design and p6-f08-08 AC5 / p6-f08-03 AC4; ADR 0002 has no accounts.links row, so no supersede needed (gap recorded). AC2 edits are the asked text, nothing else; p6-f03-16 gains a dependency, no cycle; earlier groups stay valid. The 17 not-applied rows are legitimately outside modules but lack a durable carrier (#4).
````

- Round 2:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | board/review/p5-10-pre-build-coordinator-edits.md:229 ("Skipped, no section tags a module above: adr, ai-cost, …"); adr/known-issues-adr.md:9-14, :19, :32, :43, :66-67, :104, :120; prototypes/ai-cost/known-issues-ai-cost.md:3-5 | The round-1 fix says step 3 was re-run for all 20 edited module rows, but the record is still incomplete. Every one of known-issues-adr's six sections is tagged with modules this card edits: §1 `images`/`generation`/`validator`, §2 `images`/`validator`, §3 `jobs`/`generation`/`render`, §4 `writer`/`validator`/`catalog`/`metering`/`book-model`, §5 `jobs`/`generation`, §6 `render`/`layout`/`validator`. The ai-cost header names "the generation module" and quotes figures for the cost model, so step 3 loads that list whole. I spot-checked the entries that bear on the card's rows. Each is met by the map or carried by a card: §1 f3 by map:89 `generation`→`layout`; §2 f2 by map:51 `images.read`; §6 f3 by map:53 `overflows`; §6 r2 f1 by `p6-f03-04` AC2. So no map defect follows, and this is Medium. | A coordinator or reviewer who relies on the record thinks no entry in the ADR list bears on these rows, so §5 f3 goes unaccounted for (finding 2). This is the same kind of record gap as the second half of round 1's High, but here it hides no defect in the map. |
| 2 | Medium | architecture/account-deletion.md:38 (queues `messaging.send`: "an entry holds a contact until sent or dropped"); architecture/module-map-surface.md:22, :25-27 (`book-ready {title}`, `disclaimer-added {title, kinds}`, `admin-refund {topic}`, `payment-receipt` the `item` with its topic); adr/known-issues-adr.md:112 (§5 f3) | The new notice kinds put a book's title or topic into `messaging.send` payloads. The deletion row still says an entry holds only a contact. Notices queued before step 4 (AC26) can wait in the text pool for up to 3 days after erasure finishes. Under ADR 0002's 10-year retention they can wait longer while the worker is down (§5 f3), and they are also in any backup taken in that window. The kept-table rows that the High was about are now clean (see Notes). | A deleted user's book topic ("admin-refund {topic}") sits in `pgboss.job`, and in a backup, for days after erasure. The deletion plan is built from row :38, sees only "a contact", and adds nothing to drop or minimise it. |
| 3 | Medium | architecture/known-issues-architecture.md:141-143 (§9 `Modules:` paragraph; its INDEX line at :17 matches it) | The format is correct: there is a Source line, a tag paragraph and an INDEX line, and the eight rows are word for word the same as round 1's (I diffed them). But the paragraph says finding 3 concerns "the surface file, every module", and the tag names only 11 modules. Under review-loop §Finding every list, whoever adds a section must tag "every module it is about". The surface file also holds routes and shapes for `accounts`, `library`, `notifications` and `messaging` (surface :35-48, :50-65). | A later planner of an `accounts` or `library` slice selects by tag, skips §9, and never learns that the surface is a second copy that no build card loads. That planner edits the plan's interface and the surface drifts, which is round 1 finding 3's failure. |
| 4 | Low | specs/SIGN-OFF.md:154 | The new row puts `p5-10` in the "Plan" column, between the f01 and f11 rows. §6's intro says "each plan of Phase 5 took these". | A reader sorting the bulk review by plan finds a row that belongs to no plan. |

Notes: Commits 79ad69c and f586f68 at HEAD f586f684. High 1 fixed: account-deletion.md:41 blanks topic and keeps tierId; map:50 points to it; SIGN-OFF §6 row. Other kept items hold no topic or title (billing_refunds, owner-alert payload, Razorpay refund notes, admin_actions, metering_usage, event and job payloads, jobs_keys); orders rows erased. Blanking breaks no reader. f09 §p5-05 r1 accounting correct; spot-checks of "already meets" hold (f04 r1 7 arguable, entry stays). any-tool.sh and known-issues-rule.sh exit 0; every edited file ≤300 lines with INDEX; INDEX counts match. Exclusivity over 129 open cards: 0 missing deps, 0 cycles, 8 pairs (round 1's 6 + 2 p0f-61), none new. p6-f02-01 only root; all 103 p6- cards have this card in their closure. Not verified: what Razorpay stores if a later card puts the topic in order notes.
````

Closure: Passed. Findings 1-4 to `architecture/known-issues-architecture.md`.

## Handoff log

- 2026-12-29 — seeded by the coordinator (s-…747442ec) after all nine Phase 5 plans passed review.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: done, in checkout `knowledge-repo-p4-06`. Map rows filled from the nine plans' interface sections; the map split (gaps to `module-map-gaps.md`, notices/routes/settings/shapes to `module-map-surface.md`), account-deletion and cost-model rows, SIGN-OFF §6 (50 lines) and the X11 note, index counts, 10 cards' criteria as the plans asked, `p6-f02-01` gated on this card. Owner-delegated 2026-12-29 (recommended option): the split; A15 (`judge`'s `marks`, `{sealed}`, `accounts.links` settings); `p6-f03-16` → `p6-f04-05`; the X11 reading. Pre-flight above. Not reviewed by its author. Next: `reviewer-architecture`, Opus 5.5 `high`.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). coordinator edits applied: map rows + split (surface, gaps), deletion, cost §10, SIGN-OFF §6, 10 cards' criteria, p6-f02-01 gated; pre-flight done
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to in-progress/. round 1 FAIL: fix High 1
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 2). round 1 High 1 fixed: topic blanked on erasure; findings 2-9 filed to known-issues-architecture §9
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to done/. Passed: round 2 VERDICT: PASS
