---
id: p0f-67-faster-card-cycle.m11-merge-up-during-review
title: "Keep a card's branch current with app master during review, so the CI re-run overlaps the review"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
modules: [factory/scripts/merge-up.sh, factory/scripts/tests/merge-up.sh, factory/standards/definition-of-done.md, factory/INDEX.md]
depends_on: [p0f-54-cost-levers.m1-gathered, p0f-55-lean-review.m3-gathered, p0f-64-closers-merge-in-own-worktree.m2-gathered, p0f-67-faster-card-cycle.f2-round2-merge-path, p0f-67-faster-card-cycle.m9-tested-and-refetch, p0f-68-merge-and-review-use-ci, p0f-67-faster-card-cycle.m10-post-review-merge-wait.f1-merge-up-vs-reviewer, p0f-67-faster-card-cycle.m10-post-review-merge-wait.f2-chain-cards-merge-up]
milestone: side
repo: knowledge-repo
severity: Medium
source: p0f-67-faster-card-cycle.m10-post-review-merge-wait §Design, option A (coordinator 2026-12-31: owner's p0f-67 rule applied (every check before push))
created: 2026-12-31
claimed_by:
claimed_at:
branch:
---

# p0f-67-faster-card-cycle.m11-merge-up-during-review — keep the branch current during review

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Today the closer merges origin/master into `card/<id>` only after the PASS. It then waits for a full CI run (6.0-7.7
min), and waits again if master moves (m10 §Measured: 7.6 / 13.7 / 6.4 min). After this card, the closer runs
`factory/scripts/merge-up.sh <id>` while the card is in review, once or as `--watch`. Each time master moves it merges
origin/master into the branch and pushes, so the CI re-run overlaps the review. Just before the merge it runs once
more. Every check is kept: `merge-card.sh` still refuses unless the full CI run passed on a head that contains main.

## Acceptance criteria

- [ ] AC1 — Test first. `factory/scripts/tests/merge-up.sh` runs against a scratch app, origin and card worktree, in the
  style of `tests/merge-card.sh`. It is committed and failing before `merge-up.sh` exists. Cases, for a card in
  `review/` whose worktree (`worktree.sh`'s `WT_ROOT/<id>`) is clean:
  - (a) origin's main has a commit the branch lacks and the merge is clean → a merge commit is made in the card's
    worktree and pushed to `origin card/<id>`. The local and origin heads are equal. It exits 0 and prints the new head
    and the CI query URL `actions?query=branch%3Acard%2F<id>`.
  - (b) The branch already contains main → nothing is changed or pushed; it exits 0 with `current`.
  - (c) A conflict → the merge is aborted and the branch, worktree and origin are as before; it exits 4.
  - (d) A dirty worktree, or a card not in `review/` → it exits 1 and nothing is done.
  - (e) The push is refused because `origin card/<id>` moved → the local merge is undone, nothing is pushed, it exits 7.
  - (f) `--watch` (poll interval `FACTORY_MERGE_UP_POLL`, which the test sets short): two moves of main during one watch
    give two merge-ups, and the loop ends with 0 when the card leaves `review/`, or with the code of a failed merge-up.
- [ ] AC2 — No check moves. `merge-card.sh` is not edited, and its `--ci`/`--tested` refusals in `tests/merge-card.sh`
  pass unchanged. The merge still needs the full CI run (`tsc --noEmit`, `npm test`, `next build`, `test.yml`) showing
  Success on a head that contains main, before anything is pushed to app master. Every file in
  `factory/scripts/tests/` exits 0 under /bin/bash 3.2.
- [ ] AC3 — `definition-of-done.md` §Closing order says, between steps 1 and 2:
  - while the card is in review, the closer session (the session that will merge the card, normally the coordinator)
    runs `merge-up.sh <id> --watch` in the background; if no session is watching, the card falls back to today's single
    merge-up before the merge, and nothing is lost but the gain;
  - just before step 2, `merge-up.sh <id>` once more, waiting for that head's CI run if it merged anything;
  - a conflict (exit 4) goes back to the author as a new round, never resolved by the closer;
  - the reviewer grades `main...card/<id>`, so a merge-up commit is not a change to the card.

  `factory/INDEX.md` lists `merge-up.sh` and its test, and `merge-up.sh`'s header has its exit codes.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/*/p0f-67-faster-card-cycle.m10-post-review-merge-wait.md` §Finding, §Design | the rule, the measurements, why A and not C |
| `factory/scripts/merge-card.sh` (header, the `--ci` block) | the pre-push check that stays; style of exit codes; read only |
| `factory/scripts/tests/merge-card.sh` (its scratch-repo setup) | the fixture pattern to copy; read only |
| `factory/scripts/lib.sh` (`WT_ROOT`, `card_column`, `app_git`) | worktree path and board lookup; read only |
| `factory/standards/definition-of-done.md` §Closing order | where the step goes |
| `factory/INDEX.md` §scripts table (the `merge-card.sh` rows) | where the new script's rows go |

## Out of scope

- Moving any check after the push (option C) → rejected in m10 §Design: the owner's p0f-67 rule.
- The re-measure → `p0f-67-faster-card-cycle.m12-remeasure-after-m11`.
- A merge queue (option B), batch merges (option D) → rejected in m10 §Design.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef (implementer of `p0f-67-faster-card-cycle.m10-post-review-merge-wait`): filed from m10 §Design, option C.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: rewritten for option A after m10's round 1 FAIL (coordinator 2026-12-31: owner's p0f-67
  rule applied (every check before push)). Renamed from `m11-disjoint-merge-no-ci-rerun`. `depends_on` lists every open card holding
  one of its modules. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: m10 round 2 split into `.f1-merge-up-vs-reviewer` and `.f2-chain-cards-merge-up`; this card now
  depends on both (they fix its design first). Folded m10 round 2 M3 (`factory/INDEX.md` in Files to load), M4 (the closer session runs
  `--watch`, fallback stated) and L5 (done card `p0f-66-pre-review-check.m2-…` dropped from `depends_on`), coordinator exception to rule 6, 2026-12-31.
