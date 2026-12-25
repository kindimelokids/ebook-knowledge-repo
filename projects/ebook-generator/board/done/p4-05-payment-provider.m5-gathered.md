---
id: p4-05-payment-provider.m5-gathered
title: "Payment ADR: F6 totals allow for the result-to-send lag"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: done
modules: [projects/ebook-generator/adr/0001-payment-provider.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-05-payment-provider.m4-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T13:15:29+0530
branch: 
created: 2026-12-24
review_round: 1
review_lines: 1
---

# p4-05-payment-provider.m5-gathered — Payment ADR: F6 totals allow for the result-to-send lag

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-05-payment-provider.m4-gathered` round 1 (quoted on its done card). One Low; gates nothing; run with the other gathered cards before p4-12.

## Acceptance criteria

- [x] AC1 — Finding 1 of `p4-05-payment-provider.m4-gathered`'s round 1 is closed: F6's totals either state a bound on the result-to-send lag (author's choice) and add it, or say plainly that the figures exclude it and by how much each notice can move them.
- [x] AC2 — The m3 F6 check still passes and still fails when (a)'s on-time worst case is deleted; ≤300 lines; INDEX exact.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-05-payment-provider.m4-gathered.md` | the finding |
| `projects/ebook-generator/adr/0001-payment-provider.md` | F6 |

## Out of scope

- Owner answers.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card; module-map, schema, cost-model and prototype items n/a: none produced, no prototype) on 2026-12-25, 0 items fixed (none).

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: PASS (0 Critical, 0 High, 0 Medium, 0 Low), reviewer-architecture, 2026-12-25, pinned c65e3bf
  ```
  VERDICT: PASS
  | # | Severity | Where | Finding |
  |---|---|---|---|
  | none | - | - | no finding |
  One-hunk change checked against the finding; INDEX exact; no fact lost.
  ```
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-05-payment-provider.m4-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9 (architect): `adr/0001-payment-provider.md` F6 now says plainly its totals leave out the lag L from a result (or the pause) to the next notice's send call: (a)'s figures grow by L1, L1 + L2, L1 + L2 + L3; (b)'s one retry fits in 3 days only while L1 < 32 h; L unbounded and unmeasured (`UNVERIFIED`). 300 lines, INDEX exact, no TBD; the m3 F6 check passes and fails when (a)'s on-time worst case is deleted.
- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: written by a architect agent, for review. F6 states the totals exclude the result-to-send lag L, how much each L moves (a) and (b) (L1 under 32 h), L UNVERIFIED.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). for review
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: PASS, no findings.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: released to done/. PASS (round 1)
