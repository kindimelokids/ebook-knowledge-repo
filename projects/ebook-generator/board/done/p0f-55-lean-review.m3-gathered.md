---
id: p0f-55-lean-review.m3-gathered
title: "Lean review m3: router and orchestrator on the Phase 1-5 test, fold_refusal's loose reads, planner outcome, claim-protocol fold row"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [AGENTS.md, factory/agents/orchestrator.md, factory/scripts/split.sh, factory/standards/review-loop.md, factory/scripts/release.sh, factory/INDEX.md, factory/standards/definition-of-done.md, factory/agents/planner.md, factory/skills/plan-feature/SKILL.md, factory/standards/claim-protocol.md, factory/scripts/tests/fold-scope.sh]
depends_on: [p0f-55-lean-review.m2-gathered]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-55-lean-review.m2-gathered round 1, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-999d211c
claimed_at: 2026-12-31T08:42:28+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-55-lean-review.m3-gathered — Lean review m3: the Mediums and Lows of m2-gathered round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: findings 1-4 (2 Medium, 2 Low) of `p0f-55-lean-review.m2-gathered` round 1 (PASS), verbatim on that card's
§Review and as AC1-AC4 below; Low 5 was fixed at close. AC5 is the author's own gap from m2's Pre-flight. A factory card's
follow-up, so a card (`review-loop.md` §Follow-up cards). Line numbers refer to 885c4310; re-find each one first. It changes
two scripts (`release.sh`, `split.sh`) and factory documents: the script part names the reviewer (`definition-of-done.md`
§Which gate applies), and its pre-flight and review walk both `reviewer-code`'s and `reviewer-spec`'s checklists.

**Direction for AC2 (owner-delegated 2026-12-30: recommended option):** use the card-phase test everywhere: a product
document card is a Phase 1-5 card (review-loop's wording). `orchestrator.md` step 4 and `split.sh`'s printed step drop
"before its code is planned" and say the same. So `p4-07-vercel-pdf` and `p4-09-image-consistency` (phase 4, deferred to
milestone F) put their Mediums and Lows into their known-issues lists; add one line, in the planning text this card holds
(`planner.md` or `review-loop.md` §Finding every list), telling milestone F's planner to read those lists.

## Acceptance criteria

- [x] AC1 — Finding 1 (Medium), verbatim: `AGENTS.md:36-37 (rule 6), vs factory/standards/review-loop.md:247-249` — The router still calls every prototype a product document, with no Phase 1-5 limit. review-loop now says that from Phase 6 on, a prototype or investigation card counts as "any other card". This file cites review-loop §Follow-up cards, so the factory gate item "every file that cites the changed text agrees" fails. AGENTS.md was outside `modules:`, and the card's handoff does not mention it. *Concrete failure:* Phase 8: an investigation card (Prototype gate in the DoD table) gets a Medium. The session follows rule 6 of the router, which every session loads, and writes the finding into `prototypes/<slug>/known-issues-*.md`. No card is filed and no later planner reads that list. This is finding 4's failure, now reached through the router.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [x] AC2 — Finding 2 (Medium), verbatim: `factory/standards/review-loop.md:247-249 vs factory/agents/orchestrator.md:46-48 and factory/scripts/split.sh:63` — The texts use two different tests. review-loop asks for "a Phase 1-5 card" (card phase). The orchestrator and split.sh ask for "Prototype before its code is planned" (time). They disagree on two real cards: `todo/p4-07-vercel-pdf` and `todo/p4-09-image-consistency`. Both are phase 4 Prototype cards, deferred to milestone F, "until before launch". *Concrete failure:* p4-09 runs in milestone F and passes with a Medium (say, cost per picture over the ceiling for one tier). A coordinator following orchestrator step 4 sees code already planned and files a card. Another session following review-loop sees "Phase 1-5 card, Prototype gate" and writes it into `prototypes/image-consistency/known-issues-*.md`. Milestones A-E are already planned by then, so nobody reads that list.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [x] AC3 — Finding 3 (Low), verbatim: `factory/scripts/release.sh:30-45; factory/INDEX.md:82; definition-of-done.md:78` — `fold_refusal` accepts anything it does not refuse. If `phase:` is missing, quoted (`"0"`, `"6"`), ends in CRLF (`fm_get` keeps `\r`, `fm_list` strips it), or is still the template's `<0-8>`, the card folds whenever its modules are not factory ones. INDEX:82 says only phase 1-5 cards fold. Module cleanup is written by hand (one `./` and trailing slashes) instead of using `lib.sh`'s `module_tidy`, so `.//factory/x` folds. A `.claude/…` module (used by p0f-54) does not count as factory. No current card is affected: all 706 have a bare numeric phase. *Concrete failure:* A factory card filed by hand from `task-card.md` with `phase: <0-8>` left as written and `modules: []` would be folded by `--folded`. The text says that cannot happen.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [x] AC4 — Finding 4 (Low), verbatim: `factory/agents/planner.md:40, :58; factory/skills/plan-feature/SKILL.md:36-37` — Finding 5's outcome was generalised in review-loop:255-258, reviewer-plan:61-63 and known-issues-plans:28-29. The planner's own file and the planning skill still offer only "a spec edit". *Concrete failure:* A Phase 6 build planner following planner.md step 2 finds no outcome for an entry in the plans list that needs a gate-packet edit, although the list itself tells them to make one. The planner's file and the plan's reviewer now give different answers.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [x] AC5 — Author's gap from m2's Pre-flight: `factory/standards/claim-protocol.md:115` — the folded row of §Releasing a
  card lists the checks as "not a code card" and does not name `release.sh --folded`'s refusal of a factory card (phase 0, or
  a module in `factory/`, `AGENTS.md` or `CLAUDE.md`) and of a phase 6-8 card. A session reading the protocol expects a fold
  the script refuses. Met when the row names every refusal the script makes, in the same words as `definition-of-done.md`
  §The three closures and `factory/INDEX.md`'s `release.sh` row.
