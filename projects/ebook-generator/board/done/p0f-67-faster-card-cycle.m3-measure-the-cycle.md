---
id: p0f-67-faster-card-cycle.m3-measure-the-cycle
title: "Measure the card cycle on the next three real p6- code cards after p0f-67"
phase: 0
agent: implementer
reviewer: reviewer-plan
status: done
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
review_round: 1
review_lines: 1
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

Read 2026-12-31 02:20 IST. **Three light-tier `p6-` code cards, claimed after p0f-67 went to done** (`4475d124`, 2026-12-31
00:00:46 +0530, confirmed with `git log`; each card's claim commit is later, so each ran the new scripts and tiers).
Times IST, minutes, from commit timestamps: board = `git log -- '*/<id>.md'` here; app = `git log <merge>^1..<merge>^2`
in `ebook-app`; CI = `api.github.com/repos/kindimelokids/ebook-app/actions/runs?per_page=100` (`run_started_at` →
`updated_at`, UTC + 5:30), run pages `https://github.com/kindimelokids/ebook-app/actions/runs/<id>`. Nothing is estimated.
Cards done after p0f-67 but claimed before it closed (e.g. `p6-f03-05b….m1-gathered`, full tier, 2 rounds) are left out; so are
`p6-f02-05a….m1-gathered` and `.m2a`, which were not checked.

| Card (REVIEW tier) | claim → tests | impl | impl → release to review | review | verdict → merge | merge → done | **Total** |
|---|---|---|---|---|---|---|---|
| A `p6-f05-01-write-case-book.m2-case-titles-held` (light, 16 lines) | 1.8 | 0.6 | 11.8 | 6.6 | 8.6 | 8.6 | **38.0** |
| B `p6-f02-02-topic-check.m4-schema-problem-memo` (light, 18 lines) | 3.6 | 0.7 | 13.3 | not separable | (45.3 with review) | 2.9 | **65.8** |
| C `p6-f05-01-write-case-book.m4-length-check-title-test` (light, 0 lines, test only) | 2.3 | none | 10.5 (from tests) | not separable | (12.6 with review) | 1.2 | **26.6** |

Mean total **43.5 min** (median **38.0**; B's two merge-ups inflate the mean) against the 20-minute target of p0f-67 AC6: over on all three (by 18.0, 45.8, 6.6).

Sources per row (all rounds were round 1 PASS; no fix round):

| Card | Timestamps (board commit, app commit, CI run) |
|---|---|
| A | claim `15c160b1` 00:22:23; tests `4d55961` 00:24:09; impl `ce264a2` 00:24:45; CI run [52817926557](https://github.com/kindimelokids/ebook-app/actions/runs/52817926557) 00:25:40 → 00:31:43 (6.0), inside the 11.8 row; pre-flight and release to review `20d4c511` 00:36:33; round 1 PASS commit `2b623a81` 00:43:11; master merged into branch `fc98a3c` 00:43:26, CI run [52821024152](https://github.com/kindimelokids/ebook-app/actions/runs/52821024152) 00:43:32 → 00:51:06 (7.6); app merge `2282d2b` 00:51:46; closure `c7c61fe4` 01:00:23, done `573e9b77` 01:00:25 |
| B | claim `2cd393b0` 00:32:24; tests `0daa299` 00:36:02; impl `9d4fb1b` 00:36:42; CI run [52820388837](https://github.com/kindimelokids/ebook-app/actions/runs/52820388837) 00:39:53 → 00:46:05 (6.2); pre-flight `655f726f` 00:49:49, release to review `80c797e3` 00:50:03; master merged into branch `cd08ab4` 01:07:47 (17.7 min after release), CI run [52825217097](https://github.com/kindimelokids/ebook-app/actions/runs/52825217097) 01:07:55 → 01:15:15 (7.3); merged again `3fcf6c6` 01:22:48, CI run [52827747511](https://github.com/kindimelokids/ebook-app/actions/runs/52827747511) 01:22:53 → 01:29:16 (6.4); app merge `4b2f181` 01:35:22; verdict and closure `a3ee9460` 01:38:14, done `b5947e2b` 01:38:15 |
| C | claim `60895c49` 01:38:54; tests `ce501aa` 01:41:11 (no `src/` change); CI run [52830869594](https://github.com/kindimelokids/ebook-app/actions/runs/52830869594) 01:41:30 → 01:49:09 (7.7); pre-flight `61fee617` 01:51:40, release to review `0a9ac485` 01:51:43; master merged into branch `c10b968` 01:54:43 (3.0 min after release), CI run [52833143212](https://github.com/kindimelokids/ebook-app/actions/runs/52833143212) 01:54:48 → 02:01:11 (6.4); app merge `211e6bd` 02:04:18; verdict and closure `52254484` 02:05:29, done `f90b0967` 02:05:29 |

Not readable, and why:
- **Review time for B and C.** Their verdicts were committed to the board after the merge (B 01:38:14 after merge 01:35:22; C
  02:05:29 after 02:04:18), so no commit says when the reviewer finished. The "review + merge" figures are release → app merge.
  Only A has a verdict commit (00:43:11) before its merge.
- **Split of impl → release between `pre-review.sh --write`, the author's pre-flight text and waiting for CI.** No script log
  is committed; the commit times only bracket it. The branch CI run sits inside it (6.0, 6.2, 7.7).
- **What the 8.6 min of A's merge → done was** (closure line written by hand after `merge-card.sh`): no log committed.
- **`release.sh --merge` time.** None of the three used it: each was `merge-card.sh` by hand with `--tested <sha>`
  (closure lines), so no `release.sh --merge` run exists to time.

**Slowest step: release → merge, including the merge-up and the re-run CI.** Only card A separates verdict → merge (8.6 min);
for B and C the verdict was committed after the merge, so the merge-up may have come before or after it. On all three, the
branch got `origin/master` merged in after release, and a full CI run was waited on again before the merge: A 7.6, B
7.3 + 6.4 (two merge-ups, 13.7), C 6.4. Review plus merge is 15.2 / 45.3 / 12.6 min (mean 24.4, 56% of the mean total); the
author side, claim → release, is 14.2 / 17.6 / 12.8 (mean 14.9). The branch's own CI (6.0-7.7) is a second wait. Even the
test-only card C is 26.6, over the target by 6.6, nearly all of it the same 6.4-min wait and the 7.7-min first CI run.

Earlier row (kept for comparison; not light tier): `p6-f05-03-write-how-to-book`, full tier, 2 rounds, claim → done
62.3 min (claim `1d885278` 23:18:43, done `d16590f5` 00:21:03; review 8.8 + 10.8; CI runs 52809738231, 52813778139).
That card's claim preceded p0f-67's done, so it is not one of the three.

AC3: total 43.5 min against ≤ 20, **over**; the slowest step is release → merge, including the merge-up and the re-run CI. One follow-up
card filed: `p0f-67-faster-card-cycle.m10-post-review-merge-wait`.

## Out of scope

- Changing any script or document: that is the follow-up card's.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-31, 0 items fixed.
- AC1: three light-tier cards A, B, C in §Measured, each step's minutes and the total. Met.
- AC2: each number has its commit, board commit or CI run; unreadable steps marked with why. Met.
- AC3: 43.5 min mean against 20, slowest step named, follow-up card `p0f-67-faster-card-cycle.m10-post-review-merge-wait` filed. Met.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | board/review/p0f-67-faster-card-cycle.m3-measure-the-cycle.md §Measured, "Slowest step"; todo/…m10-post-review-merge-wait.md §Goal | The slowest step is named "verdict → merge", but only card A has a verdict commit before its merge. For A that step is 8.6 min, and its impl → release step is longer at 11.8. For B and C the card's own text says review is "not separable", so the time from release to the app merge (45.3 and 12.6) is not verdict → merge. The 17.7 and 3.0 min gaps before the merge-ups are measured from release, not from the verdict. So "master moved while the card was in review … after review" is not shown for B and C. What the data support is "release → merge, including the merge-up and the re-run CI". | m10 is scoped to the post-verdict wait. Its AC3 will compare a post-verdict number against 15.2 / 45.3 / 12.6, which are release → merge. If a merge-up happened before the verdict, m10 will cut a step the reviewer was not waiting on, and its comparison will not match. |
| 2 | Low | same, "Mean total 43.5" and "Earlier row" | The 43.5 mean includes B at 65.8. Of that, 45.3 min is release → merge with two merge-ups. B's 66-minute total is also the only one where the merge-up came while the reviewer may still have been working. | The mean overstates a typical light card. Low, because the card shows every row. |

Notes:
- 12 board and 12 app commit timestamps match `git log`; every step, total, the 43.5 mean and the 56% share recomputed correctly.
- 5 cited CI runs checked via the API: times, head SHAs and `success` all match. B's two later runs not queried.
- No estimated numbers; each unreadable item says why.
- AC1 selection correct: all three claims after the p0f-67 done commit.
- m10 well-formed; finding 1 is the only reason to reword its Goal.
````

- Fix: none (no Critical/High). Medium 1 and Low 2 folded in this card now (coordinator exception to rule 6, 2026-12-31): the slowest step renamed to release → merge, the median added, `m10` Goal and AC3 reworded.

- Closure: Passed (round 1 `VERDICT: PASS`, one Medium and one Low, both folded), 2026-12-31. Operations card; no merge.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b97dc851 (implementer of `p0f-67-faster-card-cycle`, round 1 fix; owner-delegated 2026-12-30:
  recommended option): filed from the round 1 review. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: row 1 (`p6-f05-03`, 62.3 min, full tier, 2 rounds) measured in §Measured;
  rows 2-3 not readable, only one `p6-` code card had closed since p0f-67. Back to todo: claim again once two more `p6-`
  code cards are in done/ after `d16590f5`, add their rows, then do AC3 (compare, name the slowest step, file the card).
- 2026-12-31 s-Prashants-MacBook-Pro-71328593: released to todo/, claimed as 's-Prashants-MacBook-Pro-7bb55926'. 1 of 3 rows measured; only one p6- code card has closed since p0f-67. Claim again after two more close.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: released to review/ (round 1). measured three light cards; mean 43.5 min; follow-up m10 filed
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: released to done/. round 1 PASS; folds
