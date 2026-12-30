---
id: p0f-55-lean-review.m2-gathered
title: "Lean review m2: factory document cards in orchestrator and split.sh, --folded refuses factory cards, prototype scope, plans-list outcome, HANDOFF records"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/agents/orchestrator.md, factory/scripts/tests/fold-scope.sh, factory/scripts/split.sh, projects/ebook-generator/board/HANDOFF.md, factory/scripts/release.sh, factory/INDEX.md, factory/standards/review-loop.md, factory/standards/definition-of-done.md, projects/ebook-generator/plans/known-issues-plans.md, factory/agents/reviewer-plan.md, projects/ebook-generator/specs/SIGN-OFF.md]
depends_on: [p0f-55-lean-review.m1-gathered, p0f-62-chain-guard-script-gaps, p0f-48-any-tool-check-holes, p5-reorder-milestones-b-to-e, p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications]
milestone: side
repo: knowledge-repo
severity: Medium
source: review of p0f-55-lean-review.m1-gathered round 1, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-cf9b085a
claimed_at: 2026-12-30T16:59:58+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-55-lean-review.m2-gathered — Lean review m2: the Mediums and Lows of m1-gathered round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: findings 1-6 (4 Medium, 2 Low) of `p0f-55-lean-review.m1-gathered` round 1 (PASS), verbatim on that
card's §Review and as the criteria below. A factory card's follow-up, so a card (`review-loop.md` §Follow-up cards,
third bullet). Line numbers refer to 283c7cf; re-find each one first. It changes two scripts (`split.sh`,
`release.sh`) and factory documents: the script part names the reviewer (`definition-of-done.md` §Which gate
applies), and its pre-flight and review walk both `reviewer-code`'s and `reviewer-spec`'s checklists. Depends on
`p0f-62` and `p0f-48`, which share `factory/INDEX.md`.

## Acceptance criteria

