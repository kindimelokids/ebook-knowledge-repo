---
id: p0f-55-lean-review
title: Lean review — no follow-up cards for paper Mediums, review depth by risk, time-boxed Phase 4
phase: 0
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: [AGENTS.md, factory/standards/review-loop.md, factory/standards/severity-rubric.md, factory/agents/orchestrator.md, projects/ebook-generator/board/HANDOFF.md]
depends_on: [p0f-54-cost-levers]
repo: knowledge-repo
severity: Medium
source: owner decision 2026-12-27 ("File the card", on the retrospective's changes 1-3)
created: 2026-12-27
review_round: 2
review_lines: 1
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-28T23:35:30+0530
branch: 
---

# p0f-55-lean-review — Lean review: no follow-up cards for paper Mediums, review depth by risk, time-boxed Phase 4

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The retrospective of 2026-12-27, measured from git and the board, found these problems:
- 55% of commits are claim/release bookkeeping.
- 47% of done cards and 163 of 181 todo cards are follow-ups.
- No app code exists after 8 days.
- On paper, a follow-up chain does not converge: `risk-001` went from parent to `.f1`, then `.m1`, then `.m2`.

This card changes the review loop so that findings on paper stop spawning cards. Review depth will follow the risk
of the work, and Phase 4 closes on a time box. The two-round cap and the split for a surviving Critical/High are
unchanged.

## Acceptance criteria

- [ ] AC1 — (unticked 2026-12-29: planners do not yet load every list the rule makes → `p0f-55-lean-review.f1-load-every-list`) **No follow-up cards for paper Mediums and Lows** (`review-loop.md` §The loop step 5 and §Follow-up cards;
  AGENTS.md rule 6). A Medium or Low on a document card (research, spec, design, ADR, architecture, plan) is added to one
  `known-issues.md` per module or feature (path stated, INDEX-first, ≤300 lines). It is not filed as a card. The list
  is read when code for that module is planned (Phase 5) or built (Phase 6). Code cards keep today's rule.
  `split.sh`'s printed steps and `review-loop.md:175`, `:205` and `:231` agree with the new rule.
- [x] AC2 — **Review depth by risk** (`orchestrator.md` §Cost discipline, and HANDOFF's model and effort table as a
  new decision row, not an edit of the old one):
  - `xhigh` only for payment, refund and deletion *code* and for phase-gate cards;
  - a paper design or ADR gets Opus at `high`;
  - wording and spec follow-ups get Sonnet 5.5 at `low`.
  This replaces "xhigh for reviews of design, payment and gate cards" from p0f-54.
- [x] AC3 — **Time-boxed Phase 4** (HANDOFF §Next action): a written list of the remaining Phase 4 cards, each
  marked *before the gate* or *accept and record as a known issue*. It goes to the owner as one AskUserQuestion,
  so Phase 4 closes on recorded decisions, not on emptying the follow-up queue. Nothing is accepted without the
  owner's answer.
- [x] AC4 — The 155 open `p2-….mN` spec cards are folded, unchanged in content, into one `known-issues.md` per feature
  file. Each Phase 5 planning card lists its feature's file in `Files to load`. The folded cards leave `todo/` by
  `release.sh … done --ungraded -m "folded into known-issues (p0f-55)"` or the protocol's equivalent. No card is
  hand-moved.
- [x] AC5 — Every changed document stays at or under 300 lines with an exact INDEX. `factory/scripts/tests/any-tool.sh`
  and `board-scripts.sh` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/standards/review-loop.md` | §The loop, §The split, §Depth guard, §Follow-up cards |
| `factory/agents/orchestrator.md` | §Cost discipline (from p0f-54) |
| `AGENTS.md` | rule 6 |
| `projects/ebook-generator/board/HANDOFF.md` | §Next action; §Decisions made since KICKOFF, the 2026-12-27 rows |

## Out of scope

- The two-round cap, severities, the split of a surviving Critical/High, and the rule that every card gets a review.
- Batching claim/release (retrospective change 5); file it separately if the owner wants it.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (§Factory document card) on 2026-12-28, 3 items fixed
  (`standards/INDEX.md`'s line count for review-loop.md; a finding number in HANDOFF's weighing of `risk-001…m2`; who
  checks that planning lists a known-issues file).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

AC3 note: the owner works in autopilot (coordinator brief, 2026-12-28), so the list was not sent as one AskUserQuestion.
The three open choices are marked "owner-delegated 2026-12-28: recommended option" with the options weighed, for the
owner's bulk review at the `p4-12` gate (HANDOFF §Decisions 2026-12-22 is the delegation rule). AC4 is not ticked: see
its row.
*Corrected 2026-12-29 (`p0f-55-lean-review.m1-gathered`, round 2 findings 3-4):* "AC4 is not ticked" was true when
written; AC4 was ticked once `release.sh --folded` (p0f-56) moved the 155 cards (13 commits ending fae070f). The AC5
re-run on the High 1 fix is the coordinator note under Round 2 (`any-tool.sh` exit 0, `board-scripts.sh` 0 failures).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `review-loop.md:34-36` (step 5), `:176-178` (split), `:207` (depth guard), `:232-254` (§Follow-up cards: path, INDEX, ≤300, read at Phase 5/6, code keeps the rule); `AGENTS.md:35-40` rule 6; `split.sh:62-63` printed step; agreeing text in `severity-rubric.md:15-16`, `definition-of-done.md:24-25`, `orchestrator.md:45-47`, `skills/review/SKILL.md:65` | yes |
| AC2 | `orchestrator.md:67-74` §Cost discipline; HANDOFF §Decisions, new row 2026-12-28 "Review depth by risk" (line 216); the 2026-12-27 row is unedited (line 211) | yes |
| AC3 | HANDOFF §Next action, "Phase 4, time-boxed" (lines 47-69): 14 remaining cards in 7 rows, each before the gate / deferred / accept and record, with the three delegated choices weighed | yes, delegated (note above) |
| AC4 | 155 cards folded: `grep -c '^### '` and `grep -c '^\`p2-'` over `specs/features/known-issues-f*.md` + `specs/known-issues-spec.md` = 155 each (f01 14, f02 8, f03 15, f04 10, f05 11, f06 15, f07 12, f08 7, f09 16, f10 9, f11 10, f12 10, spec 18); listed in `specs/INDEX.md`. No Phase 5 planning card exists (`board/**/p5-*`: none), so HANDOFF:44 says each must list them. **Not moved:** `release.sh:49-52` refuses `todo/` cards and `:53-57` allows `--ungraded` only from `review/`; no protocol equivalent exists. Filed `p0f-56-fold-release` **Moved (2026-12-29):** `release.sh --folded` (p0f-56, done) ran once per list, 13 commits ending fae070f; every card matched exactly one list by exact id; `board/todo/p2-*` now 0. | met |
| AC5 | Line counts (`grep -c '^'`): review-loop 254, AGENTS 59, orchestrator 92, severity-rubric 65, definition-of-done 277, review SKILL 102, HANDOFF 267, specs/INDEX 49, known-issues 85-180, p0f-56 80; review-loop INDEX matches its 10 headings; High 1 fix: plan-feature SKILL 98, planner 74, reviewer-plan 91, orchestrator 96, no heading added (INDEXes unchanged). Coordinator, 2026-12-29 (handoff log): `any-tool.sh` exit 0, `board-scripts.sh` 0 failures; re-run on the High 1 fix before round 2 | yes |

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: `reviewer-spec`, fresh agent, effort high, 2026-12-29

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/skills/plan-feature/SKILL.md:27-29; factory/agents/planner.md:24-32; factory/agents/reviewer-plan.md:34-59; factory/standards/review-loop.md:243-245 | AC1 says the list "is read when code for that module is planned (Phase 5)". review-loop.md says the planning card lists it and "the plan's reviewer checks that it does". But nothing Phase 5 runs on was changed. plan-feature step 1 still says "Load **only**: the feature file, SPEC.md, module-map, ADRs, task-sizing. Nothing else." planner.md §Load leaves the list out. reviewer-plan.md's load list ends "Nothing else", and its checklist has no item for this. orchestrator.md step 6 ("seed the next phase's cards") does not mention it either. The only other carrier is a dated paragraph in HANDOFF §Next action (:44). | The f09 planner follows planner.md and plan-feature and never opens known-issues-f09.md. That file holds 16 entries, among them a pending payment with no end, retries after a withdrawn mandate, and a renewal-day rule waiting on the owner. Code cards are cut from feature-09 with those gaps. reviewer-plan is told to load "nothing else" and has no check for the list, so the plan passes. Once p0f-56 moves the 155 cards to done/, nothing on the board points at these entries any more. |
| 2 | High | projects/ebook-generator/board/review/p0f-55-lean-review.md:61-64 (AC4); factory/scripts/release.sh:49-57 | AC4 is not met, and the card's own table says "partly". The fold is done and correct (155 entries; 13 sampled entries match their cards). But AC4 also requires the folded cards to leave todo/ through release.sh or "the protocol's equivalent". I confirmed release.sh refuses a todo/ card (:49-52) and refuses `--ungraded` with destination done (:54-55). The move is handed to p0f-56. | definition-of-done.md:20 requires every acceptance criterion satisfied and checked off. As the card stands it cannot reach done/ honestly. Releasing it with AC4 unticked passes a gate without the artifact. Meanwhile 155 cards that look claimable stay in todo/ beside the lists that hold their content. |
| 3 | Medium | factory/standards/review-loop.md:35, :237 vs definition-of-done.md:72, :122 and reviewer-spec.md:61 | "Document card" now means two things. review-loop §Follow-up cards limits it to research, spec, design, ADR, architecture and plan, and puts standards, agent files and board records under "any other card". But definition-of-done and reviewer-spec name that kind "Factory — a document card". Step 5, AGENTS.md rule 6, severity-rubric:15-16, definition-of-done:24-25 and review SKILL:65 all just say "on a document". | Someone triaging this card's own Mediums (a factory document card) reads step 5 or the rubric and starts a `factory/standards/known-issues-*.md`. Someone else reads §Follow-up cards and files cards. The same finding ends up in different places. |
| 4 | Medium | projects/ebook-generator/specs/SIGN-OFF.md:108-110 | SIGN-OFF §4 still says every other Medium/Low card "stays in todo/, and is done before the Phase 5 planning card of its own feature file, so a plan is never cut from a file with a known gap". It is not amended, and no dated note points to the 2026-12-28 decision. HANDOFF:133-134 still cites it as well. | specs/INDEX row 3 sends a Phase 5 planner to SIGN-OFF for what the owner settled. That planner either waits for 155 folded cards to be "done" or works them as cards, which HANDOFF:43-44 forbids. |
| 5 | Medium | factory/standards/review-loop.md:245-246; specs/known-issues-spec.md:18-19; specs/features/known-issues-f01.md:16-17 (same text in f02-f12) | The rule for where an entry ends up is written three ways. review-loop: "a criterion of a code card", or drop it. known-issues-spec: "a code card (or a spec edit the planning card makes)". The feature lists: a code card only. Many entries are pure spec edits, so no code criterion can hold them. | f01 `m13-ac8-pointer` (AC8 points to the wrong criterion) and `m14-ac31-order` cannot become code criteria. A planner following review-loop or known-issues-f01 drops them, and feature-01 keeps the wrong pointer that test-writers read. A planner following known-issues-spec edits the spec instead. |
| 6 | Medium | p0f-55-lean-review.md:65-66, :103 vs :121-122 | The card's records disagree on AC5. The evidence table says `any-tool.sh` and `board-scripts.sh` were "**not run**", and the AC5 box is unticked. The 2026-12-29 log says both passed (exit 0, 0 failures). | The next session or the round-2 reviewer cannot tell from the card whether AC5 is met. Pre-flight requires every stated number to be re-run and corrected, and the table was not. |
| 7 | Low | KICKOFF.md:121; factory/standards/review-loop.md:15-17 | KICKOFF §5 step 4 still says "Medium/Low findings → new follow-up cards in `todo/`". review-loop's supersession note names only the `blocked/` rule. | Someone reading KICKOFF §5 as the review rule files cards for paper Mediums. HANDOFF §Decisions 2026-12-28 does correct this, for anyone who reads it. |
| 8 | Low | projects/ebook-generator/board/HANDOFF.md:58, :68; review-loop.md:237-241 | p4-04 is a prototype/bench card (module `prototypes/renderer-bench`, with a README and measurement code). §Follow-up cards puts prototypes in neither list. It also says the list goes "in the directory of the document reviewed", but HANDOFF sends p4-04's findings to `architecture/known-issues-architecture.md`. | Whoever triages a prototype's Mediums can choose a card, a list in `prototypes/`, or a list in `architecture/`. p4-11 and p4-13 are told to read p4-04's "finding 1" without one fixed place to find it. |
| 9 | Low | projects/ebook-generator/board/HANDOFF.md:39, :153-154 | §Next action says p0f-55 is "in `in-progress/` for review". The board snapshot shows review "—". | The card is in review/, so a fresh session gets a wrong picture of the board. |

Notes: Scope: the card and every file the commit names as they stand now (HEAD past f14a566), plus a grep for every file that cites the rule, including planner, plan-feature, reviewer-plan and KICKOFF §5. AC4 fold check: count 155 (todo `p2-…` cards vs `^### ` headings per feature); 13 entries in 9 lists compared word for word with their cards, all match (f01 m1, m10; f04 f1.f1.m1, m4; f06 f1.m4; f07 m2; f08 m3, l1; f09 m6, f2.f1.m3; f12 m6; spec p2-20.m5, owner-answers.m1). Not verified: no shell, so `git show f14a566`, `any-tool.sh` and `board-scripts.sh` not run; the 2026-12-27 row (HANDOFF:211) still carries the old xhigh wording, consistent with it being left unedited. Not findings: AC2 matches its decision row; AC3's three delegated accepts are marked "owner-delegated 2026-12-28"; the Phase 4 list covered all 14 open cards when written.
````

Fix only Highs 1-2 (round 2 next). Findings 3-9 (4 Medium, 3 Low) on `p0f-55-lean-review.m1-gathered`. High 2: `p0f-56` (the fold move) runs first, its `depends_on` on this card removed; then the 155 folded cards are moved with it and AC4 is ticked.

**High 1 fix (2026-12-29, spec-writer agent)**
- *Before:* none of the files Phase 5 runs on named the known-issues lists. plan-feature step 1 and
  reviewer-plan's load list said "Nothing else", and no checklist item or seeding step mentioned them.
- *Change:*
  - `factory/skills/plan-feature/SKILL.md:27-33`: step 1 loads the feature's `known-issues-fNN.md`,
    `known-issues-spec.md`, and `known-issues-architecture.md` for the modules touched.
  - `SKILL.md:36-40`: new step 3. Each entry becomes a code card's criterion, a spec edit the planning
    card makes, or a dropped entry with a reason, recorded in the plan.
  - `SKILL.md:41-50`: steps renumbered 4-9, and step 6 keeps the accounting beside the phase table.
  - `SKILL.md:96`: §Done when line.
  - `factory/agents/planner.md:33`: §Load row. `:40-43`: new Method step 2. `:44-55`: steps renumbered 3-7.
    `:58-59`: Output names the accounting.
  - `factory/agents/reviewer-plan.md:41`: load-table row. `:54-57`: checklist item (every entry
    accounted for). `:58`: checklist item (the planning card's `Files to load` names the list).
  - `factory/agents/orchestrator.md:55-59`: step 6. Seeded Phase 5 planning cards list the three files.
- *After:* a planner that follows planner.md and plan-feature opens `known-issues-f09.md` and must
  account for each of its 16 entries. reviewer-plan loads the same lists and checks the accounting.
  Line counts: SKILL 98, planner 74, reviewer-plan 91, orchestrator 96. No heading added.
  review-loop.md:243-245 ("the plan's reviewer checks that it does") now has a carrier and was not edited.
  Finding 6 corrected: the AC5 row and box now match the 2026-12-29 log.

- Round 2: FAIL (`reviewer-spec`, fresh agent, effort high, 2026-12-29)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/skills/plan-feature/SKILL.md:27-33, :36-40; factory/agents/planner.md:33, :40-43; factory/agents/reviewer-plan.md:41, :54-58; factory/agents/orchestrator.md:55-59; against factory/standards/review-loop.md:237-241 | Round-1 High 1 is only partly fixed. The fix names three fixed paths: `specs/features/known-issues-fNN.md`, `specs/known-issues-spec.md` and `architecture/known-issues-architecture.md`. plan-feature step 1 and reviewer-plan then still say "Nothing else". This card's own rule (review-loop.md:239-241) puts a list "in the directory of the document reviewed", named for "the module" first. So lists the rule produces elsewhere are never loaded, and per-module lists are never loaded either. One such list already exists: `adr/known-issues-adr.md` (5 sections, tagged by module: `jobs`, `images`, `ai-text`, `generation`, `validator`, `messaging`). Its own header and adr/INDEX.md:17 say to read it when that module is planned. `prototypes/ai-cost/known-issues-ai-cost.md` says the same for `generation`. The only thing that carries them to a planner is a dated paragraph in HANDOFF (:41, "Whoever plans the Phase 6 `jobs` card must read finding 1"). Round 1 rejected that kind of carrier. | The planner whose feature schedules `jobs` follows planner.md and plan-feature. It opens the fNN, spec and architecture lists and nothing else, so it never sees ADR 0002 .f1-retention-sweep finding 1 (success-path deletes must be fenced to the active attempt). No code card gets that criterion. The Phase 6 `jobs` code uses a plain `deleteJob`, and after a sleep and wake the guard runs `giveUp` on a book that was made: the attempt is recorded as failed, and the caller pays for the AI calls again or refunds a delivered book. reviewer-plan loads the same three files, and its checklist covers only spec and architecture entries, so it passes the plan. ADR 0005 round 2 finding 2 is lost the same way for the f06 planner (no function reads an existing picture's stand-in mark). |
| 2 | Medium | factory/skills/plan-feature/SKILL.md:38-40; factory/agents/planner.md:41-43; factory/agents/reviewer-plan.md:54-57 | The fix adds a new outcome, "a spec edit this planning card makes to the feature file". But nothing says who grades that edit. reviewer-plan checks only that the entry is "accounted for", and its load list and checklist have no spec criteria. Nothing marks a planning card that makes such edits as one that delivers two kinds of thing (definition-of-done §Which gate applies). | The f09 planner settles `m6-pending-without-end` by writing a timeout into feature-09 AC21 without asking the owner, which is what the entry's AC2 forbids. reviewer-plan sees the line "spec edit: AC21" in the accounting and passes the plan. An owner choice goes into a signed-off feature file and no reviewer-spec ever grades it. |
| 3 | Low | projects/ebook-generator/board/review/p0f-55-lean-review.md:94-95 vs :61 | The Pre-flight note still says "AC4 is not ticked: see its row", but AC4 is now ticked [x]. | Whoever reads the card's records gets two answers on AC4 (the same kind of problem as round-1 finding 6). |
| 4 | Low | p0f-55-lean-review.md:103; handoff log :167-168 | The AC5 row says the tests were to be "re-run on the High 1 fix before round 2". No log line records that re-run after edbb568 or after the 13 fold commits. I checked statically: each Claude-only name in the changed files sits on a line that says "Claude Code", and no front matter changed, so `any-tool.sh` should still pass. | No failure scenario identified. The AC5 evidence predates the fix it covers. |

Notes: High 2 is fixed: no `p2-*` card is left in todo/, in-progress/, review/ or blocked/; 155 cards in done/ carry the `FOLDED into <list>` marker; no card in done/ has a status other than `done`; the 13 fold commits (644ec46 to fae070f) hold 14+8+15+10+11+15+12+7+16+9+10+10+18 = 155 cards. Sampled f09 m6, f12 m12 and spec owner-answers.m1: each matches its list entry word for word; ids also found for f01 m1 and f04 ...m2. Folded cards show only what release.sh writes. Could not verify: no shell, so no git diff against pre-fold text, no any-tool.sh/board-scripts.sh. Round-1 finding 5 unchanged in effect.
````

(Coordinator note on finding 4: board-scripts.sh 0 failures and any-tool.sh exit 0 were run on the High 1 fix, background run 2026-12-29 before commit edbb568; the fold itself ran through the tested p0f-56 script.)

## Handoff log

- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: filed on the owner's "File the card", after the retrospective (about
  3.5-6 weekly Pro allowances left at the current process, roughly 40-50% less with these changes; an estimate). Runs
  first after the weekly reset on 2026-12-29, after `p0f-54` (shared modules).
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73 (spec-writer agent): AC1-AC3 written; 155 `p2-…` cards folded into 13
  known-issues lists. Left for the coordinator, who has a shell: run `any-tool.sh` and `board-scripts.sh`, commit and
  push, and release to review. The 155 cards stay in `todo/` until `p0f-56-fold-release` adds a scripted move. The
  three accepted Phase 4 cards are folded into `architecture/known-issues-architecture.md` after `risk-001…m1` leaves
  review.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: coordinator ran the checks the writer could not: `any-tool.sh` exit 0, `board-scripts.sh` 0 failure(s), `bash -n split.sh` ok, 155 entries in the 13 known-issues lists. Committed f14a566. To review.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). AC1-AC3 met; AC4 folded (moving the cards is p0f-56); AC5 tests pass. Next: reviewer-spec.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL: fix Highs 1-2 (High 2 after p0f-56)
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: round-1 High 2 fixed: the 155 cards left todo/ through `release.sh --folded` (p0f-56), 13 commits ending fae070f; AC4 ticked. High 1 was fixed in edbb568. Ready for round 2 with a fresh reviewer.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 2). round-1 Highs fixed: High 1 edbb568, High 2 via p0f-56 fold

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| load-every-list | `p0f-55-lean-review.f1-load-every-list` |

See standards/review-loop.md#the-split.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: round 2 FAIL, split into `p0f-55-lean-review.f1-load-every-list` (High 1, filled in); findings 2-4 appended to `p0f-55-lean-review.m1-gathered`; AC1 unticked for the fix card. Closing with the scope that passed (High 2 / AC4 fixed).
- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 split into 1 fix card(s)