- [x] AC6 — A script behaviour changed (AC3's stricter reads) has a check in `factory/scripts/tests/fold-scope.sh` that
  fails without the fix; `fold-scope.sh`, `board-scripts.sh`, `any-tool.sh`, `known-issues-rule.sh` and `pending-rule.sh`
  pass; every changed document ≤300 lines with an exact INDEX.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p0f-55-lean-review.m2-gathered.md` | §Review round 1: the findings and their notes |
| `factory/standards/review-loop.md` | §Follow-up cards (the product/factory document card rule) |
| `factory/standards/definition-of-done.md` | §Which gate applies; §The three closures (folded) |
| the files each finding names, at the lines it names | the change |

## Out of scope

- Anything in `p0f-55-lean-review.m2-gathered`'s ACs that round 1 found met.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s and `factory/agents/reviewer-spec.md`'s checklists on 2026-12-31, 2 items fixed
  (`.//factory/x` tidies to `/factory/x` under `module_tidy`, so `fold_refusal` also drops a leading `/`; claim-protocol's row
  now also names "each id is named once" and "inside this checkout"). Moot check against p0f-54.m1, p0f-68, p0f-67.m4: none of
  findings 1-4 or the AC5 gap was moot; at ff6876ef (the base) the old texts still stood (AGENTS.md:36-37, orchestrator.md:47,
  split.sh:74, release.sh:57-61, INDEX.md:87, definition-of-done.md:79, planner.md:40/:58, SKILL.md:36-37, claim-protocol.md:115).
  Tests first: d87179a1 (fold-scope.sh: 37 ok, 31 FAIL, as round 1 re-ran it; 36/32 was an uncommitted draft); fix b88ff6e5; narrowed by f5c2facf (fold-scope.sh 66 ok, 0 FAIL).
  **Not closed here, one case of finding 3:** a card with no `phase:` line still folds (judged by repo and modules, as
  before). Refusing it failed 17 checks of `board-scripts.sh`'s p0f-56 fold tests (their fixtures have no `phase=`; run
  at b88ff6e5: 17 FAIL, all `56 ...`); `board-scripts.sh` is outside `modules:` and held by
  `p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules` (in review then; done/ at 09:29, and the hold passed to
  `in-progress/p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules.m1-claim-scope-warnings`). Filed as
  `todo/p0f-55-lean-review.m4-missing-phase-fold` (owner-delegated 2026-12-31: recommended option, the scope rule).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `AGENTS.md:36-38` rule 6: "a Phase 1-5 product document ... on any other card (code, any card from Phase 6 on, ...)"; fold-scope.sh "m3 AC1-2 AGENTS.md names the Phase 1-5 test" | yes |
