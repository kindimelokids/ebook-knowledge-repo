---
id: p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules
title: "A module entry with [ or ] (a Next.js dynamic route) can be listed, claimed and compared as text"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/lib.sh, factory/scripts/pre-review.sh, factory/scripts/tests/board-scripts.sh]
depends_on: [p0f-65-claim-prefix-aware-modules.m1-gathered]
milestone: side
repo: knowledge-repo
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-31T07:02:18+0530
branch: 
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation and factory-script parts) on 2026-12-31, 0 items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 loops one per line, no pathname expansion | `factory/scripts/lib.sh:296-322` `module_holder` (`$mine`, `$theirs` read by `while IFS= read -r` from here-docs); `lib.sh:1274-1300` chain guard (`$chain_mods` on fd 3, `$mods` from a here-doc); `factory/scripts/pre-review.sh:110-114` `mod_list` array, used at `:126` (a), `:234` (t) and `:239` (the `app_tests_reaching` call); `lib.sh:383`, `:398` `app_tests_reaching` passes its modules as an array. Checks run from `$GLOBCWD`, a folder that holds `pfx/dir`, `pfx/chdir`, `pfx/chb/i` and `src/app/orders/{o,x}`: `factory/scripts/tests/board-scripts.sh:487-488` prove the folder rewrites `pfx/di?` and `[orderId]`; `:490`, `:493` module_holder (`?` on each side); `:501`, `:507` module_holder (`[orderId]` on each side); `:520`, `:522` chain guard (`?` on the card's side, `[id]` on the chain's); `:548-553` pre-review.sh (a) and (t), run from here and from the glob folder | Yes |
| AC1 the checks fail on the unquoted loops | Mutants on a scratch copy, each re-expanding one entry as a glob, run against the 49 `65.m2` checks: M1 `$mine` 9 fail, M2 `$theirs` 8, M3 chain `$chain_mods` 3, M4 chain `$mods` 3, M5 pre-review (a) 2, M6 pre-review (t) 1, M7 the `app_tests_reaching` call 2, M8 its `ls-tree` 1; unmutated 0 | Yes |
| AC2 `fm_list` reads a dynamic route as one item | `lib.sh:195-214` (`paired`, no item starting with `[`). `board-scripts.sh:463-470` (`[a, b]` list, a list of one, a `  - a` list quoted or not, `[[...slug]]`); `:471-478` nine lists still refused (`[src/a], [src/b]`, `[src/[id]`, `[src/a, src/b`, `[[src/a]]`, `[src/[id]]]`, `[src/a] src/b`, `- [src/a]`, `- src/[id]]`, `- src/[id`). Mutants: no pairing check 4 fail, no leading-`[` check 2 fail. The `33`/`39` refusals of odd lists all pass | Yes |
| AC2 end to end through `claim.sh` | `board-scripts.sh:495` claims (exit 0) with nothing overlapping; `:496-499` held (exit 3) by `src/app/orders` and `src/app/orders/[orderId]` with the message naming both entries; `:510-518` the reverse, flow and block list, with the message; `:501`, `:503`, `:505-509` free against `src/app/orders/o/page.tsx` and `x/page.tsx` both ways; `:524-525` the chain guard holds a file under a chain's `[id]` route; `:548-549` `pre-review.sh` reports `PASS (a)` for `src/app/orders/[orderId]/page.tsx` | Yes |
| AC3 every `factory/scripts/tests/*.sh` under /bin/bash 3.2 | Run on 064aac1f, GNU bash 3.2.57(1): the folder holds 13 `.sh` files. `any-tool.sh` 158 ok, `board-scripts.sh` 1006 ok (49 of them `65.m2`), `chain.sh` 230 ok, `dry-run.sh` 0 unexpected steps, `fold-scope.sh` 34 ok, `gate-records.sh` 813 files agree, `known-issues-rule.sh` 24 ok, `merge-card.sh` 389 ok, `pending-rule.sh` 35 ok, `pre-review.sh` 573 ok, `session-identity.sh` 67 ok, `worktree-base.sh` 26 ok, all exit 0 with 0 failures; `sandbox.sh` is a sourced helper (run alone: exit 0, no output) | Yes |

Failing first: on e9fc9a9a (checks only) the `65` block aborts at its first claim, `FAIL card 'pcb': the list in 'modules' cannot be read whole`, since the old `fm_list` refuses the seeded chain's `[id]`.
`pre-review.sh <id> <app-worktree>` not run: this is a knowledge-repo card with no app worktree.

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2026-12-31

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium (make it a follow-up card; it is not a finding against this card, because the card's Out of scope names `claim.sh`) | factory/scripts/claim.sh:35, :47, :49 (`scope_warnings`) | `for m in $mods`, `app_tests_reaching "$APP_ROOT" "$main" $mods` and `for p in $(app_tests_reaching …)` still expand entries as globs. This only became reachable now that `fm_list` lets `[` through. The author noted it in the handoff log. | A code card lists `ebook-app/src/app/orders/[orderId]` and is claimed from a folder that holds `src/app/orders/o`. `[orderId]` then becomes `src/app/orders/o`. A test under `src/app/orders/[orderId]/` that the card's ACs name gets a false "names paths outside its modules" WARN, and the reach list is worked out for the wrong path. The claim's exit code and the hold decision are not affected: `scope_warnings` only warns. |
| 2 | Low | factory/scripts/lib.sh:202-214 (`fm_list`) | `paired()` checks only nesting, so it accepts `src/[]` and `src/[^x]`. | No real app path looks like this, and nothing globs the entries any more. No failure today. |

Notes:
- fm_list still strict across 11 more forms; only bracket-only items (finding 2) get through.
- No claim or hold decision changes: old vs new replayed on the current board (809 cards read the same; 119 todo/in-progress cards held identically, 48 held; chain_claim_refusal identical, 25 refuse).
- Mutants M1 (no paired) 4 fail, M2 ($theirs glob) 8 fail, M3 ($chain_mods glob) 3 fail; unmutated 49 ok.
- All 12 runnable tests/*.sh exit 0 on ced80015 under /bin/bash 3.2; checks committed first.
````

  Medium 1 and Low 2 filed together as `p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules.m1-claim-scope-warnings` (review-loop.md §Follow-up cards).
- Round 2: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: gathered from round 1 (PASS) of `p0f-65-claim-prefix-aware-modules.m1-gathered`: Mediums 1 and 2, in one card at the coordinator's direction.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: checks e9fc9a9a, loops 488971ea, `fm_list` 064aac1f (loops before `fm_list`, as the Goal asks). Also fixed, as the same defect on the path a dynamic route now takes: pre-review.sh's (t) loop and its `app_tests_reaching` call, and the `ls-tree` inside `app_tests_reaching` (git's `ls-tree` reads `[id]` literally; only the shell globbed it). Residual risk, out of scope here: `claim.sh` `scope_warnings` (`claim.sh:35`, `:47`, `:49`) still expands `$mods` unquoted, so a code card listing `src/app/orders/[orderId]` claimed from a folder that holds `src/app/orders/o` can get a wrong or missing WARN; the claim decision is not affected. That needs a card that declares `factory/scripts/claim.sh`.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). 
- 2026-12-31 coordinator: round 1 PASS recorded; M1 + L2 -> follow-up card; closed by the coordinator (knowledge-repo script card, no app merge).
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: released to done/. round 1 PASS; 1 follow-up
