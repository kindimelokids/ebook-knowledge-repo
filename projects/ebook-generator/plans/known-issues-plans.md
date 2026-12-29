# Known issues — plans (Phase 5 gate)

> Medium and Low findings of reviews on `plans/` documents that are not one feature's plan: the Phase 5 gate packet
> `phase-5-gate.md`. Filed by `p5-11-planning-gate` under `factory/standards/review-loop.md` §Follow-up cards, word for
> word. Read it when you plan or build a card on a module a section names, or when you rework the gate packet.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first
2. [p5-11-planning-gate round 1, findings 6-11](#p5-11-planning-gate-round-1-findings-6-11) — `library`, `accounts`, `admin`: an owner answer carried by no card, review depth of deletion code, uncommitted check scripts, stale ids, rows cited by number, relative paths

## How to use this list

- An entry that still applies becomes a criterion of a code card or an edit to the gate packet, citing this list; one
  that no longer applies is dropped with a line why. No card is filed per entry.

## p5-11-planning-gate round 1, findings 6-11

Source: review of p5-11-planning-gate round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 `xhigh`, FAIL), verbatim on
`board/*/p5-11-planning-gate.md` §Review. Copied word for word (`review-loop.md` §Follow-up cards); not fixed by that card,
which fixed Highs 1-4 only (the coordinator's word).
Modules: `library` (finding 6: the passed-on link, `library_links`), `accounts` (finding 7: `p6-f01-04`'s blanking
handler), `admin` (finding 11: the f11 cards' Files to load). Findings 8-10 are about the packet itself.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Medium | plans/phase-5-gate.md:47-52, :21 | Item 7's Taken answer is the coordinator's own ("the source names none"). It is recorded in no plan or card: `p4-07-vercel-pdf.md` has no limit on opens per link. Yet §1 says "The answer marked Taken is already in the plans". The same is true of item 22 (row 1). | The owner accepts item 7. Nobody carries "decide a limit on opens per link" to `p4-07`, so hosting is set up without it. A passed-on link stays unbounded at launch: about ₹2,050 for 500 opens of a 140 MB book, against a ₹122 price. |
| 7 | Medium | plans/phase-5-gate.md:113-116, :228-232; board/todo/p6-f01-04-email-link-sign-in.md:61, :68, :108 | The review-depth classification is argued inconsistently. Item 21 says the 3 end-to-end cards "write none", but they write the money-path tests, and 5 of the 18 cards at `xhigh` (`p6-f02-04`, `-13`, `p6-f09-01`, `-02`, `p6-f11-02`) are also tests only. §4 says no deletion card is in the core, but `p6-f01-04` writes the handler that blanks a link's address after 24 hours, and deletes the address of an entry dropped unsent; it is reviewed at `high`. No failure scenario identified beyond the depth of review. | The owner accepts item 21 on the premise "write none", without seeing that personal-data deletion code (`p6-f01-04`) will be reviewed at `high`. |
| 8 | Medium | plans/phase-5-gate.md:128-133, :141-145, :169, :200 | Every evidence command runs a script in `/private/tmp/…/scratchpad/p511/`, which is not committed and is cleared on reboot. The rules that decide the results live only there: what counts as a walk, which money cards are excused, which Files to load rows are read. orchestrator.md §Gates requires evidence committed in the repo. | A round-2 reviewer in a fresh session, or the next coordinator after a reboot, cannot re-run `excl.py`, `walk.py` or `fields.py`, cannot see why the 6 cards were excused, and has to rebuild the checks from scratch. |
| 9 | Low | plans/phase-5-gate.md:240-241 | §5 step 3 names `p0f-26` and `p0f-57` as work before Phase 6 code. Both are in `done/`. The open cards are `p0f-26….f1`, `….f2`, `….m1` and `p0f-57….m1`; the text was copied from a stale HANDOFF line. | The next coordinator looks for p0f-26 and p0f-57 in todo/ and does not find them. |
| 10 | Low | plans/phase-5-gate.md:76-90, :38-41 | Items 14-16 cite some SIGN-OFF §6 rows by number only, with no words: f03 D3-D5, f04 D7-D9, f09 R5 and R8, f08 R10. f02 D3 (the topic check cannot run: "try again") is filed under Payments and refunds. cost-model §10 row 5 (how-to books, which are on sale, lose money at the dear picture price) and row 7 appear nowhere. | Accepting item 14, the owner accepts f04 D9's calibration rule (the 90th percentile) without having read it. Item 4 reads as if only Course books lose money at the dear price. |
| 11 | Low | board/todo/p6-f11-03-tier-prices-and-limits.md:79, :83 (also p6-f11-01, -04 to -09) | Eight f11 cards give a second Files to load path in the same cell relative to the first (`known-issues-f12.md`, `architecture/known-issues-architecture.md`), not as a full repo path. | A session that opens the path as written, from the checkout root, gets no file and has to guess the directory. |
