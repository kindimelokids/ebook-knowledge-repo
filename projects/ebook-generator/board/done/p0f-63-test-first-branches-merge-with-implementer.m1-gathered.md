---
id: p0f-63-test-first-branches-merge-with-implementer.m1-gathered
title: "A script check for the tests/PENDING rule, and reviewer-code.md's two checklists"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
severity: Medium
modules: [factory/scripts/tests/pending-rule.sh, factory/agents/reviewer-code.md]
depends_on: [p0f-26-merge-policy-for-split-code-cards.m2-gathered]
milestone: side
repo: knowledge-repo
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-30T16:14:48+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-63-test-first-branches-merge-with-implementer.m1-gathered — the tests/PENDING check and reviewer-code.md

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p0f-63-test-first-branches-merge-with-implementer` (findings 3 and 4, Medium) left two gaps in the `tests/PENDING` rule it wrote
into `definition-of-done.md`, `test-writer.md` and `implementer.md`. No script checks it, and `reviewer-code.md`, which cites the two code
gates, does not ask for it. This card closes both. `reviewer-code.md` is held by `p0f-26-merge-policy-for-split-code-cards.m2-gathered`, hence the dependency.

## Acceptance criteria

- [ ] AC1 — A check in `factory/scripts/tests/` (bash 3.2) fails, with a message naming the card and the line, when (a) a test-first card's diff adds a
  suite under `ebook-app/tests/` with no line for its directory in `ebook-app/tests/PENDING`, or (b) a `tests/PENDING` line still names an implementer
  card that is in `done/`. It has self-tests with a fixture for each failure and one for a passing board, and runs in the script suite.
- [ ] AC2 — `reviewer-code.md` §Test-first card asks whether the suite has its `tests/PENDING` line (directory spelled as on disk, implementer
  card(s) named) and whether the handoff log holds the hand-run command and expected failures.
- [ ] AC3 — `reviewer-code.md` §Implementation card asks, for a card whose criteria say "the tests of `<test card>` pass unchanged", that the card's id
  is gone from the line in its diff, that the line is gone if no id is left, and that the last card's suite passes by hand (an earlier card logs
  pass and fail counts). The wording agrees with `definition-of-done.md` §Per-card-kind gates.
- [ ] AC4 — Round 2 finding 1, verbatim: "| 1 | Medium | factory/agents/implementer.md:84 against :46-48; factory/standards/definition-of-done.md:269-270 | The removal rule is unambiguous for ids that are all still open. It does not say what to do with an id of a card already in `done/` that was never removed. The live `tests/f02-quote` line is in that state: `p6-f02-06-catalog-quote` is in `done/` (its log says \"the line stays for p6-f02-09\"), and the line still names it. That card closed before this rule existed. Never has two clauses that collide here: \"leave a done card's id\" and \"delete the line while another card's id is still on it\". DoD's \"the line goes if no id is left (a done card's id never stays)\" can be read either way. | The implementer of `p6-f02-09-price-shown-and-held` (criterion AC1: p6-f02-03's tests \"each passes, unchanged\") removes its own id. `p6-f02-06-catalog-quote` is left on the line. Following clause 2, it keeps the line. Following clause 1, it must remove a done id, and then the line is empty and goes. A literal reader keeps the line, and `npm test` goes on skipping a suite that now passes. This is the round-1 failure again, but only for ids left over from before the rule. It does not touch a line whose ids are all open. |"
  Fix (coordinator, 2026-12-30): `implementer.md` (Method 5 and Never) and `definition-of-done.md` (implementation gate) say: an id whose card is already in `done/` is removed by whichever implementer card next edits the line; a line left with no open id is deleted. AC1's check ships together with that clean-up of the live `tests/f02-quote` line (see AC6).
- [ ] AC5 — Round 2 finding 2, verbatim: "| 2 | Low | factory/standards/definition-of-done.md:269 against factory/agents/implementer.md:45-48, :84 and factory/agents/test-writer.md:70 | The DoD gate item and Method 5 apply only to a card whose criteria say \"the tests of `<test card>` pass unchanged\". The implementer Never and the test-writer Never say every implementer card removes its own id. A card with different wording has an unconditional Never but no gate item that a reviewer ticks. | An implementer card for a pending suite words its criterion \"the hold tests pass\". The gate item does not apply, a reviewer does not check the line, and the id stays. Only the Never catches it, and the Never is not on the reviewer's checklist. |" The gate item and Method 5 apply to every implementer card named on a `tests/PENDING` line, whatever its wording, and `reviewer-code.md` (AC3) asks it of every such card.
- [ ] AC6 — Round 2 finding 3, verbatim: "| 3 | Low | projects/ebook-generator/board/todo/p0f-63-test-first-branches-merge-with-implementer.m1-gathered.md:35-37 | AC1(b) makes the new check fail on any `tests/PENDING` line that names a done card. The live `tests/f02-quote` line does that today (finding 1). AC1(a) says \"a test-first card's diff\" without saying how a script finds that diff. | Added as written, the check is red on master from its first run, until someone edits the line by hand. The card lists no step for that. |" The card says how AC1(a) finds the diff (for example `git diff` of the card's merge against its base) and, in the same change as the check, no `tests/PENDING` line names a done card (the live `tests/f02-quote` line is cleaned by `p6-f02-09-price-shown-and-held` or, if the check lands first, by this card via an app card).

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` §Per-card-kind gates (the two code gates) | the rule to check |
| `factory/agents/reviewer-code.md` §Test-first card, §Implementation card | AC2, AC3 |
| `factory/scripts/tests/known-issues-rule.sh` | the style of a check with self-tests |
| `ebook-app/tests/PENDING` | the format |