- [x] AC1 — Finding 1 (Medium), verbatim: `factory/agents/orchestrator.md:45-47; factory/scripts/split.sh:62-63` — Two texts tell a session where Mediums go at the moment it decides, and both still say "the known-issues list on a document". A factory document card is a document, so both send its Mediums to a list. That contradicts review-loop.md:259-263 and DoD:25-26 (factory document card → cards), and breaks the factory gate item "every file that cites the changed text agrees". The card's named search (`grep -rn -i 'on a document\|document card'`) cannot find orchestrator.md, because "on a" ends line :46 and "document" begins :47. The reason given for leaving split.sh is "p0f-62 holds the chain scripts", but p0f-62's `modules:` are lib.sh, claim.sh, chain.sh, tests/chain.sh and INDEX.md; split.sh is not among them. No card was filed; the handoff log says only "if wanted". p0f-55's AC1 (done/p0f-55-lean-review.md:50) required split.sh's printed steps to agree with the rule. *Concrete failure:* A fresh coordinator triages a factory card's round-1 Mediums, for example `p0f-26…m2-gathered`'s, by orchestrator step 4. It writes them into a known-issues list beside the standard and files no `.mN-gathered` card. §Finding every list's `find projects/<project> …` never returns a list under `factory/`, so no planner ever reads those findings. A factory card that splits gets the same instruction from split.sh's printed step. The board's current practice (factory Mediums → `.mN-gathered` cards) then rests on the coordinator ignoring its own agent file.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [x] AC2 — Finding 2 (Medium), verbatim: `projects/ebook-generator/board/HANDOFF.md:134-136 vs :254 and the board at 283c7cf` — AC4(d) is not met at the commit under review. The snapshot shows `p0f-48` and `p0f-62` in in-progress, but both are in `review/`. It shows `p6-f02-01-order-form` in review, but that card is in `done/` (split), its `.f1-no-word-outside-t` is in `in-progress/`, and `.m1-gathered` is in `todo/`. The `ls` was run on the tree before the rebase: the split (c9d645c) and p0f-48's release (4872e0d) reached origin before the work commit. The pre-flight item "re-run every number the output states" was not repeated after the rebase. *Concrete failure:* A session starting from HANDOFF (router row 1) reads that `p6-f02-01-order-form` waits in review, and may send a reviewer to it. Known gaps :254 then says the same card has split and its chain is open. Two answers in one file, which is the problem p0f-55's finding 9 was filed to remove.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [x] AC3 — Finding 3 (Medium), verbatim: `factory/scripts/release.sh:22, :70; factory/INDEX.md:82 vs definition-of-done.md:64, claim-protocol.md:98` — After this card, the standards say only a *product* document card's follow-up may be folded. The script refuses only code cards (release.sh:70), and its header and the INDEX row still say "document cards". The pre-flight says INDEX.md:82 is the "no app branch" use, but review-loop.md:263 exempts only split-code-cards.md and chain.sh. Nothing enforces the new restriction, and no text says who checks it (factory gate: "enforced by a script, or the text says who checks it"). *Concrete failure:* A session that has put a factory card's findings in a list (see #1) runs `release.sh --folded <list> … p0f-56-fold-release.m1-gathered`. The script accepts it: the card is unclaimed, has no app repo, and the list holds its id. A factory follow-up leaves the board with a FOLDED marker, and the standards say that should never happen.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [x] AC4 — Finding 4 (Medium), verbatim: `factory/standards/review-loop.md:247-248 with definition-of-done.md:92` — The new definition is by gate, and the Prototype gate includes "an investigation card for a bug nobody could reproduce" in any phase. Before this card, review-loop's list (research, spec, design, ADR, architecture, plan) did not include prototypes. D9 (p4-04 folded into its prototype list) is the authority given for adding Prototype, but it covers Phase 4 prototypes only. The rationale at :265-266, "costs little to carry until its code is planned", does not hold once the code exists. *Concrete failure:* Phase 8: an investigation card for an intermittent blank PDF finds a Medium, a second defect in the shipped render path. Under :247-252 it goes into `prototypes/<slug>/known-issues-<slug>.md` and no card is filed. Lists are read only by Phase 5 planning and Phase 6 build planners, who are finished by then. bug-card.md:107 (Medium → `todo/`) is bypassed, and the defect is never scheduled.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [x] AC5 — Finding 5 (Low), verbatim: `projects/ebook-generator/plans/known-issues-plans.md:14-15 vs review-loop.md:255-258, reviewer-plan.md:60-62` — The plans list adds a fourth outcome, "an edit to the gate packet". The card narrowed review-loop's "say the same" to the spec and feature lists, but review-loop's sentence still states three outcomes as the whole rule, and reviewer-plan accepts only those three. The conflict is older than this card. *Concrete failure:* A Phase 6 planner records a plans-list entry as "gate packet edit", as that list says to. reviewer-plan:62 has no such outcome, so one reviewer flags it and another passes it.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [x] AC6 — Finding 6 (Low), verbatim: `projects/ebook-generator/board/HANDOFF.md:199; specs/SIGN-OFF.md:123 vs review-loop.md:16, :244-245` — The "Lean review" row in §Decisions still says "document card (research, spec, design, ADR, architecture, plan)". It does not include prototypes and has no pointer to the term now defined. SIGN-OFF dates the decision 2026-12-28 (the row's date); review-loop dates it 2026-12-27 (the owner's words). *Concrete failure:* A session using router row "What was decided already" reads that prototype Mediums become cards, while review-loop:247-250 puts them in a list.
  Met when the finding no longer holds in the files it names, and the fix is recorded per the review loop.
