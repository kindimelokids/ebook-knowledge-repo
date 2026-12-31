---
id: p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules.m1-claim-scope-warnings
title: "claim.sh scope_warnings reads module entries without glob expansion; fm_list refuses empty brackets"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/claim.sh, factory/scripts/lib.sh, factory/scripts/tests/board-scripts.sh]
depends_on: [p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-31T09:30:32+0530
branch: 
created: 2026-12-31
review_round: 1
review_lines: 1
---

# p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules.m1-claim-scope-warnings — claim.sh scope_warnings reads module entries without glob expansion; fm_list refuses empty brackets

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Follow-up of `p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules` round 1, verbatim:

> Medium 1 — factory/scripts/claim.sh:35, :47, :49 (`scope_warnings`): `for m in $mods`, `app_tests_reaching "$APP_ROOT"
> "$main" $mods` and `for p in $(app_tests_reaching …)` still expand entries as globs. This only became reachable now
> that `fm_list` lets `[` through. — A code card lists `ebook-app/src/app/orders/[orderId]` and is claimed from a folder
> that holds `src/app/orders/o`. `[orderId]` then becomes `src/app/orders/o`. A test under `src/app/orders/[orderId]/`
> that the card's ACs name gets a false "names paths outside its modules" WARN, and the reach list is worked out for the
> wrong path. The claim's exit code and the hold decision are not affected: `scope_warnings` only warns.

> Low 2 — factory/scripts/lib.sh:202-214 (`fm_list`): `paired()` checks only nesting, so it accepts `src/[]` and
> `src/[^x]`. — No real app path looks like this, and nothing globs the entries any more. No failure today.

## Acceptance criteria

- [ ] AC1 — `scope_warnings` reads `$mods` and the reach list line by line with no glob expansion (the same pattern
  `module_holder` uses); a self-test run from a folder holding `src/app/orders/o` gives no false WARN for a card listing
  `src/app/orders/[orderId]`, and fails before the fix.
- [ ] AC2 — `fm_list` refuses an item with an empty `[]` pair or a `[^` / `[!` class; self-tests cover both; every
  existing board card still reads the same.
- [ ] AC3 — Every `factory/scripts/tests/*.sh` passes under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/claim.sh` | `scope_warnings` |
| `factory/scripts/lib.sh` | `fm_list`, `module_holder` (the pattern to copy) |

## Out of scope

- Claim and hold decisions: unchanged by design.

## Pre-flight

| AC | Evidence | Met |
|---|---|---|
| AC1 | `claim.sh` `scope_warnings`: `$mods` read by `while IFS= read -r` into the held check, into an array for `app_tests_reaching`, and the reach list read line by line (no `for ... in $(...)`). Self-tests `65.m2.m1 AC1` (6 checks) run from a folder holding `src/app/orders/o` and `test/i/r.test.ts`; red log before the fix: 4 of the 6 failed, green after | yes |
| AC2 | `lib.sh` `fm_list`: `index(s, "[]")` and `index(s, "[^")` refuse an item. Self-tests `65.m2.m1 AC2`: `src/[]`, `src/[^x]`, `src/a[]b`, `src/[!x]`, `src/[^x]/y.ts`, `src/[]/y.ts`, each in a flow and in a `  - a` list, plus `[id]` and `[[...s]]` still read; red before: 10 of 13 failed (`[!` was already refused by the `!` rule). `fm_list` of `modules` and `depends_on` on all 809 board cards: output and exit code identical before and after (1618 reads) | yes |
| AC3 | every `factory/scripts/tests/*.sh` under /bin/bash 3.2, run in parallel, all exit 0: any-tool 158, board-scripts 1025, chain 230, fold-scope 34, gate-records 1, known-issues-rule 24, merge-card 405, pending-rule 35, pre-review 573, session-identity 67, worktree-base 26 ok, 0 FAIL; dry-run 0 unexpected step(s) | yes |

- [x] Checked against the acceptance criteria.

## Review

- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/scripts/lib.sh `card_named_app_paths` (the filter `tok ~ /[][ <>*?{}()|,;:]/`) | A card's AC or Files-to-load can still not name a bracketed path such as `src/app/orders/[orderId]/page.test.tsx`. The path is dropped before the held check. The card says this is by design and out of scope. | The scope warning never fires for a bracketed path a card names outside its modules. This only loses a warning, never causes a false one. The claim and hold decisions do not change. |

Notes:
- No glob expansion left in scope_warnings (heredoc reads, "${modlist[@]}", empty-array guard for bash 3.2).
- fm_list output byte-identical across every board card under old and new lib.sh (6271 lines).
- board-scripts, any-tool, session-identity, worktree-base, fold-scope: 0 failures under /bin/bash 3.2.57.
- Mutants: `for m in $mods` restored (1 check fails); `[]`/`[^` refusal removed (10 checks fail). Both killed.
- Tests first (b5764d8e) before fix (7e55db1d).
````

## Handoff log

- 2026-12-31 coordinator: filed from the parent's round 1 (Medium 1, Low 2).
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: tests first (8b498309, 14 red), then the fix; all test scripts green; released to review/. Residual: card_named_app_paths still drops a named path holding brackets (an AC cannot name `[orderId]/page.test.tsx`), by design and out of scope.
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-865e0122: released to done/. round 1 PASS; 1 follow-up
