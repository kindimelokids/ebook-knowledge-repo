---
id: p0f-67-faster-card-cycle.m2-light-tier-module-map
title: "reviewer-code.md: the light tier's load rule and the checklist item that needs the module map agree"
phase: 0
agent: implementer
reviewer: reviewer-spec
status: done
modules: [factory/agents/reviewer-code.md]
depends_on: [p0f-67-faster-card-cycle]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-67-faster-card-cycle round 1, finding 4, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T01:06:17+0530
branch: 
review_round: 2
review_lines: 1
---

# p0f-67-faster-card-cycle.m2-light-tier-module-map — reviewer-code.md: the light tier's load rule and the checklist item that needs the module map agree

## INDEX
1. [Finding](#finding)
2. [Goal](#goal)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Finding

Source: review of `p0f-67-faster-card-cycle` round 1, finding 4 (Medium), word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | factory/agents/reviewer-code.md:40-43 vs :114 | The light tier tells the reviewer to load "no feature file, module map or ADRs" and then walk the card kind's checklist. That checklist includes "Public interfaces match the module map". | A light-tier reviewer must either skip that item or break the tier's load rule. Either way, a boundary leak in a card of 200 lines or less is not graded the same way every time. |

## Goal

A light-tier review loads no module map, yet the implementation checklist asks whether public interfaces match it. Make the two agree, so every light review grades a boundary leak the same way. Factory document card; reviewer `reviewer-spec`.

## Acceptance criteria

- [x] AC1 — `factory/agents/reviewer-code.md` says, for the light tier, exactly how the item "Public interfaces match the
  module map" is graded: either the light tier loads the module map's rows for the card's modules (and only those), or
  the item names what a light reviewer checks instead. No item of the checklist is left that the light tier's load rule
  forbids the reviewer to grade.
- [x] AC2 — `review-loop.md` §Review depth still matches (its light row's "The review" column), or is left unchanged if it
  already does; both files keep their INDEX exact and stay at most 300 lines.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/reviewer-code.md` §Review depth, §What you load, §Checklist | the conflict |
| `factory/standards/review-loop.md` §Review depth | the tier table |

## Out of scope

- The tier rule itself (`pre-review.sh`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-31, 1 item fixed: "What you load"'s
  module-map row now points light reviews to the checklist's *Light:* notes. No other file cites the light load rule
  (`grep -rn "module map or ADRs"` over `factory/`).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: FAIL, 2026-12-31

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/agents/reviewer-code.md:121-125 | The *Light:* note for "Public interfaces match the module map" checks only two things: that imports go through an entry point, and that vendor types stay in adapters. It never checks the map's §Allowed calls rule: "a module may import only from modules of a **strictly lower rank**" (module-map.md:84). The diff alone cannot show that rule, because the ranks live only in the map. The map row is read only when an entry point's exports change. | Take a light-tier card in `writer` (rank 3; not an always-full module, no money words) that adds `import { … } from '../images/index.ts'` (`images` is rank 4). The import goes through `index.ts`, no vendor type moves, and no entry-point export changes. So the light reviewer has no finding, and an upward call, which can close a cycle, merges. A full-tier reviewer reading the map fails it. `layout` → `render` or `languages` → `ui-kit` (rank 0 → rank 0) are the same case. This is the "real interface break" the note must not let through. |
| 2 | High | factory/agents/reviewer-code.md:128-129 | The note "searched for by name in `adr/` (`grep -rl`) … no ADR file names it is a finding" passes any package that an ADR names only to reject it. | adr/0010-test-tooling.md §Alternatives rejected names `tsx`, `jest`, `vitest`, `puppeteer` and `playwright`, and adr/0003-render-engine.md §Alternatives rejected names `react-pdf`. Take a light card that adds `vitest` (or `puppeteer`) to `package.json`. `grep -rl vitest adr/` returns 0010, so under the note there is no finding. The dependency merges even though an ADR rejected it. A full-tier reviewer reading the card's ADRs fails it. |
| 3 | Medium | factory/agents/reviewer-code.md:123-125 | "If the diff adds, removes or changes an exported name or signature of a module's entry point" can be read two ways when `index.ts` only re-exports. Ten modules do this, for example `render/index.ts`, which has `export { checkEngine, createRender, settingsFromEnv } from './render.ts'`. | A light card changes `createRender`'s parameters in `render/render.ts` and leaves `index.ts` untouched. A reviewer who reads the note literally (is the entry file in the diff?) skips the map row. A reviewer who reads it by meaning grades it. The same boundary drift is graded differently each time, which is the inconsistency the card set out to remove. |
| 4 | Low | factory/agents/reviewer-code.md:47-49 vs factory/standards/review-loop.md:113 | The light row in review-loop.md says "the diff, the card's tests … and its criteria". reviewer-code.md now makes a conditional map-row read and an `adr/` search part of every light review, not an optional extra. AC2's claim that the row "still matches" holds only through the general rule "You may review deeper than the tier" (reviewer-code.md:53). | No failure scenario identified. A reader of review-loop.md alone does not learn that a light review can read a map row. |

Notes:
- Scope: commit 13c6965a; checked module map §Allowed calls and rules 1 and 3, ADR rejected-alternative tables, ebook-app package.json, index.ts re-exports.
- AC1 met in form, but the notes are not sound (findings 1 and 2); the vendor-type part is sound.
- AC2: review-loop.md unchanged; matches only loosely (finding 4).
- INDEX exact; reviewer-code.md 182 lines, review-loop.md 300.
- any-tool.sh exit 0; pre-review.sh 320 ok, 0 failures.
````

- Round 2: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/agents/reviewer-code.md:134-137 | The light note makes a name found "only in a `proposed` ADR" a finding. The full item ("No new dependency without an ADR") does not require an accepted ADR, and the project's practice does not either: ADRs 0009, 0010, 0012, 0014 and 0015 are all `proposed` and are being built. The note also fails companion packages such as `@types/<x>`, which only ADR 0010's Evidence names (E12). | ebook-app `e6c5193` (p6-f03-03) added `sharp` 0.35.6 under ADR 0012, which is still `status: proposed`, and passed review. The same `package.json` change on a light card is a finding under this note. The light tier would now be stricter than the full tier: a false FAIL that costs a round, and if it is disputed, a split. No light card planned today hits this: 0012 is the only proposed ADR that chooses a package, and sharp is already in. |
| 2 | Medium | factory/agents/reviewer-code.md:122 | The round 1 fix turns "entry point" into "entry point (`index.ts`)". The module map's rule 1 (module-map.md:245-246) allows `orders/server.ts` as a second entry, which worker-process code must import. That rule is in §Rules every module keeps, which a light reviewer does not read. | Once `orders/server.ts` exists (it does not yet), take a light card in `src/worker` that adds `import { onPaymentConfirmed } from '../modules/orders/server.ts'`. It is a finding under the note but correct under rule 1, so a full reviewer passes it. |
| 3 | Medium | factory/agents/reviewer-code.md:125-126 | "the section's own named exceptions (`jobs` → `db`, an `import type`) aside" sits after both conditions, the rank and the row. The map's exception (module-map.md:92-93) is narrower: an `import type` "from a lower-rank module", and it waives only the row listing, not the rank. | `layout` (rank 3) adds `import type { Rendered } from '../render/index.ts'` (rank 4). A reviewer who reads the note literally passes it as "an import type, aside". A reviewer who reads the section's sentence fails it. The map does give the right answer, so the reviewer can resolve it, but the note's wording points the other way. |
| 4 | Low | factory/agents/reviewer-code.md:48-50 vs :126-129 | The re-export clause depends on knowing what `index.ts` re-exports. The §Review depth sentence lists the "only reading beyond the diff, card and tests", and the module's `index.ts` is not on that list. | A light card changes `settingsFromEnv` in an inner render file. Without opening `render/index.ts`, the reviewer cannot tell that it is public. "You may review deeper" (:54) allows opening it, so the effect is small. |

Notes:
- High 1 closed: writer→images, layout→render, languages→ui-kit all findings; rule run over all 58 cross-module edges on ebook-app master grades today's code correctly.
- High 2 closed: vitest, puppeteer, react-pdf all findings; superseded-part clause fits ADR 0011.
- M3 folded and points to the §Modules "Public interface" column.
- INDEX exact; reviewer-code.md 190 lines; any-tool.sh exit 0, 156 ok.
````

- Closure: Passed (round 2 `VERDICT: PASS`), 2026-12-31; round 2 PASS; 4 findings folded (coordinator exception to rule 6,
  2026-12-31), wording only in `factory/agents/reviewer-code.md`: M1 a proposed or accepted ADR's `## Decision` passes a
  dependency, with its `@types/<x>` companion; M2 `server.ts` (module-map rule 1) is an entry point; M3 `import type`
  waives only the row listing, never the rank rule, `jobs` → `db` the only same-rank exception; L4 the module's
  `index.ts` added to the light tier's reads. INDEX unchanged, 191 lines; `any-tool.sh` exit 0 under /bin/bash 3.2.
  No merge: factory card.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`, round 1 fix; owner-delegated 2026-12-30:
  recommended option): filed from the round 1 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926 (implementer): `factory/agents/reviewer-code.md` only. Option chosen:
  the item names what a light reviewer checks instead. Light, from the diff alone: cross-module imports go through the
  other module's entry point, vendor types stay in adapters; a changed entry-point export or signature makes the
  reviewer read that one module's row of the module map (deeper than the tier, which §Review depth allows). The same
  conflict held for "No new dependency without an ADR" (light loads no ADRs): light greps `adr/` for the package
  name. "What you load" row points to the notes. AC2: `review-loop.md` light row ("the diff, the card's tests and its
  criteria") still matches, so it is unchanged. 182 lines, INDEX unchanged (no heading added).
  `factory/scripts/tests/pre-review.sh` and `any-tool.sh` run under /bin/bash 3.2.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). light-tier *Light:* notes for module-map and ADR items
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to in-progress/. round 1 FAIL
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926 (implementer, round 1 fix; owner-delegated 2026-12-31: recommended
  option). Round 1 FAIL, 2 Highs fixed, M3 folded, L4 filed:
  - **High 1.** Before: the *Light:* note for "Public interfaces match the module map" never read the map's rank rule,
    so `writer` (rank 3) importing `images/index.ts` (rank 4) passed. Change: an added import from another module makes
    the reviewer read module-map.md §Allowed calls only; the target's rank must be strictly lower and listed in the
    importer's "May call" row (the section's `jobs` → `db` and `import type` exceptions aside). After: the writer →
    images case is now a finding by the note's own words; `layout` → `render` (both rank 0) too.
  - **High 2.** Before: any `grep -rl` hit in `adr/` passed, so `vitest` (rejected in ADR 0010) passed. Change: a hit
    passes only if an ADR whose `status:` starts `accepted` names it as chosen in its `## Decision` section (a part the
    status line does not mark superseded); a name only under `## Alternatives rejected`, Context or Evidence, only in a
    `proposed` ADR, or nowhere is a finding. After: `vitest` and `react-pdf` hits are under Alternatives rejected, so
    a finding.
  - **M3 folded.** "Changes anything reachable through an entry point", including a symbol `index.ts` re-exports from
    an inner file whose signature changed there with `index.ts` untouched (`render/render.ts`'s `createRender`). That
    case reads the module's §Modules row ("Public interface" column), where the map lists interfaces; the round 1
    text pointed at a "row" without naming the section.
  - **L4** (review-loop.md, outside this card's modules): filed as `board/todo/p0f-67-faster-card-cycle.m8-light-row-wording.md`.
  - The light bullet in §Review depth now names exactly the reads beyond diff, card and tests. reviewer-code.md 190
    lines, INDEX unchanged. `pre-review.sh` and `any-tool.sh` self-tests run under /bin/bash 3.2.

- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 2). round 1 fixes, ready for round 2
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 2 PASS; folds