| AC2 | One card-phase test: `orchestrator.md:46-48`, `split.sh:74-75`, `review-loop.md:248-250` (drops "once code is planned"; a Phase 1-5 card run late is still a product document card); milestone F line for `p4-07`/`p4-09` at `planner.md:43-46` (owner-delegated 2026-12-30: recommended option). fold-scope.sh "m3 AC2 ..." and "m3 AC1-2 ..." checks | yes |
| AC3 | `release.sh:49-70` `fold_refusal`: phase read without CR or quotes; a filled-in phase folds only if `[1-5]` (`<0-8>` refused; a missing one is not: m4 card), modules via `module_tidy` plus leading `/`, `.claude` counts as factory; header `release.sh:39-45`; `INDEX.md:87,104`; `definition-of-done.md:78-79`. fold-scope.sh cards fs-tmpl, fs-q0, fs-q6, fs-cr0, fs-cr6, fs-dslash, fs-dotclaude refused; fs-q3, fs-cr3 fold. Dry run over all 808 board cards: 406 fold, every one phase 1-5; no phase 1-5 knowledge-repo card without a factory module refused | yes, but for a missing `phase:` (to `p0f-55-lean-review.m4-missing-phase-fold`) |
| AC4 | `planner.md:40-42` and `:61-63`, `SKILL.md:36-38`: "an edit this planning card makes to the document the list is about (a spec or feature file; the gate packet, for the plans list)", as reviewer-plan.md:68-70 | yes |
| AC5 | `claim-protocol.md:115` names "a code card, a factory card (phase 0, or a module in `factory/`, `.claude/`, `AGENTS.md` or `CLAUDE.md`) and any card whose `phase:` is filled in but not 1-5 (6-8, or `<0-8>` as the template has it)", the same string as `INDEX.md:87` and `definition-of-done.md:79`, plus unclaimed, `todo/`, named once, list inside the checkout; fold-scope.sh "m3 AC5 ..." greps the string in all three | yes |
| AC6 | `/bin/bash` 3.2: fold-scope.sh 66 ok 0 FAIL (32 FAIL at d87179a1); known-issues-rule.sh 24 ok; pending-rule.sh 35 ok; any-tool.sh 158 ok, all at f5c2facf; board-scripts.sh 1006 ok 0 FAIL at f5c2facf (17 FAIL, all `56 ...`, at b88ff6e5); merge-card.sh 151 ok. `wc -l`: review-loop 300, definition-of-done 300, claim-protocol 273, INDEX 123, planner 78, SKILL 97, orchestrator 95, AGENTS.md 62; no heading changed, so every INDEX stays exact | yes |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: `reviewer-code`, fresh agent, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/scripts/tests/fold-scope.sh:33 (fs-dslash), factory/scripts/release.sh:61 | One mutant survives. Replacing `module_tidy m` with the old hand cleanup (strip one `./` and trailing `/`) while keeping the new leading-`/` strip gives 0 FAIL. The only fixture is `.//factory/x.md`, and the old cleanup plus the new strip already turns that into `factory/x.md`. So nothing checks that `module_tidy` is really used, which AC3 asked for. | A module written as `././factory/x.md` is refused by `module_tidy`. If someone later reverts to the hand cleanup, that module becomes `./factory/x.md`, is not matched, and the card folds. fold-scope.sh stays green. |
| 2 | Low | board/todo/p0f-55-lean-review.m4-missing-phase-fold.md AC1 | m4 covers only "no `phase:` line". A `phase:` that is present but empty, or only a comment (`phase: # TBD`), also reads as `''` and still folds through the same branch. m4's criteria and fixture do not name that case. | m4 could pass while a hand-filed card with `phase:` left empty and `modules: []` still folds. The shared refusal text would then claim more than the script does. |
| 3 | Low | board/review/p0f-55-lean-review.m3-gathered.md Pre-flight | The evidence is slightly stale. It says board-scripts.sh is held by p0f-65.m2 "(in review)". That card went to done/ at 09:29, before the Pre-flight commit at 09:36. The hold is now `in-progress/p0f-65...m2...m1-claim-scope-warnings`, which m4 does not list in `depends_on:`. Also, the tests-first count reads 36 ok / 32 FAIL, but I got 37 ok / 31 FAIL at d87179a1. | m4 looks claimable from `depends_on`, but its claim will hit the module overlap with m1-claim-scope-warnings. Little harm, since claim.sh holds it. |

Notes:
- board-scripts 1006 ok, fold-scope 66 ok, known-issues-rule, any-tool, gate-records, pending-rule green under /bin/bash 3.2; tests first at d87179a1 fail on behaviour.
- fold_refusal replay over 810 board cards: old and new identical (406 fold, all phase 1-5 knowledge-repo cards).
- Mutants 8 of 9 caught; survivor is old-tidy (finding 1).
- Documents agree with each other and with p0f-54.m1 and p0f-68; refusal string byte-identical in INDEX:87, DoD:79, claim-protocol:115.
- No trimming: review-loop.md and definition-of-done.md were 300 lines before and after; lines rewrapped in place.
- Deferring the missing-phase case to m4 is acceptable.
````

Closure: Passed. Lows 1-3 folded at close (a coordinator exception to rule 6, 2026-12-31): L1 fixture `././factory/x.md`
in fold-scope.sh (4f400819; the old-tidy mutant fails it, 3 FAIL); L2 widened m4's AC1; L3 the hold note and the
tests-first count above, and m4's `depends_on`. AC3's missing-phase case is `todo/p0f-55-lean-review.m4-missing-phase-fold`.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: filed from `p0f-55-lean-review.m2-gathered` round 1 findings 1-4 and the author's
  `claim-protocol.md:115` gap (coordinator brief: agent implementer, reviewer-code, milestone side; AC2's direction owner-delegated).
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: AC1, AC2, AC4-AC6 done, AC3 but one case (Pre-flight); AC3's missing-`phase:` case left to
  `todo/p0f-55-lean-review.m4-missing-phase-fold` (it needs `board-scripts.sh`, outside `modules:`, held by p0f-65.m2).
  To review: fresh `reviewer-code`, walking `reviewer-spec`'s checklist too.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: released to review/ (round 1). AC1, AC2, AC4-AC6 done, AC3 but a missing phase (to m4); to a fresh reviewer-code (and reviewer-spec's checklist)
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: round 1 PASS pasted; Lows 1-3 folded (coordinator exception to rule 6);
  fold-scope.sh 69 ok 0 FAIL, any-tool.sh 158 ok under /bin/bash 3.2.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: released to done/. round 1 PASS; Lows folded
