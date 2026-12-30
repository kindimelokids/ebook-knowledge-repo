---
id: p0f-65-claim-prefix-aware-modules.m1-gathered
title: "module_holder and module_overlap: tests that kill the surviving mutants, and the spellings of one path"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/lib.sh, factory/scripts/tests/board-scripts.sh]
depends_on: [p0f-65-claim-prefix-aware-modules]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-999d211c
claimed_at: 2026-12-30T15:17:04+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-65-claim-prefix-aware-modules.m1-gathered — Findings gathered from round 1

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: review of `p0f-65-claim-prefix-aware-modules` round 1 (FAIL on High 1, accepted as an exception), Mediums 2-3, verbatim from its `## Review`.
Implementer: Sonnet, high effort. Reviewer: `reviewer-code`, Opus, medium effort. Runs after `p0f-65-claim-prefix-aware-modules`, which edits the same files. Each fix needs a check that fails without it.

## Acceptance criteria

- [x] AC1 — Finding 2 (Medium), verbatim. `factory/scripts/tests/board-scripts.sh` (`65` block): Three of my mutants survive all 30 `65` checks. (a) `module_holder` prints the holder's entry and this card's entry in swapped order. (b) Only one trailing `/` is stripped (`${a%/}`), not all. (c) The `case` patterns are unquoted, so they act as globs. Checks such as "... naming the file" / "... and the folder" grep substrings that appear in the message whichever way the entries are assigned.
  Concrete failure: Under (a), claiming pm-c-file prints "needs module 'pfx/dir', which card 'pm-h-dir' is working on as 'pfx/dir/c.ts'". That is wrong: the card being claimed declared the file and the held card declared the folder. All 30 checks still pass. Under (b), `y/two//` against a held `y/two/f.ts` is free. Under (c), an entry `y/tw?` (fm_list accepts `?`) would hold `y/two/...`.
- [x] AC2 — Finding 3 (Medium), verbatim. `factory/scripts/lib.sh:251-260` (`module_overlap`): Only trailing `/` is normalised. `./` prefixes, `//` inside a path and `/./` are not, so one path spelled two ways is two modules. No failure scenario on today's board: none of the 173 distinct module entries in todo/, in-progress/ and review/ uses these spellings.
  Concrete failure: Scratch board, run end to end through claim.sh: with `y/two` held, `./y/two/f.ts` and `y//two/f.ts` both claim (exit 0), and two sessions could edit `y/two/f.ts`.
