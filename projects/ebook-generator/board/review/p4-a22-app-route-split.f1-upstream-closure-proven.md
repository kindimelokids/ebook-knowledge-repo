---
id: p4-a22-app-route-split.f1-upstream-closure-proven
title: "ADR 0011 Follow-up: an edge list after which no open card loses an upstream card, proven by a full upstream diff"
phase: 4
agent: architect
status: review
modules: [projects/ebook-generator/adr/0011-app-route-split.md, projects/ebook-generator/adr/INDEX.md, projects/ebook-generator/prototypes/app-route-split/measure.py, projects/ebook-generator/prototypes/app-route-split/run-output.txt, projects/ebook-generator/prototypes/app-route-split/README.md, projects/ebook-generator/prototypes/app-route-split/diff_up.py, projects/ebook-generator/prototypes/app-route-split/diff-output.txt, projects/ebook-generator/prototypes/INDEX.md, projects/ebook-generator/architecture/module-map-choices.md, projects/ebook-generator/architecture/INDEX.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-a22-app-route-split
depth: 1
source: review of p4-a22-app-route-split round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-29c28627
claimed_at: 2026-12-29T22:49:08+0530
branch: 
review_round: 1
review_lines: 1
---

# p4-a22-app-route-split.f1-upstream-closure-proven — fix surviving finding: upstream-closure-proven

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

Paste the reviewer's row and its concrete failure from `p4-a22-app-route-split`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 1 | High | `adr/0011-app-route-split.md:147-156` (Follow-ups), `:185` (E5), `:138-139`; `prototypes/app-route-split/measure.py:52-63`, `:155-157` | The Follow-up tells the planner to "change exactly these `depends_on` edges" (4 dropped, 12 added) and to verify with `-e`. `-e` only flags a lost card that is named by id in a card's Goal or ACs, or in a Why sentence that names a call. It misses reliance stated by screen id, by "every screen" Why sentences, and by `Files to load` paths under `board/done/`. I applied exactly the 4 drops and 12 adds to the board at `e9b1a60a` and diffed each card's upstream with my own script: 32 cards lose upstream cards. Several of those losses break ACs, Goals or Why sentences: **f12-07** loses f08-05 (A12), f08-06 (A11 list) and f09-07 (B06). Its AC1 opens A11, A12 and B06, and its Why says "the screens AC1 opens are all upstream". **f12-06** loses the same three; its AC1 opens My Library, the book page and the receipt in Hindi. **f12-08** loses f08-04..07 and f09-07..10. Its Goal says "After every core screen, email and notice exists", its AC2 fixture needs a receipt, and its Why says "through `p6-f12-05` every open screen card". **f04-13** loses f03-16, f03-worker-adapters and f01-06. Its Goal walks the app on this Mac to a delivered book, and its Files to load names `board/done/p6-f03-16…` with the log note "each is upstream". All of these are upstream only in the measured graph, through the 90 shared-module re-serialisations. Those re-serialisations are not among the 16 edges, and they contradict "exactly". `:138-139` says the planner orders the holders with `depends_on`; the Follow-up says it changes exactly 16 edges. | A planner follows the Follow-up literally, and `-e` shows "relied on (F) and lost: []" for every card. Now f12-05 needs only f01-06, f02-05 and f09-06 in place of f08-10. f12-06 and f12-07 then become claimable while f08-05 still waits on f05-07 and on f08-01 → f11-01 (M4). The Decision 8 sweep entries only hold f12-07 apart from f08-05 while one of them is in progress; they set no order. f12-06 shares no entry with f09-07 at all. So f12-07 is claimed with no A12 or B06 to open, and its AC1 cannot be checked. f04-13 can be claimed before the worker has the Typst adapter or f03-16's harness exists. |

## Reproduction

```sh
cd projects/ebook-generator/board && python3 -I /private/tmp/claude-501/s/911132847170/scratchpad/tools/diff_up.py .
# the reviewer's script; this card commits it as prototypes/app-route-split/diff_up.py (the scratch copy may be gone)
```

Observed 2026-12-29 (reviewer, board `e9b1a60a`): with ADR 0011's 4 drops and 12 adds applied, 32 open cards lose upstream
cards; among them f12-07 and f12-06 lose f08-05, f08-06, f09-07; f12-08 loses f08-04..07 and f09-07..10; f04-13 loses
f03-16, f03-worker-adapters and f01-06. `measure.py -e` reports none of it.

## Acceptance criteria

- [x] AC1 — ADR 0011's Follow-up gives the planner one complete edge list (drops and adds), and `diff_up.py`, run on the
      board with exactly that list applied, diffs each open card's full upstream set (through `depends_on`) before and
      after: no card loses an upstream card, except those whose only tie to it is holding a module this ADR splits
      (`src/app`, `languages`).
- [x] AC2 — Every remaining loss is a row of a whitelist table in the ADR (or the prototype README, linked from it): the
      card, the lost card, and why the tie was only the split module. `diff_up.py` reads that table and fails on any loss
      not in it.
- [x] AC3 — `measure.py` uses the same edge list (no re-serialisation stands in for an edge the planner does not add), and
      the chain after the complete list is re-measured and stated, before and after, in ADR 0011 (E1), the README and
      `run-output.txt`; `module-map-choices.md` A22's numbers match.
- [x] AC4 — A regression check: `diff_up.py` fails (non-zero exit) on the round 2 list (4 drops, 12 adds), and passes on the
      new one; both runs are in `diff-output.txt`.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/adr/0011-app-route-split.md` §Consequences (Follow-ups), §Evidence (E1, E5) | the defect |
| `projects/ebook-generator/prototypes/app-route-split/measure.py`, `README.md` | the measurement to change |
| `/private/tmp/claude-501/s/911132847170/scratchpad/tools/diff_up.py` | the reviewer's check, to commit |
| the open cards' front matter, by script, and the Goal, ACs, Why and Files to load of each card that loses an upstream card | the whitelist reasons |
| `projects/ebook-generator/board/done/p4-a22-app-route-split.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card and prototype) on 2026-12-29, 3 items
      fixed: two Alternatives rows still quoted round 2's numbers (54, 54 → 54); Decision 6's "the same as keeping it
      whole" no longer held (45 vs 47), re-argued with a Revisit trigger; Decision 8's "51 against 48" no longer held.
      Both scripts run from a copy of the prototype folder (they read the board from the working directory and the README
      beside them); output identical under two hash seeds.

