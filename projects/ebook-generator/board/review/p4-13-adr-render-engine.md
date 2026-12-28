---
id: p4-13-adr-render-engine
title: "ADR: the render engine for PDF (EPUB later)"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr/0003-render-engine.md]
depends_on: [p4-03-page-fit, p4-04-renderer-bench, p4-10-print-files]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fe54cef2
claimed_at: 2026-12-29T03:19:01+0530
branch: 
created: 2026-12-23
review_round: 1
review_lines: 1
---

# p4-13-adr-render-engine — ADR: the render engine for PDF (EPUB later)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The module map's `render` port has no deciding card. The benchmark, page-fit, Vercel and print-file cards measure; this card decides from their numbers.

## Acceptance criteria

- [x] AC1 — `adr/0003-render-engine.md` follows `factory/templates/adr.md` and decides the render engine for pdf (epub later), citing measured evidence from the cards it depends on or a sourced claim (URL and date) for each fact.
- [x] AC2 — It shows the chosen engine meets the page-fit, script (Hindi, Urdu RTL), print-file and time-per-book numbers those cards measured, or names which it misses and what the team accepts.
- [x] AC3 — The decision names the port's module from the module map, keeps every vendor type inside that module's adapter, records at least two rejected alternatives with why, and states what would make the team revisit it.
- [x] AC4 — `adr/INDEX.md` lists it with its exact line count.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/architecture/module-map.md` | §Ports the map does not decide, and the module that holds this port |

## Out of scope

- Writing app code.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist on 2026-12-29, 3 items fixed (a citation of the `UNSOURCED` research claim C5.5 replaced by C1.3 and C1.6; E23 cited where it applies; two README figures corrected after re-running: 4-12%, the Kohinoor font name). ADR checklist only: the card produces an ADR and its prototype, and updates no module map. Every number in the ADR and the prototype README re-run on 2026-12-29 (Q1-Q3 three times, the `p4-04` bench once, 301 pages three times; `p4-03` maxima recomputed from its CSVs; the rate and Prince's price re-fetched).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `adr/0003-render-engine.md` follows `factory/templates/adr.md` (frontmatter :1-9, INDEX :13, Decision :28, Consequences :91, Alternatives :80, Evidence :127, Revisit :156); every fact cites E1-E24 (:129-154), each with a prototype path or URL and a date; prototype `prototypes/render-engine/README.md`, app `card/p4-13-adr-render-engine` (`1b981bf` question, `ead176a` code, `23e6413`/`3542516` D2 before it ran) | yes |
| AC2 | `adr/0003-render-engine.md:65-78`: page fit, overflow, Hindi, Urdu RTL, print rules (met; rows 5 and 12 advice, accepted), time (301 pages 1.35 s; 6 renders 8.1 s), memory, cost; what is `UNVERIFIED` named per row | yes |
| AC3 | Module `render` and its adapter path, vendor types kept inside: `adr/0003-render-engine.md:30-41` (Decision 1-2); six rejected alternatives with triggers :80-89; Revisit when :156-164 | yes |
| AC4 | `adr/INDEX.md` row 0003, 164 lines (`wc -l adr/0003-render-engine.md`) | yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by the Phase 4 plan (`board/HANDOFF.md` §Next action), started beside the Phase 3 gate by the owner's speed-up decision of 2026-12-23.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: removed the deferred `p4-07`/`p4-09` from `depends_on`, per the owner's 2026-12-28 decision that the gate passes with them deferred (HANDOFF §Decisions); the deferred card is recorded as an open input, not a prerequisite.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: ADR 0003 proposed (Typst for every PDF, pinned 0.15.1 binary as a child process inside `render`'s adapter; EPUB later). Prototype `prototypes/render-engine/` (app `card/p4-13-adr-render-engine`): Typst print interior D2 passes all print rules both p4-10 files failed; overflow marks; fonts from a folder byte-identical; p4-04 re-run; 301 pages 1.35 s. Also edited `adr/INDEX.md` (own row, as p4-14/p4-15 did) and `prototypes/INDEX.md` (row 7), both free once p4-06 closed. Follow-ups not carded: module-map row (`overflows`, engine-neutral templates), production fonts and licences, EPUB ADR.
- 2026-12-29 s-Prashants-MacBook-Pro-fe54cef2: released to review/ (round 1). ADR 0003 proposed: Typst 0.15.1 for every PDF, binary as child process inside render adapter; EPUB later. Prototype render-engine: print rules pass (D2), overflow marks, fonts from folder, 301 pages 1.35 s
