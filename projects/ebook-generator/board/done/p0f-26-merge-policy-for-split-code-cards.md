---
id: p0f-26-merge-policy-for-split-code-cards
title: Decide whether a code card that closes by splitting merges its branch
phase: 0
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: found while working p0f-19-universal-gate-vs-split, 2026-12-19
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T10:04:50+0530
branch: 
review_round: 2
review_lines: 1
---

# p0f-26-merge-policy-for-split-code-cards — Decide whether a code card that closes by splitting merges its branch

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Decisions](#decisions) — the owner's rule, three delegated choices, and two points of this card
4. [Paper walk-through](#paper-walk-through) — AC3, for a Critical finding
5. [Files to load](#files-to-load)
6. [Out of scope](#out-of-scope)
7. [Pre-flight](#pre-flight) — round 1 findings table, then the AC table
8. [Review](#review)
9. [Handoff log](#handoff-log)

## Goal

The universal gate requires "branch merged and deleted" for every card, and a split
closes the parent to `done/`. For a code card that means merging a branch with a known
Critical or High defect into the app's main branch. No document says whether that is
intended, or where the fix card should branch from if it is not. No code card exists
yet, so nothing is wrong today. Settle it before Phase 6.

## Acceptance criteria

- [x] AC1 — The owner's decision is recorded with its date: merge, hold the branch
      for the fix card, or depend on severity.
- [ ] AC2 (→ `p0f-26-merge-policy-for-split-code-cards.f1-chain-includes-risk-fixes`, `.f2-merge-only-when-none-open`, `.f3-claim-path-reads-skip-rule`) — `definition-of-done.md`, `review-loop.md#the-split`, `implementer.md`
      and `skills/cleanup/SKILL.md` state the same rule.
- [ ] AC3 (→ `p0f-26-merge-policy-for-split-code-cards.f1-chain-includes-risk-fixes`, `.f2-merge-only-when-none-open`) — Following the rule literally, the parent can close and the fix card can
      start; walked through on paper for a Critical finding.

## Decisions

- **AC1, the owner's own (2026-12-23, HANDOFF §Decisions, closing Q1):** hold the branch. A split
  code card's branch never merges with its known defect; the fix card branches from it, and both
  merge together once the fix passes. Main never holds a known Critical/High. Not re-asked.
- **Depth guard — owner-delegated 2026-12-29: recommended option.** The owner's row names only the
  split. Options weighed: (1, chosen) still never merge: the branch stays pushed, the `risk-` card
  starts from the chain's tip (the accepted card itself) and merges the chain when it passes; keeps the owner's rule literally true, at the
  cost of a branch that may drift from main while the `risk-` card waits. (2) Merge at acceptance,
  the defect in Known gaps: breaks the owner's rule. (3) Discard the branch: loses the scope that
  passed. Recorded as a HANDOFF §Decisions row for the owner's bulk review.
- **Several children of one parent — owner-delegated 2026-12-29: recommended option.** `split.sh`
  gives every fix and `risk-` card the parent's modules, so module exclusivity already runs a chain
  one card at a time. Options weighed: (1, chosen) each child starts from the chain card that closed
  last, so history is one line and the last card to pass merges everything; (2) each child starts
  from the parent and the last merges all sibling branches at once: an unreviewed merge resolution
  lands on main; (3) only one fix card per parent: contradicts `split.sh`, which files one per finding.
  Its own HANDOFF §Decisions row since round 1.
- **The held scope (round 1, High 3) — owner-delegated 2026-12-29: recommended option.**
  `claim.sh` counts a card in `done/` as finished and its modules as free, and chain cards reach
  `done/` unmerged. Options weighed: (a) a factory code change: `claim.sh`/`lib.sh` refuse a card
  whose `depends_on` names a closed but unmerged chain card, and hold an open chain's modules; sure,
  but this card may not write code and it does not exist yet. (b) A rule by hand: the closing
  session lists the open chain in HANDOFF Known gaps, re-points dependents to the chain's open card
  and claims that card next; every session skips a card touching an open chain; works today, but
  relies on reading. (c) Accept the risk: rejected, it is the unreviewed-merge outcome the
  several-children choice rejected. **Chosen: (b) now, (a) later and required**; when (a) lands the
  HANDOFF check before claiming retires. (a) needs its own factory code card: Out of scope.
- **Point 1, `implementer.md` has no merge step.** It points at §Closing order (Method step 6), and
  its step 1, `worktree.sh create`, is exactly the step a fix card does differently. So it is kept
  in AC2's list: step 1 says a fix or `risk-` card makes its branch at `origin/card/<last>` first,
  and step 6 says a split card, or one passing while its chain is open, only pushes.
- **Where the rule lives (round 1).** `definition-of-done.md` was at 300 lines, so the rules moved to
  a new standard, `factory/standards/split-code-cards.md` (index-first.md §Size limits: split by
  reason to read). Every other file states the rule in one line, in the same words, and links it.
- **Point 2, `worktree.sh create` and the base.** Read on 2026-12-29: it reuses `card/<id>` if that
  branch exists, else branches from the app checkout's current branch. So no `--from` option is
  needed: the standard tells the author to make the branch first with `git branch --no-track
  card/<child> origin/card/<last>`. `--no-track` matters: without it git sets the parent's branch as
  upstream (seen in the run below). Run in a scratch pair of repos (not committed; see the walk).

## Paper walk-through

Rule names are `split-code-cards.md`'s sections. Card `c1` (code) on `card/c1`; round 2 FAILs with
Critical X. `split.sh c1 x` files `c1.f1-x` in `todo/` (same modules, `parent: c1`).

1. `c1` closes (§Closing rule 1): push `card/c1`, do not merge; the gate's merge item unticked with
   `-> c1.f1-x`; §The held scope: HANDOFF Known gaps gets `Open code chain c1: open card c1.f1-x`,
   dependents of `c1` are re-pointed to `c1.f1-x`; `release.sh c1 done` finds the SPLIT marker.
   `cleanup.sh --card c1 --apply` removes the worktree. The parent has closed.
2. The same session claims `c1.f1-x` next. Closed chain cards: `c1`, so the tip is `c1`. §Starting:
   `git fetch origin; git branch --no-track card/c1.f1-x origin/card/c1; worktree.sh create c1.f1-x`.
   Run in scratch on 2026-12-29: `OK worktree … on branch card/c1.f1-x`, its log shows c1's commit.
   The child has started, holding X.
3. §The base check on `card/c1.f1-x`: `origin/card/c1` is an ancestor (no output), and is not on
   main (no output): main never held X.
4. `c1.f1-x` passes and the chain has no other open card: §Closing rule 3, Closing order step 2
   merges `card/c1.f1-x` alone. In scratch, after the merge `git branch --merged master` listed
   `card/c1` and `card/c1.f1-x`. Both are deleted on origin, cleanup runs for both, and the HANDOFF
   line goes.
5. **Two findings (round 1, High 1).** `c1` splits into `c1.f1-a` and `c1.f2-b`. `f1-a` starts from
   `c1` and passes while `f2-b` is in `todo/`: rule 1, pushed, unmerged. `f2-b` starts from the tip,
   now `c1.f1-a` (it contains `c1`), not from `c1`. Had its author used `origin/card/c1`, the base
   check prints `missing c1.f1-a`: a High, so the wrong base never reaches the merge.
6. **Depth guard.** `c1.f1-x` splits into `c1.f1-x.f1-y`, which fails round 2 at depth 2:
   `split.sh --accept c1.f1-x.f1-y z` files `risk-001-z` (`parent: c1.f1-x.f1-y`). The tip is the
   accepted card `c1.f1-x.f1-y`, so the `risk-` card starts from `origin/card/c1.f1-x.f1-y` and holds
   f1-y's passed scope. Run in scratch on 2026-12-29 with branches `c1` → `c1.f1-a` → `c1.f1-a.f1-y`:
   the tip loop printed `tip: c1.f1-a.f1-y`; a `risk-` branch made from `origin/card/c1` got
   `missing c1.f1-a`, `missing c1.f1-a.f1-y`; the listing snippet found the `risk-` card by `parent:`
   and left out one whose parent is `c10`.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the cleanup item and the three closures |
| `factory/standards/review-loop.md` | §The split, §Depth guard |
| `factory/agents/implementer.md` | the merge step |
| `factory/skills/cleanup/SKILL.md` | §After every card |
| `factory/standards/split-code-cards.md` | added in round 1: the whole rule |
| `factory/standards/severity-rubric.md` | §The four levels, the paragraph under the table |
| `factory/scripts/split.sh`, `worktree.sh`, `claim.sh` | read only: what the rule must fit |

## Out of scope

- When cleanup runs relative to `done/` → `p0f-03`.
- A `worktree.sh create --from <branch>` option: not needed (the standard's two git commands work
  with the script as it is). A factory script card may add it as a convenience; none filed.
- **Required, for the coordinator to seed: a factory code card `claim-respects-open-chains`.**
  `claim.sh`/`lib.sh` refuse a card whose `depends_on` names a closed but unmerged chain card, and
  count an open chain's modules as held (`split-code-cards.md` §The held scope, "Later"). Same card:
  `split.sh` writes "It gates nothing" into a `risk-` card (line 147) and prints "Nothing waits on
  this" (line 174); both are script output and must say the chain's scope waits. Not written here.
- Round 1 Mediums 5, 6, 7 and Low 9 → `p0f-26-merge-policy-for-split-code-cards.m1-gathered`
  (a factory standard keeps one card per finding or cluster: review-loop §Follow-up cards).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (Factory document card, and the
      definition-of-done "Factory — a document card" gate) on 2026-12-29, after round 1: Highs 1-4
      fixed, Medium 8 and Low 10 fixed as part of the same edits, Mediums 5-7 and Low 9 filed.

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| H1 children branch from different places | Yes: review-loop said "start from it" (the parent); walk step 5 used `c1.f1-x` | One wording: every chain card starts from `origin/card/<last>`, the chain card that closed last; at the depth guard the accepted card itself. In `split-code-cards.md` §Starting, review-loop §The split and §Depth guard, `implementer.md` step 1, walk steps 2, 5, 6 | `grep -rn "start from it\|starts from it\|branches from it" factory` finds only the owner's quoted words, explained in `split-code-cards.md` §The rule; walk step 6 run in scratch |
| H2 base check tests the parent only | Yes, by the scratch run: a branch from `c1` passed a parent-only check | §The base check: `--is-ancestor origin/card/<c> HEAD` for every closed chain card; §The chain lists them (`<root>.` prefix in `done/`, plus `risk-` cards by `parent:`) | scratch run printed `missing c1.f1-a`, `missing c1.f1-a.f1-y` for the wrong base, nothing for the right one |
| H3 held scope invisible to `claim.sh` | Yes, by reading `claim.sh` (`depends_on` met by `done/`) and `lib.sh` `module_holder` | §The held scope: interim rule now (HANDOFF line, re-point dependents, claim next, skip before claiming); script change later, required, Out of scope; §Decisions weighs (a)-(c) | reading `split-code-cards.md` §The held scope; HANDOFF §Decisions row 2026-12-29 |
| H4 texts contradict the held merge | Yes: review-loop "**Nothing waits.**", severity-rubric:21, split.sh:147, :174 | review-loop step 2 now "No card waits on the board; … off main until the `risk-` card passes" and §Depth guard notes split.sh's text; severity-rubric says the same; split.sh text filed with the code card; HANDOFF row gets the cost sentence; the several-children choice got its own row (M8) | `grep -rn "Nothing waits\|left waiting\|gates nothing" factory AGENTS.md` finds only split.sh (filed) and the review-loop line naming it |

| AC | Met? | Evidence |
|---|---|---|
| AC1 | Yes | §Decisions; HANDOFF §Decisions rows 2026-12-23 (owner) and three 2026-12-29 delegated rows; `split-code-cards.md` §The rule dates both |
| AC2 | Yes | One rule, stated in `split-code-cards.md` and pointed to in one line from: `definition-of-done.md` gate item, Closing order step 2 and §Split code cards; `review-loop.md` §The split and §Depth guard; `implementer.md` steps 1 and 6; `cleanup/SKILL.md` §After every card and §The script; `severity-rubric.md`. Search: `grep -rniE "branch (is )?merged\|merge \`?card/\|into (the app's )?main\|start(s)? from" factory AGENTS.md`; `janitor.md`, `claim-protocol.md` and AGENTS.md rule 6 agree unchanged |
| AC3 | Yes | §Paper walk-through steps 1-4 (one Critical), 5 (two findings), 6 (depth guard); steps 2, 5, 6 run in throwaway repos |

Line counts: `definition-of-done.md` 290, `review-loop.md` 296, `split-code-cards.md` 123,
`severity-rubric.md` 66, `implementer.md` 74, `cleanup/SKILL.md` 87, HANDOFF 288; each opens with
its INDEX; `standards/INDEX.md` has row 8 and counts ~290, ~296, ~125.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: FAIL — fresh `reviewer-spec`, Opus 5.5 high, 2026-12-29. Verdict word for word:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/standards/review-loop.md:185-186, :215; vs definition-of-done.md:80-83 | The edited files disagree on where a child branches from. review-loop says "the fix cards start from it" (the parent's branch), and §Depth guard says "the `risk-` card starts from it". DoD rule 2 says `origin/card/<last>`, "the chain card that closed last". The card's walk-through, step 5 (card:97-99), also gets it wrong: it starts the `risk-` card from `card/c1.f1-x`, but at the depth guard the accepted card is `c1.f1-x.f1-y` (split.sh:36-38,79), so f1-y's passed scope is left out. | `c1` splits into `c1.f1-a` and `c1.f2-b` (same modules). `f1-a` passes while `f2-b` is in todo/, so it is pushed and not merged. `f2-b`'s implementer follows review-loop and runs `branch --no-track card/c1.f2-b origin/card/c1`. `f2-b` passes last, and rule 3 merges `card/c1.f2-b` alone. Main now has c1's code with finding `a` unfixed: a known Critical on main, against the owner's rule. `card/c1.f1-a` stays unmerged, and cleanup reports nothing. |
| 2 | High | factory/standards/review-loop.md:188-189 | The rule's only checker tests ancestry against `<parent>`, not against `<last>`. Nothing checks that the merging card's branch contains every chain branch. | In the scenario of #1, `git merge-base --is-ancestor origin/card/c1 HEAD` succeeds on the wrongly based `card/c1.f2-b`, and the main-branch check fails as expected. The reviewer passes it, so the gate's "says who checks it" check misses the exact error that the several-children decision exists to prevent. |
| 3 | High | factory/standards/review-loop.md:187; definition-of-done.md:80 | The held scope is invisible to `claim.sh`. `depends_on` is satisfied by any card in done/ (claim.sh:28-31), and a chain card in done/ frees its modules (lib.sh:236). Chain cards reach done/ unmerged, by split or by passing while the chain is open. | (a) Card `d` has `depends_on: [c1.f1-x]`. `c1.f1-x` splits and goes to done/, so `d` is claimable, and `worktree.sh create d` branches from main, which lacks the scope. `d` builds on a false premise. (b) Between `f1` closing and `f2` being claimed, an unrelated card claims module A from main. When the chain later merges, its module-A changes conflict with that card's, and the conflict is resolved on main without review. That is the outcome option (2) was rejected for. |
| 4 | High | factory/standards/review-loop.md:208-211, :215; factory/scripts/split.sh:147, :174; severity-rubric.md:21; AGENTS.md rule 6 | At the depth guard, the held merge contradicts text this card did not update. The `risk-` card says "claimable by anyone, at any time. It gates nothing"; the parent marker says "Nothing waits on this"; the rubric says the finding is "accepted and recorded rather than left waiting". Under the new rule, the scope that passed waits on the `risk-` card, and dependents "depend on the chain's open card". HANDOFF:237 does not tell the owner this cost. | A planner reads "It gates nothing" and schedules a card that needs the scope without depending on it, so the card builds from main without the scope. If the planner follows §The split instead, three loops' worth of passed scope waits indefinitely on the one card the factory failed to fix. That is the parking §Why failure splits forbids, and the owner's bulk review cannot weigh it from row 237. |
| 5 | Medium | factory/standards/definition-of-done.md:13-15, :27-28, :67-70 vs :77-79 | Ticking rules conflict. The gate item reads "merged … ([or only pushed])", which can be ticked once the branch is pushed, but rule 1 says leave it unticked. A child that closes with PASS while its chain is open keeps an unticked universal-gate item. The intro and "Items a surviving finding breaks" allow that only on split or accepted closures. | The author ticks "only pushed", so no id points to the card that will merge it. Or a reviewer or janitor flags the PASS child in done/ for an unticked gate item. |
| 6 | Medium | factory/standards/definition-of-done.md:80, :84; lib.sh:233-248 | "One at a time (it holds its parent's modules)" and rule 3's "its branch holds every earlier card's commits" both assume modules are not empty. `module_holder` matches nothing for `modules: []`, and split.sh:44 copies the empty list. | A bug card with `modules: []` splits into two. Both are claimed in parallel from the same tip. The one that passes last merges alone, and the other's fix never reaches main. |
| 7 | Medium | factory/agents/reviewer-code.md (no line); review-loop.md:188 | The named checker's own agent file has no item for the `merge-base` check. The check exists only in the prose of §The split. | A code reviewer of a fix card walks its checklist and never runs the check, so a wrong base is never caught. |
| 8 | Medium | projects/ebook-generator/board/HANDOFF.md:237; card:61-66 | The card marks the several-children choice as owner-delegated, but HANDOFF §Decisions records only the depth-guard choice. | The owner's bulk review of delegated rows never sees the linear-chain choice or its alternatives. |
| 9 | Low | factory/standards/definition-of-done.md:78; card:84-86; worktree.sh:77 | "Which `cleanup.sh` keeps" and walk step 1 hold only if the branch has no upstream. `git branch -d` deletes a branch fully merged into its upstream. | The parent is pushed with `git push -u`, and `cleanup.sh --card c1 --apply` deletes the local `card/c1`. Nothing is lost: rule 2 reads `origin/card/<last>`, and cleanup never touches remotes. The text is still inaccurate. |
| 10 | Low | card:125-129 | The Pre-flight AC table has no `Met?` column (review-loop.md:77). | A reviewer has to infer whether each AC is met. |

Notes: HEAD 9b543ee1. Read all edited files, worktree.sh, split.sh, cleanup.sh, claim.sh, module_holder. No shell, so any-tool.sh and known-issues-rule.sh not run; by inspection CLAUDE.md untouched and §Finding every list heading and find command intact (review-loop.md:266, :273). Line counts 300 / 297 / 73 / 87, INDEX kept, standards/INDEX.md ~300 and ~297 match. AC3 holds for a single-child Critical (steps 1-4, caveat #9). Walk's scratch runs not committed, so not repeatable. Depth guard: the risk- card's AC1 ("fixed or shown not to be real") means a passing risk- card does not merge the known defect; main can get one only through #1 and #2. cleanup.sh never deletes an unmerged chain branch on origin; local branches see #9.
````

- Round 2: FAIL — fresh `reviewer-spec`, Opus 5.5 high, 2026-12-29. Verdict word for word:

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/standards/split-code-cards.md:30-40; factory/scripts/split.sh:36-38, :187-205 | The listing snippet does not match the chain's own definition ("every card whose `parent:` leads back to it", :29-30). It finds fix cards only by the `<root>.` prefix, and `risk-` cards only when `parent:` names a `<root>…` id. A `risk-` card has no `depth:` field, so when it FAILs round 2, `split.sh` takes it to depth 0 and the split path, and files `risk-001-z.f1-a` with `parent: risk-001-z`. Neither branch of the snippet finds that card, so the statement at :31 that every fix card "starts with `<root>.`" is false for these. H2's fix stops one level short. | `risk-001-z` (parent `c1.f1-x.f1-y`) FAILs round 2 with Criticals a and b, and `split.sh` files `risk-001-z.f1-a` and `risk-001-z.f2-b`. `f1-a` passes while `f2-b` is in todo/, so it is pushed and not merged. `f2-b`'s author lists the closed cards (`c1`, `c1.f1-x`, `c1.f1-x.f1-y`, `risk-001-z`), and `f1-a` is not among them. The tip loop prints `risk-001-z`, so `f2-b` branches without a's fix, and the base check prints nothing. `f2-b` passes last and rule 3 merges it alone. Main now holds `risk-001-z`'s change with Critical a, the exact outcome of round-1 H1/H2. The `risk-` card is the card most likely to fail, since three loops already failed on that problem. |
| 2 | High | factory/standards/split-code-cards.md:58-66, :88-97, :109-110 | Rule 3 merges when a card "passes last", and nothing checks that it really is last. The base check looks only at closed chain cards. There is no command to list the open ones, and no named checker. The one place the standard records the chain's state, the HANDOFF line, has room for a single id (`open card <id>`) and is "updated at each close". | `c1` splits into `c1.f1-a` and `c1.f2-b`, and HANDOFF gets `open card c1.f1-a`, as the format allows. `f1-a` splits again into `c1.f1-a.f1-y`, and its closer updates the line to `open card c1.f1-a.f1-y`. `f1-a.f1-y` passes, and the line names no other open card, so its author merges. The code reviewer's base check (closed `c1`, `c1.f1-a`, both ancestors) prints nothing. `c1.f2-b` is still in todo/, so main holds c1's code with Critical b. |
| 3 | High | factory/standards/split-code-cards.md:116-117, :110; factory/standards/claim-protocol.md (no mention); factory/standards/INDEX.md:15; AGENTS.md "Taking work" row | Round-1 H3 is only half fixed. The interim rule's guard for every other session ("before claiming … if the card holds a module of an open chain, or depends on a closed chain card, it picks another card") lives only in `split-code-cards.md`. INDEX row 8 says to read that file only when you close, start, review or merge a chain card. The claim path (AGENTS.md → `claim-protocol.md` → `claim.sh`) never reaches it, and the HANDOFF line (:110) says "Off main until it merges", not "do not claim". The standard calls this section "the only guard, and it is required" (:122), and about 100 `p6-*` code cards are already in todo/. | `c1` (module A) splits, and its closer writes the HANDOFF line, then stops before claiming `c1.f1-x`. Session S2 reads HANDOFF, lists todo/, loads `claim-protocol.md` and claims `p6-…` on module A. `module_holder` sees nothing in flight (lib.sh:236), so `worktree.sh` builds it from main. When the chain later merges, its module-A changes conflict with S2's, and the conflict is resolved on main without review. That is round-1 H3(b), unchanged. |
| 4 | Medium | factory/standards/split-code-cards.md:37, :53-54; review-loop.md:102 | `ls done \| sed '<root>\.'` also lists the root's `.mN` follow-up cards (code Medium cards use that naming), which are not chain cards. | `c1.m1-x`, a Medium card on a module the chain does not hold, merges to main and its origin branch is deleted. Every chain base check then prints `missing c1.m1-x`, a false High on a correct branch, and the tip loop prints no id, so the text says "stop". The procedure fails safe but halts the chain. |
| 5 | Medium | factory/standards/split-code-cards.md:53-54; review-loop.md:234-237 | "It prints exactly one id" is false when a chain card closes with no new commit. review-loop allows that: a disputed finding "was not real", closed without a code change. | `c1.f1-a` passes with no commits while `c1.f2-b` is open, so `origin/card/c1.f1-a` is the same commit as `origin/card/c1`. The tip loop prints both ids, and the text says "the chain was started wrongly: stop, and file a card", which parks a correct chain. |
| 6 | Medium | factory/standards/split-code-cards.md:116; plans/feature-08-library.md:41, :69-78; board/todo/p6-f08-04-download-a-version.md:35 | Phase 5 plans already use "open chain on `<module>`" for a dependency sequence. The new skip rule ("holds a module of an open chain") reuses the term with another meaning, and no glossary entry separates them. | A session applying the skip rule reads p6-f08-04's "the open chain on `languages`" and skips every valid `languages` card. Or, the other way round, it treats the HANDOFF chain line as plan wording and claims through it. |

Notes: HEAD a17fab69. No shell: merge-base and tip loops traced by hand; any-tool.sh and known-issues-rule.sh by inspection only; CLAUDE.md untouched; review-loop:265 and :272 intact. Round-1 Highs: H1 fixed (every file says origin/card/<last>); H2 fixed for root, fix and risk- cards (missing middle card, siblings, risk- card from c1 all print missing …) but not for a risk- card's own fix cards (#1); H3 half fixed (closer's steps 1-3 followable; before-claiming skip not reached by any claiming session, #3); H4 fixed in the standards, split.sh:147 and :174 deferred to the code card and flagged at review-loop:216. Line counts: split-code-cards 123, DoD 290, review-loop 296, severity-rubric 66, implementer 74, cleanup SKILL 87, HANDOFF 288; INDEX opens each; INDEX counts within 10%. Not a finding: the required card claim-respects-open-chains is in no board column and not in HANDOFF Next action, only HANDOFF:239 "(to seed)".
````

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed while working p0f-19.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the owner answered (AskUserQuestion), recorded in HANDOFF §Decisions made since KICKOFF.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed. Applied a shell-less session's draft after
  re-checking every anchor on current master; added the several-children rule, the `--no-track`
  detail, the reviewer's `merge-base` check, and `implementer.md` step 1. `worktree.sh` needs no
  card. Released to review for `reviewer-spec` round 1. Next: review; on PASS, nothing to clean
  in `../ebook-app` (this card wrote nothing there).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to in-progress/. round 1 FAIL: fix Highs 1-4
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 1 FAIL (Highs 1-4) fixed. The rule moved to a
  new standard, `factory/standards/split-code-cards.md` (DoD was at 300 lines); one wording for the
  child's base (`origin/card/<last>`); base check over every closed chain card; the held scope by
  hand now, by `claim.sh` later; texts that said nothing waits corrected; two new HANDOFF §Decisions
  rows. **For the coordinator: seed the factory code card `claim-respects-open-chains`** (§Out of
  scope: `claim.sh`/`lib.sh` guard plus `split.sh`'s two texts). Mediums 5-7 and Low 9 filed as
  `p0f-26-merge-policy-for-split-code-cards.m1-gathered`. Released to review for a fresh round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 2). 

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| chain-includes-risk-fixes | `p0f-26-merge-policy-for-split-code-cards.f1-chain-includes-risk-fixes` |
| merge-only-when-none-open | `p0f-26-merge-policy-for-split-code-cards.f2-merge-only-when-none-open` |
| claim-path-reads-skip-rule | `p0f-26-merge-policy-for-split-code-cards.f3-claim-path-reads-skip-rule` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 2 FAIL; split into 3 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 2 FAIL (three Highs). Split by `split.sh` into
  `.f1-chain-includes-risk-fixes`, `.f2-merge-only-when-none-open` (both depend on
  `p0f-61-claim-respects-open-chains`) and `.f3-claim-path-reads-skip-rule` (can go now). Mediums 4-6
  appended to `.m1-gathered`. Coordinator's decision (owner-delegated 2026-12-29: recommended
  option): chain state comes from a script, seeded as `p0f-61-claim-respects-open-chains`. AC2 and
  AC3 unticked with the fix cards beside them. Closed as split.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. round 2 split into 3 fix card(s)
