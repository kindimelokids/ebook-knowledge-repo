---
id: p5-speedup-milestones
title: "Split test-folder claims per file; order the board by milestones M1-M4"
phase: 5
agent: planner
reviewer: reviewer-plan
status: in-progress
modules: [projects/ebook-generator/board/todo, projects/ebook-generator/plans, projects/ebook-generator/board/HANDOFF.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T21:41:38+0530
branch: 
created: 2026-12-29
---

# p5-speedup-milestones: per-file test claims and milestone order

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The owner asked on 2026-12-29 for faster delivery without lowering quality, with incremental milestones. Coordinator
decision, owner-delegated: recommended option. Most code cards declare the whole folder `ebook-app/test` in
`modules:`, so `claim.sh` (exact-string match) runs them one at a time even when they never touch the same file.
Two changes fix this:
- Declare the exact test files each card writes, so independent cards run in parallel. Module exclusivity is kept at
  the file level.
- Order the board by milestones.

## Acceptance criteria

- [ ] AC1. Every todo card that declares `ebook-app/test` instead declares the exact test files it creates or edits,
  for example `ebook-app/test/catalog.test.ts`, plus any helper files it changes. Read each card's ACs and Files to
  load to name them.
  - Two cards that need the same test file or helper stay exclusive: they share the path string, or one depends on
    the other.
  - Shared helpers (`test/helpers/*`) are named only by the cards that change them.
  - Each edited card gets a dated log note.
- [ ] AC2. Check that `claim.sh` exclusivity still prevents two cards writing the same file. Find how `claim.sh`
  compares paths (exact string, or prefix). If a file path and a folder path for the same file could both be claimed,
  record that, and seed a factory card to make the match prefix-aware.
- [ ] AC3. Milestones, recorded in `plans/milestones.md` (new file, with an INDEX, at most 300 lines):
  - **M1 Order and pay (local):** form, topic check, quote, fake payment, order accepted.
  - **M2 First real book:** a paid order produces a validated course-book PDF in the library.
  - **M3 Full product local:** all book types, accounts, library versions, refunds, quality checks.
  - **M4 Admin and launch-ready:** admin screens, monitoring, end-to-end tests.
  - **M5 Live:** needs the owner's accounts.
  Each milestone lists its cards, in dependency order, and a demo you can run to show it works.
  - `.mN-gathered` follow-ups that are not on a milestone's critical path are listed in that milestone's
    "hardening pass". The milestone is done only when its hardening pass is done.
- [ ] AC4. Add a `milestone: M1..M5` front-matter field to every todo card.
  - The HANDOFF gets a short "Milestone order" pointer.
  - No card's ACs change.
- [ ] AC5. Seed a code card for one shared Postgres per test run, so test runs stop starting many embedded Postgres
  clusters. Its acceptance criteria must say test isolation is preserved, for example by a schema or database per
  test file. Put it in M1's hardening pass.

## Files to load

| File | Why |
|---|---|
| `factory/standards/claim-protocol.md` §Module exclusivity | the rule |
| `factory/scripts/claim.sh`, `lib.sh` (the module check) | how paths are compared |
| `plans/feature-*.md` phase tables | the dependencies |
| each `board/todo/*.md` with `ebook-app/test` | the edit |

## Out of scope

- Changing any card's ACs, or writing code.

## Pre-flight

- [ ] Walked `factory/agents/reviewer-plan.md`'s checklist, with an AC-to-evidence table.

## Review

- Round 1:
- Round 2:

## Handoff log

- 2026-12-29 coordinator: seeded on the owner's request for faster delivery with milestones.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