- [x] AC3 — Each of the three mutants of finding 2 (a, b, c) now fails a check; the full `factory/scripts/tests/*.sh` passes under /bin/bash 3.2.
- [x] AC4 — Round 2 Low 1 (Low), verbatim. card Pre-flight, "Round 2 run" line: The card says "all eight `factory/scripts/tests/*.sh`" were run. The folder now holds ten. The two extra ones, `pre-review.sh` and `sandbox.sh`, are other cards' work, and both pass.
  Concrete failure: An auditor checking the count against the folder finds two scripts the card does not account for. The evidence is wrong, but the result is not.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/lib.sh` `module_overlap`, `module_as`, `module_holder` | the fix |
| `factory/scripts/tests/board-scripts.sh` (the `65` block) | where the checks go |
| `projects/ebook-generator/board/done/p0f-65-claim-prefix-aware-modules.md` | §Review: the findings; §Pre-flight: the mutant list |

## Out of scope

- `factory/scripts/claim.sh` (an exception on the parent card; if a fix needs it, say so in the handoff log and release to `todo/`). The wording in `plans/milestones.md` and HANDOFF: `p0f-65-claim-prefix-aware-modules.m2-gathered`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation and factory-script parts) on 2026-12-30, 1 item fixed (a `pfx/dir/.` check over a held file added, after mutant Nd3 below survived the first draft).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 (a) holder/claimer swapped | `factory/scripts/tests/board-scripts.sh:296`, `:317` exact `needs module '...', which card '...' is working on as '...'.` for both directions; `:360`, `:367` the same for the chain guard | Yes |
| AC1 (b) one trailing `/` only | `board-scripts.sh:319` (`pfx/dir//` over a held file), `:341` (held `pfx/dir//` holds its files) | Yes |
| AC1 (c) case patterns as globs | `board-scripts.sh:323` (`pfx/di?` is free against held `pfx/dir/c.ts`), `:352` (held `pfx/di?` holds no `pfx/dir/c.ts`); `lib.sh:269` comment states entries are text, never patterns | Yes |
| AC2 `./`, `//`, `/./`, `/.` | `factory/scripts/lib.sh:247-263` `module_tidy` (no subshell; `printf -v`), called at `lib.sh:272` by `module_overlap`, so `module_holder`, the chain guard and `pre-review.sh` all get it. Checks `board-scripts.sh:298-303` (`./pfx/dir/c.ts`, `pfx//dir/c.ts`, `pfx/./dir/c.ts`, `pfx/dir/.` refused, `./pfx/dirx.ts` free), `:321`, `:345-348` (held `./pfx//dir/./`), `:376-377` (chain guard). On the old `lib.sh` 11 of these fail (run O0 below) | Yes |
| AC3 mutants killed, full suite on /bin/bash 3.2 | Mutants run on a scratch copy of the `65` block, each with the new checks. Old `lib.sh`: (a) swap 13 fail, (b) single strip 13 fail, (c) unquoted patterns: `pfx/di?` check fails and aborts. New `lib.sh`: (a) 3 fail, (b) one pass instead of the loop 6 fail, (c) 1 fail + abort, each `module_tidy` case removed: `./` 6, `/` 9, `/.` 3, `//` 6, `/./` 2 fail. Unmutated: 0 failures. Full run below | Yes |
| AC4 the count of test scripts | `factory/scripts/tests/` holds eleven `.sh` files (corrected after round 1, Low 3): nine test scripts run below, `sandbox.sh`, a helper that is sourced, not a test (run alone it prints nothing and exits 0), and `pending-rule.sh` (p0f-63), which arrived before this card's pre-flight and was not run. `pending-rule.sh` does not source `lib.sh`, so this change cannot affect it | Yes |

Full run, /bin/bash 3.2.57, on 58e59815, the pre-rebase equivalent of a8d9ed05 (checks) + e938113c (fix), same content (corrected after round 1, Low 4): `any-tool.sh` 122 ok, `chain.sh` 151 ok, `dry-run.sh` 0 unexpected steps, `gate-records.sh` 685 files agree, `known-issues-rule.sh` 18 ok, `merge-card.sh` 154 ok, `pre-review.sh` 110 ok, `session-identity.sh` 67 ok, `sandbox.sh` exit 0; all 0 failures. `board-scripts.sh` was run twice, overlapping by mistake on a loaded machine: one run printed `0 failure(s)`; the other `2 failure(s)`, both `17 AC1 attempts '4x' is refused` / `... and named`, a `within 10` timeout. The same two checks (and the `''` pair) failed on the untouched `lib.sh` before this change (baseline run, 4 failures), and the `17` block run alone on this `lib.sh` gives 12 ok, 0 failures, in 33 s. All 53 `65` checks pass in the full run.

