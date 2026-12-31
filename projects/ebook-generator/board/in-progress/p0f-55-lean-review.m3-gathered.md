---
id: p0f-55-lean-review.m3-gathered
title: "Lean review m3: router and orchestrator on the Phase 1-5 test, fold_refusal's loose reads, planner outcome, claim-protocol fold row"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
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

- [ ] AC1 — Finding 1 (Medium), verbatim: `AGENTS.md:36-37 (rule 6), vs factory/standards/review-loop.md:247-249` — The router still calls every prototype a product document, with no Phase 1-5 limit. review-loop now says that from Phase 6 on, a prototype or investigation card counts as "any other card". This file cites review-loop §Follow-up cards, so the factory gate item "every file that cites the changed text agrees" fails. AGENTS.md was outside `modules:`, and the card's handoff does not mention it. *Concrete failure:* Phase 8: an investigation card (Prototype gate in the DoD table) gets a Medium. The session follows rule 6 of the router, which every session loads, and writes the finding into `prototypes/<slug>/known-issues-*.md`. No card is filed and no later planner reads that list. This is finding 4's failure, now reached through the router.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [ ] AC2 — Finding 2 (Medium), verbatim: `factory/standards/review-loop.md:247-249 vs factory/agents/orchestrator.md:46-48 and factory/scripts/split.sh:63` — The texts use two different tests. review-loop asks for "a Phase 1-5 card" (card phase). The orchestrator and split.sh ask for "Prototype before its code is planned" (time). They disagree on two real cards: `todo/p4-07-vercel-pdf` and `todo/p4-09-image-consistency`. Both are phase 4 Prototype cards, deferred to milestone F, "until before launch". *Concrete failure:* p4-09 runs in milestone F and passes with a Medium (say, cost per picture over the ceiling for one tier). A coordinator following orchestrator step 4 sees code already planned and files a card. Another session following review-loop sees "Phase 1-5 card, Prototype gate" and writes it into `prototypes/image-consistency/known-issues-*.md`. Milestones A-E are already planned by then, so nobody reads that list.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [ ] AC3 — Finding 3 (Low), verbatim: `factory/scripts/release.sh:30-45; factory/INDEX.md:82; definition-of-done.md:78` — `fold_refusal` accepts anything it does not refuse. If `phase:` is missing, quoted (`"0"`, `"6"`), ends in CRLF (`fm_get` keeps `\r`, `fm_list` strips it), or is still the template's `<0-8>`, the card folds whenever its modules are not factory ones. INDEX:82 says only phase 1-5 cards fold. Module cleanup is written by hand (one `./` and trailing slashes) instead of using `lib.sh`'s `module_tidy`, so `.//factory/x` folds. A `.claude/…` module (used by p0f-54) does not count as factory. No current card is affected: all 706 have a bare numeric phase. *Concrete failure:* A factory card filed by hand from `task-card.md` with `phase: <0-8>` left as written and `modules: []` would be folded by `--folded`. The text says that cannot happen.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [ ] AC4 — Finding 4 (Low), verbatim: `factory/agents/planner.md:40, :58; factory/skills/plan-feature/SKILL.md:36-37` — Finding 5's outcome was generalised in review-loop:255-258, reviewer-plan:61-63 and known-issues-plans:28-29. The planner's own file and the planning skill still offer only "a spec edit". *Concrete failure:* A Phase 6 build planner following planner.md step 2 finds no outcome for an entry in the plans list that needs a gate-packet edit, although the list itself tells them to make one. The planner's file and the plan's reviewer now give different answers.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [ ] AC5 — Author's gap from m2's Pre-flight: `factory/standards/claim-protocol.md:115` — the folded row of §Releasing a
  card lists the checks as "not a code card" and does not name `release.sh --folded`'s refusal of a factory card (phase 0, or
  a module in `factory/`, `AGENTS.md` or `CLAUDE.md`) and of a phase 6-8 card. A session reading the protocol expects a fold
  the script refuses. Met when the row names every refusal the script makes, in the same words as `definition-of-done.md`
  §The three closures and `factory/INDEX.md`'s `release.sh` row.
- [ ] AC6 — A script behaviour changed (AC3's stricter reads) has a check in `factory/scripts/tests/fold-scope.sh` that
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s and `factory/agents/reviewer-spec.md`'s checklists on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: filed from `p0f-55-lean-review.m2-gathered` round 1 findings 1-4 and the author's
  `claim-protocol.md:115` gap (coordinator brief: agent implementer, reviewer-code, milestone side; AC2's direction owner-delegated).
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: claimed.
