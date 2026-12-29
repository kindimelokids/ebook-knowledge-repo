# Phase 5 gate packet: plans passed, no overlapping or vague cards, owner bulk review

> Card `p5-11-planning-gate`, written 2026-12-29 by the orchestrator (session s-Prashants-MacBook-Pro-a20c58c3); round 1
> FAIL (Highs 1-4) fixed the same day. KICKOFF §7: the Phase 5 gate is **"No overlapping/vague tasks"**. It needs no owner
> sign-off; the reviewer's verdict on this card and the checks below are its evidence (`factory/agents/orchestrator.md`
> §Gates). The owner answers only §1, the bulk review promised under autopilot (HANDOFF §Decisions 2026-12-22,
> 2026-12-28). Checks re-run after the round 1 fixes, at `25a0d5c5` plus this card's edits. Paths are under
> `projects/ebook-generator/` unless they start with `factory/` or `/private/tmp/`.

## INDEX
1. [Owner bulk review](#1-owner-bulk-review) — read first: for the owner, one answer at the end
2. [Gate result](#2-gate-result) — the four checks in one table
3. [No overlapping tasks](#3-no-overlapping-tasks) — AC2: exclusivity and suite walk, commands and output
4. [No vague tasks](#4-no-vague-tasks) — AC3: the field check over 103 `p6-` cards, and the cards fixed
5. [What Phase 6 starts with](#5-what-phase-6-starts-with) — AC5: first card, guards, follow-ups to seed
6. [Phase 5 cards and plans](#6-phase-5-cards-and-plans) — AC1: every card's verdict and commit, every plan's size

## 1. Owner bulk review

Every item below was decided for you under autopilot, or needs you before launch.
The answer marked **Taken** is already in the plans. Nothing here stops Phase 6.
Figures are copied from the source named; none is new.

### Money

1. **Case and picture books lose money at every listed picture price** (break-even ₹0.10-0.48 a picture).
   **Taken:** build them, keep them off sale (`p6-f05-11`) until you pick their price, page range or picture count.
   Source: `specs/SIGN-OFF.md` §6 (f05 D10); `architecture/cost-model.md` §10 row 6.
2. **Pictures in a Course book:** m = max(T, 1 + chapters), chapters capped at K. Basic T 5, K 7; Premium T 10, K 45.
   **Taken:** this rule (option (e)). Source: `specs/SIGN-OFF.md` §6 (f03 D7); `architecture/cost-model.md` §10 row 1.
3. **Picture-price ceiling for a Course book: ₹0.73 a picture hosted.** The image AI chosen later (`p4-09`) must cost no
   more; above it the admin lowers K and T, or the price changes. **Taken:** as written.
   Source: `architecture/cost-model.md` §10 row 4; `board/todo/p4-09-image-consistency.md`.
4. **At the dearest listed picture price, both tiers lose money on their worst-case Course book.**
   Hindi: Basic ₹53.82 against ₹23; Premium ₹292.36 against ₹122. **Taken:** accept; item 3's ceiling is the guard.
   Source: `architecture/cost-model.md` §10 row 2; `specs/SIGN-OFF.md` §6 (f03 Risk 18).
5. **Hindi Basic text costs ₹16.14 at peak, over the ₹10 target** (feature-12 AC28 not met at peak).
   **Taken:** G3 — rerun ADR 0004's B1-B4 (≈ $0.25) before changing the target or the model.
   Source: `architecture/cost-model.md` §10 row 8; `plans/feature-12-languages.md` Risk 15.
6. **Basic text budget at 8 pictures is ₹4.24** (not ₹6.21); an English Basic course is then ₹10.17 at peak.
   **Taken:** as item 5. Source: `architecture/cost-model.md` §10 row 3.
7. **A passed-on download link** can be opened by anyone for 15 minutes: 500 opens of a 140 MB book ≈ ₹2,050, against
   ₹122. Sizes were measured with placeholder pictures, which understate them. **Taken** (coordinator's; the source names
   none): accept for the core, which runs on this Mac with no download cost; decide a limit on opens per link with
   hosting (`p4-07`), before launch. Source: `architecture/cost-model.md` §10 rows 10-11; `specs/features/known-issues-f08.md` §p5-06 round 1, findings 6-7.
8. **Readability calibration run:** ≈ ₹116-464 (`UNVERIFIED`), against a DeepSeek balance of $0.43 (≈ ₹40).
   **Taken:** built and tested on fakes; the paid run is yours before launch; the AI judge alone until then.
   Source: `architecture/cost-model.md` §10 row 12; `plans/feature-04-validator.md` Risk 5.
9. **Cheap runs waiting for your spend:** ADR 0004 B1-B4 (≈ $0.25); two Premium Hindi books (≈ $0.5-0.6).
   **Taken:** run when you allow spend; no Phase 6 card waits. Source: `board/HANDOFF.md` §Next action ("Owner, not blocking").
10. **The Standard tier is not for sale until the admin sets its maximum pages and price**; no number is invented for it.
    **Taken:** option (a). Source: `plans/feature-02-order.md` Risk 2.

### Quality

11. **Free page-fit runs:** `fit_bias.py` at 0.35, 0.50, 0.75 (about 17 minutes each, no paid call), before `p6-f05-09`.
    **Taken:** the coordinator runs them before 09. Source: `plans/feature-05-book-types.md` Risk 2.
12. **Hindi native reader**, a Phase 7 checklist step: reads every Hindi word, email and core screen, the six disclaimer
    wordings and the Hindi sample books; fixes first, then signs off. **Taken:** as written (your answer of 2026-12-23).
    Source: `plans/feature-12-languages.md` Risk 14; `board/HANDOFF.md` §Decisions 2026-12-23.
13. **Production fonts and their licences:** a pre-launch item, like hosting; this Mac's fonts until then.
    **Taken:** option (a). Source: `specs/SIGN-OFF.md` §6 (f12 Risk 13).
14. **The mixed-language rule narrows your answer 3.** In a Hindi book these pass: whole English sentences in list items,
    headings, options and captions; sentences of under 3 counting words; an unfinished tail.
    **Taken:** the structural rule, N = 3. Source: `specs/SIGN-OFF.md` §6 (f12 Risk 21).
15. **Which characters a book may show:** any character a theme font draws passes; invisible joiners pass; anything else
    fails, naming it. Emoji fail (the themes have no colour emoji font). **Taken:** option (e).
    Source: `plans/feature-04-validator.md` Risk 4.
16. **Other book types:** K caps the chapters of course, how-to and case books, never cases or picture-book pages; pages are
    fitted first, then the pictures made, so their count is fixed. **Taken:** option (a) each.
    Source: `plans/feature-05-book-types.md` Risks 5, 6.
17. **Digits and first language:** a page count typed in Hindi digits is read and shown back in 0-9; a visitor gets the first
    browser language the app offers, else English. **Taken:** recommended, each. Source: `plans/feature-02-order.md` Risk 14.
18. **Making and showing a book** (f03 D1-D6, f04 D6-D10, f05 D11-D12): ready or ended shows within 10 s; a retry shows
    the stages again; one decider at the 24-hour mark; one correct quiz option; a page that differs from its template
    fails the attempt; continuation pages are text only; text in ink is black. **Taken:** as written in each row.
    Source: `specs/SIGN-OFF.md` §6, rows f03, f04, f05.
19. **Library and languages** (f08 D6-D7, Risks 1-5, 10; f12 Risks 1-8, 10): a link's 15 minutes bound its opening; an
    admin-refunded book stays listed, marked "refunded"; a visitor's language is kept a year; Hindi and Marathi in one
    book are out of scope. **Taken:** as written in each row. Source: `specs/SIGN-OFF.md` §6, rows f08, f12.
20. **Payments and refunds** (f02 D3; f09 D1, Risks 2-5, 8; f11 Risks 1-4): the fake provider in the core, Razorpay test
    mode later; a pending payment ends by the provider's answer; every captured payment gets a receipt; an admin refund
    is decided under the order's lock, refused past the provider's age limit or on the admin's own book.
    **Taken:** as written in each row. Source: `specs/SIGN-OFF.md` §6, rows f02, f09, f11.

### Legal and wording

21. **Six disclaimer wordings**, each in every offered language: you approve them on the Phase 7 checklist; a test checks
    that they exist. **Taken:** option (a). Source: `specs/SIGN-OFF.md` §6 (f12 Risk 9).
22. **Printer question (G7).** You accepted it on 2026-12-29, to send yourself; no record shows it sent. Until answered,
    print files follow ADR 0003 (CMYK, black-only text, no ICC). **Taken:** you send it when ready; nothing waits.
    Source: `board/HANDOFF.md` §Decisions 2026-12-29 (G7); `prototypes/print-files/README.md` §The question for the print services.
23. **Personal data at sign-in and erasure** (f01 D4, Risks 16-17; the p5-10 row): a new account takes the sign-up screen's
    language; "send a new link" never puts the address in a web address; a link's address is blanked after 24 hours; on
    erasure a kept payment keeps its tier and loses its topic. **Taken:** as written. Source: `specs/SIGN-OFF.md` §6, rows f01, p5-10.
24. **Terms page wording** is yours before launch (not delegated). **Taken:** listed for the Phase 7 checklist.
    Source: `specs/SIGN-OFF.md` §6 (f08 Risk 10 row).
25. **Who is admin:** the account whose verified address equals a configured owner address, checked each time; no other
    way to become admin. **Taken:** option (a). Source: `plans/feature-01-accounts.md` Risk 4.
26. **A sign-in link request never reveals whether an account exists:** a known and a new address get the same "check
    your email". **Taken:** option (a). Source: `plans/feature-01-accounts.md` Risk 5.

### Process

27. **Review depth.** 18 cards that write payment or refund code are reviewed by Opus 5.5 at `xhigh`. 6 cards whose titles
    name money but write none (3 end-to-end walks, 3 read-only views) stay at `high`, as planned. **Taken:** as planned.
    Source: §4 below; `board/HANDOFF.md` §Decisions 2026-12-28 (review depth by risk).
28. **`p6-f05-11` now re-runs only the test groups of cards it waits for.** Its AC5 also named the groups of `p6-f04-13`,
    `p6-f09-11` and `p6-f11-10`, which it does not wait for: each may run before, with or after it, so their tests may not
    exist when it ends. AC5 now lists the nine groups in its own dependency chain. **Taken:** owner-delegated 2026-12-29:
    recommended option, applied. Weighed: make it wait for all three, which holds back 20 cards, the PDF download among them.
    Source: `board/todo/p6-f05-11-case-and-picture-off-sale.md` AC5 and handoff log; §3.
29. **A split code card's chain never merges until its last card passes**, even at the depth limit. The cost, as recorded:
    after an accepted limitation, the scope that passed stays off main until the `risk-` card passes, "however long that
    takes". **Taken:** owner-delegated 2026-12-29: recommended option. Source: `board/HANDOFF.md` §Decisions 2026-12-29 (first chain row).
30. **A chain runs as one line:** each chain card starts from the chain card that closed last; the last to pass merges the
    whole chain alone. **Taken:** owner-delegated 2026-12-29: recommended option. Source: same, second chain row.
31. **An open chain was guarded by hand until `claim.sh` refused its cards** (`p0f-61`, done 2026-12-29). **Taken:**
    owner-delegated 2026-12-29: recommended option. Source: same, third chain row; `factory/standards/split-code-cards.md`.
32. **Local stand-ins for Google sign-in and the bot check**; the real ones are switched in later by a setting (Google needs
    your Google Cloud account then); start-up refuses the stand-ins outside local mode. **Taken:** option (a) each.
    Source: `plans/feature-01-accounts.md` Risks 2, 7.
33. **How the plans ordered the work** (f01 Risks 1, 3, 6; f02 Risks 1, 4; f03 Risks 4, 5, 10; f04 Risks 1, 3, 12, 13; f05
    Risk 3; f09 Risk 9): orders were built on a stand-in user until sign-in exists; the generation plan builds Course books,
    feature 05 the other types; payment cards follow sign-in; which card draws the disclaimer page. Nothing you would see
    changes. **Taken:** as planned. Source: those plans' §Risks and open questions.

**Your answer: "Accept all", or change items by number.**

## 2. Gate result

| Check | Command (§3, §4) | Result |
|---|---|---|
| Exclusivity, every open card, parent and child paths shared | `excl.py` | 129 open, 103 `p6-`: **0 pairs with a `p6-` card**, 0 cycles, 0 missing dependencies, 0 cards with `modules: []`; 33 factory pairs, each held by `claim.sh` (§3) |
| Suite-walk closure | `walk.py` (+ `walk_selftest.py`, 8 strings and 2 kinds) | 258 references, 65 walks: **0 violations**; 0 references to no card |
| Every `p6-` card's fields | `fields.py` | 103 cards, 512 criteria, 1,435 rows, 1,463 paths judged at claim time: **0 failing** |
| Review depth | `fields.py` | 18 payment or refund code cards, **18 at `xhigh`**; 6 excused with their reason (§4) |
| Delegated choices reach the owner | `delegated.py` | 59 plan rows owner-delegated; the 24 SIGN-OFF §6 lacks are §1 items 8, 10, 15-17, 25-26, 32-33 |

## 3. No overlapping tasks

Scripts: `/private/tmp/claude-501/s/911132847170/scratchpad/p511/` (`board.py` is the shared reader; `python3 -I`, standard
library only). Run from the checkout root; they read `modules` and `depends_on`, inline or one `- x` per line.

**Check 1, exclusivity.** `python3 -I …/p511/excl.py projects/ebook-generator/board` (exit 0). Two open cards clash when one's
module equals, contains or sits inside the other's and neither is in the other's `depends_on` closure.

```
open cards: 129  p6 cards: 103
missing deps: 0
cards in a cycle: 0
unordered pairs sharing a module: 33  involving a p6 card: 0
pairs sharing only a parent/child path (claim.sh, which compares exact strings, would not hold them): 0
open cards with modules: [] : 0
```

Round 1 fix (High 4): 8 open factory cards had `modules: []` though they edit files. Each now names them, and three pairs are
ordered: `p0f-26….f2` depends on `….f1`, `p0f-51` on `p0f-48`, `p0f-46` on `p0f-61` (coordinator edits, in each card's
handoff log; `p0f-26….m1`, `p0f-49`, `p0f-50` got modules too). The 33 pairs left are all factory cards (`p0f-61` closed during the fix, taking 2 with it). Each pair shares at
least one module string exactly, so `claim.sh` refuses the second while the first is in flight (exit 3, `HELD`): they run
one after the other, each starting from the other's merged text. No `p6-` card depends on any of them.

| Shared file | Cards in unordered pairs on it |
|---|---|
| `factory/standards/split-code-cards.md` | `p0f-26.f1`, `.f2`, `.m1` (`.f1`→`.f2` ordered; `.m1` against each) |
| `factory/standards/review-loop.md` | `p0f-26.f1`, `.f2`, `p0f-50`, `p0f-54.m1`, `p0f-55.m1` |
| `factory/standards/claim-protocol.md` | `p0f-26.m1`, `p0f-46`, `p0f-56.m1`, `p0f-61.m1` |
| `factory/standards/definition-of-done.md` · `AGENTS.md` · `board/HANDOFF.md` | `p0f-26.m1`, `p0f-55.m1` · `p0f-26.m1`, `p0f-51` · `p0f-50`, `p0f-55.m1` |
| `factory/INDEX.md` | `p0f-26.m1`, `p0f-50`, `p0f-54.m1`, `p0f-61.m1` |
| `factory/agents/reviewer-code.md` (and `factory/agents`, held by `p0f-54.m1`) | `p0f-26.f2`, `.m1`; `p0f-54.m1` also with `p0f-26.f1`, `p0f-50`, `p0f-55.m1` |
| `factory/scripts/lib.sh` · `split.sh` | `p0f-46`, `p0f-57.m1`, `p0f-61.m1` · `p0f-46`, `p0f-54.m1` |
| `factory/scripts/release.sh` · `cleanup.sh` | `p0f-46`, `p0f-54.m1`, `p0f-56.m1` · `p0f-46`, `p0f-53` |
| `factory/scripts/tests/board-scripts.sh` | `p0f-46`, `p0f-53`, `p0f-56.m1`, `p0f-57.m1` |
| `factory/scripts/tests/any-tool.sh` | `p0f-48`, `p0f-51` (ordered), each against `p0f-58` |

**Check 2, suite-walk closure.** `python3 -I …/p511/walk.py projects/ebook-generator/board` (exit 0). A *walk* makes the card
run another card's tests: `` `X`'s suite / tests / group``, `` `X` AC2's tests``, "the tests `X` and `Y` wrote", "every
earlier group … (`X`, `-04`, …)", "01's group". Every card a walk names must be in the card's closure, or done. Ids read: full
(`p6-f12-03-…`), short (`f12-03`), continuation lists (`` `f02-03`, `-04` and `-13` ``), ranges (`` `f04-04` to `-10` ``,
`f04-04 to f04-10`, `f04-04…-10`, `f11-09..11`), two-digit features (f10-f12), same-feature `card 04`.
`walk_selftest.py` checks 8 such strings and both context kinds (exit 0).

```
open p6 cards walked: 103  id references read: 258  of them walks: 65
references to no card: 0
WALK VIOLATIONS (walked card not upstream): 0
not walks, outside the closure, mention: 21
not walks, outside the closure, test-first: 20
```

- **Round 1 fix (High 1).** The 3 earlier hits were `p6-f05-11` AC5 walking the groups of `p6-f04-13`, `p6-f09-11` and
  `p6-f11-10`. None is upstream, and each depends only on cards inside `p6-f05-11`'s closure, so each may be claimed
  before, with or after it. AC5 now names only the nine groups in its closure (`p6-f02-03`, `-04`, `-13`, `p6-f03-08`,
  `-16`, `p6-f09-01`, `-02`, `p6-f11-02`, `p6-f04-03`); its `board/todo/p6-f09-11…` load row is dropped. Owner item 28.
- **20 test-first references** are a test card naming the cards whose criteria it writes failing tests for. They run forward
  by design. **21 mentions** name a later card as the one that does something, never a test this card runs (e.g. "exported
  for `p6-f01-06` to register"); all read in context (`walk.py -v` lists them).

## 4. No vague tasks

`python3 -I …/p511/fields.py .` (exit 0). Per open `p6-` card:

| Key | Check |
|---|---|
| F | every field of `factory/templates/task-card.md` plus `reviewer`; every section (Goal, Acceptance criteria, Files to load, Out of scope, Pre-flight, Review, Handoff log); `id` = file name |
| A | 1 to 5 criteria `- [ ] ACn —`, each with a Given and a then |
| M | every module is `ebook-app/src/modules/<name>` for one of the 28 names in `architecture/module-map.md` §Modules, or `ebook-app/src/app` (`app`); or the plans' declared keys `ebook-app/package.json`, `ebook-app/tests/<suite>` (`plans/feature-02-order.md` §Module keys) |
| L | every path in every Files to load row (each backticked path, trailing text allowed), judged **at claim time**: a board card upstream must be named in `board/done/`, a downstream one in `board/todo/` (it waits on this card), any other card fails; every other path must exist and be a file |
| D | every `depends_on` id is a card on the board |
| R | the Review names the reviewer's model and effort; a card that writes payment, refund or deletion code (`billing` module, or pay, payment, refund, delete or capture in its title) is at `xhigh` |

```
criteria read: 512  Files to load paths checked: 1463
criteria with Given/then but no "when": 210
payment/refund/deletion cards found: 18  at xhigh: 18
Files to load rows read: 1435
board/done/ paths of upstream cards (exist at claim time): 90 in 58 cards
board/todo/ paths of downstream cards (still in todo/ at claim time: they wait on this card): 16 in 8 cards
relative paths that resolve only from the cell's first path or projects/ebook-generator/ (Low 11, filed): 28 in 8 cards
titled pay/refund/deletion but not money-moving code (stay at their planned effort): 6
cards failing a check: 0
```

- **Round 1 fix (High 2).** The check now reads every path of a row, and judges it at claim time. Before the fix that reading
  failed 79 paths in 52 cards: `board/todo/<card>.md` for an upstream card, which is in `done/` by then. All 79 now name
  `board/done/` (coordinator edits, in each card's handoff log). The one path to a card outside both directions
  (`p6-f05-11` → `p6-f09-11`) was dropped (High 1).
- **Fixed in the first pass: `p6-f05-08`.** AC1-AC4 lacked a Given or a then; the edit only frames them (handoff log).
- **"when".** 210 criteria read "Given X, then Y", the action being the Given; the check requires the Given and the then.
- **The 6 excused from `xhigh`**: `p6-f03-16`, `p6-f09-11`, `p6-f11-10` are end-to-end walks that ship no product code;
  `p6-f08-06`, `p6-f11-04`, `p6-f11-08` are read-only views (`billing.payment` is a read). Owner item 27.
- No deletion card is in the core slice (account closure is not in it: `architecture/module-map.md` §Core-first slice).
- Round 1's Mediums and Lows are filed, word for word: finding 5 in `specs/features/known-issues-f04.md`, findings 6-11 in
  `plans/known-issues-plans.md`.

## 5. What Phase 6 starts with

1. **`p6-f02-01-order-form` is the first claimable card**, and today the only one: its one dependency, `p5-10`, is done.
   Every one of the 103 `p6-` cards reaches `p5-10` through its closure.
2. **`p0f-61-claim-respects-open-chains` had to pass before any build card splits: it is done** (round 2 PASS,
   `25a0d5c5`), so `claim.sh` now refuses a card touching an open chain (owner item 31). Next `p0f-26…f1`, then `…f2`.
3. **Before Phase 6 code** (HANDOFF §Next action): `p0f-26` (a split code card never merges with a known defect) and
   `p0f-57` (`board-scripts.sh` fails from the fold).
4. **Follow-ups still to seed** (HANDOFF §Known gaps, from `p5-10`):
   - f05 admin per-type on-sale switch card, and the f02 off-sale criterion (f05 R9);
   - f02 R7 preset-style criterion; feature 06 planning card (f03 R13);
   - Razorpay switch-in (f09 R2); credits and plan planning cards (f09 R11); later f11 cards (f11 R11);
   - production fonts and licences (f04 R4, f12 R13); the Hindi reader step on the Phase 7 checklist (f12 R14);
   - three free `fit_bias.py` runs before `p6-f05-09` (f05 R2);
   - one spec-writer card for the spec edits with no carrier (SPEC F1/F2/F5/N2/N4/N5, GLOSSARY, ANSWERS,
     feature-01/-03/-06/-09/-11 rows in `p5-10`'s Pre-flight);
   - SIGN-OFF §6 to carry the 24 plan rows of `delegated.py` once the owner answers §1 (items 8, 10, 15-17, 25-26, 32-33).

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

**Total: 103 `p6-` cards, all in `board/todo/`.** Counted with `find projects/ebook-generator/board -name 'p6-fNN-*.md' | wc -l`
per feature; lines with `wc -l`. `p5-10` cut no cards: it applied the plans' module-map, spec and SIGN-OFF edits and gated
every first build card on itself.
