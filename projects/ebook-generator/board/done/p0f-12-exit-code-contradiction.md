---
id: p0f-12-exit-code-contradiction
title: Fix the claim.sh exit-code contradiction in claim-protocol.md
phase: 0
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 2, 2026-12-19 (finding 4)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:47:53+0530
branch: 
review_round: 1
---

# p0f-12-exit-code-contradiction — Fix the claim.sh exit-code contradiction in claim-protocol.md

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`claim-protocol.md` says exit 1 means "wrong column, or an unmet dependency", but `claim.sh` exits **2** for a wrong column — and an earlier line of the same file says exit 2. The file contradicts both itself and the script, so a reader auditing exit codes concludes the script is wrong.

## Acceptance criteria

- [x] AC1 — Every exit code `claim.sh` can return is documented once, correctly, and the file does not contradict itself.
- [x] AC2 — `README.md`'s exit-code list agrees with it.
- [x] AC3 — Each documented code is verified by running the script into that path and recording the observed code in the handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/claim-protocol.md` | the contradiction |
| `factory/scripts/claim.sh` | the actual codes |
| `README.md` | the duplicate list |

## Out of scope

- Changing which code is returned for which condition.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | `claim-protocol.md#exit-codes` lists 0, 1, 2 and 3 once; the sentence that contradicted the script is gone | Read against every exit in `claim.sh` and `lib.sh` |
| 2 | `README.md` points there and no longer keeps its own list | Read |
| 3 | — | Observed with `tests/dry-run.sh` on 2026-12-20. 0: claimed. 1: no such card, unmet dependency. 2: card already taken, and the loser of a race. 3: module in use. With `tests/board-scripts.sh`. 1: unreachable remote, refusing hook, bad setting. 2: origin moved at every attempt |

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | claim-protocol.md:48; claim.sh:47-58; lib.sh:338-342 | Exit 1 row omits one cause: the commit refused because other paths are staged. It comes after the move and the stamps, and nothing undoes them | "Nothing was claimed", but the card sits in in-progress/, stamped and uncommitted; the next claim refuses |
| 2 | Low | README.md:18, 59-60; CLAUDE.md:28 | Give exit 2 one meaning; the table and claim.sh give a second, origin moved at every attempt | A card still in todo/ is treated as taken |
| 3 | Low | claim-protocol.md:47; lib.sh:252-253, 279 | Code 0 is "Claimed and pushed"; with no origin nothing is pushed, only a warning | Exit 0 reads as a published claim |

Notes: every exit walked. Not listed in the table: wrong number of arguments, rebase conflict, finding 1. Finding 1 is from reading the code, not reproduced.
```

- Round 2: pending

Search for text that cites this change (asked for by finding 2 of `p0f-18`), run 2026-12-20: `grep -rniE "exit (code )?[0-3]|exit code"` over `CLAUDE.md`, `README.md`, `factory/` and the project and board documents.

Medium and Low findings are carried by `p0f-15` round 1 (finding 1, the same defect) and `p0f-35-records-and-descriptions-leftovers` (findings 2 and 3).

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-2 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 3 criteria. Code 3 is new, for a condition that had none (`p0f-06`). Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
