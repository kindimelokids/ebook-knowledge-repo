---
id: p4-01-module-map.m1-round-1-mediums
title: "Module map: the round-1 Mediums and Low"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/architecture/module-map.md]
depends_on: [p4-01-module-map]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-24T10:35:47+0530
branch: 
created: 2026-12-23
---

# p4-01-module-map.m1-round-1-mediums — Module map: the round-1 Mediums and Low

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p4-01-module-map` round 1 had 3 Medium and 1 Low findings (quoted on its done card). Rule 6 makes each a card.

## Acceptance criteria

- [ ] AC1 — Findings 2-5 of `p4-01-module-map`'s round-1 verdict are closed in module-map.md: the deletion-waiting state is readable by every module that must refuse work, the four missing downward edges are listed (or the flow is re-routed and says so), core sign-in messages have a delivery path that keeps wording in `languages`, and one module owns the image model per tier.
- [ ] AC2 — Allowed calls still have no upward or sideways edge and no cycle; INDEX counts exact.
- [ ] AC3 — Round-2 findings 1-6 of `p4-01-module-map` (quoted on its done card) are closed: the deletion job keeps the contact where a resumed job can read it and nothing keeps it after; a waiting deletion stops free previews (f01 AC24); refund notices queued before the erase steps are sent (AC26); quotes carry a key `catalog.eraseUser` can find (AC30); tables in rank order.
- [ ] AC4 — Finding 5 of `p4-02-book-schema`'s round 1 (quoted on its done card): one module owns the cross-version rules (same profile in every version, numbering without gaps, madeFrom lower than number, a disclaimer page keeps its order-time wording, f04 AC12, AC27, f07 AC15), and `library.addVersion` takes `madeFrom`.
- [ ] AC5 — From p4-02 round 1 (the schema adds Profile.orderedAt): `content-policy.disclaimer` can return the wording in force at a given time (f04 AC12), so a later version adding a disclaimer page for the first time gets the order-time wording.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF: individual seller, core first, current usage limit |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited, KICKOFF §9 risks, the open questions this card settles |
| `projects/ebook-generator/board/done/p4-01-module-map.md` | the findings |

## Out of scope

- Picking any vendor.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-23 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-01-module-map`'s round-1 FAIL (its Mediums and Low).
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: claimed.
