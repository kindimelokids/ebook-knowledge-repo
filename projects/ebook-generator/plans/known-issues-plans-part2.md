# Known issues — plans (part 2)

> The continuation of [known-issues-plans.md](known-issues-plans.md), which stands at 300 lines. Same rule: Medium and Low
> findings of reviews on `plans/` documents, kept here instead of as cards (`factory/standards/review-loop.md`
> §Follow-up cards), word for word. Read it when you plan or build a card on a module a section names, or when you rework
> `plans/feature-03-generation.md` or `plans/milestones.md`.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first
2. [p6-f03-08-attempt-policy-tests.m1-gathered round 1, findings 1-5](#p6-f03-08-attempt-policy-testsm1-gathered-round-1-findings-1-5) — `generation`, `app`, `milestones`: the accounting's blanket skip of lists found since 2026-12-29 (plans §3, §9; architecture-part2 §1, §2, §7, §12), `src/worker` in the phase table but not the exclusivity map, a needless edge on `p6-f03-10.m1`, unlogged criterion rewording on `p6-f03-12`, milestone counts short by `08a`

## How to use this list

- An entry that still applies becomes a criterion of a code card or an edit to the plan or `milestones.md`, citing this list;
  one that no longer applies is dropped with a line why. No card is filed per entry.

## p6-f03-08-attempt-policy-tests.m1-gathered round 1, findings 1-5

Source: review of `p6-f03-08-attempt-policy-tests.m1-gathered` round 1 (2026-12-30, `reviewer-plan`, PASS), word for word; the
card's `board/*/p6-f03-08-attempt-policy-tests.m1-gathered.md` §Review holds the whole verdict. For the next card that holds
`plans/feature-03-generation.md` or `plans/milestones.md`, or one named here. Modules: `generation`, `app`; finding 5 also
`milestones` (the file `plans/milestones.md`, no module).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/plans/feature-03-generation.md:199-203 | The accounting added by this card says it read only the sections "whose tag names `generation`, `app` or this plan" (adr §7, plans §17, architecture-part2 §18). It then skips "every other list or section" in one blanket line, without naming each list, and the skip reason ("names only features and modules this edit does not touch") is false. `known-issues-plans.md` and `known-issues-architecture-part2.md` were found after the 2026-12-29 accounting (18 lists then, 20 now). Sections of both are tagged `generation`: plans §3 and §9; architecture-part2 §1, §2, §7 and §12. §7 (`architecture/known-issues-architecture-part2.md:122`) is recorded "for `p6-f02-11` and `p6-f03-12` (the worker entry and start-up)". Review-loop §Finding every list steps 3-4 require those sections to be loaded and each entry accounted for. | The `setup()` calls, register order and runtime for the worker entry (architecture-part2 §7, findings 2-4) and plans §3 and §9 are neither a criterion, a spec edit, nor dropped with a reason. The next planner reading this plan sees no disposition for them. §12 asks for a fix to the plan's `images.make` row, which this card edited. |
| 2 | Low | plans/feature-03-generation.md:40 vs :78-100 | Phase-table row 8 now lists `src/worker`, but the exclusivity map has no `src/worker` row. The card dropped the entry (architecture-part2 §18) with a reason, but the plan's table and map now disagree. I checked: 12 shares `src/worker` with `p6-f03-17a…m1`, `p6-f03-worker-adapters`, `p6-f03-17c…m1` and other cards, and `depends_on` does not order the pairs. This was true before the card; `claim.sh` holds them at claim time. | A reader trusting the map sees `src/worker` unchecked. |
| 3 | Low | projects/ebook-generator/board/todo/p6-f03-10-attempt-makes-book.m1-gathered.md (depends_on, last log line) | The new edge `10.m1 → 08.m1` is justified by "the stage rule AC4 reads". The AC4 that reads the stage rule is the done `p6-f03-10`'s. This card's own AC4 is about picture-retry mutants and does not need the plan row to be tested. The edge is harmless: 10.m1 is `side`, 08.m1 is `C`, and nothing depends on 10.m1. | A side card waits on a C card without a testable need. No stall found. |
| 4 | Low | projects/ebook-generator/board/todo/p6-f03-12-attempts-to-the-callers-policy.md AC4, AC5, last log line | AC4 and AC5 gain criterion text (ISO strings, at least 2 handlers). The log line says "`modules:` unchanged" and "AC1 stays unchanged" but does not say AC4 and AC5 were reworded. The edit is within what the card allowed: AC1 and AC2 need the plan's `generation.timers` and event-time wording to reach the implementer card. | A later session reading the log does not know 12's criteria moved. |
| 5 | Low | projects/ebook-generator/plans/milestones.md:29 (not edited) | The new C card `08a` is not counted. The C row says "45" open cards and chain 33 (its own cards 24). The chain gains `08.m1 → 08a → 11` and `08a → 12`. The card's modules do not include `milestones.md`. | The milestone counts are stale by one card. |