| AC | Evidence |
|---|---|
| AC1 | ADR 0011 §Follow-ups: drop 3, add 1, "no others", pointing to README §Edge list; `diff_up.py` on it: 11 cards lose 141 upstream cards, all whitelisted, exit 0 (`diff-output.txt`) |
| AC2 | README §Whitelist (card, lost cards, the dropped edge) and §Edge list's table of the three split-only Why sentences; `diff_up.py` parses both and exits 1 on an unlisted loss or a stale row |
| AC3 | `measure.py` measures `depends_on` with the derived list only; it prints whether README's list is the derived one (True, `run-output.txt`). 52 → 47 in ADR E1, README §Results, `run-output.txt`; A22 in `module-map-choices.md` says 52, 52, 45, 47. The claim-time model (54 → 51) is shown beside it, labelled a model |
| AC4 | `diff-output.txt`: the new list exits 0; `--round2` (4 drops, 12 adds) exits 1 with 385 unlisted losses on 32 cards, f12-07 and f12-08 among them |

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`
- Round 1: pending — **not** a reviewer who graded either round of `p4-a22-app-route-split`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: created by split.sh from p4-a22-app-route-split round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: filled in from the parent's round 2 verdict and the coordinator's note
  (2026-12-29): exact files in `modules:`, the reviewer's `diff_up.py` approach, a whitelist, an honest re-measure.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: built. Derived edge list 3 drops, 1 add (`f11-09 → f04-12`, M4 → M3, already
  upstream through the dropped edge; for `p5-milestone-reorder`); chain on `depends_on` 52 → 47 (rounds 1 and 2 said 37
  and 48 from a re-serialising model). Decision 6 re-argued: the `ui-kit` split measures 45, kept whole for 2 cards. The
  141 whitelisted losses rest on text checks (E6 `UNVERIFIED` beyond them); a reviewer reads the rows.
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-29c28627'. exact edge list (drop 3, add 1), whitelist of 143 losses, diff_up.py passes (round 2 list fails); chain 52 -> 47
- 2026-12-29 s-Prashants-MacBook-Pro-29c28627: after release, before any review: the pull brought `p6-f03-06` to done, and
  `diff_up.py` crashed on a whitelist row naming it. Fixed: it resolves labels over every card and counts a row naming a
  card done since as no loss; README §Whitelist re-derived (141), outputs regenerated. Chain unchanged: 52 → 47.
