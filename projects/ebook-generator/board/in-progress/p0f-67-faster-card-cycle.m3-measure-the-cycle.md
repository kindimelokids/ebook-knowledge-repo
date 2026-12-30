---
id: p0f-67-faster-card-cycle.m3-measure-the-cycle
title: "Measure the card cycle on the next three real p6- code cards after p0f-67"
phase: 0
agent: implementer
reviewer: reviewer-plan
status: in-progress
modules: []
depends_on: [p0f-67-faster-card-cycle]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-67-faster-card-cycle round 1, finding 5, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-6ecbcbef
claimed_at: 2026-12-31T02:10:11+0530
branch: 
---

# p0f-67-faster-card-cycle.m3-measure-the-cycle — Measure the card cycle on the next three real p6- code cards after p0f-67

## INDEX
1. [Finding](#finding)
2. [Goal](#goal)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Measured](#measured)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight)
8. [Review](#review)
9. [Handoff log](#handoff-log)

## Finding

Source: review of `p0f-67-faster-card-cycle` round 1, finding 5 (Medium), word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Medium | board card, Pre-flight AC6 row and §Measured | AC6 is ticked `[x]`, but its own row says "partly". The agent steps are carried over from before or estimated. The 6.7 min merge figure is a CI median, not a `merge-card.sh` run (and given #2, local merges are usually narrowed). "The next three real cards will show them" has no card filed to do it. Missing the 20-minute target is allowed by the AC as recorded, and no check was removed, so this is not High. | The ~26-31 min results are mostly estimates, and with no follow-up card nobody will measure the real cycle. |

## Goal

`p0f-67-faster-card-cycle` AC6 asked for the cycle of three simple cards measured after the change. Its numbers were script steps replayed with agent steps carried over or estimated, and the merge figure was a CI median. Measure the real thing on the next three `p6-` code cards that close after p0f-67 merged. Operations card; the report is this card's own Measured section.

## Acceptance criteria

- [ ] AC1 — For each of three `p6-` code cards closed after `p0f-67-faster-card-cycle`, a row: card id, its review tier
  (`REVIEW` line), and the wall-clock minutes of each step read from commit and board timestamps (claim, tests first,
  implementation, `pre-review.sh --write`, the branch's CI run, review, `release.sh --merge`), and the total.
- [ ] AC2 — Each number says where it came from (a commit, a board commit, a CI run URL, a `merge-card.sh` log);
  none is estimated. A step that cannot be read is marked so, with why.
- [ ] AC3 — The total is compared with the 20-minute target of p0f-67 AC6, and the slowest step is named. If it is over,
  one follow-up card is filed for the slowest step.

## Files to load

| Path | Why |
|---|---|
| the three cards (done/) and their handoff logs | the timestamps |
| `projects/ebook-generator/board/done/p0f-67-faster-card-cycle.md` §Measured (AC6) | the earlier numbers |

## Measured

Read 2026-12-31 00:35 IST. **1 of 3 rows readable: only one `p6-` code card has closed since p0f-67.**
`git log --format='%h %ci %s' 4475d124..HEAD | grep -E 'release\(p6-[^)]*\): -> done'` (4475d124 = p0f-67 to done,
2026-12-31 00:00:46 +0530) prints one line, `d16590f5` (`p6-f05-03-write-how-to-book`).
Still open then: in-progress `p6-f02-02-topic-check.m4`, `p6-f03-10….m3`, `p6-f05-01….m2`; review `p6-f02-05a….m1-gathered`,
`p6-f03-05b….m1-gathered`. Rows 2-3 are **not readable: those cards have not closed**.

Row 1, `p6-f05-03-write-how-to-book`, `REVIEW full (effort high)` (280 changed source lines; card §Pre-flight). Claimed
23:18, 42 min before p0f-67's release, but its scripts were on master from 22:10:55 (`cb495059`) and 23:24:39
(`1f86599c`), and its pre-review printed the new tier, so it ran the new cycle. Not a simple card: full tier, 2 rounds.
Times IST; board = `git log -- '*/p6-f05-03-write-how-to-book.md'` here, app = `git log fb9681f..83b6017` in
`ebook-app`, CI = `curl -s https://api.github.com/repos/kindimelokids/ebook-app/actions/runs?per_page=100` (UTC +5:30).

| Step | From → to (source) | Min |
|---|---|---|
| claim → tests first | board `1d885278` 23:18:43 → app `294a6da` 23:25:36 | 6.9 |
| implementation | `294a6da` → app `7e7cfba` 23:38:45 (`95d10b1` 23:28:47; `7e7cfba` after CI run 95 failed, a flake) | 13.2 |
| `pre-review.sh --write`, pre-flight, release | `7e7cfba` → board `d1ffa353` 23:48:39, `f535162b` 23:48:52 | 10.1 |
| branch CI (inside the row above) | run 97 [52809738231](https://github.com/kindimelokids/ebook-app/actions/runs/52809738231), 23:38:52 → 23:46:11 | (7.3) |
| review round 1, FAIL | `f535162b` → board `335ac456` 23:57:38 | 8.8 |
| round 1 fix + pre-review, release | `55a99f22` 23:57:46 → app `0e22f4e` 23:59:41, `e7a87f1` 00:00:38, merge `83b6017` 00:01:31 → board `8c6925a2` 00:08:24 | 10.6 |
| branch CI (inside the row above) | run 103 [52813778139](https://github.com/kindimelokids/ebook-app/actions/runs/52813778139), 00:01:51 → 00:07:28 | (5.6) |
| review round 2, PASS | `8c6925a2` → board `8ece7918` 00:19:14 | 10.8 |
| merge + closure + release | `8ece7918` → app merge `dc41b31` 00:19:36 → board `8b62b1b0` 00:20:28, `d16590f5` 00:21:03 | 1.8 |
| **claim → done** | `1d885278` 23:18:43 → `d16590f5` 00:21:03 | **62.3** |

Not readable: the split of the pre-review row between the script and the agent (no `merge-card.sh` or pre-review log is
committed; only the commit times). The merge was not `release.sh --merge` (merge, closure and release are three commits)
but `merge-card.sh` by hand with a narrow suite (196 tests) and `--tested 83b6017`, CI run 103 standing in for the full
suite; master's run 106 [52816989518](https://github.com/kindimelokids/ebook-app/actions/runs/52816989518) on `dc41b31`
passed, 00:20:08 → 00:25:41 (5.6), after the card closed. Run 95 (`95d10b1`, failure, 23:30:58 → 23:37:59) was the
`ENOTEMPTY` Chrome temp-dir flake the card names.

AC3, on row 1 only: 62.3 min against ≤ 20, over by 42. Slowest step: **review**, 19.6 min over two rounds (8.8 + 10.8),
and the FAIL round cost 30.2 min in all (review 1 + fix + review 2). Branch CI (5.6-7.3 a run) sits inside the author's
steps and blocks release. This card is full tier with two rounds, so it does not test the 20-minute target, which was for
simple light-tier cards. **No follow-up card filed yet**: one full-tier card is not the three AC1 asks for; file it when
rows 2-3 are in.

## Out of scope

- Changing any script or document: that is the follow-up card's.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`, round 1 fix; owner-delegated 2026-12-30:
  recommended option): filed from the round 1 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: row 1 (`p6-f05-03`, 62.3 min, full tier, 2 rounds) measured in §Measured;
  rows 2-3 not readable, only one `p6-` code card had closed since p0f-67. Back to todo: claim again once two more `p6-`
  code cards are in done/ after `d16590f5`, add their rows, then do AC3 (compare, name the slowest step, file the card).
- 2026-12-31 s-Prashants-MacBook-Pro-71328593: released to todo/, claimed as 's-Prashants-MacBook-Pro-7bb55926'. 1 of 3 rows measured; only one p6- code card has closed since p0f-67. Claim again after two more close.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
