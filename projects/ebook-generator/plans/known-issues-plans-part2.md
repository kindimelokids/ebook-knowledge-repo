# Known issues — plans (part 2)

> The continuation of [known-issues-plans.md](known-issues-plans.md), which stands at 300 lines. Same rule: Medium and Low
> findings of reviews on `plans/` documents, kept here instead of as cards (`factory/standards/review-loop.md`
> §Follow-up cards), word for word. Read it when you plan or build a card on a module a section names, or when you rework
> `plans/feature-03-generation.md` or `plans/milestones.md`.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first
2. [p6-f03-08-attempt-policy-tests.m1-gathered round 1, findings 1-5](#p6-f03-08-attempt-policy-testsm1-gathered-round-1-findings-1-5) — `generation`, `app`, `milestones`: the accounting's blanket skip of lists found since 2026-12-29 (plans §3, §9; architecture-part2 §1, §2, §7, §12), `src/worker` in the phase table but not the exclusivity map, a needless edge on `p6-f03-10.m1`, unlogged criterion rewording on `p6-f03-12`, milestone counts short by `08a`
3. [p5-a22-remodule-screens round 1, findings 2, 4 and 5](#p5-a22-remodule-screens-round-1-findings-2-4-and-5) — `app`, `languages`, `milestones`: the re-module pass's known-issues accounting names 3 of 23 lists (completed below); README outputs from the earlier board; `f08-12.m1`'s second-level `library/versions` entry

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

## p5-a22-remodule-screens round 1, findings 2, 4 and 5

Source: review of `p5-a22-remodule-screens` round 1 (2026-12-30, `reviewer-plan`, PASS), word for word; the card's
`board/*/p5-a22-remodule-screens.md` §Review holds the whole verdict. Mediums 1 and 3 were folded into `p6-f11-08` and
`p6-f02-01-order-form.m2-gathered` by the coordinator's exception (owner-delegated 2026-12-30: recommended option). For
the next card that holds `prototypes/app-route-split/README.md`, `plans/milestones.md` or `p6-f08-12…m1`. Modules: `app`,
`languages`; finding 2 also `milestones`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | projects/ebook-generator/prototypes/app-route-split/README.md:220-234 (§Applied, the known-issues accounting) | The accounting names only `known-issues-adr` §ADR 0013 and `known-issues-architecture-part2` §6, §8 and §9, chosen "as they bear on this pass". Step 1 finds 23 lists. The other 21 are not recorded as whole, by section, or `skipped` (review-loop §Finding every list step 4). Sections tagged `app` or `languages` that go unrecorded include: `known-issues-plans.md` §4 and §5 (§5 findings 2-3 are about this very card); `known-issues-plans-part2.md` §2 (its header says to read it when reworking `milestones.md`, which this card did); `known-issues-f12.md` whole (its header names `languages`); and tagged sections of f01, f02, f03, f04, f05, f08, f09, f11 and architecture-part3 §1. This is the same defect as plans-part2 §2 finding 1 (Medium). | A later planner cannot tell from the plan whether plans §5 finding 3 (no wait on `p0f-65`) and plans-part2 §2 finding 5 (stale milestone counts) are settled. In fact they are: the card depends on `p0f-65`, and `milestones.md` was recounted. reviewer-plan's step-4 check cannot be completed from the record. |
| 4 | Low | projects/ebook-generator/prototypes/app-route-split/README.md:165 (§Commands, "Outputs") | `run-output.txt` and `diff-output.txt` are still the runs at `78f3ffb2` (155 open cards, whitelists 95/149). The tables above them are now the derivation at `e5f64719` (93/151). | A reader who checks the README against its own linked outputs finds different numbers. §Applied does give the new board and figures, so no decision changes. |
| 5 | Low | projects/ebook-generator/board/todo/p6-f08-12-download-the-pdf-locally.m1-gathered.md:8 | `src/app/library/versions` is a second-level folder. ADR 0013 Decision 1 allows the first-segment folder (`library`) or a single file the criteria name (`…/screen.pdf/route.ts`), not a folder in between. | No failure: the prefix compare still keeps it apart from `library`. The entry departs from the accepted rule's wording. |

**Finding 2, the accounting completed** (2026-12-30, the closing session of `p5-a22-remodule-screens`). Step 1 finds 23
lists. Each section tagged `app` or `languages` was read for an entry that names a `modules:` entry, a `depends_on` edge,
a route folder, the catalogue or `milestones.md`, the only things the pass changed.
- **Accounted already** (README §Applied): `adr` §8 whole; `architecture-part2` §6, §8, §9.
- **Applied or settled by the pass:** plans §5 f2 (dropped: `p4-a22` is done) and f3 (applied: the card depends on
  `p0f-65`); plans §4 f3 (the accounting is this entry); this list's §2 f5 (`milestones.md` recounted, `f03-08a` in C).
  Dropped: known-issues-f02 §5 f5 (`p6-f02-05`'s route proof; that card is done).
- **Not this pass's:** each entry names a criterion, a map or ADR row, a plan's accounting or a card's Files to load, none
  of which a re-module changes (the 47 cards' criteria are byte-identical): plans §4 f5, f8, §9, §14, §18; this list's §2
  f1-f4; architecture-part2 §1, §2, §7, §11, §13, §16, §17, §18 (the `src/worker` edges are not ones this pass set); architecture-part3 §1; architecture §9, §10, §14, §15;
  f01 §4, §5, §7; f02 §4; f03 §4; f04 §4-§8; f05 §5; f08 §4; f09 §5; f11 §4; f12 §4 (f8 is `p6-f12-08` AC1's, a criterion).
- **Skipped, no section tags `app` or `languages`:** `known-issues-direction-2`, `-ai-cost`, `-print-files`,
  `-renderer-bench`, `-f06`, `-f07`, `-f10`, `known-issues-spec`.