- [x] AC7 — A script behaviour changed (finding 3's refusal of a factory card by `release.sh --folded`) has a check in
  `factory/scripts/tests/` that fails without the fix; `board-scripts.sh`, `any-tool.sh` and `known-issues-rule.sh`
  pass; every changed document ≤300 lines with an exact INDEX.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p0f-55-lean-review.m1-gathered.md` | §Review round 1: the findings and their notes |
| `factory/standards/review-loop.md` | §Follow-up cards (the product/factory document card rule) |
| `factory/standards/definition-of-done.md` | §Which gate applies; §The three closures (folded) |
| the files each finding names, at the lines it names | the change |

## Out of scope

- Anything in `p0f-55-lean-review.m1-gathered`'s ACs that round 1 found met.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s (factory script) and `factory/agents/reviewer-spec.md`'s (factory document card) checklists on 2026-12-30, 3 items fixed (the SIGN-OFF note and the HANDOFF row, corrected records, now dated with what they said before; the snapshot says what it replaces). One citing file left, outside `modules:`: `factory/standards/claim-protocol.md:115`'s folded row lists the checks as "not a code card" and does not name the new factory and phase 6-8 refusals; not wrong, but incomplete. For a follow-up card.

Choices taken without asking (owner-delegated 2026-12-30: recommended option): finding 3 — a card is a factory card when its
`phase` is 0 or a module is `factory`, under `factory/`, `AGENTS.md` or `CLAUDE.md`; phase 6-8 cards are refused too, which is
also how finding 4 is enforced; a card with no phase is judged by repo and modules (the existing fold tests' cards have none).
Finding 4 — a product document card is a Phase 1-5 card; from Phase 6 on a prototype or investigation card is "any other".
Finding 5 — the outcome is generalised to "an edit to the document the list is about" (spec/feature file, or the gate packet).
Finding 2 — the snapshot names no in-flight card (counts only, `ls` for names), so it cannot go stale between `ls` and push.
Finding 6 — the decision's date is the owner's words, 2026-12-27; the HANDOFF row keeps its 2026-12-28 record date.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `factory/agents/orchestrator.md:46-49` (product document card → list; any other, a factory document card too → cards); `factory/scripts/split.sh:62-65` printed step; `grep -rn -i 'on a document' factory` → none; `fold-scope.sh` "m2 F1" checks (split output says "product document card", "factory document card", not "on a document") | Met |
| AC2 | `board/HANDOFF.md` §Board snapshot (:131-143): counts at origin's sha after the final pull, no in-flight card named; regenerated after the last rebase | Met |
| AC3 | `factory/scripts/release.sh:20-26` header, `:30-48` `fold_refusal`, `:90-91` refusal; `factory/INDEX.md:82`; `definition-of-done.md:75-79` (the script refuses; who checks); `fold-scope.sh` "m2 F3" checks | Met |
| AC4 | `factory/standards/review-loop.md:247-249` (Phase 1-5; from Phase 6 on a prototype or investigation card is any other), `:259` ("any card from Phase 6 on"); enforced by `release.sh` (phase 6-8 refused, "m2 F4" checks) | Met |
| AC5 | `review-loop.md:255-258` (every list says the same; the edit to the document the list is about, gate packet included); `reviewer-plan.md:61-63`; `plans/known-issues-plans.md:28-29` | Met |
| AC6 | `board/HANDOFF.md:205` Lean review row (product document card, prototypes, pointer to the term, decided 2026-12-27, correction dated); `specs/SIGN-OFF.md:10-11, :123-124` (2026-12-27, correction dated) | Met |
| AC7 | `factory/scripts/tests/fold-scope.sh` committed first (38e317a3: 25 FAIL before the fix, 0 after; corrected 2026-12-30 at close, round 1 Low 5: it said 4783db16, the hash before the rebase); on the final tree: `fold-scope.sh` 34 ok, 0 failure(s); `board-scripts.sh` 910 ok, `chain.sh` 151 ok, `session-identity.sh` 67 ok, each 0 failure(s) (rerun at 1781a26c, after the rebase that brought `p0f-65`'s `lib.sh`); `gate-records.sh`, `any-tool.sh`, `known-issues-rule.sh`, `pending-rule.sh` exit 0; review-loop 300, DoD 300, known-issues-plans 300, HANDOFF 299, SIGN-OFF 196, orchestrator 97, reviewer-plan 96, INDEX 116 lines, no heading changed (INDEXes still exact) | Met |

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code` (Opus 5.5, high)
- Round 1: `reviewer-code`, fresh agent, Opus 5.5 high, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | AGENTS.md:36-37 (rule 6), vs factory/standards/review-loop.md:247-249 | The router still calls every prototype a product document, with no Phase 1-5 limit. review-loop now says that from Phase 6 on, a prototype or investigation card counts as "any other card". This file cites review-loop §Follow-up cards, so the factory gate item "every file that cites the changed text agrees" fails. AGENTS.md was outside `modules:`, and the card's handoff does not mention it. | Phase 8: an investigation card (Prototype gate in the DoD table) gets a Medium. The session follows rule 6 of the router, which every session loads, and writes the finding into `prototypes/<slug>/known-issues-*.md`. No card is filed and no later planner reads that list. This is finding 4's failure, now reached through the router. |
| 2 | Medium | factory/standards/review-loop.md:247-249 vs factory/agents/orchestrator.md:46-48 and factory/scripts/split.sh:63 | The texts use two different tests. review-loop asks for "a Phase 1-5 card" (card phase). The orchestrator and split.sh ask for "Prototype before its code is planned" (time). They disagree on two real cards: `todo/p4-07-vercel-pdf` and `todo/p4-09-image-consistency`. Both are phase 4 Prototype cards, deferred to milestone F, "until before launch". | p4-09 runs in milestone F and passes with a Medium (say, cost per picture over the ceiling for one tier). A coordinator following orchestrator step 4 sees code already planned and files a card. Another session following review-loop sees "Phase 1-5 card, Prototype gate" and writes it into `prototypes/image-consistency/known-issues-*.md`. Milestones A-E are already planned by then, so nobody reads that list. |
| 3 | Low | factory/scripts/release.sh:30-45; factory/INDEX.md:82; definition-of-done.md:78 | `fold_refusal` accepts anything it does not refuse. If `phase:` is missing, quoted (`"0"`, `"6"`), ends in CRLF (`fm_get` keeps `\r`, `fm_list` strips it), or is still the template's `<0-8>`, the card folds whenever its modules are not factory ones. INDEX:82 says only phase 1-5 cards fold. Module cleanup is written by hand (one `./` and trailing slashes) instead of using `lib.sh`'s `module_tidy`, so `.//factory/x` folds. A `.claude/…` module (used by p0f-54) does not count as factory. No current card is affected: all 706 have a bare numeric phase. | A factory card filed by hand from `task-card.md` with `phase: <0-8>` left as written and `modules: []` would be folded by `--folded`. The text says that cannot happen. |
| 4 | Low | factory/agents/planner.md:40, :58; factory/skills/plan-feature/SKILL.md:36-37 | Finding 5's outcome was generalised in review-loop:255-258, reviewer-plan:61-63 and known-issues-plans:28-29. The planner's own file and the planning skill still offer only "a spec edit". | A Phase 6 build planner following planner.md step 2 finds no outcome for an entry in the plans list that needs a gate-packet edit, although the list itself tells them to make one. The planner's file and the plan's reviewer now give different answers. |
| 5 | Low | board/review/p0f-55-lean-review.m2-gathered.md, Pre-flight AC7 row | The failing-first evidence cites `4783db16 (25 FAIL before the fix)`. That object is not in the repo: `git cat-file` reports "Not a valid object name". It is the hash from before the rebase. The real commit is 38e317a3. | Anyone checking the failing-first evidence from the card finds no such commit. I reproduced it only by working out the real commit from the log. |

Notes:
- Tests at HEAD 885c4310: `fold-scope.sh` 34 ok, `known-issues-rule.sh` 24 ok, `pending-rule.sh` 27 ok, `any-tool.sh` 137 ok. `board-scripts.sh` not run (author reports 910 ok).
- Failing first: at 38e317a3 `fold-scope.sh` gives 25 FAIL, the same count the card reports.
- Dry run of `fold_refusal` over all 706 cards: all 390 knowledge-repo phase 1-5 cards fold; every phase 0, 6 and 8 card is refused. No product document card is wrongly refused.
- Documents: the HANDOFF snapshot, the Lean review row and the SIGN-OFF note match review-loop. All files within the line limit; no heading changed.
- Before closing: the gap at `claim-protocol.md:115` still needs its follow-up card filed.
````

Closure: Passed. Low 5 fixed at close (a coordinator exception to rule 6: a one-hash record fix); Mediums 1-2, Lows 3-4 and the `claim-protocol.md:115` gap to `p0f-55-lean-review.m3-gathered`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: filed from `p0f-55-lean-review.m1-gathered` round 1 findings 1-6 (coordinator
  brief: agent implementer, reviewer-code at Opus 5.5 high, depends on `p0f-62` and `p0f-48`).
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f` round 1): `depends_on` adds `p5-reorder-milestones-b-to-e`, which also holds `plans/known-issues-plans.md`; the side card follows B's first card there.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (coordinator): depends on `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications` (which follows `.f1`): both fix cards edit `plans/milestones.md` and `plans/known-issues-plans.md`, which this card holds too.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: modules widened before any other edit by one new file, `factory/scripts/tests/fold-scope.sh`: AC7 needs a check in `factory/scripts/tests/`, and `board-scripts.sh` is held by `p0f-65-claim-prefix-aware-modules.m1-gathered` (in flight). A new file overlaps no card's module.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: AC1-AC7 done (see Pre-flight; choices owner-delegated 2026-12-30: recommended option). Left for a follow-up card: `claim-protocol.md:115` (outside `modules:`) does not list the new fold refusals. To review: fresh `reviewer-code`, walking `reviewer-spec`'s checklist too.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to review/ (round 1). AC1-AC7 done; to a fresh reviewer-code (and reviewer-spec's checklist)
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: round 1 PASS pasted; Low 5 fixed (hash 38e317a3, coordinator exception to rule 6); findings 1-4 and the `claim-protocol.md:115` gap filed as `todo/p0f-55-lean-review.m3-gathered`.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a: released to done/. round 1 PASS; L5 folded; rest to .m3
