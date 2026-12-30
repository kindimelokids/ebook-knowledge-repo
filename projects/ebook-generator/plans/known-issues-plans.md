# Known issues — plans (Phase 5 gate)

> Medium and Low findings of reviews on `plans/` documents that are not one feature's plan: the Phase 5 gate packet
> `phase-5-gate.md`. Filed by `p5-11-planning-gate` under `factory/standards/review-loop.md` §Follow-up cards, word for
> word. Read it when you plan or build a card on a module a section names, or when you rework the gate packet.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first
2. [p5-11-planning-gate round 1, findings 6-11](#p5-11-planning-gate-round-1-findings-6-11) — `library`, `accounts`, `admin`: an owner answer carried by no card, review depth of deletion code, uncommitted check scripts, stale ids, rows cited by number, relative paths
3. [p5-11-planning-gate round 2, findings 1-5](#p5-11-planning-gate-round-2-findings-1-5) — `orders`, `generation`, `library`, `validator`: p5-10's own delegated choices left out of §1, an AGENTS.md pair claim.sh cannot hold, a stale item number, AC5's list one group short, item 31's continuing duties
4. [p5-speedup-milestones round 1, findings 3 and 5-8](#p5-speedup-milestones-round-1-findings-3-and-5-8) — `app`: `tests/PENDING` named by no card; the milestones file's list accounting, path size, step snapshot, split folder
5. [p5-speedup-milestones round 2, findings 2, 3 and 5](#p5-speedup-milestones-round-2-findings-2-3-and-5) — `app`: `p4-a22`'s Files to load miss the route folders; the re-module card does not wait for `p0f-65`; Mediums fixed inside the loop
6. [p5-speedup-milestones.f1-reorder-files-complete round 1, findings 3-5](#p5-speedup-milestones-f1-reorder-files-complete-round-1-findings-3-5) — no module: f05-04's Why after the reorder; six reorder files with no load row; walk counts
7. [p5-speedup-milestones.f1-reorder-files-complete round 2, finding 1](#p5-speedup-milestones-f1-reorder-files-complete-round-2-finding-1) — no module: f12-08's Why after the reorder
8. [p6-f04-01-dated-disclaimer-wording.m2-gathered round 1, finding 2 (feature-11 plan)](#p6-f04-01-dated-disclaimer-wording-m2-gathered-round-1-finding-2-feature-11-plan) — no module: the B20 await-then-refuse case, for the card cut from the feature-11 plan
9. [p5-replan-milestones-a-f: map syncs A's new cards owe](#p5-replan-milestones-a-f-map-syncs-as-new-cards-owe) — `generation`, `orders`, `library`, `app`, `render`, `accounts`: the map rows A's new cards change (and the author name's, rows 7-9), for the next card that holds the map
10. [p5-milestone-reorder, folded](#p5-milestone-reorder-folded) — no module: the M3-before-M4 re-order card, superseded by milestones A-F; carried by `p5-reorder-milestones-b-to-e`
11. [p5-replan-milestones-a-f round 2, findings 4-5](#p5-replan-milestones-a-f-round-2-findings-4-5) — no module: a stale `f03-04a` in milestones, the demo's test file
12. [p5-replan-milestones-a-f.f2-english-only-in-a round 1, findings 1-2](#p5-replan-milestones-a-ff2-english-only-in-a-round-1-findings-1-2) — `orders`: who lifts A's English-only refusal; f02-16's title and AC3 example
13. [p5-replan-milestones-a-f.f1-render-in-worker round 1, finding 4](#p5-replan-milestones-a-ff1-render-in-worker-round-1-finding-4) — no module: a fix card edited a card outside its `modules:`
14. [p5-author-name-on-the-book round 1, findings 6 and 10](#p5-author-name-on-the-book-round-1-findings-6-and-10) — `orders`, `render`, `app`: a Devanagari author name on an English A book; two worker side cards not ordered against each other
15. [Accounted by p5-reorder-milestones-b-to-e](#accounted-by-p5-reorder-milestones-b-to-e) — where each entry of §4-§7, §10, §12 and §14 went (2026-12-30)
16. [p5-reorder-milestones-b-to-e round 1, finding 4, and round 2 gaps](#p5-reorder-milestones-b-to-e-round-1-finding-4-and-round-2-gaps) — `orders`, `catalog`: no card lifts A's English-only refusal, which two E e2e cards need; the Course-only lift is C's now
17. [p5-reorder-milestones-b-to-e round 2, findings 3-9](#p5-reorder-milestones-b-to-e-round-2-findings-3-9) — `generation`, `library`, `writer`: a stale feature-03 row, stale "pass unchanged" suites and Whys, one changed criterion, an unordered `writer` pair, stale milestones text and evidence, a re-cut without release
18. [p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order: gaps found](#p5-reorder-milestones-b-to-ef1-f03-15-waits-on-failed-order-gaps-found) — `orders`, `library`, `app`, `languages`: in B a failed order shows as refunded and as being made, with no refund, until C; `listFor` built in B: the map's `orders` row, for the architect; round 2's Medium and three Lows (stale loading rows, feature-11 row, Risk 13); `.f2`'s stale `f08-07` map rows and Whys (F2-1, F2-2)

## How to use this list

- An entry that still applies becomes a code card's criterion or an edit to the gate packet (review-loop's second
  outcome: the document this list is about), citing this list; one that no longer applies is dropped with a line why. No card is filed per entry.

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

## p5-11-planning-gate round 2, findings 1-5

Source: review of p5-11-planning-gate round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 `xhigh`, PASS), verbatim on
`board/*/p5-11-planning-gate.md` §Review. Copied word for word (`review-loop.md` §Follow-up cards); not fixed by that card.
Modules: `orders` (findings 3-4: `p6-f05-11` AC5 and its log), `generation`, `library`, `validator` (finding 1: `p5-10`'s
`seal`, `{sealed}`, `judge` `marks` and the `p6-f03-16` → `p6-f04-05` order). Findings 2 and 5 are about factory cards and
the packet's item 31.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | specs/SIGN-OFF.md:63-66; board/done/p5-10-pre-build-coordinator-edits.md:36, :77, :92, :120, :135, :139, :146; plans/phase-5-gate.md:18-128 | High 3's fix walked only the nine plans' Risks tables and HANDOFF. `p5-10` made its own "owner-delegated 2026-12-29" choices, and its Goal (:36) says each is "listed for the owner's bulk review". Only one of them reaches §1: the erasure row, item 23. Missing: the X11 note, which extends the owner's own X11 answer to whole-book fixes (it sits in SIGN-OFF §2, not §6); the map split; A15's `{sealed}` and `seal(bookId, jobId)`; the queue settings label; `judge`'s `marks` argument; and `p6-f03-16` depending on `p6-f04-05`. Not High: none of them changes anything the owner would see in Phase 6's core. X11 is about feature 10, which is outside the core; the rest are interface and ordering choices of the kind item 33 already covers. | The owner answers "Accept all", believing §1 holds every choice made for them. The X11 note stays marked owner-delegated in SIGN-OFF, next to the owner's own X11 answer. Feature 10's planner later builds whole-book fixes that pass with a template difference on a page the fix did not change, a rule the owner never saw. |
| 2 | Medium | board/todo/p0f-55-lean-review.m1-gathered.md:8, :38; board/todo/p0f-51-router-check-other-claude-files.md:7, :42; plans/phase-5-gate.md:159-174 | The `modules: []` cards are fixed, but a card that already had modules still edits files it does not declare. `p0f-55.m1` AC1 gives "document card" one meaning across `severity-rubric.md`, AGENTS.md rule 6 and `skills/review/SKILL.md`, and none of the three is in its modules. Most undeclared edits on the board are covered by another module string the two cards share exactly (for example `p0f-55.m1` and `p0f-54.m1` both declare `review-loop.md`). But `p0f-55.m1` and `p0f-51` (AC3: AGENTS.md §Never) share no module string, so `claim.sh` lets both run at once, and §3's table does not list the pair. Not High: they edit different sections of AGENTS.md. | `p0f-48` closes. One session claims `p0f-51`, another claims `p0f-55.m1`, and both edit AGENTS.md on master at the same time. The second push is rejected and has to rebase. Each reviewer then passes an AGENTS.md the other card changed. |
| 3 | Low | board/todo/p6-f05-11-case-and-picture-off-sale.md:114 | The coordinator's log line points to "Owner bulk review item 22 (`plans/phase-5-gate.md` §1)". The packet renumbered that item to 28; item 22 is now the printer question (G7). | The f05-11 implementer, or a coordinator applying the owner's change to item 28, follows the log to item 22 and reads the printer question. |
| 4 | Low | board/todo/p6-f05-11-case-and-picture-off-sale.md:64 | AC5 now reads "every earlier group in this card's `depends_on` closure" and then lists nine groups. The closure holds a tenth: `p6-f01-01`'s `tests/f01-signin`. No behaviour is at risk: sign-in tests order no book, and the code gate's full-suite rule runs that group anyway. | f05-11's reviewer cannot tell whether the list is meant to be complete, and may spend a round asking why the f01-signin group is missing. |
| 5 | Low | plans/phase-5-gate.md:118-119; AGENTS.md:12; factory/standards/claim-protocol.md:26 | Item 31 says only that an open chain "was guarded by hand until `claim.sh` refused its cards". The HANDOFF row it asks the owner to accept also binds whoever closes a chain card: list the chain in Known gaps, re-point dependents to the open card, and claim that card next. `p0f-61` replaced none of that. The hand skip rule also still stands in AGENTS.md and claim-protocol.md; `p0f-26.m1` AC9 owns removing it. | The owner reads item 31 as history and accepts it, not knowing that the closer's duties that continue are part of what he accepted. |

## p5-speedup-milestones round 1, findings 3 and 5-8

Source: review of p5-speedup-milestones round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 `high`, FAIL), verbatim on
`board/*/p5-speedup-milestones.md` §Review. Copied word for word (`review-loop.md` §Follow-up cards) on 2026-12-29; not
fixed by that card, which fixed Highs 1-2 and, on the coordinator's decision, Medium 4 (`p4-a22-app-route-split`).
Modules: `app` (finding 5: `tests/PENDING`, which the `test` script reads; also in HANDOFF §Known gaps). Findings 3 and
6-8 are about `milestones.md` itself.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | plans/milestones.md:288-291 | The known-issues accounting names one list. §Finding every list step 4 asks for every list step 1 finds: 20 under the project, each recorded as `whole`, the sections loaded, or `skipped` with a reason. No failure scenario identified: I grepped every list for the topics the plan schedules (test helpers, `startTestPg`, claim matching, milestones) and found no entry left unaccounted. | A later planner cannot tell skipped lists from unread ones. |
| 5 | Medium | ebook-app/tests/PENDING; board/todo/p6-f02-09, -11, -14 and the test-writer cards (`modules:`) | `tests/PENDING` is edited by every implementer that un-pends a suite ("the last implementer card ... removes its line") and by every test-writer that adds one. No card names it. This existed before this card, and it sits outside AC1's `ebook-app/test` wording, but M1 demo step 6 and M4's demo depend on it. | f02-09 (removes `tests/f02-quote`) and f03-08 (adds `tests/f03-generation`) can be in flight together, and both edit one undeclared file. |
| 6 | Low | plans/milestones.md:29 vs :66-68 | M2's "Critical path 15" in the overview table counts every non-hardening card. §M2 says the path is 7 cards after M1. | A reader reporting by phase gets two sizes for one path. |
| 7 | Low | plans/milestones.md:45-54, 72-82 | Step numbers are a snapshot of graph depth. They have already moved: `f02-migrations-path-bundles` closed after release, so every M1 path step shifted by one (f02-05 is now step 1). | Someone reading the table picks by stale step numbers. |
| 8 | Low | plans/milestones.md:248-250 | "the gap ... cannot bite it" (in-review `f02-07`, holding `ebook-app/test`) is true only while it is not split. split.sh:44 copies the parent's `modules:`, so a fix card would hold the folder beside cards that name single files. | Speculative: only if f02-07 fails round 2. |

## p5-speedup-milestones round 2, findings 2, 3 and 5

Source: review of p5-speedup-milestones round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 `high`, FAIL), verbatim on
`board/*/p5-speedup-milestones.md` §Review. Copied word for word (`review-loop.md` §Follow-up cards) on 2026-12-29. High 1
split into `p5-speedup-milestones.f1-reorder-files-complete`, which also takes Medium 4 (same table). Finding 5:
coordinator decision; recorded (the round 1 Medium 4 and Low 7 changes were the coordinator's owner-delegated decision).
Modules: `app` (findings 2 and 3: the `src/app` route split, `p4-a22-app-route-split` and the re-module card). Finding 5
is about the review loop itself.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | board/todo/p4-a22-app-route-split.md:41-43 (AC1, AC2) vs Files to load | AC1 needs "every route folder that exists or that a todo card creates, and which feature's cards hold it". AC2 needs the whole todo chain recomputed. Files to load names no feature plan, no screen card and nothing from `ebook-app/src/app`. | Under rule 3 the architect cannot list the route folders that M3/M4 cards will create, such as admin and library. The ADR's table is then incomplete, and the AC5 re-moduling card assigns route folders from it. |
| 3 | Medium | board/todo/p5-milestone-reorder.md:50 (AC5) | The seeded `p5-a22-remodule-screens` depends only on `p4-a22-app-route-split`. p4-a22 AC3 itself says a folder entry is safe beside the file entries inside it only once `p0f-65` is done. AC5 does not make the re-module card depend on `p0f-65`. | If the owner accepts ADR 0011 before p0f-65 lands, a re-moduled todo card holding `ebook-app/src/app/library` can be claimed beside an in-flight screen card that still holds `ebook-app/src/app`. That is the folder/file case. It is unlikely, because p0f-65 is already in progress. |
| 5 | Medium | board/todo/p5-milestone-reorder.md:50 (new AC5), :47 (AC4 "step tables are recomputed"); board/todo/p4-a22-app-route-split.md (new) | The round 1 fixes go beyond the two Highs. Medium 4 was fixed in the loop (a new card, a new AC5 and a HANDOFF decision row), and Low 7 was turned into a reorder AC. Rule 6 and the rubric say Mediums and Lows are never fixed inside the review loop. This was a coordinator decision, recorded. | This scope first appears in the last round, so rows 2-3 found in it cannot be fixed in this loop. |

## p5-speedup-milestones.f1-reorder-files-complete round 1, findings 3-5

Source: review of p5-speedup-milestones.f1-reorder-files-complete round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5
`medium`, FAIL), verbatim on `board/*/p5-speedup-milestones.f1-reorder-files-complete.md` §Review. Copied word for word
(`review-loop.md` §Follow-up cards) on 2026-12-29; that card fixed Highs 1-2 only. For `p5-milestone-reorder` to read
before it edits: finding 3's card (`p6-f05-04`) and finding 4's six files are not in its Files to load.
Modules: none (the board's planning cards and their `Why these dependencies` text).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | board/todo/p6-f05-04-lay-out-case-book.md:41-44 (§Why these dependencies) | f05-04's Why says every other open card on `languages` reaches `p6-f05-11` "through `p6-f04-12`, `p6-f04-11`, `p6-f11-09` and `p6-f09-10`". Edge 1 breaks that path: f05-11 loses f09-10 and f11-09. f05-04 is not named. | After the reorder, the collision reasoning in f05-04's Why is false. Nothing outside f05-04 is corrupted, but the reorder card's AC3 ("no other file the reorder must edit is missing") is not met. |
| 4 | Medium | board/todo/p5-milestone-reorder.md Files to load table; review card Pre-flight AC2 evidence ("Files to load: one row each, with why") | Six of the 24 `modules:` entries have no Files to load row: `p6-f04-13` (in the walk's text column: it loads `done/` f03-16, which leaves its closure), `p6-f11-01`, `p6-f11-09`, `p6-f08-09`, `p6-f08-10` and `plans/known-issues-plans.md`. | A reorder session that follows rule 3 never opens f04-13, so its stale Why survives the reorder. The AC2 evidence claim is false. |
| 5 | Low | review card Pre-flight walk table | The closure-loss counts are off. Over open cards (todo, in-progress, review) the walk gives f08-01 losing 63, not 50, and f12-05/06/07 losing 95, not 82 (62 and 94 over todo only). | Cosmetic. The lists of affected cards match, so no decision changes. |

## p5-speedup-milestones.f1-reorder-files-complete round 2, finding 1

Source: review of p5-speedup-milestones.f1-reorder-files-complete round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5
`medium`, PASS), verbatim on `board/*/p5-speedup-milestones.f1-reorder-files-complete.md` §Review. Copied word for word
(`review-loop.md` §Follow-up cards) on 2026-12-29. For `p5-milestone-reorder` to read before it edits: `p6-f12-08` is
not in its Files to load. Same class as round 1 finding 3 above (`p6-f05-04`).
Modules: none (the board's planning cards and their `Why these dependencies` text).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | board/todo/p6-f12-08-every-word-in-english-and-hindi.md §Why these dependencies ("through `p6-f12-05` every open screen card: plan Risk 12"); board/todo/p5-milestone-reorder.md:8 | Edge 4 (`f12-05` → `f08-10`) takes 9 cards out of f12-08's closure: `p6-f08-01`, `-02`, `-04`, `-05`, `-06`, `-07`, `-09`, `-10` and `p6-f11-10`. Its Why says every open screen card is upstream through f12-05, but it names none of them by id. So the id text search cannot find it, and f12-08 is not in `modules:` or Files to load. AC2 ("every `page.tsx` ... opened") still runs: it checks fewer pages, and later pages are still caught when its test re-runs. So this is not an upstream test need. | After the reorder, f12-08's dependency reasoning is false. A reorder session that follows rule 3 never opens f12-08, so the stale Why survives. The reorder card's AC3 says no other file the reorder must edit is missing, and this card is one. Nothing outside f12-08 is corrupted. This is the same class as round 1 Medium 3 (f05-04). |

## p6-f04-01-dated-disclaimer-wording.m2-gathered round 1, finding 2 (feature-11 plan)

Source: review of p6-f04-01-dated-disclaimer-wording.m2-gathered round 1 (2026-12-29, `reviewer-code`, Opus 5.5 `high`, PASS), verbatim on
`board/*/p6-f04-01-dated-disclaimer-wording.m2-gathered.md` §Review. Copied word for word (`review-loop.md` §Follow-up cards) on 2026-12-29.
For whoever plans or cuts the B20 admin disclaimer-wording card from `plans/feature-11-admin.md` (Risk 11, Risk 14): read it before that card's
saving behaviour is written. Modules: none (the plan).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Low | card Pre-flight Note 1 (AC3) | The claim "no card builds B20" is true. But the await-then-refuse case is now written only on this card and in a chat report to the coordinator. The plan that owns B20 is not named. That plan is `plans/feature-11-admin.md`: Risk 11 ("A wording card after `p5-03` and feature 12's translations: AC28-AC31") and Risk 14. `plans/feature-04-validator.md` Risk 6 also sends B20 to "feature 11 later". | The planner who cuts the B20 card from the feature-11 plan reads neither this card nor the chat. They build a "takes effect now" default that awaits before calling `setDisclaimer`, and saving fails at random with `invalid-input` on `effectiveFrom`. Follow-up: the coordinator adds the case to the feature-11 plan's known-issues (`plans/known-issues-plans.md`) or to its Risk 11 line. |

## p5-replan-milestones-a-f: map syncs A's new cards owe

Source: `board/*/p5-replan-milestones-a-f.md` (2026-12-30, planner), not a review finding: A's four new cards change
module interfaces (four new cards at first; round 1 split `p6-f03-17` three ways), and that card may not edit `architecture/module-map.md`. Whoever next holds the map applies these
(with `known-issues-architecture-part2.md` §11 and §14, the same rows), from the interfaces the cards' handoff logs
record. Rows 7-9 were added by `p5-author-name-on-the-book` (2026-12-30, feature-02 D4). Modules: `generation`, `orders`,
`library`, `app`, `render`, `accounts`.

| # | Row | What changes | Card |
|---|---|---|---|
| 1 | `generation` | `start` runs attempt 1 only, and keeps `lateAt`/`endAt` without acting on them, until `p6-f03-12` (C); `status` adds the failure record (the stage; the check and the part); a judged sensitive kind fails the attempt until `p6-f04-05` (C) | `p6-f03-17-one-attempt-in-the-worker`, `p6-f03-17b-rewrite-a-failing-part` |
| 2 | `orders` | the draft's "not offered yet" refusals (a sensitive kind or a ticked "sensitive" box; a type other than course), until `p6-f02-10` and `p6-f05-11` lift them | `p6-f02-16-form-refuses-what-a-cannot-make` |
| 3 | `orders` | accepting an order with no payment, in local mode only, refused in every other mode and on the fake AI outside tests | `p6-f02-17-local-order-makes-the-book` |
| 4 | `library` (and the surface's §Routes) | an owner-checked read of a version's screen PDF and the route `GET /library/versions/<versionId>/screen.pdf`, local mode only, removed by `p6-f08-04` (B) | `p6-f08-12-download-the-pdf-locally` |
| 5 | `app` (and the surface's §Settings) | the worker entry `src/worker/index.ts` reads `.env.local` and chooses the AI by `makeAi` as the web does; `AI_LIVE` gets its §Settings row (`known-issues-architecture-part2.md` §11, finding 8); one `setup()` list for both roles; `npm run dev` starts both | `p6-f03-17a-worker-entry-and-dev` |
| 6 | `render` (and the surface's §Settings) | the Typst binary's path and the theme font folder come from settings; start-up names a missing binary or font file | `p6-f03-05-render-screen-pdf` |
| 7 | `generation` | `start`'s `jobSpec` gains `author` (required, non-blank; `start` refuses a missing one), put in `cover.author`, as `plans/feature-03-generation.md` §Generation interface now says | `p6-f03-17-one-attempt-in-the-worker` |
| 8 | `orders` (and §Boundary test's "order form's fields") | the form's author name, kept with the draft, refused when blank, passed as `jobSpec.author` by the local accept and, in C, the paid one | `p6-f02-18-author-name-on-the-form`, `p6-f02-17-local-order-makes-the-book`, `p6-f02-11-pay-accepts-order` |
| 9 | `accounts` | `profile(userId)` gains `name`, the name Google gives at sign-up, null for none (C) | `p6-f01-02-google-sign-in` |

## p5-milestone-reorder, folded

Source: `board/done/p5-milestone-reorder.md`, folded on 2026-12-30 by `p5-replan-milestones-a-f`: the owner's milestones
A-F replace M1-M5, so its purpose, M3 (full product, local) before M4 (admin), no longer exists. Modules: none (the
board's planning cards and their `Why these dependencies` text). What of it still applies is carried by
`p5-reorder-milestones-b-to-e` (B's first card); its AC5 points here.

| # | What it asked | Where it goes now |
|---|---|---|
| 1 | AC1-AC4: remove or replace the edges that make a card wait on a later milestone, keep each card behind the last earlier card on every shared module, keep the collision check, recompute `milestones.md`, change no criterion | `p5-reorder-milestones-b-to-e` AC1-AC4, for the eleven A-F edges in `milestones.md` §Dependency conflicts (its four M3-on-M4 edges and the fifth, `p6-f04-12` → `p6-f11-09`, are among them or upstream of them) |
| 2 | AC5: seed `board/todo/p5-a22-remodule-screens.md`, a planner card that depends on `p4-a22-languages-only` and `p0f-65-claim-prefix-aware-modules` (done) and re-modules every todo card's `languages` entry to the catalogue folder ADR 0011 names (`src/app` and `ui-kit` stay whole) once the owner accepts ADR 0011; first criterion "ADR 0011 is `accepted`, or the card is released untouched"; second "before changing any `depends_on`, re-derive README §Edge list and §Whitelist with `measure.py -v` on the board as it then stands, apply no edge the re-ordering already removed or replaced, and apply the list only when `diff_up.py` exits 0 (exit 2: the board moved, re-derive)" | `p5-reorder-milestones-b-to-e` AC5 |
| 3 | §4-§7 of this list, addressed to it | `p5-reorder-milestones-b-to-e` AC5 accounts each |

## p5-replan-milestones-a-f round 2, findings 4-5

Source: `board/done/p5-replan-milestones-a-f.md` §Review, round 2 (2026-12-30, fresh `reviewer-plan`, Opus 5.5 high,
FAIL, split), word for word. Modules: none (`plans/milestones.md` text). Finding 4's correction is made by
`p5-replan-milestones-a-f.f1-render-in-worker` (coordinator, 2026-12-30); finding 5 stays open for the next card that
holds `plans/milestones.md`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | plans/milestones.md:114, :211 | They say `f03-04`'s Hindi part will be cut to `f03-04a` by its implementer. f03-04's log (review/…:102-103) says it was built whole, English and Hindi, and released to review before the round 1 fix commit. | D's planner and the reorder card look for an `f03-04a` that will never exist, and D's scope is misstated. |
| 5 | Low | plans/milestones.md:104-105 (demo step 4) | It says "`f03-17`'s [tests] show a failed attempt's page naming the stage". f03-17 builds no page; the page is `f02-17` AC3's. | The demo reader looks in the wrong test file. |

## p5-replan-milestones-a-f.f2-english-only-in-a round 1, findings 1-2

Source: `board/done/p5-replan-milestones-a-f.f2-english-only-in-a.md` §Review, round 1 (2026-12-30, fresh
`reviewer-plan`, Opus 5.5 high, PASS), word for word. Modules: `orders`. For `p5-reorder-milestones-b-to-e` and the next
card that holds `plans/milestones.md` or `p6-f02-16`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | board/todo/p5-reorder-milestones-b-to-e.md (log line of 2026-12-30, ACs AC1-AC5); plans/milestones.md §A "What A leaves out" ("English book PDFs only \| `f03-05a-render-hindi` (D)"), §D Demo ("order a Hindi course book locally") | Who lifts the English-only refusal exists only as a handoff-log request on the reorder card. None of its AC1-AC5 carries it, and its AC3 says no card's criteria change. The milestones row still names `f03-05a` as the lift, but that card holds only `render` and cannot lift an `orders` refusal. The only D card on `orders` is `f12-05`. `milestones.md` is held by `.f1`, as `.f2` §Out of scope says. | If the reorder card passes on its five criteria and skips the request, D's `f03-05a` renders Hindi while `f02-16` AC2 still refuses `hi` at the form, so D's demo fails at step 1. Anyone reading `milestones.md` sees `f03-05a` as the lift. Record it in `known-issues-plans.md`. |
| 2 | Low | board/todo/p6-f02-16-form-refuses-what-a-cannot-make.md:3 (title), heading, Goal; AC3 ("a crafted request with a sensitive topic or another type") | The title, heading and Goal still name only sensitive topics and other types. AC3's crafted-request example leaves out language, although "any of these refusals" covers it. | An implementer reading the title or AC3's example may skip the crafted `hi` request test in `orders`. AC2's own `hi` test still catches the form path. |

## p5-replan-milestones-a-f.f1-render-in-worker round 1, finding 4

Source: `board/*/p5-replan-milestones-a-f.f1-render-in-worker.md` §Review, round 1 (2026-12-30, fresh `reviewer-plan`,
Opus 5.5 high, FAIL), word for word. Modules: none (a planning card's edits).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | commit 020f67a0, board/todo/p5-replan-milestones-a-f.f2-english-only-in-a.md (frontmatter `milestone: A`) | The f1 commit edited the `.f2` card, which is not in f1's `modules:` (`known-issues-plans.md` §3 f2: every edited file must be in `modules:`). | Harmless this time, because `.f2` was unclaimed and only its frontmatter changed. A second session claiming `.f2` at that moment would have collided. |

## p5-author-name-on-the-book round 1, findings 6 and 10

Source: `board/*/p5-author-name-on-the-book.md` §Review, round 1 (2026-12-30, a fresh `reviewer-plan`, Opus 5.5
medium, PASS). Copied word for word; not fixed by that card (findings 1-3, 7, 9 and 11 were fixed in the loop by
coordinator decision, a recorded exception to rule 6). For `p5-reorder-milestones-b-to-e` and the
next card that holds `plans/milestones.md`. Modules: `orders`, `render`, `app` (finding 6 `orders`, `render`; 10 `app`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | plans/milestones.md:290-293; specs/features/known-issues-f12.md m5 | f12 m5 is dropped as "D's language checks". The new free-text field is a new way, in A, to put a script the theme cannot draw on an English book: the form is offered in Hindi, and Avenir Next and Charter have no Devanagari. | The owner types the name in Devanagari and the A demo PDF shows missing glyphs on the cover and copyright page. The characters-show check is C or D (`f04-11`). |
| 10 | Low | board/todo/p6-f03-17a…m1-gathered.md:8; p6-f03-17c…m1-gathered.md:8 | Both side cards hold `src/worker` and `test/worker-entry.test.ts`, are not ordered against each other, and both become claimable when `f03-17` closes. (This predates d598a0db, and `claim.sh` refuses overlap with a card in flight.) | Two sessions race for them. The second claim is refused, so nothing is corrupted, but one session's work is lost. |

## Accounted by p5-reorder-milestones-b-to-e

`p5-reorder-milestones-b-to-e` (2026-12-30), AC5: every entry of §4-§7 and §10, and of §12 and §14, which name it.
"Applied" names where; "dropped" gives the reason.

| Entry | Outcome |
|---|---|
| §4 f3 | dropped: `milestones.md` §Known-issues accounting names all 20 lists (`p5-replan-milestones-a-f`) |
| §4 f5 | dropped: `tests/PENDING` is held by the side card `p6-f02-pending-test-suites.m2-gathered` |
| §4 f6 | dropped: M1-M5 are gone; the at-a-glance table counts one measure, the longest chain, and its own cards on it |
| §4 f7 | applied: A's step table is replaced by the steps' state; B-E paths are named by card and the chains dated |
| §4 f8 | dropped: `claim.sh` compares entries by prefix since `p0f-65`, so a split card's folder entry is held |
| §5 f2 | dropped: `p4-a22-app-route-split` is done and ADR 0011 narrowed to `languages`; `p5-a22-remodule-screens` AC2 re-derives the list with `measure.py -v` |
| §5 f3 | applied: `p5-a22-remodule-screens` depends on `p0f-65-claim-prefix-aware-modules` |
| §5 f5 | dropped: a record of a past loop; nothing to apply |
| §6 f3 | applied: `p6-f05-04`'s Why rewritten (it was in this card's `modules:`) |
| §6 f4 | applied: this card's Files to load opens the front matter and Why of every card in its `modules:` |
| §6 f5 | dropped: cosmetic counts, superseded by this card's measure (its handoff log) |
| §7 f1 | applied: `p6-f12-08`'s Why rewritten; E's last admin screens follow it, which is not an upstream test need |
| §10 item 1 | applied: this card's AC1-AC4 (`milestones.md` §Dependency conflicts) |
| §10 item 2 | applied: `board/todo/p5-a22-remodule-screens.md` seeded |
| §10 item 3 | applied: this table |
| §12 f1 | applied in part: `milestones.md` §A, What A leaves out, names the lift as owed. No card carries it: a D card on `orders` after `p6-f03-05a` needs a criterion, and this card changes none; left to the coordinator |
| §12 f2 | dropped here: `p6-f02-16` is in review, outside this card's `modules:`; for the next card that holds it |
| §14 f6 | dropped here: `p6-f02-18` is outside this card's `modules:`; the characters check is D's `p6-f04-11` (now step 29, was 32) |
| §14 f10 | dropped here: both side cards are outside this card's `modules:`; still an unordered pair on `src/worker`, for the next card that holds them |

## p5-reorder-milestones-b-to-e round 1, finding 4, and round 2 gaps

Source: `board/*/p5-reorder-milestones-b-to-e.md` §Review, round 1 (2026-12-30, fresh `reviewer-plan`, Opus 5.5 high,
FAIL), finding 4 word for word; row G1 is the author's, from round 2's re-order. For the orchestrator, who decides
whether a card is due. Modules: `orders`, `catalog`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | plans/milestones.md:105, :153-156; board/todo/p6-f03-16-every-order-ends-e2e.md AC2; p6-f04-13-validator-e2e.md AC1; board/done/p6-f02-16-form-refuses-what-a-cannot-make.md AC2-AC3 | The lift of A's English-only refusal, which this card's log line of 2026-12-30 hands it, has no card. The output records it as owed. It does not record that `f03-16` AC2 and `f04-13` AC1 each need a Hindi order, which `orders` refuses at the draft (f02-16 AC3). Both now wait on `f03-05a` but on no lifting card. | `f03-16` cannot pass AC2 until some uncarded card lifts the refusal. `f01-06` (C) waits on `f03-16`, so C's sign-in waits on work no card holds, and `f12-02` (D) waits the same way on `f04-13`. Medium only because the gap is recorded as owed; the orchestrator should judge whether a card is due now. |
| G1 | Medium | board/todo/p6-f05-11-case-and-picture-off-sale.md (milestone C since round 2); plans/milestones.md §B Demo | `f05-11` lifts `f02-16`'s Course-only refusal and adds the for-sale hold in one card; its AC3 needs C's routes, so it is C, and B cannot order a how-to, case or picture book at the form. | B's demo orders only Course books at the form; the other types are shown through `f05-09`'s suite. A re-cut (the local lift in B, the hold at price and payment in C) would bring the form back to B. |

Round 2 status: `f01-06` no longer waits on `f03-16` and `f12-02` is E, so finding 4 now blocks only E's `f03-16`, `f04-13`
(and through them `f05-10`, `f12-02`, `f12-09`), no C or D card.

## p5-reorder-milestones-b-to-e round 2, findings 3-9

Source: review of p5-reorder-milestones-b-to-e round 2 (`board/*/p5-reorder-milestones-b-to-e.md` §Review, 2026-12-30,
fresh `reviewer-plan`, Opus 5.5 high, FAIL, split), word for word. Highs 1-2 went to the fix cards
`p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order` and `.f2-f08-07-needs-notifications`. For the next card
that holds `plans/milestones.md`, `plans/feature-03-generation.md` or a card named here. Modules: `generation`,
`library`, `writer` (finding 4 `generation`, `library`; 6 `writer`; 3, 5 and 7-9 name none).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | plans/feature-03-generation.md:43 | The phase-table row of `f03-14` lists Depends on "13, f01-04". The card depends on `f03-13` only, and since round 2 `f01-04` depends on `f03-14`. This is the round-1 edge, left stale. AC3 requires the phase tables to match. | A replanner or session that trusts the plan table writes `f03-14` → `f01-04` back. With `f01-04` → `f03-14` that is a cycle. Or a session waits on C's sign-in before the ready notice. The front matter is correct, so `claim.sh` order is unaffected. |
| 4 | Medium | board/todo/p6-f05-09-attempt-makes-every-type.md:44 (AC1); p6-f05-11-case-and-picture-off-sale.md:64 (AC5), :81; p6-f08-04-download-a-version.md:40; p6-f08-05-book-page.md:36, :40; p6-f08-06-my-library-list.md:40 | After the reversal, several "pass unchanged" criteria name suites of cards that are no longer upstream, and some Whys and loading rows are stale. `f05-09` AC1 names `f03-08`'s suite, which stays in `tests/PENDING` until C's `f03-11` and `-12`. `f05-11` AC5 names `f03-16` and `f11-02` (E). `f08-04` names `f01-01` and `f03-16`. `f08-05` names `f04-12`, and its Why says `f05-11` and `f04-07` are "both in its closure". `f08-06` names `f01-06` and `f03-16`. `f05-11` loads `board/done/p6-f11-03…`, which is E and will not be in `done/` yet. This card may not change criteria (AC3), so the stale text stays. | Each of those sessions has to decide whether a clause about a suite that does not exist yet counts as met. A literal reviewer FAILs `f05-09` AC1 when running `f03-08`'s suite by hand, because it fails until C. A wasted round each time. |
| 5 | Medium | board/todo/p6-f08-01-download-link-tests.md:44 (AC4) | One criterion changed against this card's own AC3 ("no card's acceptance criteria change"). The change is recorded as a coordinator decision, owner-delegated (recommended option). The tested behaviour is unchanged (B 404, visitor 401 while a recent link serves, admin gets a link); only the source of the test setup changed. No failure scenario identified. | It goes to the owner's bulk review as a recorded exception to AC3. |
| 6 | Medium | board/todo/p6-f03-11-save-only-a-passing-book.md (modules `writer`); p6-f12-03-writer-keeps-the-book-language.md; plans/milestones.md:205 | `f03-11` (C) and `f12-03` (D) share `ebook-app/src/modules/writer`, and neither reaches the other. The pair is older than this card and outside its `modules:` on the `f12-03` side. milestones.md says that "3 writer pairs on `f03-11`" were ordered, but does not record this fourth one. | Once both are claimable, `claim.sh` exit 3 decides by race: D's `f12-03` can take `writer` before C's `f03-11`, which is the reverse of milestone order. |
| 7 | Low | plans/milestones.md:124, :132, :33-41 | §C Delivers still lists "`f04-02` to `-10`", but `f04-02` is B. B's path begins "A's `f02-17` →", but `f04-02` has no such edge, and chain 10 does not count it. The counts read 154 open with 53 side. The board at `f5ddee65` has 155 with 54, because `f02-17…m1` was seeded at `0b99cbe8`. | A reader looks for `f04-02` in C, or waits on `f02-17`, which is now done. |
| 8 | Low | board/review/p5-reorder-milestones-b-to-e.md (Pre-flight AC1 row) | The AC1 evidence cites commit `a2b3d843`. That is the pre-rebase twin of `a5af9b3d` and is on no branch. | Another clone cannot check out that evidence. |
| 9 | Low | board/review/p5-reorder-milestones-b-to-e.md front matter, handoff log (round 2 re-cut) | `modules:` was widened by seven entries during the fix step, without the release to `todo/` that claim-protocol §Module exclusivity describes. Round 1 named the re-cut. The goal and criteria did not change. None of the seven was in flight, and a card in `review/` holds its modules. No failure scenario identified. | — |

Status 2026-12-30 (`p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order` AC2, the class): finding 4's parts on
`f08-04`, `f08-05`, `f08-06` are fixed there (their "pass unchanged" clauses drop the C and E suites; `f08-05`'s Why
no longer claims `f05-11`, `f04-07`; criterion changes by coordinator decision). `f05-09` AC1 and `f05-11` AC5, :81
stay open: outside that card's `modules:`.

## p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order: gaps found

Author's rows, found while fixing; not review findings. For the coordinator. `.f2`'s rows add `languages`. Modules: `orders`, `library`, `app`, `languages`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| G2 | Medium | board/todo/p6-f03-15-library-being-made.md (Goal); p6-f02-15-failed-order-refund.md (AC2); p6-f08-06-my-library-list.md (AC3) | The drop of an ended order's unmade book moved to C's `f02-15`, and the refund itself is C's (`f02-15`, `f09-03`). In the running B app a failed order therefore shows in My Library twice: as the order, marked "refunded" with no file (`f08-06` AC3, whose test drops the book itself), and as its book, "being made" (`f03-15`), though no refund was made. | B's owner, ordering locally, sees a failed order listed as refunded and as being made at once, and nothing was refunded, until C. Accepted for B's local, one-user use (no money is taken in B); `milestones.md` §B says so. |
| G3 | Medium | architecture/module-map.md `orders` row ("built by `p6-f02-11` … read by `p6-f08-05` and `-06`"); board/todo/p6-f02-11-pay-accepts-order.md (handoff log 2026-12-29, `p6-f02-map-sync-2`) | Since B runs before C, B's `f08-05` builds `orders.listFor` (its Goal and AC4; plan row 6, Risk 13; `f08-05`'s and `f08-06`'s 2026-12-29 log lines are marked superseded) and `f02-11` reads it. The module map's `orders` row and `f02-11`'s log line still say `f02-11` builds it; neither is in the fix card's `modules:`. **For the architect:** update the map's `orders` row (built by `p6-f08-05`, read by `p6-f08-06` and `p6-f02-11`; `refunded-by-admin` added by `p6-f11-05`). | An `f08-05` implementer who goes by the map finds no `listFor` in B and stops, or `f02-11`'s session builds a second one; each reviewer should hold the card to plan row 6. |

Round 2 of the card (`board/*/p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order.md` §Review, 2026-12-30, fresh
`reviewer-plan`, PASS), word for word; numbered R2-n. For the next card that holds `f08-05`, `f08-06`, `plans/feature-08-library.md`
or `plans/feature-11-admin.md`. Modules: `library`, `orders`, `app`.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| R2-1 | Medium | board/todo/p6-f08-05-book-page.md:68; board/todo/p6-f08-06-my-library-list.md:68 | The fix moved known-issues-f11 §4 finding 4 (the `refunded-by-admin` mark on earlier screens) to `p6-f11-05` AC2, and feature-08 plan's accounting row (f11 §4 f4) now says so. But each B card's known-issues-f11 loading row still says "§4 finding 4 is AC4" (f08-05) and "§4 finding 4 is AC3" (f08-06). | An f08-05 implementer loads known-issues-f11 §4. The card's Files to load says the admin-refunded mark is its AC4, while AC4 and Out of scope say it is E's. The criteria win, so nothing in E gets built in B, but the card contradicts itself and the plan's accounting. Its code reviewer may also look for finding 4 under AC4. |
| R2-2 | Low | plans/feature-11-admin.md:35 (phase-table row 4, `p6-f11-05`) | The row's modules column has no `test/admin-refund-library.test.ts`, and its coverage column has no feature-08 AC6 / D7. The author's log says so, and the file is outside this card's `modules:`, but neither G3 nor any other known-issues row records it. | Someone reading feature-11's plan to size or re-order `f11-05` misses the book-page and My Library work now in its AC2, and the module it declares. |
| R2-3 | Low | the review card:116 (Pre-flight, AC2 evidence) | The Pre-flight row says "`grep -c refunded-by-admin` over B's todo cards' criteria: 0". I count 1: f08-05 AC4's pointer "`refunded-by-admin` comes with E's `p6-f11-05`". The round-2 log line (:224-225) states this correctly. | Someone who re-runs the stated check gets 1, not 0, and may think the fix was incomplete. |
| R2-4 | Low | plans/feature-08-library.md:219 (Risk 13) | Risk 13 still ends "(…, for the coordinator)", which reads as an open hand-off. It was resolved by moving the clause into `f11-05` AC2. | Someone may raise the `refunded-by-admin` hand-off again as open. |

`.f2-f08-07-needs-notifications` (2026-12-30) moved `f08-07`, `f08-02` B → C (`f08-07` after `f09-10`, before `f04-12`; `f02-09` after `f08-06`). F2-1, F2-2: author's rows, outside its `modules:` (`depends_on` is right, `claim.sh` unaffected); F2-3, F2-4: its round 1 Lows (PASS), word for word. Modules: `library`, `app`, `languages`.
| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| F2-1 | Low | plans/feature-01-accounts.md:82-83 (`m/languages`, `src/app`); plans/feature-05-book-types.md:72 (`m/languages`) | The map rows still list `f08-07` as B's and say C's chain starts "after B's `f08-07`". It is now B's `f08-06`, and `f08-07` is C's, after `f09-10`. | A replanner who trusts these rows writes `f02-09` → `f08-07` back. With `f08-07` → `f09-10` → … → `f02-09`, that is a cycle. |
| F2-2 | Low | board/todo/p6-f08-08-rules-across-versions.md:36; p6-f08-09-admin-downloads.md:36 | `f08-08`'s Why says `f08-07`'s closure holds `p6-f04-12`. That is false since the parent's round 2, and still false: `f04-12` follows `f08-07`. `f08-09`'s Why calls `f08-07` "the card before this one on `src/app`", but E's `f11-10` chain comes later. | An `f08-08` session looks for `f04-12`'s work, which is not built yet. Its needs (`f05-05`, `f03-11`, `f04-05`, `f04-07`, `f04-09`) are all in its closure (script, 2026-12-30). |
| F2-3 | Low | projects/ebook-generator/plans/milestones.md:289 | The known-issues accounting row for `known-issues-f08` still says the remake entries were dropped as "(B, E)". The remake is C's now. | A reader looking for where the remake's known issues go is sent to B or E instead of C. No claim is affected. |
| F2-4 | Low | projects/ebook-generator/plans/milestones.md:263-264 | The §Method snapshot still gives "B 19, C 43 … B 10". The glance table (:29-30) and the measure line (:214) now say B 17 / chain 9 and C 45. The snapshot is dated, so it is not false, but the stale numbers sit next to the new ones. | Someone reporting progress from §Method gives B's chain as 10 cards. |
