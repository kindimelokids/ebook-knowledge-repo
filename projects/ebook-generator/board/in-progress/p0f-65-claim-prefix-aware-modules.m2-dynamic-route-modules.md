---
id: p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules
title: "A module entry with [ or ] (a Next.js dynamic route) can be listed, claimed and compared as text"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/lib.sh, factory/scripts/pre-review.sh, factory/scripts/tests/board-scripts.sh]
depends_on: [p0f-65-claim-prefix-aware-modules.m1-gathered]
milestone: side
repo: knowledge-repo
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-31T07:02:18+0530
branch: 
---

# p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules — Dynamic-route paths in `modules:`

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: round 1 (PASS) of `p0f-65-claim-prefix-aware-modules.m1-gathered`, Mediums 1 and 2, verbatim from its `## Review`.
A factory script card: implementer, then `reviewer-code` (its factory-script checklist). Order matters: the loops
are quoted first (finding 2), and only then does `fm_list` accept `[` and `]` (finding 1). Otherwise `[orderId]`
becomes a glob character class. Every fix needs a check that fails without it.

## Acceptance criteria

- [ ] AC1 — Finding 2 (Medium), verbatim. `factory/scripts/lib.sh:295-296, lib.sh:1084, factory/scripts/pre-review.sh:55`: Author's residual risk 1, graded: `for m in $mine` / `$theirs` / `$mods` is unquoted. An entry containing `?` (the only glob character `fm_list` lets through) is expanded against the caller's working directory when a matching path exists there. This was there before the card. No failure scenario identified on today's board.
  Concrete failure: None today. I checked all 1635 `modules:` entries (445 distinct) in all 700 cards in every column: none contains `?`, and no app path contains one. It becomes real only together with finding 1.
  Done when: each of these loops reads the entries one per line with no pathname expansion. A check shows that an entry containing `?` or `[`, run from a working directory where a matching path exists, is compared exactly as written: in `module_holder`, in the chain guard, and in `pre-review.sh`. The check fails on the unquoted loops.
- [ ] AC2 — Finding 1 (Medium), verbatim. `factory/scripts/lib.sh:203` (`fm_list`), with lib.sh:295-296, lib.sh:1084, pre-review.sh:55: Author's residual risk 2, graded: `fm_list` refuses `[` and `]`, so a Next.js dynamic-route path cannot be listed in `modules:`. This was there before the card and is outside AC1-AC4. It is not Critical or High: the refusal is loud and names the field, and listing the parent folder works around it. That workaround holds more than the card needs.
  Concrete failure: This is already happening. ebook-app has 3 such files (`src/app/orders/[orderId]/page.tsx`, `.../refresh.tsx`, `src/app/library/versions/[versionId]/screen.pdf/route.ts`). `p6-f02-17-local-order-makes-the-book.m1-gathered` had to list `src/app/orders` instead (its handoff log, line 156). A follow-up card has to fix the unquoted loops (finding 2) before it widens `fm_list`, or `[orderId]` becomes a glob character class.
  Done when: `fm_list` returns `src/app/orders/[orderId]/page.tsx` as one item, both in a `[a, b]` list and in a `  - a` list. A flow list's own brackets still delimit it, and a list that cannot be read whole is still refused. Checks run end to end through `claim.sh` show that:
  - a card listing `src/app/orders/[orderId]/page.tsx` claims (exit 0) when nothing in flight overlaps it;
  - it is held (exit 3) by a card in flight that holds `src/app/orders` or `src/app/orders/[orderId]`, and the reverse is also held;
  - it is free against `src/app/orders/x/page.tsx` and `src/app/orders/o/page.tsx` (no character-class match);
  - `pre-review.sh` counts a changed file under `src/app/orders/[orderId]/` as inside that module.
- [ ] AC3 — The full `factory/scripts/tests/*.sh` passes under /bin/bash 3.2. The Pre-flight lists every `.sh` file in the folder by name, with its count.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` `fm_list`, `module_tidy`, `module_overlap`, `module_holder`, and the chain guard loop around line 1084 | the fix |
| `factory/scripts/pre-review.sh` around line 55 | the third loop |
| `factory/scripts/tests/board-scripts.sh` (the `65` and `33` blocks) | where the checks go |
| `projects/ebook-generator/board/done/p0f-65-claim-prefix-aware-modules.m1-gathered.md` §Review | the findings |

## Out of scope

- `factory/scripts/claim.sh`. If a fix needs it, say so in the handoff log and release to `todo/`.
- Rewriting `src/app/orders` back to the narrower path on `p6-f02-17-local-order-makes-the-book.m1-gathered` or any other card.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: gathered from round 1 (PASS) of `p0f-65-claim-prefix-aware-modules.m1-gathered`: Mediums 1 and 2, in one card at the coordinator's direction.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: claimed.
