---
id: p0f-65-claim-prefix-aware-modules.m2-gathered
title: "milestones.md and HANDOFF still say claim.sh compares exact strings"
phase: 0
agent: planner
reviewer: reviewer-plan
status: in-progress
modules: [projects/ebook-generator/plans/milestones.md, projects/ebook-generator/board/HANDOFF.md]
depends_on: [p0f-65-claim-prefix-aware-modules, p5-reorder-milestones-b-to-e, p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-30T16:16:59+0530
branch: 
created: 2026-12-29
---

# p0f-65-claim-prefix-aware-modules.m2-gathered — Findings gathered from round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p0f-65-claim-prefix-aware-modules` round 1 (FAIL on High 1, accepted as an exception), Medium 4, verbatim from its `## Review`.
Planner. Reviewer: `reviewer-plan`, Opus, medium effort. Runs after `p0f-65-claim-prefix-aware-modules`, which landed the rule.

## Acceptance criteria

- [ ] AC1 — Finding 4 (Medium), verbatim. card Pre-flight; `projects/ebook-generator/plans/milestones.md:17, :256`; `board/HANDOFF.md:52`: The card also delivers a standard (claim-protocol.md), so it is a two-kind card. Under DoD §Which gate applies its pre-flight must name the document checklist as well; it names only the factory-script one. It also does not name the search for files that cite the changed rule. Files that cite it now disagree with it. These files are outside the card's modules, so this is a follow-up card, not a fix here.
  Concrete failure: milestones.md AC2 / §Claim-time check still says `claim.sh` "compares exact strings" and points at a `case " <mods> "` match that no longer exists. A planner reading it would reason from the wrong rule. HANDOFF.md:52 still says "until it lands".
- [ ] AC2 — `milestones.md` (index line 17 and §Claim-time check) and HANDOFF (the note that a new card names exact files, never the folder) state the prefix rule as landed: a folder entry holds every path under it, compared on whole path segments, a trailing `/` changes nothing. A search for other files in `projects/` and `factory/` that cite the exact-string rule is recorded in the handoff log.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/plans/milestones.md` | §Claim-time check, index line 17 |
| `projects/ebook-generator/board/HANDOFF.md` | §Milestone order |
| `factory/standards/claim-protocol.md` §Module exclusivity | the rule as landed |

## Out of scope

- Any other file. If the search finds a citing file outside the two modules, name it in the handoff log and file a card.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-plan`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: gathered from round 1 of `p0f-65-claim-prefix-aware-modules`: Medium 4.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `plans/milestones.md` was rewritten for A-F and no longer has §Claim-time check; it states the prefix rule as landed (§Picking cards), and HANDOFF §Next action no longer says "until it lands". AC2's search of other files that cite the exact-string rule remains.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f` round 1): `depends_on` adds `p5-reorder-milestones-b-to-e`, which also holds `plans/milestones.md`; the side card follows B's first card there.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (coordinator): depends on `p5-reorder-milestones-b-to-e.f2-f08-07-needs-notifications` (which follows `.f1`): both fix cards edit `plans/milestones.md` and `plans/known-issues-plans.md`, which this card holds too.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