`pre-review.sh` not run: it checks an app worktree, and this card has none.

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/lib.sh:203 (`fm_list`), with lib.sh:295-296, lib.sh:1084, pre-review.sh:55 | Author's residual risk 2, graded: `fm_list` refuses `[` and `]`, so a Next.js dynamic-route path cannot be listed in `modules:`. This was there before the card and is outside AC1-AC4. It is not Critical or High: the refusal is loud and names the field, and listing the parent folder works around it. That workaround holds more than the card needs. | This is already happening. ebook-app has 3 such files (`src/app/orders/[orderId]/page.tsx`, `.../refresh.tsx`, `src/app/library/versions/[versionId]/screen.pdf/route.ts`). `p6-f02-17-local-order-makes-the-book.m1-gathered` had to list `src/app/orders` instead (its handoff log, line 156). A follow-up card has to fix the unquoted loops (finding 2) before it widens `fm_list`, or `[orderId]` becomes a glob character class. |
| 2 | Medium | factory/scripts/lib.sh:295-296, lib.sh:1084, factory/scripts/pre-review.sh:55 | Author's residual risk 1, graded: `for m in $mine` / `$theirs` / `$mods` is unquoted. An entry containing `?` (the only glob character `fm_list` lets through) is expanded against the caller's working directory when a matching path exists there. This was there before the card. No failure scenario identified on today's board. | None today. I checked all 1635 `modules:` entries (445 distinct) in all 700 cards in every column: none contains `?`, and no app path contains one. It becomes real only together with finding 1. |
| 3 | Low | board/review/p0f-65-claim-prefix-aware-modules.m1-gathered.md, Pre-flight AC4 row and the "Full run" line | AC4 is met in wording but the count is stale again. The row says `factory/scripts/tests/` holds ten `.sh` files, and the full run lists nine plus `sandbox.sh`. At be129291 the folder holds eleven. `pending-rule.sh` (p0f-63, committed 16:17) arrived before this card's pre-flight commit (17:07) and is not accounted for. | This is the same failure AC4 was filed for: an auditor counts 11 files against the card's 10. The result is unaffected: `pending-rule.sh` does not source `lib.sh`. |
| 4 | Low | same card, handoff log and "Full run ... on 58e59815" | The evidence cites commits 30a2fc02 and 58e59815. Neither exists in the repo (`git cat-file` says not a valid object). They were rebased to a8d9ed05 and e938113c. | An auditor cannot check out the commit the full run was recorded on. |
| 5 | Low | factory/scripts/lib.sh:251 | `module_tidy` declares `local p="${!1}"` and then calls `printf -v "$1"`. If the caller's variable is itself named `p`, the result lands in the local copy and the caller's value is never tidied. No failure scenario identified: the only caller, `module_overlap`, uses `a` and `b`. | Under bash 3.2, `p="x//y/"; module_tidy p` leaves `x//y/`. A future caller would get the untidied spelling back with no error. |

Notes:
- Scope: a8d9ed05, e938113c, cfd41eff, be129291. Tests were committed before the fix. The diff touches only the declared modules plus the card.
- AC1, AC2, AC3 met. 65-only run under /bin/bash 3.2.57: new lib.sh 53 ok, 0 failures; old lib.sh 11 failures, all `65.m1 AC2`. Every mutant (a, a', b, b', c) is killed.
- AC4 met in wording; the count is wrong again (finding 3).
- Backward compatibility confirmed: over all 1635 board entries, `module_tidy` changes only 4, each stripping one trailing `/` that the old loop also stripped.
- Residual risks: neither is Critical or High today; finding 2 has to be fixed before finding 1.
````
- Round 2: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: gathered from round 1 of `p0f-65-claim-prefix-aware-modules`: Mediums 2-3.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: AC4 added from round 2 (PASS) of `p0f-65-claim-prefix-aware-modules`: Low 1.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: checks committed first (30a2fc02, pushed as a8d9ed05; 11 fail on the old lib.sh), then `module_tidy` (58e59815, pushed as e938113c). Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: noted, not fixed (outside the ACs): `module_holder`, the chain guard and `pre-review.sh` loop over entries with unquoted `for m in $mods`, so an entry with `?` is also pathname-expanded against the caller's working directory if a matching path exists there. And `fm_list` refuses `[`/`]` in an item, so a Next.js route such as `src/app/orders/[orderId]/page.tsx` cannot be listed; widening it would need the same loops fixed first, or `[` would glob there too. Both are candidates for a follow-up card.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: released to review/ (round 1). module_tidy + checks killing mutants a/b/c; full suite green on /bin/bash 3.2
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: round 1 PASS. Lows 3-5 folded in the loop, a coordinator exception to rule 6: L3 and L4 corrected in the Pre-flight above; L5 check committed first (c4a98e04, pushed as 51b08caf, red: `65.m1 L5` fails, 53 ok), then `module_tidy`'s local renamed `__mt_p` (pushed as 26f04ae9; green: the `65` block 54 ok, 0 failures, /bin/bash 3.2.57). Mediums 1 and 2 to one card, `todo/p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules.md` (quote the loops first, then let `fm_list` accept `[` and `]`).

Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Lows 3-5 folded in the loop by the coordinator's exception; Mediums 1-2 to `p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules`.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: released to done/. round 1 PASS; Lows folded; Mediums to .m2
