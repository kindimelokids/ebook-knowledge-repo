---
id: p0f-65-claim-prefix-aware-modules.m1-gathered
title: "module_holder and module_overlap: tests that kill the surviving mutants, and the spellings of one path"
phase: 0
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [factory/scripts/lib.sh, factory/scripts/tests/board-scripts.sh]
depends_on: [p0f-65-claim-prefix-aware-modules]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-999d211c
claimed_at: 2026-12-30T15:17:04+0530
branch: 
created: 2026-12-29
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

- [ ] AC1 — Finding 2 (Medium), verbatim. `factory/scripts/tests/board-scripts.sh` (`65` block): Three of my mutants survive all 30 `65` checks. (a) `module_holder` prints the holder's entry and this card's entry in swapped order. (b) Only one trailing `/` is stripped (`${a%/}`), not all. (c) The `case` patterns are unquoted, so they act as globs. Checks such as "... naming the file" / "... and the folder" grep substrings that appear in the message whichever way the entries are assigned.
  Concrete failure: Under (a), claiming pm-c-file prints "needs module 'pfx/dir', which card 'pm-h-dir' is working on as 'pfx/dir/c.ts'". That is wrong: the card being claimed declared the file and the held card declared the folder. All 30 checks still pass. Under (b), `y/two//` against a held `y/two/f.ts` is free. Under (c), an entry `y/tw?` (fm_list accepts `?`) would hold `y/two/...`.
- [ ] AC2 — Finding 3 (Medium), verbatim. `factory/scripts/lib.sh:251-260` (`module_overlap`): Only trailing `/` is normalised. `./` prefixes, `//` inside a path and `/./` are not, so one path spelled two ways is two modules. No failure scenario on today's board: none of the 173 distinct module entries in todo/, in-progress/ and review/ uses these spellings.
  Concrete failure: Scratch board, run end to end through claim.sh: with `y/two` held, `./y/two/f.ts` and `y//two/f.ts` both claim (exit 0), and two sessions could edit `y/two/f.ts`.
- [ ] AC3 — Each of the three mutants of finding 2 (a, b, c) now fails a check; the full `factory/scripts/tests/*.sh` passes under /bin/bash 3.2.
- [ ] AC4 — Round 2 Low 1 (Low), verbatim. card Pre-flight, "Round 2 run" line: The card says "all eight `factory/scripts/tests/*.sh`" were run. The folder now holds ten. The two extra ones, `pre-review.sh` and `sandbox.sh`, are other cards' work, and both pass.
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this: `factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: gathered from round 1 of `p0f-65-claim-prefix-aware-modules`: Mediums 2-3.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: AC4 added from round 2 (PASS) of `p0f-65-claim-prefix-aware-modules`: Low 1.
- 2026-12-30 s-Prashants-MacBook-Pro-999d211c: claimed.
