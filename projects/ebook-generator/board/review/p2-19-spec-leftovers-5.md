---
id: p2-19-spec-leftovers-5
title: "SPEC.md: the last gaps before the feature files (p2-18 round 1)"
phase: 2
agent: spec-writer
status: review
modules: []
depends_on: [p2-18-spec-leftovers-4]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-22T09:19:44+0530
branch: 
severity: Medium
source: review of p2-18-spec-leftovers-4 round 1, 2026-12-22
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p2-19-spec-leftovers-5 — SPEC.md: the last gaps before the feature files (p2-18 round 1)

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Settle, with the owner, the gaps a feature writer would otherwise guess, before `p2-02` to `p2-13` start. This
is the last spec card before them: Medium and Low findings of its own review that concern one flow go onto that
flow's feature card as a criterion, not onto another spec card.

## Acceptance criteria

- [x] AC1 (1) — F3, F9 and F10 say what happens to returned credits that came from a plan's allowance (ask).
- [x] AC2 (2) — F2 and R15 say whether the paid book keeps the free preview, and how many free previews a user
      gets (ask).
- [x] AC3 (3) — The "how much did you learn" check is defined (ask).
- [x] AC4 (4) — F7 says what one "rewrite with AI" acts on (ask); F10 and R41 agree.
- [x] AC5 (5) — F1 says what account deletion does to an active plan and to a running order, fix or refund (ask).
- [x] AC6 (6) — F4 says how many times a part may be regenerated within one attempt, and how that relates to the
      3 retries (ask).
- [x] AC7 (7) — F7's failed attempt matches the glossary's "Attempt".
- [x] AC8 (8) — R43 says what happens when fewer than 5 at-level chapters score 4 or more.
- [x] AC9 (9) — F10 and R41 say whether a rewrite whose own window has ended counts in a failed fix's refund (ask).
- [x] AC10 — HANDOFF records the rule above: this card's own review findings that concern one flow go to that
      flow's feature card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md`, `factory/skills/spec-interview/SKILL.md` | role, how to ask |
| `specs/SPEC.md`, `specs/TRACEABILITY.md` | the findings' lines |
| `board/done/p2-18-spec-leftovers-4.md` | the findings |

## Out of scope

- The feature files themselves.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-22, 1 item fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

Owner asked 2026-12-22 (7 questions, two calls): R44 to R50 in `specs/TRACEABILITY.md`.

| AC | Change | Checked by |
|---|---|---|
| 1 | F9: allowance credits returned after a failure never expire (R44) | Read F9, R44 |
| 2 | F2: up to 3 free previews a month; the paid book keeps them (R15, R45) | Read F2 step 4 |
| 3 | F2 and glossary: a checklist of each chapter's key points, not in picture books (R46) | Read F2, glossary |
| 4 | F7 and glossary: a rewrite acts on one chapter or its tips, worksheet or QnA (R47); F10, R41 and "Fix" say "chapter" | Read F7, F10, R41 |
| 5 | F1: plan and mandate cancelled, anything running stopped and a per-book payment refunded, then everything deleted; no charge follows (R48) | Read F1 |
| 6 | F4: a part up to 2 regenerations within an attempt, then the attempt fails and counts as a retry (R49) | Read F4, F3 |
| 7 | F7: a rewrite that does not pass the validator is a failed attempt, as in the glossary | Read F7 and "Attempt" |
| 8 | R43 and Left to Phase 4: more at-level chapters until 5 score 4 or more, mirroring the owner's rule for harder ones | Read R43 |
| 9 | F10 and R41: only rewrites whose own window is still open (R50) | Read F10, R41 |
| 10 | HANDOFF's decisions record that this card's own findings for one flow go to that flow's feature card | Read the row |

Pre-flight fix: F1 now says credits are lost with the account, which R14 ("all data deleted") already implies;
without it, F1's refund rule read as if credits were refunded too.


- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: filed from round 1 of `p2-18` (5 Medium, 4 Low).
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: claimed; owner asked; all 10 criteria done. Next: review by `reviewer-spec`.
- 2026-12-22 s-Prashants-MacBook-Pro-fad310b9: released to review/ (round 1). evidence per criterion
