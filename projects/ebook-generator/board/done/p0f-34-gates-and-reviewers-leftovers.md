---
id: p0f-34-gates-and-reviewers-leftovers
title: Gates and reviewer checklists cover every card kind
phase: 0
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: reviews of p0f-03, p0f-07, p0f-18, p0f-20, p0f-21 and p0f-22 round 1, 2026-12-20
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T10:30:41+0530
branch: 
created: 2026-12-20
review_round: 1
---

# p0f-34 — Gates and reviewer checklists cover every card kind

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

The new gates work, but some card kinds have no row, some gates have no reviewer checklist, and two documents still hint at the old cleanup order.

## Acceptance criteria

- [x] AC1 — `definition-of-done.md` §Not done and `implementer.md` §Done agree with the closing order.
- [x] AC2 — The table "Which gate applies" has a row for an investigation card, for a card that removes dead code, and for indexes and the router. The kind table on `p0f-18` lists the script part of `p0f-13`, `p0f-29` and the `p0h-02` fix card.
- [x] AC3 — Each gate in the table names the reviewer whose file has the matching checklist, and that checklist exists, also for prototype and operations cards.
- [x] AC4 — `reviewer-code.md` sends a Phase 7 card to the end-to-end list. `reviewer-spec.md` §What you load allows the files that a factory document card needs.
- [x] AC5 — `review-loop.md` says what keeps reviewers read-only, and the copy command in `reviewer-architecture.md` keeps the path it made.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the gates and the table |
| `factory/agents/reviewer-*.md`, six files | the checklists |
| `factory/agents/implementer.md` | §Done |
| `factory/standards/review-loop.md` | §Who reviews |

## Out of scope

- What a split code card does with its branch → `p0f-26`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | §Not done names the two real cases. The implementer's §Done ends at the release to `review/` | Read; search for `cleaned up` and `worktree` over `CLAUDE.md`, `README.md`, `factory/` and the board documents |
| 2 | Rows for all three. The prototype gate takes an investigation, with its time box. The table on `p0f-18` is corrected and dated | Read; `monitor.md` points to the gate |
| 3 | New column "Reviewer". Checklists added: prototype and investigation in `reviewer-architecture.md`, operations in `reviewer-plan.md` | Each row of the table followed to a heading in the named file |
| 4 | `reviewer-code.md` goes by four kinds. `reviewer-spec.md`, `-code` and `-plan` list what to load for the other kinds they grade | Read |
| 5 | `review-loop.md` says that four reviewers have Bash and only a rule keeps them read-only. The copy command keeps its path and changes into the copy | The command was not run: no prototype exists yet |

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | definition-of-done.md:85-86; reviewer-spec.md:4 | On a card with two kinds the named reviewer also walks the other checklist, but `reviewer-spec` has no shell to run the script tests | `p0f-35` itself: its script part could reach `done/` with no independent test run |
| 2 | Low | reviewer-architecture.md:35-42, 85-90 | What it may load names neither the card nor an investigation's results | The reviewer must check the time box and raw results, and may load neither |
| 3 | Low | reviewer-plan.md:41, 64-65 | Two operations items cannot be done as written | A removed temp file leaves no git history; open cards may not be loaded |
| 4 | Low | bug-card.md:74, 78, 89-90 | An investigation card is named without its gate or reviewer | It keeps `reviewer-code`, which has no matching checklist |
| 5 | Low | done/p0f-18:99 | `p0f-31` to `33` are listed as scripts only, but also changed standards | `p0f-31` would close without the document gate |
```

- Round 2: pending (must be a **fresh** reviewer)

All five findings are carried by `p0f-37-reviewer-inputs-and-handoff`.

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the round 1 reviews of the factory cards.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 5 criteria. The bold gate headings are unchanged, so `gate-records.sh` still agrees. Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
