---
id: p0f-63-test-first-branches-merge-with-implementer.m1-gathered
title: "A script check for the tests/PENDING rule, and reviewer-code.md's two checklists"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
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
- Round 1: pending

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: seeded from round 1 findings 3 and 4 of `p0f-63-test-first-branches-merge-with-implementer` (the script check AC5 asked for, and the reviewer-code.md checklists). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: AC4-AC6 added from round 2 findings 1-3 of `p0f-63-test-first-branches-merge-with-implementer` (PASS), on the coordinator's instruction.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: self-tests first, then the checks; `reviewer-code.md` items added. Found: app master has TWO lines naming a done card, not one (`tests/f02-pay` names `p6-f02-07-per-book-payment` too). Both are in `LEFTOVERS` (owner-delegated 2026-12-30: recommended option: ship the check green with an explicit two-pair exemption, not edit the app, since the card's modules exclude `tests/PENDING`), and card `...f1-clean-pending-leftovers` is filed. Card `...f2-done-id-rule-and-index-row` is filed for `implementer.md`, `definition-of-done.md` and `factory/INDEX.md`, which AC4/AC5's fix text names and this card's modules do not include. Releasing to review.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). pending-rule.sh + reviewer-code.md items; f1/f2 filed
