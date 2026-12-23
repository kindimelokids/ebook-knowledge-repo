---
id: p2-20-spec-reconcile
title: "Bring SPEC.md and the feature files in line with the owner's sign-off decisions"
phase: 2
agent: spec-writer
status: in-progress
modules: []
depends_on: [p2-15-spec-index]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-23T08:19:28+0530
branch: 
created: 2026-12-23
---

# p2-20-spec-reconcile — Bring SPEC.md and the feature files in line with the owner's sign-off decisions

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p2-15` carried every feature-file answer into `specs/ANSWERS-F01-F06.md` and `ANSWERS-F07-F12.md`, and listed in
`specs/SIGN-OFF.md` the delegated answers to review (§1), the conflicts to settle (§2) and the edits that follow
(§3). Once the owner has decided §1 and §2, this card makes the §3 edits, so the signed-off SPEC.md and feature files
say one thing.

## Acceptance criteria

- [ ] AC1 — Each §1 and §2 decision is recorded in SIGN-OFF.md with the owner's word and date ("owner <date>"); a
      delegated answer the owner keeps becomes "owner <date>" in its ANSWERS row and feature file.
- [ ] AC2 — Every SPEC.md edit in SIGN-OFF.md §3 is made, and each flow's "Changed by" line is removed once its text
      says what the answers say; SPEC.md stays within 300 lines.
- [ ] AC3 — Every feature-file edit in §3 is made, each with its criteria re-traced; no other criterion changes.
- [ ] AC4 — The §2 and §3 cards it settles (named there) are closed with a pointer to this card.
- [ ] AC5 — `specs/INDEX.md` line counts are right; `cleanup.sh` reports no drift.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `specs/SIGN-OFF.md` | the decisions and the edit list |
| `specs/SPEC.md`, `specs/TRACEABILITY.md`, `specs/ANSWERS-*.md` | what changes |
| the feature files §3 names | their criteria |

## Out of scope

- Medium and Low cards not named in SIGN-OFF.md §2 or §3 (they wait for each feature's Phase 5 planning card).
- New behaviour: anything the sign-off did not decide is asked of the owner.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed by `p2-15` (SIGN-OFF.md §3). Waits for the owner's §1 and §2 decisions.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: depends on `p2-15-spec-index.m4-both-sides-of-x9-x11` (p2-15 round 2 finding 1): §3 must name both sides of X5, X9 and X11 before these edits are made.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: the owner accepted every recommendation (AskUserQuestion, 2026-12-23: "Accept all"), so only the recommended side of X5, X9 and X11 is edited and `.m4` no longer gates this card; dependency removed.
- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: claimed.
