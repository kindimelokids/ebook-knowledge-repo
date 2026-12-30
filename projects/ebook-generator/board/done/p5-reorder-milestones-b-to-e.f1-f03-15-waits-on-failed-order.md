---
id: p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order
title: "B's `f03-15` needs C's `f02-15` failed-order handler, which now follows it"
phase: 5
agent: planner
status: done
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/plans/INDEX.md, projects/ebook-generator/plans/known-issues-plans.md, projects/ebook-generator/plans/feature-02-order.md, projects/ebook-generator/plans/feature-03-generation.md, projects/ebook-generator/plans/feature-08-library.md, projects/ebook-generator/board/todo/p6-f03-15-library-being-made.md, projects/ebook-generator/board/todo/p6-f02-15-failed-order-refund.md, projects/ebook-generator/board/todo/p6-f02-09-price-shown-and-held.md, projects/ebook-generator/board/todo/p6-f03-13-progress-page.md, projects/ebook-generator/board/todo/p6-f08-02-remake-tests.md, projects/ebook-generator/board/todo/p6-f08-04-download-a-version.md, projects/ebook-generator/board/todo/p6-f08-05-book-page.md, projects/ebook-generator/board/todo/p6-f08-06-my-library-list.md, projects/ebook-generator/board/todo/p6-f08-07-remake-a-missing-file.md, projects/ebook-generator/board/todo/p6-f11-05-admin-refunds-a-book.md]
depends_on: []
repo: knowledge-repo
severity: High
milestone: B
reviewer: reviewer-plan
parent: p5-reorder-milestones-b-to-e
depth: 1
source: review of p5-reorder-milestones-b-to-e round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-5f62ec3d
claimed_at: 2026-12-30T14:30:26+0530
branch: 
review_round: 2
review_lines: 1
---

# p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order — fix surviving finding: f03-15-waits-on-failed-order

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Round 2 of `p5-reorder-milestones-b-to-e`, unedited:

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 1 | High | board/todo/p6-f03-15-library-being-made.md:36, :42 (AC3); p6-f02-15-failed-order-refund.md:47 (AC2); p6-f02-09-price-shown-and-held.md (depends_on `p6-f08-07`) | Round 2 puts all of C's chain after B's `f08-07` (`f02-09` → `f08-07`). This reverses a real test need on B's path. `f03-15` (B, path step 6) AC3 is "when `p6-f02-15`'s handler marks the order failed, then in that same `db.tx` `orders` calls `library.dropUnmade`". `f02-15` AC2 likewise calls `f03-15`'s `dropUnmade` "a later step" in its own `db.tx`. Up to `0b99cbe8`, `f03-15` reached `f02-15` through its dependencies. Now `f02-15` reaches `f03-15`. The Why (:36) names only module serialisation. AC2 says a real need moves the waiting card. | A B session claims `f03-15` and finds no `JobEnded` handler, no failed mark and no `billing.refund` (C's `f09-03`, `f02-15`). It cannot test AC3 without writing C's handler inside a B card. The alternative is FAIL or split. B's path stops at step 6 until C's chain, which now starts after B's last card, gets past `f02-15`. The 0/0 count holds on `depends_on`, but B still cannot finish before C. That was round 1's High 1 and 2. |

## Reproduction

```sh
cd projects/ebook-generator/board/todo
grep -n '^milestone\|^depends_on' p6-f03-15-library-being-made.md p6-f08-02-remake-tests.md \
  p6-f08-07-remake-a-missing-file.md p6-f02-09-price-shown-and-held.md p6-f02-10-sensitive-tick-or-confirm.md \
  p6-f02-11-pay-accepts-order.md p6-f02-13-deadline-tests.md p6-f02-15-failed-order-refund.md
grep -n 'p6-f02-15' p6-f03-15-library-being-made.md     # AC3 names f02-15's handler
grep -n 'dropUnmade' p6-f02-15-failed-order-refund.md   # AC2 calls f03-15's dropUnmade
```

