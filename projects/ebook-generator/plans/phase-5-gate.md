# Phase 5 gate packet: plans passed, no overlapping or vague cards, owner bulk review

> Card `p5-11-planning-gate`, written 2026-12-29 by the orchestrator (session s-Prashants-MacBook-Pro-a20c58c3).
> KICKOFF §7: the Phase 5 gate is **"No overlapping/vague tasks"**. It needs no owner sign-off; the reviewer's verdict on
> this card and the checks below are its evidence (`factory/agents/orchestrator.md` §Gates). The owner answers only §1,
> the bulk review promised under autopilot (HANDOFF §Decisions 2026-12-22, 2026-12-28). Checks were run at `f10b11e1`
> (this card's claim) and again at `f6747e0f`, before release: same results. Paths are under `projects/ebook-generator/` unless they start with
> `factory/` or `/private/tmp/`.

## INDEX
1. [Owner bulk review](#1-owner-bulk-review) — read first: for the owner, one answer at the end
2. [Gate result](#2-gate-result) — the four checks in one table, and the one open hit
3. [No overlapping tasks](#3-no-overlapping-tasks) — AC2: exclusivity and suite-walk, commands and output
4. [No vague tasks](#4-no-vague-tasks) — AC3: the field check over 103 `p6-` cards, and the one card fixed
5. [What Phase 6 starts with](#5-what-phase-6-starts-with) — AC5: first card, guards, follow-ups to seed
6. [Phase 5 cards and plans](#6-phase-5-cards-and-plans) — AC1: every card's verdict and commit, every plan's size

## 1. Owner bulk review

Every item below was decided for you under autopilot, or needs you before launch.
The answer marked **Taken** is already in the plans. Nothing here stops Phase 6.
Figures are copied from the source named; none is new.

### Money

1. **Case and picture books lose money at every listed picture price.**
   Break-even is ₹0.10-0.48 a picture, below the cheapest price listed.
   **Taken:** build them, but keep them off sale (`p6-f05-11`) until you pick their price, page range or picture count.
   Source: `specs/SIGN-OFF.md` §6 (f05 D10); `architecture/cost-model.md` §10 row 6.
2. **Pictures in a Course book:** m = max(T, 1 + chapters), with a chapter cap K.
   Basic T 5, K 7; Premium T 10, K 45 (admin data).
   **Taken:** this rule (option (e)).
   Source: `specs/SIGN-OFF.md` §6 (f03 D7); `architecture/cost-model.md` §10 row 1.
3. **Picture-price ceiling for a Course book: ₹0.73 a picture hosted.**
   The image AI chosen later (`p4-09`) must cost no more. Above it, the admin lowers K and T, or the price changes.
   **Taken:** as written.
   Source: `architecture/cost-model.md` §10 row 4; `board/todo/p4-09-image-consistency.md`.
4. **At the dearest listed picture price, both tiers lose money on their worst-case Course book.**
   Hindi: Basic ₹53.82 against ₹23; Premium ₹292.36 against ₹122.
   **Taken:** accept; item 3's ceiling is the guard.
   Source: `architecture/cost-model.md` §10 row 2; `specs/SIGN-OFF.md` §6 (f03 Risk 18).
5. **Hindi Basic text costs more than the ₹10 target:** ₹16.14 at peak (feature-12 AC28 not met at peak).
   **Taken:** G3 — rerun ADR 0004's B1-B4 (≈ $0.25) before changing the target or the model.
   Source: `architecture/cost-model.md` §10 row 8; `plans/feature-12-languages.md` Risk 15.
6. **Basic text budget at 8 pictures is ₹4.24** (not ₹6.21). An English Basic course is then ₹10.17 at peak.
   **Taken:** as item 5.
   Source: `architecture/cost-model.md` §10 row 3.
7. **A passed-on download link.** Anyone holding it may open it for 15 minutes.
   500 opens of a 140 MB book ≈ ₹2,050, against ₹122. File sizes were measured with placeholder pictures, which understate them.
   **Taken** (coordinator's; the source names none): accept for the core, which runs on this Mac with no download cost;
   decide a limit on opens per link with hosting (`p4-07`), before launch.
   Source: `architecture/cost-model.md` §10 rows 10-11; `specs/features/known-issues-f08.md` §p5-06 round 1, findings 6-7.
8. **Readability calibration run:** ≈ ₹116-464 (`UNVERIFIED`), against a DeepSeek balance of $0.43 (≈ ₹40).
   **Taken:** build and test it on fakes; the paid run is yours before launch; the AI judge alone until then.
   Source: `architecture/cost-model.md` §10 row 12; `plans/feature-04-validator.md` Risk 5.
9. **Cheap runs waiting for your spend:** ADR 0004 B1-B4 (≈ $0.25); two Premium Hindi books (≈ $0.5-0.6).
   **Taken:** run them when you allow spend; no Phase 6 card waits for them.
   Source: `board/HANDOFF.md` §Next action ("Owner, not blocking").

### Quality

10. **Free page-fit runs:** `fit_bias.py` at 0.35, 0.50 and 0.75 (about 17 minutes each, no paid call), before `p6-f05-09`.
    **Taken:** the coordinator runs them before 09.
    Source: `plans/feature-05-book-types.md` Risk 2.
11. **Hindi native reader.** A Phase 7 checklist step: reads every Hindi word, email and core screen,
    the six disclaimer wordings and the Hindi sample books; fixes first, then signs off.
    **Taken:** as written (your answer of 2026-12-23: Hindi before the core launch).
    Source: `plans/feature-12-languages.md` Risk 14; `board/HANDOFF.md` §Decisions 2026-12-23.
12. **Production fonts and their licences:** a pre-launch item, like hosting. The themes use this Mac's fonts until then.
    **Taken:** option (a).
    Source: `specs/SIGN-OFF.md` §6 (f12 Risk 13).
13. **The mixed-language rule narrows your answer 3.** In a Hindi book these pass: whole English sentences in list items,
    headings, options and captions; sentences of under 3 counting words; an unfinished tail.
    **Taken:** the structural rule, N = 3.
    Source: `specs/SIGN-OFF.md` §6 (f12 Risk 21).
14. **Making and showing a book** (f03 D1-D6, f04 D6-D10, f05 D11-D12): ready or ended shows within 10 s;
    a retry shows the stages again; one decider at the 24-hour mark; one correct quiz option; a page that differs from
    its template fails the attempt; continuation pages are text only; text in ink is black.
    **Taken:** as written in each row.
    Source: `specs/SIGN-OFF.md` §6, rows f03, f04, f05.
15. **Library and languages** (f08 D6-D7 and Risks 1-5, 10; f12 Risks 1-8, 10): a link's 15 minutes bound its opening;
    an admin-refunded book stays listed, marked "refunded"; a visitor's language is kept a year;
    Hindi and Marathi in one book are out of scope.
    **Taken:** as written in each row.
    Source: `specs/SIGN-OFF.md` §6, rows f08, f12.
16. **Payments and refunds** (f02 D3; f09 D1, Risks 2-5, 8; f11 Risks 1-4): the core runs on the fake provider,
    Razorpay test mode comes later; a pending payment ends by the provider's answer; every captured payment gets a receipt;
    an admin refund is decided under the order's lock, and refused past the provider's age limit or on the admin's own book.
    **Taken:** as written in each row.
    Source: `specs/SIGN-OFF.md` §6, rows f02, f09, f11.

### Legal and wording

17. **Six disclaimer wordings**, each in every offered language: you approve them on the Phase 7 checklist;
    a test checks that they exist.
    **Taken:** option (a).
    Source: `specs/SIGN-OFF.md` §6 (f12 Risk 9); `plans/feature-12-languages.md` Risk 9.
18. **Printer question (G7).** You accepted it as written on 2026-12-29, to send yourself. No record shows it sent.
    Until answered, print files follow ADR 0003 (CMYK, black-only text, no ICC).
    **Taken:** you send it when ready; nothing in the core waits for it.
    Source: `board/HANDOFF.md` §Decisions 2026-12-29 (G7); `prototypes/print-files/README.md` §The question for the print services.
19. **Personal data at sign-in and erasure** (f01 D4, Risks 16-17; the p5-10 row): a new account takes the sign-up
    screen's language; "send a new link" never puts the address in a web address; a link's address is blanked after
    24 hours; on erasure a kept payment keeps its tier and loses its topic.
    **Taken:** as written in each row.
    Source: `specs/SIGN-OFF.md` §6, rows f01 and p5-10.
20. **Terms page wording** is yours before launch (not delegated).
    **Taken:** listed for the Phase 7 checklist.
    Source: `specs/SIGN-OFF.md` §6 (f08 Risk 10 row: "the terms page is the owner's before launch").

### Process

21. **Review depth.** 18 cards that write payment or refund code are reviewed by Opus 5.5 at `xhigh`.
    6 cards whose titles name money but write none (3 end-to-end walks, 3 read-only views) stay at `high`, as planned.
    **Taken:** as planned.
    Source: §4 below; `board/HANDOFF.md` §Decisions 2026-12-28 (review depth by risk).
22. **One card names three test groups that may not exist yet when it runs.** `p6-f05-11` AC5 lists the groups of
    `p6-f04-13`, `p6-f09-11` and `p6-f11-10`, which it does not wait for.
    **Taken** (coordinator's): before `p6-f05-11` is claimed, its AC5 is reworded to "each of these in `done/` when this
    card is claimed". The three are written later, on top of the off-sale rule, and order Course books only.
    The other fix, making `p6-f05-11` wait for all three, holds back 20 cards, the PDF download among them.
    Source: §3 below; `board/done/p5-10-pre-build-coordinator-edits.md` §Review, round 1 finding 5.

**Your answer: "Accept all", or change items by number.**

## 2. Gate result

| Check | Command (§3, §4) | Result at release |
|---|---|---|
| Exclusivity over every open card, parent and child paths shared | `excl.py` | 129 open, 103 `p6-`: **0 pairs with a `p6-` card**, 0 cycles, 0 missing dependencies; 7 factory pairs, harmless (§3) |
| Suite-walk closure | `walk.py` (+ `walk_selftest.py`, 9 cases pass) | 261 references, 67 walks: **3 walk hits, all in `p6-f05-11` AC5** (pre-existing, not fixed here: §3); 0 references to no card |
| Every `p6-` card's fields | `fields.py` | 103 cards, 512 criteria, 1,224 Files to load paths: **0 failing** after one wording fix (`p6-f05-08`, §4) |
| Payment, refund, deletion review depth | `fields.py` | 18 found, **18 at `xhigh`**; 6 excused with their reason (§4) |

**Open:** the 3 walk hits of `p6-f05-11` AC5. Both fixes change something this card may not change: a criterion's
words, or the f05 plan's order (`plans/feature-05-book-types.md` row 11 depends on `f04-12` only). They are owner item
22, with the fix taken, and a follow-up in §5. Nothing can claim `p6-f05-11` before `p6-f04-12` is done.

## 3. No overlapping tasks

Scripts: `/private/tmp/claude-501/s/911132847170/scratchpad/p511/` (`board.py` is the shared reader; `python3 -I`, standard library only). Run from the
checkout root. They read the board's frontmatter only: `modules` and `depends_on`, inline or one `- x` per line.

**Check 1, exclusivity.** `python3 -I /private/tmp/claude-501/s/911132847170/scratchpad/p511/excl.py projects/ebook-generator/board`
(exit 0). Two open cards clash when one's module equals, contains or sits inside the other's, and neither is in the
other's `depends_on` closure (closures run through done cards too).

```
open cards: 129  p6 cards: 103
missing deps: 0
cards in a cycle: 0
unordered pairs sharing a module: 7  involving a p6 card: 0
```

The 7 pairs predate this card; none touches `ebook-app`, a plan or this packet. Each is harmless because `claim.sh`
refuses (exit 3, `HELD`) a card whose module a card in flight holds, so a pair cannot run at once; and they are
factory cards, no `p6-` card depends on any of them.

| Pair | Shared | Note |
|---|---|---|
| `p0f-53` · `p0f-56.m1` | `factory/scripts/tests/board-scripts.sh` | both todo |
| `p0f-53` · `p0f-57.m1` | same | both todo |
| `p0f-56.m1` · `p0f-57.m1` | same | both todo |
| `p0f-54.m1` · `p0f-55.m1` | `factory/standards/review-loop.md`; `factory/agents` ~ `factory/agents/reviewer-spec.md` | both todo |
| `p0f-54.m1` · `p0f-56.m1` | `factory/scripts/release.sh` | both todo |
| `p0f-54.m1` · `p0f-61` | `factory/scripts/split.sh` | `p0f-61` in progress (round 1 FAIL, being fixed): `p0f-54.m1` is held until it closes |
| `p0f-57.m1` · `p0f-61` | `factory/scripts/lib.sh` | same |

**Check 2, suite-walk closure.** `python3 -I /private/tmp/claude-501/s/911132847170/scratchpad/p511/walk.py projects/ebook-generator/board`
(exit 1: the hits below). A *walk* is a criterion that makes the card run another card's tests: `` `X`'s suite / tests /
group``, `` `X` AC2's tests``, "the tests `X` and `Y` wrote", "every earlier group (`X`, `-04`, …)", "01's group". Every card
a walk names must be in the card's closure, or done. The reader takes full ids (`p6-f12-03-…`), short ids (`f12-03`),
continuation lists (`` `f02-03`, `-04` and `-13` ``), ranges (`` `f04-04` to `-10` ``, `f04-04 to f04-10`, `f04-04…-10`,
`f11-09..11`, `–`), two-digit features (f10, f11, f12) and same-feature `card 04`. `walk_selftest.py` checks 9 such
strings and both context kinds (exit 0).

```
open p6 cards walked: 103  id references read: 261  of them walks: 67
references to no card: 0
WALK VIOLATIONS (walked card not upstream): 3
  VIOLATION p6-f05-11-case-and-picture-off-sale -> p6-f09-11-pay-and-refund-e2e
  VIOLATION p6-f05-11-case-and-picture-off-sale -> p6-f11-10-admin-e2e
  VIOLATION p6-f05-11-case-and-picture-off-sale -> p6-f04-13-validator-e2e
not walks, outside the closure, mention: 21
not walks, outside the closure, test-first: 20
```

- **The 3 hits** are `p6-f05-11` AC5 ("every earlier group (… `p6-f09-01`, `-02`, `-11`, `p6-f11-02`, `-10`, `p6-f04-03`,
  `-13`) … passes unchanged"). Found by `p5-10`'s round-1 review (finding 5, Medium) and listed in HANDOFF §Known gaps;
  `p5-10` neither caused nor widened it. Not fixed: see §2 and owner item 22.
- **20 test-first references** are a test card naming the cards whose criteria it writes failing tests for
  ("the criteria of `p6-f02-06` and `p6-f02-09`", "the suite run before `p6-f08-07`", "card 05's criteria"). They run
  forward by design.
- **21 mentions** name a later card as the one that does something, never a test this card runs: e.g. "exported for
  `p6-f01-06` to register", "the list screen is `p6-f03-14`'s", "proved by `p6-f12-04` AC2-AC3, not here". All 21 were
  read in context (`walk.py -v` lists them).

## 4. No vague tasks

`python3 -I /private/tmp/claude-501/s/911132847170/scratchpad/p511/fields.py .` (exit 0). Per open `p6-` card:

| Key | Check |
|---|---|
| F | every field of `factory/templates/task-card.md` (id, title, phase, agent, status, modules, depends_on, repo, claimed_by, claimed_at, branch, created) plus `reviewer`; every section (Goal, Acceptance criteria, Files to load, Out of scope, Pre-flight, Review, Handoff log); `id` = file name |
| A | 1 to 5 criteria `- [ ] ACn —`, each with a Given and a then |
| M | every module is `ebook-app/src/modules/<name>` for one of the 28 names in `architecture/module-map.md` §Modules, or `ebook-app/src/app` (`app`); or the plans' declared keys `ebook-app/package.json` and `ebook-app/tests/<suite>` (`plans/feature-02-order.md` §Module keys) |
| L | every Files to load path exists and is a file; a `board/done/p6-….md` path counts only if that card is upstream (it is in `done/` by the time this card can be claimed) |
| D | every `depends_on` id is a card on the board |
| R | the Review names the reviewer's model and effort; a card that writes payment, refund or deletion code (the `billing` module, or pay, payment, refund, delete or capture in its title) is at `xhigh` |

```
map modules: 28  open p6 cards checked: 103
plan-convention module keys used: 25 (package.json and tests/<suite>)
criteria read: 512  Files to load paths checked: 1224
criteria with Given/then but no "when": 210
payment/refund/deletion cards found: 18  at xhigh: 18
Files to load paths in board/done/ for an upstream card (exist at claim time): 11 in 6 cards
titled pay/refund/deletion but not money-moving code (stay at their planned effort): 6
cards failing a check: 0
```

- **Fixed: `p6-f05-08-type-attempt-tests`.** Before the fix it failed A: AC1 had no then, AC2-AC4 neither Given nor
  then ("Tests assert…", "Tests run…", "Fixtures include…"). The coordinator edit only frames them: AC1 gains "when the
  suite runs, then its"; AC2 and AC3 open "Given the suite, when it runs, then its"; AC4 "Given the suite, when its
  fixtures are read, then they". Every assertion, number and reference is unchanged; logged in the card's handoff log.
- **"when".** 210 criteria read "Given X, then Y", the action being the Given itself ("Given user B, then `404`"). The
  check requires the Given and the then; the nine plans' reviews passed this form.
- **The 6 excused from `xhigh`** keep the effort their plans chose: `p6-f03-16`, `p6-f09-11`, `p6-f11-10` are
  end-to-end walks that ship no product code (`p6-f09-11`'s Review says so); `p6-f08-06`, `p6-f11-04`, `p6-f11-08` are
  read-only views (`billing.payment` is a read). HANDOFF §Decisions 2026-12-28 puts `xhigh` on payment, refund and
  deletion **code**. Owner item 21.
- No deletion card is in the core slice (account closure is not in it: `architecture/module-map.md` §Core-first slice).

## 5. What Phase 6 starts with

1. **`p6-f02-01-order-form` is the first claimable card**, and today the only one: its one dependency, `p5-10`, is done.
   Every one of the 103 `p6-` cards reaches `p5-10` through its closure.
2. **`p0f-61-claim-respects-open-chains` must pass before any build card splits** (in progress after its round 1 FAIL, `27ddc70b`). Until it does,
   open split-code chains are guarded by hand (HANDOFF §Decisions 2026-12-29). Then `p0f-26…f1`, `…f2` (todo).
3. **Before Phase 6 code** (HANDOFF §Next action): `p0f-26` (a split code card never merges with a known defect) and
   `p0f-57` (`board-scripts.sh` fails from the fold).
4. **Follow-ups still to seed** (HANDOFF §Known gaps, from `p5-10`):
   - f05 admin per-type on-sale switch card, and the f02 off-sale criterion (f05 R9);
   - f02 R7 preset-style criterion; feature 06 planning card (f03 R13);
   - Razorpay switch-in (f09 R2); credits and plan planning cards (f09 R11); later f11 cards (f11 R11);
   - `p6-f05-11` AC5 groups outside its closure (owner item 22: reword before it is claimed);
   - production fonts and licences (f04 R4, f12 R13); the Hindi reader step on the Phase 7 checklist (f12 R14);
   - three free `fit_bias.py` runs before `p6-f05-09` (f05 R2);
   - one spec-writer card for the spec edits with no carrier (SPEC F1/F2/F5/N2/N4/N5, GLOSSARY, ANSWERS,
     feature-01/-03/-06/-09/-11 rows in `p5-10`'s Pre-flight).

## 6. Phase 5 cards and plans

Each card's verdict is in its `## Review` (`board/done/<id>.md`); the commit is the one that moved it to `done/`
(`git log --grep 'release(<id>): -> done'`). A round-2 FAIL closes the card by splitting (`review-loop.md#the-split`).

| Card | Closed | Commit |
|---|---|---|
| `p5-01-plan-f02-order` | R1 FAIL, R2 PASS | `a87e3957` |
| `p5-02-plan-f03-generation` | R1 FAIL, R2 FAIL: split into 2 | `838d7fd8` |
| `….f1-image-count-per-chapter` | R1 FAIL, R2 PASS | `e81ad30b` |
| `….f2-fence-decides-outcome` | R1 FAIL, R2 PASS | `4b26ad3d` |
| `p5-03-plan-f04-validator` | R1 FAIL, R2 FAIL: split into 2 | `d03a7098` |
| `….f1-suite-walk-upstream-only` | R1 PASS | `1f794477` |
| `….f2-never-shown-not-pictographic` | R1 FAIL, R2 PASS | `389c4adb` |
| `p5-04-plan-f05-book-types` | R1 FAIL, R2 FAIL: split into 1 | `71e5c2ee` |
| `….f1-off-sale-card-payment-depth` | R1 PASS | `7c2dfdb1` |
| `p5-05-plan-f09-payments` | R1 FAIL, R2 PASS | `29a30412` |
| `p5-06-plan-f08-library` | R1 PASS | `bf2c55d0` |
| `p5-07-plan-f01-accounts` | R1 FAIL, R2 FAIL: split into 2 | `d9a75d45` |
| `….f1-resend-not-counted-yet` | R1 FAIL, R2 PASS | `c3b69db4` |
| `….f2-link-reason-after-24h` | R1 PASS | `c71bd48b` |
| `p5-08-plan-f12-languages` | R1 FAIL, R2 PASS | `572c745b` (card text edited after, `2e9363dc`) |
| `p5-09-plan-f11-admin` | R1 PASS | `b9361696` |
| `p5-10-pre-build-coordinator-edits` | R1 FAIL, R2 PASS | `13d9d193` |

17 cards: 10 planning or coordinator cards and 7 fix cards; every fix card passed, none split again.

| Plan | Lines | `p6-` cards | Planning card |
|---|---|---|---|
| `plans/feature-02-order.md` | 178 | 15 (`p6-f02-01`…`-15`) | `p5-01` |
| `plans/feature-03-generation.md` | 227 | 16 | `p5-02` |
| `plans/feature-04-validator.md` | 195 | 13 | `p5-03` |
| `plans/feature-05-book-types.md` | 226 | 11 | `p5-04` |
| `plans/feature-09-payments.md` | 193 | 11 | `p5-05` |
| `plans/feature-08-library.md` | 226 | 11 | `p5-06` |
| `plans/feature-01-accounts.md` | 203 | 7 | `p5-07` |
| `plans/feature-12-languages.md` | 204 | 9 | `p5-08` |
| `plans/feature-11-admin.md` | 208 | 10 | `p5-09` |

**Total: 103 `p6-` cards, all in `board/todo/`.** Counted with
`find projects/ebook-generator/board -name 'p6-fNN-*.md' | wc -l` per feature; lines with `wc -l`. `p5-10` cut no
cards: it applied the plans' module-map, spec and SIGN-OFF edits and gated every first build card on itself.
