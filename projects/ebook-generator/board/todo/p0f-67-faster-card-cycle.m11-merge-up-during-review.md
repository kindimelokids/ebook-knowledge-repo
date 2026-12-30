---
id: p0f-67-faster-card-cycle.m11-merge-up-during-review
title: "Test a merged-up copy of a card's head during review, so the CI re-run overlaps the review"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
modules: [factory/scripts/merge-up.sh, factory/scripts/tests/merge-up.sh, factory/standards/definition-of-done.md, factory/INDEX.md, factory/agents/reviewer-code.md, factory/standards/review-loop.md, factory/agents/implementer.md]
depends_on: [p0f-54-cost-levers.m1-gathered, p0f-55-lean-review.m3-gathered, p0f-64-closers-merge-in-own-worktree.m2-gathered, p0f-67-faster-card-cycle.f2-round2-merge-path, p0f-67-faster-card-cycle.m9-tested-and-refetch, p0f-68-merge-and-review-use-ci, p0f-67-faster-card-cycle.m10-post-review-merge-wait.f1-merge-up-vs-reviewer, p0f-67-faster-card-cycle.m10-post-review-merge-wait.f2-chain-cards-merge-up]
milestone: side
repo: knowledge-repo
severity: Medium
source: p0f-67-faster-card-cycle.m10-post-review-merge-wait §Design, option A (coordinator 2026-12-31: owner's p0f-67 rule applied (every check before push)); review side settled by `.f1-merge-up-vs-reviewer` (owner-delegated 2026-12-31: recommended option)
created: 2026-12-31
claimed_by:
claimed_at:
branch:
---

# p0f-67-faster-card-cycle.m11-merge-up-during-review — test a merged-up copy during review

## INDEX
1. [Goal](#goal)
2. [Design](#design) — why a scratch branch, not the reviewed head; what tells the reviewer which head
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Today the closer merges origin/master into `card/<id>` only after the PASS. It then waits for a full CI run (6.0-7.7
min), and waits again if master moves (m10 §Measured: 7.6 / 13.7 / 6.4 min). After this card, while the card is in
review, the closer runs `factory/scripts/merge-up.sh <id>`, once or as `--watch`. Each time master moves it merges
origin/master into a copy of the card's head on the scratch branch `ci-scratch/<id>` and pushes that branch, so its CI
run overlaps the review. It never writes `card/<id>` or the card's worktree while a round is open, so the head the
reviewer grades, and that head's CI run, stay as they were sent to review. After the PASS, `merge-up.sh <id> --land`
fast-forwards `card/<id>` to the tested copy, and `release.sh <id> done --merge --ci` takes the run already done. Every
check is kept: `merge-card.sh` still refuses unless the full CI run passed on a head that contains main. A split-code
chain card is not served: `merge-up.sh` refuses it (§Design, AC1 (d2)), and it closes as `split-code-cards.md` §Closing
a chain card says.

## Design

Settled by `.f1-merge-up-vs-reviewer` (m10 round 2, finding 1: the filed design merged into and pushed the head and
worktree under review).

**Chosen: the merge-up goes to a scratch branch during review; `card/<id>` moves only after a PASS.** The recommended
option, "push only between rounds", would protect the reviewer, but for a one-round card the only moment between rounds
is after the PASS, which is today's merge-up: the gain would be nearly zero on the common case. A scratch branch keeps
the overlap and still never moves the head under review:
- **Its own ref.** `test.yml:8` already runs on `ci-scratch/**`. Its concurrency group is per ref (`test.yml:10-13`,
  `test-${{ github.ref }}`), so a push to `ci-scratch/<id>` never cancels `card/<id>`'s run of the head sent to review.
- **Its own commit and files.** The merge is made in a scratch worktree that the script makes and removes in the same
  run, never in the card's worktree. The reviewer's `pre-review.sh <id> <app-worktree> --tests` reads unchanged files, and
  `card/<id>`'s head stays the head sent to review.
- **The merge check holds unchanged.** `release.sh:355-370` and `merge-card.sh:168-178` match the run page by commit
  (`/commit/<sha>` must be `card/<id>`'s head), not by branch. Once `--land` has fast-forwarded `card/<id>` to the scratch
  commit U, the `ci-scratch/<id>` run of U is the run of `card/<id>`'s head, and U contains main.
- **No force push.** Each new scratch commit descends from the branch's previous head, from `card/<id>`'s head and from
  origin's main. So every push to `ci-scratch/<id>` is a fast-forward, and so is `--land`'s push to `card/<id>`. The
  branch is deleted once the card is closed (`--clean`). That keeps `README-ci.md:37`: a `ci-scratch/**` branch is
  never merged and is deleted after. Its commit reaches master only through `card/<id>`, after a PASS.
- **What it lands is what passed.** `--land` fast-forwards only if U's tree equals the tree of merging origin's main into
  `card/<id>`'s head. Otherwise it falls back to that direct merge. So the reviewed diff, plus main, is exactly what lands.

**Split-code chain cards are refused.** Settled by `.f2-chain-cards-merge-up` (m10 round 2, finding 2; owner-delegated
2026-12-31: recommended option). Everything above assumes the reviewer's base is main, and for a chain card it is not:
`pre-review.sh:92-97` grades it against the chain's tip (`chain.sh --tip <id>`). Main merged into its head (by `--land`,
or into the head of a later round or a later chain card started from it) would put every main commit since the tip into
the `<tip>...HEAD` diff: false "outside its modules" FAILs and a wrong tier. Nor does a chain card take main today: it
closes by "only push it", and the chain merges as one, by the card that passes last (`split-code-cards.md` §Closing a
chain card, rules 1, 3-5). So `merge-up.sh` asks what `pre-review.sh` asks, `chain.sh --tip <id>`, before it does anything:
- exit 3 (in no chain): it goes on;
- exit 0 (a chain card): it exits 1, nothing done, and says that a split-code chain card closes by
  `split-code-cards.md` §Closing a chain card, without merge-up;
- any other exit (the chain cannot be read): it exits 1 the same way, with `chain.sh`'s message. It cannot tell, so it
  never merges on a guess.

The default mode, `--watch` and `--land` ask. `--clean` does not: a card served while in no chain may have split since,
and its `ci-scratch/<id>` must still go. **`--clean` deletes `ci-scratch/<id>` whenever the card is closed**: in `done/`
on origin/master's board (read as `--watch` reads it), merged or not: a PASS, a split, an accepted limitation, or a chain
card closed unmerged under split-code-cards.md rule 1 (m11.f2 round 1 M1, coordinator exception to rule 6, 2026-12-31).
It does not wait for `card/<id>` in main: deleting a scratch branch writes nothing else, and nothing reads it once the
card is closed (the merge, if any, came before the release).

**Every place that tells a reviewer which head and CI run to read:**

| Place | What it says | m11 |
|---|---|---|
| `factory/agents/reviewer-code.md:107-111` | run `pre-review.sh <id> <app-worktree> --tests`; CI "Success on the head under review"; missing or failed is a High | **edits** (AC4): names the head and the branch whose run to read |
| `factory/standards/review-loop.md:116-117` | "Success on the head sent to review (the reviewer reads its page)" | **edits** (AC4): the same, one sentence |
| `factory/scripts/pre-review.sh` usage (line 5), `<app-worktree>` | grades `<base>...HEAD` of the worktree it is given; `<base>` is main, or the chain's tip for a split-code chain card (`pre-review.sh:92-97`) | **no change**: nothing writes the card's worktree or `card/<id>` during a round (AC1 (a), (f)), so the worktree the reviewer passes still holds the head sent to review; a chain card is refused (AC1 (d2)), so its `<tip>...HEAD` never takes main's commits |
| `release.sh:367`, `merge-card.sh:176` hint "Give the run of that head: `actions?query=branch%3Acard%2F<id>`" | a closer's hint after a refusal, not a reviewer's instruction | **no change**: the check is by commit; `--land` prints the URL to give |
| `factory/standards/definition-of-done.md` §Closing order | the closer's steps | **edits** (AC3) |

**Gain, restated.** The CI run's timing is the same as m10 §Design option A, so the gain is too. It saves up to one full
run (6.0-7.7 min) per merge, when master moved at least one run's length before the PASS. m10 §Design estimates about
7 / 7 (if B's verdict was in by 01:22) / 3 min on cards A / B / C. The gain is smaller when master moves later in the
review, because the closer waits for the rest of the `ci-scratch/<id>` run. It is zero when master moves after the last
merge-up, or when no session watches. It costs one `ci-scratch/<id>` run per merge-up, plus one `card/<id>` run of the
same commit at `--land`, which nobody waits for. Standard GitHub-hosted runners are free for public repositories
(https://docs.github.com/en/billing/managing-billing-for-github-actions/about-billing-for-github-actions).

## Acceptance criteria

- [ ] AC1 — Test first. `factory/scripts/tests/merge-up.sh` runs against a scratch app, origin, knowledge-repo origin
  and card worktree, in the style of `tests/merge-card.sh` (its `kr_origin`). It is committed and failing before
  `merge-up.sh` exists. "The card's worktree" is the one `git worktree list` shows with `card/<id>` checked out, made
  by whichever knowledge-repo checkout (`WT_ROOT` differs per checkout, lib.sh:15). In every case, the test records
  `card/<id>` (local and origin) and the card's worktree (HEAD, index, `git status --porcelain`, a file checksum) before
  the run, and checks them after. For a card in `review/` and in no split-code chain (all but (d2)):
  - (a) `ci-scratch/<id>` (or, if it is absent, `card/<id>`'s head) lacks a commit of origin's main or of `card/<id>`'s
    head, and the merge is clean. A merge commit U is pushed to `origin ci-scratch/<id>`. It contains `card/<id>`'s
    head and origin's main. `card/<id>` and the card's worktree are unchanged, and no scratch worktree is left. It
    exits 0 and prints U and `actions?query=branch%3Aci-scratch%2F<id>`.
  - (a2) Round 2 (m10.f1 round 1 M2): after a round-1 FAIL the author's new head H2 is on `card/<id>`, and main has not
    moved since U1 (H1 plus main). The merge-up merges H2 into `ci-scratch/<id>`, so the new U2 contains H2 and main;
    the push is a fast-forward; exit 0. Its tree equals the tree of merging main into H2, so (g)'s fast-forward applies.
  - (b) `ci-scratch/<id>` already contains `card/<id>`'s head and origin's main: nothing is pushed; exit 0, `current`.
  - (c) A conflict: nothing is pushed or left behind, `card/<id>` and the card's worktree are unchanged, and the card
    stays in `review/`. It exits 4.
  - (d) Bad usage, or a card not in `review/`: exit 1, nothing done.
  - (d2) A split-code chain card (`.f2-chain-cards-merge-up`). The fixture, in the style of `tests/chain.sh` (`code()`,
    `branch()`): a closed code card `r` in `done/` with `card/r` on the app origin, and its fix card `r.f1-x`
    (`parent: r`) in `review/`, its `card/r.f1-x` started from `card/r`, with a PASS recorded; origin's main has moved.
    `merge-up.sh r.f1-x`, `--watch` and `--land` each exit 1 and name `split-code-cards.md` §Closing a chain card;
    nothing is pushed (no `ci-scratch/r.f1-x` on origin), and `card/r.f1-x` and its worktree are unchanged. A card in
    `review/` whose `parent:` names a card on no column (`chain.sh --tip` exit 1) is refused the same way. The (a)
    card, in no chain (`chain.sh --tip` exit 3), is served in the same fixture.
  - (e) Main moves twice: the second push fast-forwards `ci-scratch/<id>`. If origin's `ci-scratch/<id>` moved under it,
    nothing is pushed and it exits 7.
  - (f) `--watch` (poll interval `FACTORY_MERGE_UP_POLL`, which the test sets short): two moves of main during one watch
    give two pushes to `ci-scratch/<id>`, and `card/<id>` never moves. Each poll fetches the knowledge repo and reads the
    card's column on origin/master's board, not the local checkout's (m10.f1 round 1 M3). The loop ends with 0 when the
    card has left `review/` there, or with the code of a failed merge-up. Test: another checkout releases the card and
    pushes, the watcher's checkout is not pulled; the watch ends within two polls, and after `--clean` no
    `ci-scratch/<id>` comes back.
  - (g) `--land` exits 1 with nothing done when the card is not in `review/`, when its current round has no recorded
    PASS (lib.sh `this_round`, the reader `release.sh` uses: no verdict yet, FAIL or BLOCKED), or when the card's
    worktree is dirty. It works in the card's worktree, found with `git worktree list` (m10.f1 round 1 M1). If there is
    none, it works in a fresh scratch worktree of `card/<id>` that it makes and removes in the same run. After a PASS:
    - if U is current and its tree equals the tree of merging origin's main into `card/<id>`'s head, `card/<id>` is
      fast-forwarded to U and pushed. It exits 0 and prints U and the `ci-scratch/<id>` run URL query;
    - otherwise (no `ci-scratch/<id>`, a stale one, or a tree that differs) it merges origin's main into `card/<id>`,
      as today's closer does, pushes, and prints the `card/<id>` query; a conflict aborts it, exit 4.
    - Tests: the card's worktree lies under another checkout's `WT_ROOT` (it is found and used); there is no card
      worktree (the scratch one is used and none is left).
  - (h) `--clean` deletes `origin ci-scratch/<id>` when the card is in `done/` on origin/master's board (exit 0, also
    when the branch is already gone), and changes nothing else (`card/<id>` local and origin, the card's worktree). Card
    not in `done/` there: exit 1, the branch kept. Tests: a card that passed and merged; a card served in no chain that
    then split (in `done/`, `card/<id>` not in main, its fix card open): its `ci-scratch/<id>` goes, `card/<id>`
    unchanged; a chain card closed unmerged under rule 1 with no `ci-scratch/<id>`: exit 0, nothing done.
  - (i) After (g)'s fast-forward, `merge-card.sh <id> --ci <url>` (unedited, with the fake curl of
    `tests/merge-card.sh:42-45` serving a page whose commit is U) passes its commit check.
- [ ] AC2 — No check moves. `merge-card.sh` is not edited, and its `--ci`/`--tested` refusals in `tests/merge-card.sh`
  pass unchanged. The merge still needs the full CI run (`tsc --noEmit`, `npm test`, `next build`, `test.yml`) showing
  Success on a head that contains main, before anything is pushed to app master. No `git push` line in `merge-up.sh`
  has `--force`, `-f`, `--force-with-lease` or a `+` refspec. The test greps only lines that contain `push`, so
  `git worktree remove --force`, used for cleanup, is allowed. `merge-up.sh` writes `card/<id>` only in `--land`. Every
  file in `factory/scripts/tests/` exits 0 under /bin/bash 3.2.
- [ ] AC3 — `definition-of-done.md` §Closing order says:
  - while the card is in review, the closer session (the session that will merge the card, normally the coordinator)
    runs `merge-up.sh <id> --watch` in the background. It writes only `ci-scratch/<id>`. If no session is watching,
    `--land` falls back to the direct merge-up, and nothing is lost but the gain;
  - after step 1's PASS and before step 2, run `merge-up.sh <id> --land`, then give `release.sh --merge --ci` the run
    it prints, waiting for that run if it is still going. A land is not a fix to `card/<id>`: the card is in no chain,
    so the base `pre-review.sh` graded is main, and the land's diff against main is the PASSed diff; it does not reopen
    review;
  - a split-code chain card has no merge-up step (`merge-up.sh` refuses it): it closes as `split-code-cards.md`
    §Closing a chain card says, and its reviewed diff stays `<chain tip>...card/<id>`;
  - a conflict (exit 4) goes back to the author as a new round, never resolved by the closer;
  - after step 5, at every closure, run `merge-up.sh <id> --clean`: a PASS, a split, an accepted limitation, and a
    chain card's rule-1 close (unmerged) alike. It exits 0 when there is no `ci-scratch/<id>`.

  `implementer.md`'s closing summary (step 7, "after a PASS, `release.sh <id> done --merge` ...", lines 63-66) names
  `merge-up.sh <id> --land` before it and points to DoD for the rest (m10.f1 round 1 L5). `factory/INDEX.md` lists
  `merge-up.sh` and its test. `merge-up.sh`'s header has its modes and exit codes (0, 1, 4, 7).
- [ ] AC4 — The review side names the head. `reviewer-code.md`'s "Run the card's tests" item and `review-loop.md` §Review
  depth's CI sentence each say, in one or two sentences:
  - the head under review is `card/<id>`'s head as sent to review, and nothing moves it while a round is open
    (`merge-up.sh` writes only `ci-scratch/<id>` until a PASS);
  - read that head's run on `card/<id>` (`actions?query=branch%3Acard%2F<id>`), never a `ci-scratch/<id>` run, which is
    the closer's.

  These sentences go with p0f-68's AC3 wording on the same lines (it is in `depends_on`), not against it.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/done/p0f-67-faster-card-cycle.m10-post-review-merge-wait.md` §Finding, §Design | the rule, the measurements, why A and not C |
| `projects/ebook-generator/board/done/p0f-67-faster-card-cycle.m10-post-review-merge-wait.f1-merge-up-vs-reviewer.md` §The finding | the reviewer conflict this design avoids |
| `factory/scripts/merge-card.sh` (header, the `--ci` block) | the pre-push check that stays; style of exit codes; read only |
| `factory/scripts/release.sh` lines 351-371 | the `--ci` check by commit that `--land` feeds; read only |
| `factory/scripts/tests/merge-card.sh` (its scratch-repo setup, the fake curl at 42-45) | the fixture pattern to copy; read only |
| `factory/scripts/lib.sh` (`WT_ROOT`, `card_column`, `app_git`, `this_round`) | worktree path, board lookup, verdict reader; read only |
| `factory/scripts/chain.sh` header comment, from `# Usage:` through the `# Exit codes:` block | the chain check, AC1 (d2); read only |
| `factory/scripts/pre-review.sh` lines 91-97 | how it calls `chain.sh --tip` and reads its exit; copy it; read only |
| `factory/standards/split-code-cards.md` §Closing a chain card | why chain cards are refused; the message names it |
| `factory/scripts/tests/chain.sh` lines 11-19, 119-130 (`code()`, `branch()`) | the chain fixture for (d2); read only |
| `../ebook-app/.github/workflows/test.yml` lines 1-13 | the `ci-scratch/**` trigger and the per-ref concurrency; read only |
| `factory/standards/definition-of-done.md` §Closing order | where the steps go |
| `factory/agents/reviewer-code.md` lines 105-112 | AC4's sentence |
| `factory/agents/implementer.md` lines 60-68 | AC3's closing-summary line |
| `factory/standards/review-loop.md` lines 114-119 | AC4's sentence |
| `factory/INDEX.md` §scripts table (the `merge-card.sh` rows) | where the new script's rows go |

## Out of scope

- Moving any check after the push (option C): rejected in m10 §Design, by the owner's p0f-67 rule.
- The re-measure: `p0f-67-faster-card-cycle.m12-remeasure-after-m11`.
- A merge queue (option B), batch merges (option D): rejected in m10 §Design.
- Serving a split-code chain card (the chain's last card, say, which merges the chain): refused, §Design and AC1 (d2).
  Its diff base is the chain's tip, and the chain merges as one (`split-code-cards.md` §Closing a chain card).
- `ebook-app/.github/README-ci.md:37` names only the red-run use of `ci-scratch/**`. This use keeps its rule (never
  merged, deleted after), and rewording it is an app-repo edit.
- `cleanup.sh` reporting a `ci-scratch/<id>` left by a skipped `--clean`. It is held by `p0f-64…m2` and `p0f-53`; the
  branch is visible on origin, and the DoD step names it.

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
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef (`.f1-merge-up-vs-reviewer`): redesigned so that no merge-up moves the head or worktree under review.
  During review it pushes `ci-scratch/<id>`; after a PASS, `--land` fast-forwards `card/<id>` (§Design says why this, not "push only
  between rounds"). Added `reviewer-code.md` and `review-loop.md` to modules (AC4). Their open holders, p0f-68, p0f-54.m1 (`factory/agents`),
  p0f-55.m3 and f2-round2-merge-path, were already in `depends_on`. Gain restated. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: `.f1` round 1 PASS; its 3 Medium and 2 Low folded here (coordinator exception to rule 6,
  2026-12-31: cheap text edits to a todo card not yet built). M1: `--land` finds the card's worktree with `git worktree list`, or uses a
  scratch one (AC1 (g), tests). M2: the round-2 case (a2). M3: `--watch` reads origin/master's board on each poll (AC1 (f), test). L4: the
  force grep is narrowed to push lines (AC2). L5: `implementer.md` added to modules (AC3 line); its open holders, p0f-54.m1
  (`factory/agents`), f2-round2-merge-path and p0f-68, are already in `depends_on`. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef (`.f2-chain-cards-merge-up`): split-code chain cards are refused (owner-delegated 2026-12-31:
  recommended option). §Design says why and how (`chain.sh --tip`, as `pre-review.sh` asks); AC1 (d2) tests it; AC3's land sentence is
  limited to cards in no chain, and a chain card has no merge-up step; the pre-review table row names both bases; Goal and Out of scope
  updated; four read-only Files to load added. Modules and `depends_on` unchanged. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-6ecbcbef: `.f2` round 1 PASS; its 1 Medium and 1 Low folded here (coordinator exception to rule 6,
  2026-12-31). M1: `--clean` deletes `ci-scratch/<id>` whenever the card is in `done/` on origin/master's board, merged or not
  (§Design, AC1 (h) with split and rule-1 tests, AC3 "at every closure"). L2: `chain.sh` named by its header comment, not lines. Not claimed.
