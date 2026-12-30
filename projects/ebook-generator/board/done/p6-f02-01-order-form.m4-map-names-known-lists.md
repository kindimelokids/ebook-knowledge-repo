---
id: p6-f02-01-order-form.m4-map-names-known-lists
title: "Module map names the per-module conditionals.known.ts lists, not test/helpers/conditionals.ts KNOWN"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/architecture/module-map.md]
depends_on: [p6-f02-01-order-form.m2-gathered]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-77b1158a
claimed_at: 2026-12-31T02:42:06+0530
branch: 
created: 2026-12-31
review_round: 1
review_lines: 1
---

# p6-f02-01-order-form.m4-map-names-known-lists — The map names where the conditionals are listed

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f02-01-order-form.m2-gathered` (PASS, round 1, 2026-12-31), its reviewer's out-of-scope note, word for word:
"`architecture/module-map.md:71` (c) and ADR 0010:77 still name `test/helpers/conditionals.ts` (`KNOWN`) as a shared screen file."
That card moved `KNOWN` into a list each module owns: `src/modules/<m>/conditionals.known.ts`, and for `src/app` one
`src/app/<route>/conditionals.known.ts` per route folder (never at `src/app`'s root). A screen card now edits only its own module's
or route folder's list.

## Acceptance criteria

- [ ] AC1 — `architecture/module-map.md:71` (c) no longer names `test/helpers/conditionals.ts` as where a screen card lists its
  conditionals; it names the module's or route folder's `conditionals.known.ts`, held through the card's own module entry.
- [ ] AC2 — ADR 0010 is accepted and is not edited: a superseding note for its line 77 is recorded in
  `architecture/known-issues-architecture.md` (the module `app`), citing `p6-f02-01-order-form.m2-gathered` AC5.
- [ ] AC3 — No other line of the map or the index counts contradicts the move (`grep -n conditionals` over `architecture/`).

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `architecture/module-map.md` §line 71 | the row |
| `adr/0010-test-tooling.md` §line 77 | what is superseded |
| `architecture/known-issues-architecture.md` INDEX | where the note goes |
| `board/done/p6-f02-01-order-form.m2-gathered.md` §AC evidence row 5 | the move |

## Out of scope

- Editing ADR 0010; the test helpers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-31, 0 items fixed.
- AC1 met: `architecture/module-map.md:71-72` (c) names the three remaining shared screen files and the module's or route folder's `conditionals.known.ts` through its own entry (cites m2 AC5). File still 300 lines.
- AC2 met: ADR 0010 untouched; the superseding note for line 77 is in `architecture/known-issues-architecture-part3.md` (new INDEX 6 and section; the base file and part2 are full, 296 and 300 lines, so the rule sends new entries to part3), module `app`, citing m2-gathered AC5. 87 lines.
- AC3 met: `grep -n conditionals architecture/*.md` leaves only the new map text and known-issues records of the move itself; no other line contradicts it.
- `any-tool.sh` under /bin/bash 3.2: all ok.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | projects/ebook-generator/architecture/module-map.md:71-72 | (c) is conditioned on the card holding `ebook-app/src/app`, but it says the list is held "through that module's own entry". The route-folder case is stated only in the parenthesis. | A planner of a `src/app/<route>` screen card could list only the folder and not the `conditionals.known.ts` path. Claim then fails to hold it apart from another card on that route. Not blocking, and the parenthesis answers it. |
| 2 | Low | projects/ebook-generator/board/in-progress/p6-f02-01-order-form.m4-map-names-known-lists.md (AC2) | AC2 names `known-issues-architecture.md`, but the note is in `-part3.md`. The pre-flight explains why. | None. The card text names a file the work does not touch. |

Notes:
- Map text matches the app code: `LIST_NAME = 'conditionals.known.ts'`, `listFolderOf` maps to `src/modules/<m>` or `src/app/<route>`, null at `src/app` root; `KNOWN` is gone.
- No other contradiction in the map; ADR 0010 has no diff in 8f72cb7f.
- The superseding note names the superseded words of line 77, the module (`app`) and m2 AC5.
- part3 INDEX exact (6 entries); map 300 lines, part3 87; part3 justified (base file 296, part2 300).
- Not verified: any-tool.sh (taken from the pre-flight).
````

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-8ed7bbeb (implementer of `p6-f02-01-order-form.m2-gathered`, at the coordinator's request): seeded at that card's closure from its reviewer's out-of-scope note. `modules:` names the map only; the known-issues note is the rule-6 record of the ADR's superseded line. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: round 1 PASS (2 Lows). L1 recorded in `architecture/known-issues-architecture-part3.md`. L2 acknowledged: AC2 names the base file, the note is in part3 because the base file and part2 are full; the pre-flight says so, no change.

Closure: Passed round 1 (2 Low). L1 to `known-issues-architecture-part3.md`; L2 acknowledged, no action.
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: released to done/. round 1 PASS