## Out of scope

- The header text of `ebook-app/tests/PENDING` (an app card); `claim.sh`, `cleanup.sh`, `chain.sh`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s factory-script checklist and `reviewer-spec.md` for the agent file on 2026-12-30, 1 item fixed (the wording of two reviewer-code.md items). Self-tests were committed first (the commit "pending-rule.sh self-tests first", 14 red against stubs), then the checks.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `factory/scripts/tests/pending-rule.sh` (bash 3.2). (b): a line naming a card in `done/` prints `<label>:<line>: <dir> names <id>, a card in done/ ...`. (a): `--card <id>` takes `git diff --name-only --diff-filter=A <base>...<head>` in the app repo (default `origin/master...card/<id>`; a merged card `--base <merge>^1 --head <merge>`), keeps added `*.test.ts`, and for a card whose `agent:` is `test-writer` prints `<id>: the diff adds a suite under <dir> (<file>) with no line for <dir> in tests/PENDING` (lines read at `<head>`, spelling and case compared as written, a parent dir's line covers a nested suite). 25 `ok` lines, 0 FAIL: 24 self-tests with `none`/`only:<ERE>` (one fixture per failure, passing fixtures for each, a merge commit) plus the real check. Mutations each turn a self-test red: no `LEFTOVERS` (real run red), exemption ignoring dir, prefix cover, no `agent:` filter, any file as a suite, no per-dir dedupe, no `--diff-filter=A`, comments read. It runs with the script suite (`README.md`: every file in `factory/scripts/tests/`). | yes |
| AC2 | `factory/agents/reviewer-code.md` §Test-first card: item "Its `tests/PENDING` line" (directory as on disk, implementer card(s) named, runs `pending-rule.sh --card <id>`) and item "The handoff log" (hand-run command, expected failures). | yes |
| AC3 | `reviewer-code.md` §Implementation card: item "A card named on a `tests/PENDING` line" (id gone from the line in its diff, line gone if no id left, last card's suite passes by hand with tests > 0, an earlier card logs counts, `pending-rule.sh` green). Worded as `definition-of-done.md` §Per-card-kind gates. | yes |
| AC4 | The card's modules exclude `implementer.md` and `definition-of-done.md`, so the text of the coordinator's fix is not written here; `reviewer-code.md` asks it. Filed `...m1-gathered.f2-done-id-rule-and-index-row` for those two files. The live-line half is AC6. | partly: card filed |
| AC5 | `reviewer-code.md`'s item applies to every card named on a `tests/PENDING` line, whatever its criteria's wording. The `implementer.md`/DoD gate text is in the f2 card. | yes (reviewer side); f2 for the rest |
| AC6 | (a)'s diff is found as in AC1. The two live lines that name a done card (`tests/f02-quote` / `p6-f02-06-catalog-quote`, and `tests/f02-pay` / `p6-f02-07-per-book-payment`, both `done/`) are listed in `LEFTOVERS` (exactly those two pairs; a self-test shows an exemption covers neither the same id on another dir nor another id), so the real run is green on app `origin/master` (`ok   app origin/master: no tests/PENDING line names a card in done/`, exit 0). `...f1-clean-pending-leftovers` (an app card, modules `tests/PENDING` and the script) removes the ids and the entries. The app repo was not edited. | yes, with f1 filed |

Other scripts: `any-tool.sh`, `known-issues-rule.sh`, `gate-records.sh` exit 0. Residual: `LEFTOVERS` stays until f1 closes; (a) runs only with `--card`, so it is the reviewer's step, not a step of the plain run.

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/tests/pending-rule.sh:44-52 | Check (b) splits each line with `set -- $line`, so a CR stays on the last token. The app's `npm test` splits on `/\r?\n/` and trims, so it accepts a CRLF `tests/PENDING`. The script then never matches a done card whose id comes last on the line. | I ran `leftovers` on a PENDING with CRLF endings and the line `tests/zz  p6-f02-06-catalog-quote`. It printed nothing. The same text with LF endings printed the defect. A CRLF edit therefore adds a stale line that the script passes and `npm test` skips, with no LEFTOVERS entry involved. |
| 2 | Medium | board/todo/p6-f02-11-pay-accepts-order.md (AC1 :44, no PENDING note); pending-rule.sh:35 | The live `tests/f02-pay` leftover, `p6-f02-07-per-book-payment`, was found by this card. Only p6-f02-09 got the coordinator's close-time note (:95, the `tests/f02-quote` line). p6-f02-11 has no PENDING mention in its criteria or log. Neither f1 nor f2 is ordered before p6-f02-09 or p6-f02-11. Until f1 lands, LEFTOVERS keeps the check green. | The implementer of p6-f02-11 follows AC1 and removes only its own id. `tests/f02-pay p6-f02-07-per-book-payment` stays, because the DoD "no id left" clause reads either way and f2's wording is not written yet. `pending-rule.sh` stays green through the exemption, the new reviewer-code item cannot tell, and `npm test` keeps skipping a suite that now passes. This is round-2 finding 1 again, for the second line. |
| 3 | Low | board/review/p0f-63-...m1-gathered.md AC6 and AC4 | AC6 says that in the same change as the check, no PENDING line names a done card. The card shipped a two-pair exemption instead. The ACs were not amended to match, and the owner delegation is only the author's log line. | A later reader taking AC6 literally sees two lines still naming done cards on a closed PASS card. The deviation is documented, and the real run is green with f1 filed. |
| 4 | Low | factory/scripts/tests/pending-rule.sh:66 and :221 | Two blind spots in (a). First, I removed `--no-renames` in a scratch copy and all 24 self-tests still passed (rc 0), so that flag is untested. A card that moves an existing suite into a new directory shows as R, not A, and is skipped. Second, `--card` run on an already-merged branch with the default base `origin/master` gives an empty diff and prints `ok`. | A test-first card that renames `tests/a/x.test.ts` to `tests/b/x.test.ts` with no `tests/b` line passes (a). A reviewer who runs `--card p6-f03-08-attempt-policy-tests` on a merged card without `--base <merge>^1 --head <merge>` sees a green line that checked nothing. The reviewer-code item does name the merged-card flags. |
| 5 | Low | factory/scripts/tests/pending-rule.sh:211 | The unconditional `git fetch -q origin` has no timeout or `GIT_TERMINAL_PROMPT=0`/ssh `BatchMode`. The app origin is an ssh URL. | A session without a loaded ssh key could stall for a passphrase while running the script suite. This is the same behaviour as `chain_fetch` in lib.sh, but the fetch here is on the default path of a script the README says to run every time. |
| 6 | Low | board/todo/...f2-done-id-rule-and-index-row.md (Out of scope), factory/agents/test-writer.md:70-71 | f2 rules out `test-writer.md`. That file says "each implementer card removes its own id, and the one that leaves none deletes the line", with no done-id clause. | After f2 lands, the three agent and standard files say one thing and `test-writer.md` another. A reader of `test-writer.md` alone keeps a done id on the line. |

Notes:
- Run: `pending-rule.sh` gives 25 ok, 0 FAIL, exit 0. `any-tool.sh`, `known-issues-rule.sh` and `gate-records.sh` also exit 0.
- Tests first: the script as of a5cb53a1 gives 14 FAIL and 10 ok, matching the card.
- Mutants: 17 run against a clone of the real app origin/master. All but two turned a test or the real run red. The survivors are the `--no-renames` removal (finding 4) and the `${1%/}` strip in `leftovers`, which is fail-closed.
- LEFTOVERS is matched on the exact `dir:id` pair and cannot hide a new stale line except through the CRLF gap (finding 1).
- The fetch only updates `refs/remotes/origin/*`, with no `--prune`, and changes no working tree; `chain.sh` already fetches the same way.
- f1 and f2 are well formed and their modules do not overlap. f2's AC3 asks that `reviewer-code.md` agree with its files, but `reviewer-code.md` is not in f2's modules.
- AC4: filing f2 is acceptable, because the card's modules exclude `implementer.md` and `definition-of-done.md`.
````

Closure: Passed. Mediums 1 and 2 folded by the coordinator (exception to rule 6): 1 by stripping CR from each PENDING line in `pending-rule.sh` with a CRLF self-test shown red first, 2 by a log line on `p6-f02-11-pay-accepts-order`. Lows 3-6 to `p0f-63-test-first-branches-merge-with-implementer.m2-gathered`. (AC4 and AC6 are met by the two-pair exemption plus `.f1` and `.f2`, as the verdict notes.)

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: seeded from round 1 findings 3 and 4 of `p0f-63-test-first-branches-merge-with-implementer` (the script check AC5 asked for, and the reviewer-code.md checklists). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: AC4-AC6 added from round 2 findings 1-3 of `p0f-63-test-first-branches-merge-with-implementer` (PASS), on the coordinator's instruction.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: self-tests first, then the checks; `reviewer-code.md` items added. Found: app master has TWO lines naming a done card, not one (`tests/f02-pay` names `p6-f02-07-per-book-payment` too). Both are in `LEFTOVERS` (owner-delegated 2026-12-30: recommended option: ship the check green with an explicit two-pair exemption, not edit the app, since the card's modules exclude `tests/PENDING`), and card `...f1-clean-pending-leftovers` is filed. Card `...f2-done-id-rule-and-index-row` is filed for `implementer.md`, `definition-of-done.md` and `factory/INDEX.md`, which AC4/AC5's fix text names and this card's modules do not include. Releasing to review.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). pending-rule.sh + reviewer-code.md items; f1/f2 filed
- 2026-12-30 coordinator: round 1 PASS recorded; M1 and M2 folded; Lows to `.m2-gathered`.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS; M1/M2 folded; Lows to .m2-gathered
