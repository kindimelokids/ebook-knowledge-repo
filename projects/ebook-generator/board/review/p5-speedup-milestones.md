---
id: p5-speedup-milestones
title: "Split test-folder claims per file; order the board by milestones M1-M4"
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/board/todo, projects/ebook-generator/plans, projects/ebook-generator/board/HANDOFF.md]
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-a20c58c3
claimed_at: 2026-12-29T21:41:38+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 4 items fixed (step tables instead of card
  lists, "the plan is a table"; `p5-milestone-reorder` Files to load named four files, not a glob; shared-Postgres card
  bound to ADR 0010 Decision 8; the reorder timing, "before M2 closes", made consistent in three files).

| AC | Evidence |
|---|---|
| AC1 | Commit `6b001b11`: 23 todo cards, `ebook-app/test` → exact paths, dated log note each. `plans/milestones.md` §Test files per card (rule + table + collision check). Check: `grep -lE "^modules:.*ebook-app/test(\]\|,)" board/todo/*.md` → none. Shared helpers named only by changers (+S on screen cards per the coordinator's KNOWN note; `server.ts` by `f02-05a.m1`, `f02-11`; `course-book.ts` by `f03-01.m1`). Pairs on one file share the string. |
| AC2 | `lib.sh:259` (`module_holder`) and `lib.sh:1045` (chain guard) compare exact strings; prefix overlaps found live (`factory/agents` vs four files; `plans` vs `plans/known-issues-plans.md`). Recorded in §Claim-time check; seeded `p0f-65-claim-prefix-aware-modules` (High) and `p6-f02-map-test-file-rows` (map says `ebook-app/test` whole; carrier of known-issues-architecture tooling finding 1). In-flight `p6-f02-07` (folder) checked: its files are named only by `f02-07.m1`, which depends on it. |
| AC3 | `plans/milestones.md` (292 lines, INDEX): M1-M5, each a step table in dependency order, a demo, a hardening pass of every `.mN-gathered` card not on the path; plans/INDEX.md row 1. |
| AC4 | Commit `ebc1c373`: `milestone:` on all 137 todo cards (`grep -L "^milestone:" board/todo/*.md` → none). HANDOFF §Next action "Milestone order" pointer. No AC changed (`git diff` of the batch touches only front-matter `modules:`/`milestone:` and log lines). |
| AC5 | Seeded `p6-f02-shared-test-postgres` (M1 hardening): AC1-AC2 one cluster, one database per caller, isolation proved by a test; AC3 no leftovers; AC5 ADR 0010 Decision 8. |

Extra, found while ordering: four `depends_on` serialisation edges put 22 M3 cards behind M4 admin cards (§Dependency
conflicts); seeded `p5-milestone-reorder` (M2 hardening) rather than editing `depends_on` (outside this card's remit).
Not verified: the new test-file names are a proposal; an implementer needing another name releases per claim-protocol.

## Review

- Round 1:
- Round 2:

## Handoff log

- 2026-12-29 coordinator: seeded on the owner's request for faster delivery with milestones.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3 (planner): done AC1-AC5 in `6b001b11`, `ebc1c373`, `44efe357`, `7ddb4a69`. In flight and not edited: `p6-f02-07-per-book-payment`, `p6-f02-migrations-path-bundles` (review). Seeded `p0f-65`, `p6-f02-map-test-file-rows`, `p6-f02-shared-test-postgres`, `p5-milestone-reorder`. Next: review.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: released to review/ (round 1). AC1-AC5 done; pre-flight filled
