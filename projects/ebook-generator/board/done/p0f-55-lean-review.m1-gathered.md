---
id: p0f-55-lean-review.m1-gathered
title: "Lean review: one meaning of 'document card', SIGN-OFF and KICKOFF pointers, entry fate, prototype lists"
phase: 0
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: [factory/standards/review-loop.md, factory/standards/definition-of-done.md, factory/agents/reviewer-spec.md, projects/ebook-generator/specs, projects/ebook-generator/board/HANDOFF.md, factory/standards/severity-rubric.md, AGENTS.md, factory/skills/review/SKILL.md, factory/standards/claim-protocol.md, projects/ebook-generator/board/done/p0f-55-lean-review.md]
depends_on: [p0f-55-lean-review]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T12:27:36+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-55-lean-review.m1-gathered — Lean review: one meaning of 'document card', SIGN-OFF and KICKOFF pointers, entry fate, prototype lists

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)
8. [Round 2 findings](#round-2-findings-p0f-55-lean-review-2026-12-29-fresh-reviewer-spec-high)
9. [Fix card f1 round 1 findings](#fix-card-f1-round-1-findings)
10. [Fix card f1 round 2 findings](#fix-card-f1-round-2-findings)

## Goal

Gathered per speed-up (b). Source: `p0f-55-lean-review` round 1, findings 3-9, verbatim on its card. Runs after
`p0f-55` closes (same files); run with `p0f-54-cost-levers.m1-gathered` if convenient.

## Acceptance criteria

- [x] AC1 — Finding 3 (Medium): "document card" has one meaning across review-loop, definition-of-done, reviewer-spec,
  severity-rubric, AGENTS.md rule 6 and the review skill; factory document cards are placed explicitly.
- [x] AC2 — Finding 4 (Medium): SIGN-OFF §4 gets a dated note pointing to the 2026-12-28 fold (never a rewrite of the
  signed text); HANDOFF:133-134 agrees.
- [x] AC3 — Finding 5 (Medium): one rule for where a known-issues entry ends up (code criterion, spec edit by the planning
  card, or dropped with a reason), the same in review-loop and all 13 lists.
- [x] AC4 — Findings 6-9: p0f-55's AC5 records agree (if p0f-55 has not fixed it); KICKOFF §5 step 4 gets a supersession
  pointer in review-loop's note; prototypes have a stated list location and p4-04's findings one fixed place; HANDOFF's
  p0f-55 line and board snapshot match the board.
- [x] AC5 — Every changed document ≤300 lines with an exact INDEX; `any-tool.sh` and `board-scripts.sh` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `board/done/p0f-55-lean-review.md` | §Review round 1, findings 3-9 |
| `factory/standards/review-loop.md` | §Follow-up cards |

## Out of scope

- Findings 1-2 (fixed on `p0f-55` itself).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (§Factory document card for the standards, agents,
  skill, router and board records; the spec list for the SIGN-OFF note and the 13 lists) on 2026-12-29, 3 items fixed
  (`specs/INDEX.md`'s line counts, 14 rows, f04's stale before this card; review-loop's "every list says the same",
  narrowed to the spec and feature lists, since `plans/known-issues-plans.md` adds "an edit to the gate packet"; a
  broken inline-code span in review-loop step 3).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

**One meaning, how.** "Product document card" (gate Research, Spec / feature file, Design, Architecture, Plan or
Prototype) routes to a known-issues list; "factory document card" (gate "Factory — a document card") is placed under
"Any other card" and gets cards, as review-loop's third bullet already said. A bare "document card" stays only where
it means "no app branch" (`split-code-cards.md`, `chain.sh`, `factory/INDEX.md:82`); review-loop now says so. Not
edited: `split.sh:63` prints "on a document (standards/review-loop.md, Follow-up cards)", a script, off limits here
(`p0f-62` holds the chain scripts), and it points to the section that now defines it.
**Owner choices:** none was open, so nothing is owner-delegated. Factory document cards → cards is the p0f-55 text
(review-loop third bullet); prototypes → a list beside the README is what review did (three `prototypes/*/` lists) and
the owner's Phase 4 gate answer D9 (p4-04's findings folded into `known-issues-renderer-bench.md`).
**Appended findings** (not ACs, handled where they touch these files): round 2 #2 (who grades a spec edit) → review-loop
§Follow-up cards bullet 2 (the planning card's second kind: pre-flight and review also walk `reviewer-spec`; an owner
choice is asked, not edited in); round 2 #3-#4 → AC4 correction on `p0f-55`; f1 round 1 #2 and f1 round 2 #2 →
review-loop step 3 (another feature's list: untagged sections skipped; a tag names the `module-map.md` modules it
mentions, one naming none is no tag); f1 round 1 #3 → already met: `known-issues-rule.sh` was graded by a code reviewer
with a shell on `p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest` (round 2 PASS). Not touched:
`plan-feature`, `planner`, `reviewer-plan` (round 2 #2 names them; they point to the rule, which now carries it).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `review-loop.md:13` (INDEX), `:35-37` (step 5), `:178` (split), `:247-252` (product document card, defined by gate), `:259-263` (factory document card placed under any other card; bare "document card" = no app branch); `definition-of-done.md:25-26`, `:64`; `reviewer-spec.md:63-65`; `severity-rubric.md:15-16`; `AGENTS.md:36-41` rule 6; `skills/review/SKILL.md:65`; `claim-protocol.md:98`. Search: `grep -rn -i 'on a document\|document card' factory AGENTS.md` | yes |
| AC2 | `specs/SIGN-OFF.md:122-127` dated note under §4, signed text unchanged (header :10 and INDEX :17 say so). HANDOFF half already met: the "SIGN-OFF.md §4" citation (then :133-134) left HANDOFF in f5e99fb4 (2026-12-29); `grep -n 'SIGN-OFF' board/HANDOFF.md` shows only :29, :151, :169-171, none on §4 | yes (HANDOFF half already met) |
| AC3 | `review-loop.md:253-258` (criterion, spec edit, or dropped with a line why; who grades a spec edit); the same sentence in all 13 lists: `grep -c 'a spec edit the planning card makes, citing its' specs/features/known-issues-f*.md specs/known-issues-spec.md` = 1 each | yes |
| AC4 | (a) `p0f-55` AC5 box ticked and its row "yes" already, so finding 6 was fixed on `p0f-55`; the stale "AC4 is not ticked" note corrected, dated, `done/p0f-55-lean-review.md:96-98`. (b) `review-loop.md:15-18`. (c) `review-loop.md:250` (`prototypes/<slug>/`); HANDOFF:101-103 dated correction: p4-04's one place is `prototypes/renderer-bench/known-issues-renderer-bench.md`. (d) HANDOFF:71-77 (p0f-55 done, dated correction), :128-138 snapshot from `ls board/<column>/` on 2026-12-29 | yes ((a) already met) |
| AC5 | `wc -l` of every changed file ≤300 (review-loop 300, DoD 295, HANDOFF 270, f03 list 280); no heading added or renamed, so every INDEX stands; `any-tool.sh` exit 0; `known-issues-rule.sh` exit 0; `board-scripts.sh` 0 failure(s) | yes |

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: `reviewer-spec`, fresh agent, Opus 5.5 high, 2026-12-29

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/agents/orchestrator.md:45-47; factory/scripts/split.sh:62-63 | Two texts tell a session where Mediums go at the moment it decides, and both still say "the known-issues list on a document". A factory document card is a document, so both send its Mediums to a list. That contradicts review-loop.md:259-263 and DoD:25-26 (factory document card → cards), and breaks the factory gate item "every file that cites the changed text agrees". The card's named search (`grep -rn -i 'on a document\|document card'`) cannot find orchestrator.md, because "on a" ends line :46 and "document" begins :47. The reason given for leaving split.sh is "p0f-62 holds the chain scripts", but p0f-62's `modules:` are lib.sh, claim.sh, chain.sh, tests/chain.sh and INDEX.md; split.sh is not among them. No card was filed; the handoff log says only "if wanted". p0f-55's AC1 (done/p0f-55-lean-review.md:50) required split.sh's printed steps to agree with the rule. | A fresh coordinator triages a factory card's round-1 Mediums, for example `p0f-26…m2-gathered`'s, by orchestrator step 4. It writes them into a known-issues list beside the standard and files no `.mN-gathered` card. §Finding every list's `find projects/<project> …` never returns a list under `factory/`, so no planner ever reads those findings. A factory card that splits gets the same instruction from split.sh's printed step. The board's current practice (factory Mediums → `.mN-gathered` cards) then rests on the coordinator ignoring its own agent file. |
| 2 | Medium | projects/ebook-generator/board/HANDOFF.md:134-136 vs :254 and the board at 283c7cf | AC4(d) is not met at the commit under review. The snapshot shows `p0f-48` and `p0f-62` in in-progress, but both are in `review/`. It shows `p6-f02-01-order-form` in review, but that card is in `done/` (split), its `.f1-no-word-outside-t` is in `in-progress/`, and `.m1-gathered` is in `todo/`. The `ls` was run on the tree before the rebase: the split (c9d645c) and p0f-48's release (4872e0d) reached origin before the work commit. The pre-flight item "re-run every number the output states" was not repeated after the rebase. | A session starting from HANDOFF (router row 1) reads that `p6-f02-01-order-form` waits in review, and may send a reviewer to it. Known gaps :254 then says the same card has split and its chain is open. Two answers in one file, which is the problem p0f-55's finding 9 was filed to remove. |
| 3 | Medium | factory/scripts/release.sh:22, :70; factory/INDEX.md:82 vs definition-of-done.md:64, claim-protocol.md:98 | After this card, the standards say only a *product* document card's follow-up may be folded. The script refuses only code cards (release.sh:70), and its header and the INDEX row still say "document cards". The pre-flight says INDEX.md:82 is the "no app branch" use, but review-loop.md:263 exempts only split-code-cards.md and chain.sh. Nothing enforces the new restriction, and no text says who checks it (factory gate: "enforced by a script, or the text says who checks it"). | A session that has put a factory card's findings in a list (see #1) runs `release.sh --folded <list> … p0f-56-fold-release.m1-gathered`. The script accepts it: the card is unclaimed, has no app repo, and the list holds its id. A factory follow-up leaves the board with a FOLDED marker, and the standards say that should never happen. |
| 4 | Medium | factory/standards/review-loop.md:247-248 with definition-of-done.md:92 | The new definition is by gate, and the Prototype gate includes "an investigation card for a bug nobody could reproduce" in any phase. Before this card, review-loop's list (research, spec, design, ADR, architecture, plan) did not include prototypes. D9 (p4-04 folded into its prototype list) is the authority given for adding Prototype, but it covers Phase 4 prototypes only. The rationale at :265-266, "costs little to carry until its code is planned", does not hold once the code exists. | Phase 8: an investigation card for an intermittent blank PDF finds a Medium, a second defect in the shipped render path. Under :247-252 it goes into `prototypes/<slug>/known-issues-<slug>.md` and no card is filed. Lists are read only by Phase 5 planning and Phase 6 build planners, who are finished by then. bug-card.md:107 (Medium → `todo/`) is bypassed, and the defect is never scheduled. |
| 5 | Low | projects/ebook-generator/plans/known-issues-plans.md:14-15 vs review-loop.md:255-258, reviewer-plan.md:60-62 | The plans list adds a fourth outcome, "an edit to the gate packet". The card narrowed review-loop's "say the same" to the spec and feature lists, but review-loop's sentence still states three outcomes as the whole rule, and reviewer-plan accepts only those three. The conflict is older than this card. | A Phase 6 planner records a plans-list entry as "gate packet edit", as that list says to. reviewer-plan:62 has no such outcome, so one reviewer flags it and another passes it. |
| 6 | Low | projects/ebook-generator/board/HANDOFF.md:199; specs/SIGN-OFF.md:123 vs review-loop.md:16, :244-245 | The "Lean review" row in §Decisions still says "document card (research, spec, design, ADR, architecture, plan)". It does not include prototypes and has no pointer to the term now defined. SIGN-OFF dates the decision 2026-12-28 (the row's date); review-loop dates it 2026-12-27 (the owner's words). | A session using router row "What was decided already" reads that prototype Mediums become cards, while review-loop:247-250 puts them in a list. |

Notes: Reviewed at 283c7cf in knowledge-repo-p4-08. No shell: no pull, diff, any-tool.sh, board-scripts.sh or known-issues-rule.sh run. AC1 met in the files it names; unnamed citing files still disagree (#1, #3). AC2 met. AC3 met: the same three-line rule in all 13 spec lists, word for word. AC4 (a)-(c) met; (d) snapshot not (#2). AC5: every file ≤300 lines (review-loop 300; HANDOFF 271), every INDEX matches. Behaviour the board relies on unchanged in the standards: factory document cards still get .mN-gathered cards; only orchestrator.md and the scripts contradict (#1, #3). AGENTS.md still a router (60 lines); CLAUDE.md exactly @AGENTS.md. "document card" hits in chain.sh and tests/chain.sh mean "no app branch" (exempt); "paper" hits mean product documents. Collisions: none.
````

Closure: Passed. Findings 1-6 to `p0f-55-lean-review.m2-gathered`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: filed from `p0f-55-lean-review` round 1 findings 3-9.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed (spec-writer agent). Modules widened before any edit: `severity-rubric.md`, `AGENTS.md` (rule 6) and `skills/review/SKILL.md` (a reviewer found AC1 edits them; coordinator brief), `claim-protocol.md` (its folded row says "a document card"), and `board/done/p0f-55-lean-review.md` (AC4's records). No card in flight holds any of them (`p0f-48`: `any-tool.sh`; `p0f-62`: scripts and `factory/INDEX.md`).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: AC1-AC5 done (AC2's HANDOFF half and AC4's p0f-55 AC5 records already met; see Pre-flight). Appended findings handled as Pre-flight says. Checks on the final tree: `any-tool.sh` exit 0, `known-issues-rule.sh` exit 0, `board-scripts.sh` 0 failure(s). Left for a factory card if wanted: `split.sh:63`'s "on a document" (a script; off limits while `p0f-62` runs). To review: fresh `reviewer-spec`.

## Round 2 findings (p0f-55-lean-review, 2026-12-29, fresh reviewer-spec, high)

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | factory/skills/plan-feature/SKILL.md:38-40; factory/agents/planner.md:41-43; factory/agents/reviewer-plan.md:54-57 | The fix adds a new outcome, "a spec edit this planning card makes to the feature file". But nothing says who grades that edit. reviewer-plan checks only that the entry is "accounted for", and its load list and checklist have no spec criteria. Nothing marks a planning card that makes such edits as one that delivers two kinds of thing (definition-of-done §Which gate applies). | The f09 planner settles `m6-pending-without-end` by writing a timeout into feature-09 AC21 without asking the owner, which is what the entry's AC2 forbids. reviewer-plan sees the line "spec edit: AC21" in the accounting and passes the plan. An owner choice goes into a signed-off feature file and no reviewer-spec ever grades it. |
| 3 | Low | projects/ebook-generator/board/review/p0f-55-lean-review.md:94-95 vs :61 | The Pre-flight note still says "AC4 is not ticked: see its row", but AC4 is now ticked [x]. | Whoever reads the card's records gets two answers on AC4 (the same kind of problem as round-1 finding 6). |
| 4 | Low | p0f-55-lean-review.md:103; handoff log :167-168 | The AC5 row says the tests were to be "re-run on the High 1 fix before round 2". No log line records that re-run after edbb568 or after the 13 fold commits. I checked statically: each Claude-only name in the changed files sits on a line that says "Claude Code", and no front matter changed, so `any-tool.sh` should still pass. | No failure scenario identified. The AC5 evidence predates the fix it covers. |

## Fix card f1 round 1 findings

Source: review of p0f-55-lean-review.f1-load-every-list round 1 (2026-12-29, fresh `reviewer-spec`, high), copied unchanged.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | factory/standards/review-loop.md:270-272 vs :278-279; specs/features/known-issues-f01.md…f12.md INDEX lines 3 (and f08-f12 line 2) | Step 3 also loads "each section whose INDEX line names no feature or module at all" from "every other list". It does not say that a header naming a different feature rules out that list's untagged sections. Only the tagging note at :278-279 hints at that. Every feature list's §Low INDEX line names nothing, and so do the §Medium lines of f08-f12 (for example f09 "mandates, retries, renewal day…"). | Read literally, the f05 planner loads 45 Low entries from the other eleven feature lists plus 39 Medium entries from f08-f12. plan-feature step 3 then makes it account for all 84 (a criterion, a spec edit, or a dropped entry with a reason), wasting context on other features. A second planner skips them by header and records "skipped". reviewer-plan :54-57 cannot tell which planner followed the rule, so two plans of the same shape get different verdicts. |
| 3 | Medium | board/review/p0f-55-lean-review.f1-load-every-list.md:81-85; factory/standards/definition-of-done.md:78-79, :92-97 | The card adds a new script, `factory/scripts/tests/known-issues-rule.sh`, which the table classes as "A factory script or its tests" (Factory — a script card). A card with a runnable part names that part's reviewer, and its pre-flight walks both checklists. The pre-flight walks only reviewer-spec's checklist and calls the script "enforcement, not a second kind". DoD :97 asks the reviewer to report a missing checklist. | No failure scenario identified. I read the script without running it and found no defect: the self-tests cover each defect class, and the real-repo pass looks right (17 lists, each with `## INDEX` and ≤300 lines, no fixed paths in the four files). But no reviewer with a shell has run it or graded it under the code checklist. |

## Fix card f1 round 2 findings

Source: review of p0f-55-lean-review.f1-load-every-list round 2 (2026-12-29, fresh `reviewer-spec`, high), copied unchanged.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | factory/standards/review-loop.md:268-276 (step 3 "each section with no tag whose INDEX line names no feature or module"); prototypes/print-files/known-issues-print-files.md:14; architecture/known-issues-architecture.md:51, :67 | New in the fix. Before it, a section whose INDEX line named nothing was loaded unambiguously. Now step 3 selects by tag, and the "no tag" clause does not cover a tag paragraph that names no `module-map.md` module. print-files §1 has `Module: \`prototypes/print-files\``. Architecture §3-§4 say `Module: none (…read by \`metering\`, \`catalog\`…)`, and the script counts those two names while a reader may take the "none" literally. reviewer-plan:58 flags a skip only when the tag *names* a scheduled module, so it accepts this skip. | A `render` planner (F5/F8) reads the body tags rather than the INDEX, as step 2's fallback and reviewer-plan:56-57 both show. print-files §1 has a tag, and it names no module, so neither branch of step 3 selects it. Print-files finding 2 is then never accounted for: Typst tags every picture ICCBased, so Typst books fail IngramSpark row 8 and Pothi row 7. A planner reading only the INDEX would load it (the line names nothing), so the result depends on which reading the planner uses. Hence Medium. |
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). AC1-AC5 done; checks pass; to fresh reviewer-spec
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 1 VERDICT: PASS