Observed 2026-12-30 (at `73c794f8`): the B card `f03-15` (AC3) needs the C card `f02-15`'s `JobEnded` handler and failed
mark, but the dependency path runs the other way: `f02-15` (C) → `f02-13` (C) → `f02-11` (C) → `f02-10` (C) →
`f02-09` (C) → `f08-07` (B) → `f08-02` (B) → `f03-15` (B). `f03-15` does not reach `f02-15`. The B cards downstream
of `f03-15` are `f08-02`, `-04`, `-05`, `-06`, `-07`.

## Acceptance criteria

- [x] AC1 — Given `p6-f03-15` AC3 and `p6-f02-15` AC2 (the reproduction), then the B card no longer needs a C
      card's work that runs after it, in one of two ways, the choice and its reason in this card's log: (a) `f03-15`
      moves to C per the parent's AC2 and depends, directly or through its dependencies, on `f02-15`; each of its B
      dependents (`f08-02`, `-04` to `-07`) either keeps B by no longer depending on it, or moves to C as well; or
      (b) `f03-15` stays B and none of its criteria needs `f02-15`'s handler, because the drop-on-failure clause is
      carried by a card that is in C and reaches `f02-15` (a changed criterion is recorded as an exception to the
      parent's "no criteria change", by coordinator decision). Shown by the reproduction: no B card's criterion names
      work of a C card it does not reach.
- [x] AC2 — The class: every `todo/` B card's acceptance criteria and Why are searched for a C, D or E card's id,
      handler, module or suite (`grep -n 'p6-f0[1-9]\|p6-f1[0-2]'` over B's cards, then each hit checked against
      `depends_on`); each hit that is a real need and is not reached is listed in this card's log and fixed the same
      way, or named as already covered by `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`.
- [x] AC3 — Given the board after the fix, then (a) the backward-edge count stays 0: no `todo/` card of milestone X
      depends, directly or through its dependencies, on a card of a later milestone (A < B < C < D < E < F, `side`
      unordered), by the parent's measure (its handoff log), counts before and after in this card's log; (b) no cycle;
      (c) no new module collision: the collision pairs, compared with `comm` against the count at this card's claim,
      show 0 added; (d) every edited card's `## Why these dependencies` names the module or criterion behind each
      changed edge and gets a dated log line, and the phase table and §Module exclusivity map of every edited feature
      plan match `depends_on`; (e) `plans/milestones.md` (at most 300 lines) records each moved card in §Dependency
      conflicts and §B/§C (Delivers, Demo, path), with the B and C chains measured again, and `plans/INDEX.md`'s row
      is current. Only files in `modules:` are edited; one more is a re-cut (claim-protocol §Module exclusivity).
- [x] AC4 — A regression check fails without the fix: the reproduction above, run at the parent's tip (`73c794f8`),
      shows the dependency path in the Observed line; run after the fix it shows the state AC1 requires. Both outputs
      are in this card's handoff log.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p6-f03-15-library-being-made.md` | the waiting card, AC3, Why |
| `projects/ebook-generator/board/todo/p6-f02-15-failed-order-refund.md` | the handler it needs, AC2 |
| `projects/ebook-generator/board/todo/p6-f02-09-price-shown-and-held.md` | the edge `f02-09` → `f08-07` that put C after B |
| front matter and `## Why these dependencies` of `p6-f03-13`, `p6-f08-02`, `-04`, `-05`, `-06`, `-07` | the cards on the path and downstream |
| `projects/ebook-generator/plans/milestones.md` §B, §C, §Dependency conflicts | where moves are recorded |
| `projects/ebook-generator/plans/feature-02-order.md`, `feature-03-generation.md`, `feature-08-library.md` §Phase table, §Module exclusivity map | AC3 (d) |
| `factory/skills/plan-feature/SKILL.md` §Module exclusivity | the collision rule |
| `projects/ebook-generator/board/done/p5-reorder-milestones-b-to-e.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- `f08-07`'s need of `notifications` → `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications`.
- Round 2's Medium and Low findings 3-9 → `plans/known-issues-plans.md` §p5-reorder-milestones-b-to-e round 2.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist (two kinds: **Plans** applied; **Operations card** not applicable, no sweep) on 2026-12-30, 1 item fixed: `p6-f02-15` reached six criteria with a separate AC6, so the drop was folded into its AC2 (same handler, same `db.tx`): five criteria.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | Way (b): `p6-f03-15` stays B; its AC3, AC4 (the drop in `p6-f02-15`'s `db.tx`, nothing else changed) moved into `p6-f02-15` AC2 (C), which reaches `p6-f03-15` (`f02-15` → `f02-13` → `f02-11` → `f02-10` → `f02-09` → `f08-07` → `f08-02` → `f03-15`; script: "f02-15 reaches f03-15: True"). `library.dropUnmade` is already `p6-f03-02`'s (done; ebook-app `origin/master` `src/modules/library/library.ts`, `test/library.test.ts` AC3), so nothing of it stays in B. Reason in the log | yes |
| AC2 | Class grep over the 18 `todo/` B cards' Goal, Why and criteria (log): 26 hits on C/D/E ids not reached; real needs fixed: `f03-15` (AC1), `f08-04` AC1, `f08-05` AC1, AC3, AC4, Why, `f08-06` AC1, AC3; covered by `.f2`: `f08-02`, `f08-07`; the rest are mentions, each named in the log. Round 1 High 1 (`refunded-by-admin`, outside the grep): moved to E's `f11-05` AC2, which reaches both (`grep -c refunded-by-admin` over B's todo cards' criteria: 0) | yes |
| AC3 | (a) backward 0 → 0, direct 0 → 0; (b) no cycle; (c) pairs 468 → 468 at the claim (`7bae7a92` → `d05d0e83`'s own diff), 467 → 467 at the round-1 fix (`a484588f` → the fix), `comm` 0 added, 0 removed each time; the 468 → 467 step is another session's `c370db5c` (`f03-05b…m1` × `f04-02` ordered); (d) no `depends_on` changed; a dated log line on each of the 6 edited cards; feature-02 row 12, feature-03 row 10, AC16 row and Risk 9, feature-08 row 6, AC6 row, the f11 §4 f4 row, Risks 8 and 13 updated; maps unchanged; (e) `milestones.md` 295 lines: §B, §C, §Dependency conflicts (three rows, the measure); `INDEX.md` rows 1, 12. Every edited file is in `modules:` | yes |
| AC4 | Reproduction at `73c794f8` and after, both in the log | yes |

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: FAIL, 2026-12-30 (fresh `reviewer-plan`; graded neither round of the parent)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | board/todo/p6-f08-05-book-page.md:43 (AC4); p6-f08-06-my-library-list.md:42 (AC3); plans/milestones.md §B ("Open, for the coordinator"); card AC2 ticked [x] | This is the author's open item. Two B cards still need an order in `refunded-by-admin`. Only E's `p6-f11-05` AC2 creates that state, through `orders.adminRefund`, and neither card reaches `p6-f11-05`. The author found it, called it a real need, and left it as a note in milestones.md, with no card and no change to the criteria. AC2 says every real need found is either fixed or covered by `.f2`. Neither happened. The reason given, "outside the modules", applies only to moving the clause into `f11-05`. `f08-05` and `f08-06` are both in this card's `modules:`, and they already hold `orders`. The same in-module fix used for `f08-05` AC3 and the dropped book in `f08-06` AC3 (the test seeds the state itself) was available here. The anti-inflation rule about "recorded as a known limitation" does not apply, because the card's own AC2 requires a fix, not a record. | A B session claims `f08-05` (next on B's path after `f08-04`). AC4 asks for an order in `refunded-by-admin`. `orders.ts` on origin/master has `state: 'accepted' \| 'delivered' \| 'failed'` (line 41), and the only thing that makes the state is E's `adminRefund`, which also records the admin's id and time. The session has two choices. It can write part of E's order state, and decide how it is stored, inside a B card, so `f11-05` later finds it already built. Or it can FAIL AC4. `f08-06` AC3 hits the same wall, and `f08-07` waits behind both. This is the same failure as the parent's round-2 High 1, moved from C to E. |
| 2 | Medium | board/todo/p6-f08-05-book-page.md:32 (Goal) vs :91 (log); p6-f08-06-my-library-list.md:92 (log); architecture/module-map.md:58 (`orders` row: "built by `p6-f02-11` … read by `p6-f08-05` and `-06`"); plans/known-issues-plans.md G3 | Who builds `orders.listFor` now contradicts itself. Plan row 6, Risk 13 and `f08-05`'s Goal say `f08-05` builds it. The module map that `f08-05` loads, `f08-05`'s own log line and `f08-06`'s log line all still say `f02-11` builds it and the B cards only read it. This card's new log lines on `f08-05` and `f08-06` do not settle it. G3 records only `f02-11`'s side, at Low. | An `f08-05` implementer goes by the map ("read by `p6-f08-05`"), finds no `listFor` in B, and either stops at AC4 or writes it against the map's ownership note. A careful reader can work it out from the Goal and plan row 6. |
| 3 | Medium | plans/known-issues-plans.md G2; board/todo/p6-f08-06-my-library-list.md:42 (AC3) | G2 says only that a failed order's book "stays as being made" in B. Once the drop moved to C, `f08-06` AC3's "no file and no book" is true only in the test, which drops the book itself. In the running B app, a failed order appears twice: once as "refunded" with no book (`f08-06`), and once with its book "being made" (`f03-15`). Nothing has actually been refunded, because `f02-15` and `f09-03` are C. | A B demo of a failed order shows My Library listing it as refunded and as being made at the same time, and the user was not refunded. G2 and milestones.md §B describe only half of this. |
| 4 | Low | review card, Handoff log (AC3 measure: "collision pairs 468 → 468 … 0 removed") | I could not reproduce the "after" count exactly at the work commit. I measure 468 at `7bae7a92` and 467 at `d05d0e83`: one pair was removed (`f03-05b…m1-gathered` × `f04-02`) by `c370db5c`, another session's commit in between. This card's own effect, `d05d0e83^` → `d05d0e83`, is 0 added and 0 removed. | A later reader comparing against 468 at `d05d0e83` sees a mismatch that is not this card's doing. |

Notes: Reviewed `d05d0e83` (12 files) against `73c794f8`/`7bae7a92`, the cards `f02-15`, `f03-15`, `f08-04`/`-05`/`-06`, `f11-05`, plans 02/03/08, milestones.md, known-issues-plans.md and module-map.md, plus ebook-app origin/master (`library.dropUnmade` and its `has-version` answer exist; `orders` has three states). I measured with my own script over todo, in-progress, review and blocked, with overlap by whole path segment. Direct backward edges 0 → 0, cards waiting on a later milestone 0 → 0, no cycle. Chains are B 10, C 33, D 38, E 51 and 155 cards are open, at all three refs. `f02-15` reaches `f03-15`: True. The closures of `f08-04`/`-05`/`-06` hold no C, D or E card. This commit adds 0 collision pairs and no `depends_on` or `modules:` changed. Coverage holds: the old `f03-15` AC3/AC4 clauses are all in `f02-15` AC2, which still has 5 criteria. The suites dropped from `f08-04`/`-06` AC1 are run by their own cards when they land. My class sweep over B's Goal, Why and criteria agrees with the author's hit list apart from my own false positives (`f03-01`, `f03-05` vs `05a`). Stale text outside this card's modules is the parent's known-issues finding 4: `f05-09`'s Out of scope says `f04-05` is "done before this card".
````

- Round 2: PASS, 2026-12-30 (fresh `reviewer-plan`; graded neither round 1 of this card nor either round of the parent)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | board/todo/p6-f08-05-book-page.md:68; board/todo/p6-f08-06-my-library-list.md:68 | The fix moved known-issues-f11 §4 finding 4 (the `refunded-by-admin` mark on earlier screens) to `p6-f11-05` AC2, and feature-08 plan's accounting row (f11 §4 f4) now says so. But each B card's known-issues-f11 loading row still says "§4 finding 4 is AC4" (f08-05) and "§4 finding 4 is AC3" (f08-06). | An f08-05 implementer loads known-issues-f11 §4. The card's Files to load says the admin-refunded mark is its AC4, while AC4 and Out of scope say it is E's. The criteria win, so nothing in E gets built in B, but the card contradicts itself and the plan's accounting. Its code reviewer may also look for finding 4 under AC4. |
| 2 | Low | plans/feature-11-admin.md:35 (phase-table row 4, `p6-f11-05`) | The row's modules column has no `test/admin-refund-library.test.ts`, and its coverage column has no feature-08 AC6 / D7. The author's log says so, and the file is outside this card's `modules:`, but neither G3 nor any other known-issues row records it. | Someone reading feature-11's plan to size or re-order `f11-05` misses the book-page and My Library work now in its AC2, and the module it declares. |
| 3 | Low | the review card:116 (Pre-flight, AC2 evidence) | The Pre-flight row says "`grep -c refunded-by-admin` over B's todo cards' criteria: 0". I count 1: f08-05 AC4's pointer "`refunded-by-admin` comes with E's `p6-f11-05`". The round-2 log line (:224-225) states this correctly. | Someone who re-runs the stated check gets 1, not 0, and may think the fix was incomplete. |
| 4 | Low | plans/feature-08-library.md:219 (Risk 13) | Risk 13 still ends "(…, for the coordinator)", which reads as an open hand-off. It was resolved by moving the clause into `f11-05` AC2. | Someone may raise the `refunded-by-admin` hand-off again as open. |

Notes: I reviewed 4154b529 (8 files) against a484588f, plus the current HEAD.
- High 1: I grepped every todo B card's criteria for `refunded-by-admin`, `#s-refunded`, `adminRefund` and D7. The only hit in criteria is f08-05 AC4's pointer, which is not a need. Both Goals and both Out of scope sections point to f11-05. f08-05's A12 loading row dropped `#s-refunded`. f11-05 reaches f08-05 and f08-06: True, True.
- M2: plan row 6, Risk 13, f08-05's Goal and AC4 all name f08-05 as `listFor`'s builder, and the 2026-12-29 log lines are marked superseded. The module map's row and f02-11's log are outside `modules:` and recorded in G3, now Medium. f02-11 reaches f08-05, so its pay tests find `listFor` built.
- M3: G2 and milestones.md §B now describe the double listing and that no refund is made until C. L4: the 467/468 note is in milestones.md and the log.
- Nothing new broke. My own script over todo, in-progress, review and blocked (155 open cards) matches the author at a484588f, 4154b529 and HEAD: no cycle, 0 cards waiting on a later milestone, 0 direct later-milestone edges, 467 collision pairs, 0 added and 0 removed by `comm`. Only f11-05 overlaps `ebook-app/test/admin-refund-library.test.ts`. f11-05 still has 5 criteria. milestones.md is 295 lines, known-issues-plans.md 281.
- The class sweep holds: the remaining B hits on C, D or E ids are mentions, `.f2`'s scope, or prefix false positives (`f03-01…m1` subcards, `f03-08…m1`, `f03-05a`).
- Not verified: whether f11-05, already `xhigh` refund code, still fits one day with the two screen marks added. I have no concrete failure, so this is not a finding; the orchestrator may judge.
````

Closure: Passed. Medium 1 and Lows 2-4 to `plans/known-issues-plans.md` §p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order (rows R2-1 to R2-4).

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-312bee73: created by split.sh from p5-reorder-milestones-b-to-e round 2 (depth 1).
- 2026-12-30 (planner, closing the parent): finding, reproduction and criteria filled in; milestone B, reviewer `reviewer-plan`.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner): done, ready for review.
  **AC1, the choice: (b).** `f03-15` stays B. (a) would move it to C after `f02-15`, and then `f08-04`, `-05`, `-06`
  (and so `-07`, `-02`) would have to leave B too: `f08-06` extends the My Library screen `f03-15` creates, and `f08-04`
  holds its modules. (b) moves only what needs C: `f03-15` AC3 and AC4 are the call of `library.dropUnmade` inside
  `f02-15`'s failed-order `db.tx`, testable only with `f02-15`'s handler; `dropUnmade` itself is done (`p6-f03-02`).
  They now sit in `f02-15` AC2 (the same handler and `db.tx`; kept to five criteria). `f03-15`'s reviewer `xhigh` →
  `high`: it no longer touches the refund transaction. B's cost: a failed order's book shows as being made until C
  (`known-issues-plans.md` G2; `milestones.md` §B).
  **AC2, the class** (grep of each B `todo/` card's Goal, Why and criteria for `p6-f0…`/`f0N-NN` ids, each checked
  against its `depends_on` closure; script in the scratchpad, not committed): real needs, fixed here: `f03-15` → `f02-15`
  (AC1); `f08-04` AC1 → suites of `f01-01` (C), `f03-16` (E); `f08-05` AC1 → `f04-12`'s tests (C), Why → `f05-11`,
  `f04-07` "in its closure" (false), AC3 → `f04-07`'s record (now stored by its own test); `f08-06` AC1 → `f01-06`'s
  tests (C), `f03-16`'s suite (E), AC3's failed order with no book (the test drops it). Covered by
  `.f2-f08-07-needs-notifications`: `f08-02` Why and AC4 → `f03-09`, `f03-14`; `f08-07` → `f03-09`, `f03-14`, `f04-12`.
  Mentions, no need: `f03-15` → `f02-09` (follows it), `f02-15` (the pointer); `f04-02` → `f04-05` (05 counts 02's page);
  `f05-04` → `f05-11` (its Why: no edge needed); `f05-09` → `f03-11`, `f04-05` (it changes no policy path; they follow);
  `f08-04` → `f08-09` (an admin caller for later); `f08-05` → `f08-08` (test data chosen so later rules hold), `f04-07`
  (Why: not needed); `f08-06` → `f02-15` (setup as it will do); `p5-a22` → `f12-08` (a name in a rule). After the fix the
  grep's remaining hits are only these mentions and `.f2`'s. **Outside the grep and the modules, for the coordinator:**
  `f08-05` AC4 and `f08-06` AC3 show a book whose order is `refunded-by-admin`, a state only E's `f11-05`
  (`orders.adminRefund`) makes; no B card reaches it, and `orders` has no such state today (`origin/master`
  `src/modules/orders/orders.ts`: `accepted | delivered | failed`). A fix moves that clause to `f11-05` (not in this
  card's `modules:`): recorded in `milestones.md` §B. Also `orders.listFor`: feature-08 plan row 6 said `f02-11` (C)
  builds it, `f08-05`'s Goal says it does; row 6 and Risk 13 now say `f08-05` (B) builds it and `f02-11` reads it;
  `f02-11`'s own log line is outside the modules (`known-issues-plans.md` G3).
  **AC3 measure** (the parent's method; open cards in todo, in-progress, review, blocked): before, at the claim
  (`7bae7a92`), and after: todo cards waiting on a later milestone 0 → 0, direct edges 0 → 0; no cycle; collision pairs
  468 → 468, `comm -13` 0 added, `comm -23` 0 removed; chains B 10, C 33, D 38, E 51 unchanged; 155 open. Known-issues
  `§p5-reorder-milestones-b-to-e round 2` finding 4 gets a status line (its `f08-04`, `-05`, `-06` parts fixed here).
  **AC4, before** (`git show 73c794f8:` the reproduction's files):
```
p6-f03-15-library-being-made:9:depends_on: [p6-f05-07-lay-out-picture-book]
p6-f03-15-library-being-made:10:milestone: B
p6-f08-02-remake-tests:9:depends_on: [p6-f03-15-library-being-made]
p6-f08-02-remake-tests:10:milestone: B
p6-f08-07-remake-a-missing-file:9:depends_on: [p6-f08-02-remake-tests, p6-f08-06-my-library-list]
p6-f08-07-remake-a-missing-file:10:milestone: B
p6-f02-09-price-shown-and-held:9:depends_on: [p6-f02-03-quote-tests, p6-f02-08-form-complete-and-pages, p6-f02-map-sync, p6-f02-17-local-order-makes-the-book, p6-f08-07-remake-a-missing-file]
p6-f02-09-price-shown-and-held:10:milestone: C
p6-f02-10-sensitive-tick-or-confirm:9:depends_on: [p6-f02-09-price-shown-and-held]
p6-f02-10-sensitive-tick-or-confirm:10:milestone: C
p6-f02-11-pay-accepts-order:9:depends_on: [p6-f02-07-per-book-payment, p6-f02-07-per-book-payment.m2-gathered, p6-f02-10-sensitive-tick-or-confirm, p6-f02-map-sync-2, p6-f04-01-dated-disclaimer-wording.m2-gathered, p5-generation-interface-decisions]
p6-f02-11-pay-accepts-order:10:milestone: C
p6-f02-13-deadline-tests:9:depends_on: [p6-f02-11-pay-accepts-order]
p6-f02-13-deadline-tests:10:milestone: C
p6-f02-15-failed-order-refund:9:depends_on: [p6-f02-13-deadline-tests, p6-f02-14-deadlines-and-delay-notice, p6-f09-03-refund-decided-and-issued]
p6-f02-15-failed-order-refund:10:milestone: C
--- f02-15 in f03-15
32:My Library (A11) lists the user's books: one being made links to its order's page; a made one shows its title as ready. An order that ends unmade leaves no b
42:- [ ] AC3 — Given its own job's `JobEnded`, when `p6-f02-15`'s handler marks the order failed, then in that same `db.tx` `orders` calls `library.dropUnmade
55:| `projects/ebook-generator/board/done/p6-f02-15-failed-order-refund.md` §Acceptance criteria | the handler this card extends |
85:- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, 
--- dropUnmade in f02-15
50:  (`p6-f03-15`'s `dropUnmade`) may roll the refund back (feature-03 plan Risk 3; SPEC F3; N4).
```
  **After** (the working tree): `f03-15` (B) names `f02-15` only in the pointer that its AC3, AC4 moved there;
  `f02-15` (C), which reaches `f03-15`, carries `dropUnmade` in AC2:
```
p6-f03-15-library-being-made.md:9:depends_on: [p6-f05-07-lay-out-picture-book]
p6-f03-15-library-being-made.md:10:milestone: B
p6-f02-15-failed-order-refund.md:9:depends_on: [p6-f02-13-deadline-tests, p6-f02-14-deadlines-and-delay-notice, p6-f09-03-refund-decided-and-issued]
p6-f02-15-failed-order-refund.md:10:milestone: C
--- f02-15 in f03-15 criteria
4:- AC3, AC4 — moved to `p6-f02-15` AC2 (C), which reaches this card: the drop of an ended order's unmade book in the refund `db.tx`, and 
--- dropUnmade in f02-15 criteria
6:  (the `dropUnmade` below) may roll the refund back (feature-03 plan Risk 3; SPEC F3; N4). In that same `db.tx` `orders`
7:  calls `library.dropUnmade(bookId)` (`p6-f03-02`, done), and My Library (`p6-f03-15`) holds no book, version or file
```
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to review/ (round 1). done: f03-15 AC3, AC4 moved to f02-15 AC2; class fixed in f08-04/-05/-06; next: fresh reviewer-plan round 1
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to in-progress/. round 1 FAIL (High 1 refunded-by-admin); fixing High 1 with coordinator decision, M2, M3, L4
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, round 1 fix): `modules:` adds `board/todo/p6-f11-05-admin-refunds-a-book.md`, the coordinator's re-cut for round 1 High 1 (coordinator decision, owner-delegated 2026-12-30: recommended option: move the `refunded-by-admin` clause out of B into `p6-f11-05`; no other open card holds that file). Work moved to the main checkout `knowledge-repo` (the coordinator's instruction); the claim name stays `s-Prashants-MacBook-Pro-5f62ec3d`.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, round 1 fix, in the main checkout): ready for round 2.
  **High 1** (coordinator decision, owner-delegated 2026-12-30: recommended option). Before: `f08-05` AC4 and `f08-06`
  AC3 needed an order in `refunded-by-admin`, made only by E's `f11-05` (`orders.adminRefund`); `orders.ts` on app
  `origin/master` has `accepted | delivered | failed`. Change: both clauses removed (`f08-05` AC4 now tests `listFor`,
  built there with B's three states; `f08-06` AC3 keeps B's `failed` order); their Goals and Out of scope point to
  `f11-05`; `f11-05` AC2 now says the book page (A12 `#s-refunded`) and My Library mark an admin-refunded book
  "refunded" with every version downloadable, through `listFor`'s new state, tested in the new
  `ebook-app/test/admin-refund-library.test.ts` (added to its `modules:`; no other card names it), four Files to load
  rows; still five criteria. No E order state is built in B. After: `grep -n refunded-by-admin` over the criteria of
  B's `todo/` cards finds only `f08-05` AC4's "`refunded-by-admin` comes with E's `p6-f11-05`" (a pointer, no need);
  `f11-05` reaches `f08-05` and `f08-06` (script: True, True). Plan feature-08: row 6's states, the AC6 row, the f11 §4 f4
  row and Risk 8 name `f11-05`. `plans/feature-11-admin.md`'s phase-table row for `f11-05` is not in `modules:` and
  still reads as before (its depends_on is unchanged).
  **Folded, a recorded exception to rule 6 (coordinator decision):** M2: `listFor` has one builder, `f08-05`, in its
  Goal, AC4, plan row 6, Risk 13; the 2026-12-29 log lines of `f08-05` and `f08-06` are marked superseded; G3 (now
  Medium) asks the architect to update the module map's `orders` row (not edited here). M3: G2 and `milestones.md` §B
  now say a failed order shows in B's My Library both as "refunded" and with its book "being made", with no refund
  until C; `f08-06`'s log says so. L4: the measure note below and in `milestones.md`.
  **AC3 measure** (the same method; "before" is `a484588f` exported with `git archive`): waiting 0 → 0, direct 0 → 0, no
  cycle, pairs 467 → 467 (0 added, 0 removed by `comm`), chains B 10, C 33, D 38, E 51, 155 open. The claim-time 468 is
  467 since another session's `c370db5c` (`f03-05b…m1-gathered` × `f04-02` ordered); this card's own diffs add and
  remove none.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to review/ (round 2). round 1 High 1 fixed (refunded-by-admin -> f11-05 AC2); M2, M3, L4 folded; next: fresh reviewer-plan round 2
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, closing): round 2 PASS. Medium 1 and Lows 2-4 filed word for word in `plans/known-issues-plans.md` under this card's section (rule 6, a product document card); none fixed on the card. Next: `.f2-f08-07-needs-notifications` (depends on this card) is claimable; the architect owes the module map's `orders` row (G3); `f08-05`/`-06`'s known-issues-f11 loading rows (R2-1) for the next session that holds them.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d: released to done/. Closure: Passed (round 2). Medium 1, Lows 2-4 to plans/known-issues-plans.md
