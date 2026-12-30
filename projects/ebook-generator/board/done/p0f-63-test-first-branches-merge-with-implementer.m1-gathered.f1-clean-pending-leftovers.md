---
id: p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers
title: "Take the done cards' ids off the live tests/PENDING lines, and drop their exemptions from pending-rule.sh"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/tests/PENDING, factory/scripts/tests/pending-rule.sh]
depends_on: [p0f-63-test-first-branches-merge-with-implementer.m1-gathered]
milestone: side
repo: both
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-31T00:33:38+0530
branch: card/p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers — the two lines that predate the rule

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`pending-rule.sh` (check (b)) fails a `tests/PENDING` line that names a card in `done/`. Two live lines on app master did so before the
rule existed: `tests/f02-quote` names `p6-f02-06-catalog-quote` and `tests/f02-pay` names `p6-f02-07-per-book-payment`. So that
the check is not red on its first run, the script lists exactly those two pairs in `LEFTOVERS`. This card, which the parent's AC6 names
("by this card via an app card"), removes the two ids from the app and the two entries from the script. Whichever implementer
card (p6-f02-09, p6-f02-11) removes an id first makes this card's edit of that line a no-op.

## Acceptance criteria

- [ ] AC1 — In `ebook-app/tests/PENDING` on app master, no line names a card that is in `done/`: the ids `p6-f02-06-catalog-quote` and
  `p6-f02-07-per-book-payment` are gone from their lines (if the other card on the line is still open, the line stays; a line with no
  open id is deleted). Nothing else in the file changes. `npm test` in the app passes.
- [ ] AC2 — `LEFTOVERS` in `factory/scripts/tests/pending-rule.sh` is empty (`LEFTOVERS=''`) and `bash factory/scripts/tests/pending-rule.sh`
  exits 0 with it empty.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/tests/pending-rule.sh` (the header and `LEFTOVERS`) | what to drop |
| `ebook-app/tests/PENDING` | the lines |

## Out of scope

- Any suite, any other module, the header text of `tests/PENDING`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation and factory script items) on 2026-12-31, 0 items fixed. App CI, full suite on `2986069`: https://github.com/kindimelokids/ebook-app/actions/runs/52820087149, Success.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers at `2986069` (base `f9a2b3e`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 0 file(s), 0 pass, 0 fail.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | app `card/<id>` `2986069`: `tests/PENDING:10-11` now `tests/f02-quote  p6-f02-09-price-shown-and-held` and `tests/f02-pay  p6-f02-11-pay-accepts-order` (both lines keep an open id); `git diff origin/master...HEAD` is those two lines only; `npm test` (full suite) passed in CI on this head: https://github.com/kindimelokids/ebook-app/actions/runs/52820087149 (Success); locally 1195 tests, 1083 pass, 111 skipped (the five PENDING suites), 1 fail: `test/worker-entry.test.ts` AC4 "SIGTERM to the dev runner" (1 s timer, under load from parallel sessions), which passes alone (23/23) and is outside this diff | yes |
  | AC2 | knowledge-repo `card/<id>` `fd3f5ea7`: `pending-rule.sh:34` `LEFTOVERS=''`, self-test `LEFTOVERS is empty` (red at `19a287ac`, green at `fd3f5ea7`); `FACTORY_APP_ROOT=<scratch app whose origin/master is 2986069> /bin/bash factory/scripts/tests/pending-rule.sh --card <id>`: 30 ok, 0 FAIL, exit 0. Against the real app it stays red (exit 1, the two origin/master lines) until the app branch merges: see the handoff log | yes, once merged |

  ```
  pre-review p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-28/p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) no commit touches src/, so there is nothing the tests must precede
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 0 test file(s) are this card's: none
  PASS (t) no test file is this card's, so none ran
  REVIEW light (effort medium): 0 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | knowledge-repo card's handoff log (closing order entry) | The second closing step (merge the knowledge-repo branch after `release.sh <id> done --merge`) is manual and happens after the card is already in `done/`. No script ties the two together. | If the closing session stops after step 1, the card sits in `done/` while master still has the two-entry `LEFTOVERS`, so AC2 never lands on master. Nothing turns red, because the unused exemptions match nothing. The risk is lower because the order is written down on the card. |
| 2 | Low | factory/scripts/tests/pending-rule.sh:12-13 (branch) | The new header comment breaks the card id across two lines (`...-implementer` / `# .m1-gathered...`). | Searching the repo for the full card id will not find this comment. Wording only. |

Notes:
- Scope: app 2986069 changes only `tests/PENDING` lines 10-11; knowledge repo 19a287ac and fd3f5ea7 change only `pending-rule.sh`. Light tier.
- All 8 PENDING ids left are in todo/; both done ids gone; no conflicts expected.
- pending-rule.sh against a scratch app at 2986069: branch script exit 0; against the real app exit 1 on lines 10-11 as predicted; master's script against the scratch app exit 0. App-first order is sound.
- Self-test catches a future exemption (exit 1).
- CI run 52820087149 success on 2986069; the worker-entry SIGTERM failure is outside the diff.
````

- Closure: Passed (round 1, `VERDICT: PASS`), 2026-12-31. Merged by `release.sh --merge` as `751642e` on the app's master; `merge-card.sh` ran `npx tsc --noEmit` on the merge result, and the full suite passed in CI on the branch head, the same tree (https://github.com/kindimelokids/ebook-app/actions/runs/52824879101).
## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: seeded by the parent's AC6 (owner-delegated 2026-12-30: recommended option: ship the check with a two-entry exemption list now, clean the app by this card). Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: pre-review at `2986069`: OK, all checks passed; the card's tests 0 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: done, for review. **Two branches, one per repo, both `card/<id>`**: the app's (`2986069`, `tests/PENDING` loses the two done ids) and the knowledge repo's (`19a287ac` red self-test `LEFTOVERS is empty`, `fd3f5ea7` `LEFTOVERS=''`), pushed to origin. The script change is on a knowledge-repo branch, not master, because with `LEFTOVERS=''` the script's real run reads the app's origin/master, which still names the two done cards until the app branch merges; on master it would be red for every session in between, and the reviewer of any card fails it while `pending-rule.sh` is red on origin/master. **Review** both: in the app `git diff origin/master...origin/card/<id>`, in this repo `git diff master...origin/card/<id>` (one file, `factory/scripts/tests/pending-rule.sh`). **Closing order after PASS**: (1) `release.sh <id> done --merge ...` merges the app branch; (2) then, in this repo on master, `git merge --no-ff origin/card/<id>` (or cherry-pick `19a287ac fd3f5ea7`), run `/bin/bash factory/scripts/tests/pending-rule.sh` (exit 0 expected), push, delete the knowledge-repo branch. Never the other way round. Self-tests under /bin/bash 3.2: before 27 ok; red commit 27 ok + 1 FAIL; after, against a scratch app with the card merged, 30 ok / 0 FAIL (`--card <id>` adds two).
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-7bb55926'. app card/<id> 2986069 (CI Success 52820087149) + knowledge-repo card/<id> fd3f5ea7 (LEFTOVERS=''); merge the app branch first, then the knowledge-repo branch: see handoff log
- 2026-12-31 s-Prashants-MacBook-Pro-77b1158a: released to done/, claimed as 's-Prashants-MacBook-Pro-7bb55926'; merged card/p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers as `751642e` on master (merge-card.sh). coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52824879101
