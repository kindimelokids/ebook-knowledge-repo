---
id: p0f-55-lean-review.m1-gathered
title: "Lean review: one meaning of 'document card', SIGN-OFF and KICKOFF pointers, entry fate, prototype lists"
phase: 0
agent: spec-writer
reviewer: reviewer-spec
status: in-progress
modules: [factory/standards/review-loop.md, factory/standards/definition-of-done.md, factory/agents/reviewer-spec.md, projects/ebook-generator/specs, projects/ebook-generator/board/HANDOFF.md, factory/standards/severity-rubric.md, AGENTS.md, factory/skills/review/SKILL.md, factory/standards/claim-protocol.md, projects/ebook-generator/board/done/p0f-55-lean-review.md]
depends_on: [p0f-55-lean-review]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T12:27:36+0530
branch: 
created: 2026-12-29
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

- [ ] AC1 — Finding 3 (Medium): "document card" has one meaning across review-loop, definition-of-done, reviewer-spec,
  severity-rubric, AGENTS.md rule 6 and the review skill; factory document cards are placed explicitly.
- [ ] AC2 — Finding 4 (Medium): SIGN-OFF §4 gets a dated note pointing to the 2026-12-28 fold (never a rewrite of the
  signed text); HANDOFF:133-134 agrees.
- [ ] AC3 — Finding 5 (Medium): one rule for where a known-issues entry ends up (code criterion, spec edit by the planning
  card, or dropped with a reason), the same in review-loop and all 13 lists.
- [ ] AC4 — Findings 6-9: p0f-55's AC5 records agree (if p0f-55 has not fixed it); KICKOFF §5 step 4 gets a supersession
  pointer in review-loop's note; prototypes have a stated list location and p4-04's findings one fixed place; HANDOFF's
  p0f-55 line and board snapshot match the board.
- [ ] AC5 — Every changed document ≤300 lines with an exact INDEX; `any-tool.sh` and `board-scripts.sh` pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `board/done/p0f-55-lean-review.md` | §Review round 1, findings 3-9 |
| `factory/standards/review-loop.md` | §Follow-up cards |

## Out of scope

- Findings 1-2 (fixed on `p0f-55` itself).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-312bee73: filed from `p0f-55-lean-review` round 1 findings 3-9.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed (spec-writer agent). Modules widened before any edit: `severity-rubric.md`, `AGENTS.md` (rule 6) and `skills/review/SKILL.md` (a reviewer found AC1 edits them; coordinator brief), `claim-protocol.md` (its folded row says "a document card"), and `board/done/p0f-55-lean-review.md` (AC4's records). No card in flight holds any of them (`p0f-48`: `any-tool.sh`; `p0f-62`: scripts and `factory/INDEX.md`).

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
