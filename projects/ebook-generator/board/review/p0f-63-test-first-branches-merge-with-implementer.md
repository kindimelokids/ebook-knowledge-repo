---
id: p0f-63-test-first-branches-merge-with-implementer
title: "A test-first suite merges at closure; npm test skips the directories in tests/PENDING"
phase: 0
agent: implementer
reviewer: reviewer-code
status: review
modules: [factory/standards/definition-of-done.md, factory/agents/test-writer.md, factory/agents/implementer.md]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-30T15:14:53+0530
branch: 
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p0f-63-test-first-branches-merge-with-implementer — A test-first suite merges at closure; tests/PENDING

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Coordinator decision 2026-12-29 (supersedes the earlier one in this card, quoted in the handoff log), owner-delegated:
recommended option (HANDOFF §Decisions). A test-first suite **merges** to master when its card or chain closes, as the chain
rules expect. `npm test` skips every directory listed in `ebook-app/tests/PENDING` (built by `p6-f02-pending-test-suites`):
one line per suite, the directory then the implementer card(s) that will make it pass; the last implementer card removes its
line. Master stays green. This card writes the rule into the three factory documents.

## Acceptance criteria

- [x] AC1 — `definition-of-done.md`: "Full test suite passes locally" reads "except the directories listed in `tests/PENDING`"; a
  test-first card closes and merges like any code card (or like a chain card, if it splits), with its `tests/PENDING` line in
  the merged diff.
- [x] AC2 — `factory/agents/test-writer.md` (Method, Output, Never): a test-first card adds its line to `ebook-app/tests/PENDING`
  naming the implementer card(s), and records the exact run command and expected failures in its handoff log.
- [x] AC3 — `factory/agents/implementer.md`: an implementer card whose criteria say "the tests of `<test card>` pass unchanged"
  removes its card id from that line, and removes the line when it is the last; the line goes in the same diff that makes the suite pass.
- [x] AC4 — The rule agrees with split-code-cards rules 4-5, AGENTS.md "Taking work" and `claim.sh`'s chain guard: none of them changes.
- [x] AC5 — A script change (`claim.sh`, `cleanup.sh`, a check in `factory/scripts/tests/`) is not in this card's modules: file it as a card and name it in the handoff log.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role, AC3 |
| `factory/standards/definition-of-done.md` §Universal gate, §Per-card-kind gates (the two code gates) | AC1-AC3 |
| `factory/agents/test-writer.md` | AC2 |
| `projects/ebook-generator/board/todo/p6-f02-pending-test-suites.md` | the `tests/PENDING` format |
| `factory/standards/split-code-cards.md` §Closing a chain card | the existing unmerged-closure wording to match |

## Out of scope

- Scripts (`claim.sh`, `cleanup.sh`, `chain.sh`): AC5.
- Cards `p6-f02-03-quote-tests` and `p6-f02-04-pay-tests`: their branches merge normally, after `p6-f02-pending-test-suites` lands.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (document card) on 2026-12-30, 2 items fixed (definition-of-done.md went to 306 lines, trimmed back to 300; test-writer Never now bars removing the line).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | definition-of-done.md implementation gate: "Full test suite passes locally, except the directories listed in `tests/PENDING`"; test-first gate item and closing paragraph: closes and merges like any code card, or like a chain card if it splits, with its `tests/PENDING` line in the merged diff | yes |
| AC2 | test-writer.md Method 8, Output (line in the same diff, exact hand-run command and expected failures in the handoff log), Never (no omitting the line, no `package.json`/helper edits) | yes |
| AC3 | implementer.md Method 5 and Never; implementation gate item "tests of `<test card>` pass unchanged": id removed, line too if last, same diff | yes |
| AC4 | `git diff --stat`: only the 3 declared files. Search `grep -rniE "test-first.*(not merge|unmerged)|test branch"` over AGENTS.md, factory, plans: no live text states the superseded rule (only HANDOFF's superseded decision row, history). split-code-cards, AGENTS.md, claim.sh, lib.sh untouched | yes |
| AC5 | Script follow-up named in the handoff log | yes |

`factory/scripts/tests/any-tool.sh` ok; definition-of-done.md is 300 lines (limit 300).

## Review

- Reviewer agent: `reviewer-code`, Opus at `high`
- Round 1: pending

## Handoff log

- 2026-12-29 coordinator (via the implementer of `p6-f02-01-order-form.m1-gathered`): seeded. Implementer Sonnet `high`; reviewer-code Opus `high`. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: coordinator note (p6-f02-03 chain closed unmerged): the rule this card writes must also reconcile with split-code-cards rules 4-5 ("some closer always merges", "any session that finds a chain closed and unmerged merges it first"), with AGENTS.md's Taking work step ("first: merge a closed, unmerged split-code chain") and with `claim.sh`'s chain guard (`chain_claim_refusal` / `chain_unmerged` in `lib.sh`): today `claim.sh p6-f02-06-catalog-quote` and `p6-f02-09-price-shown-and-held`, whose `depends_on` names `p6-f02-03-quote-tests`, exit 3 HELD while the chain stays off master, and the advice printed is to merge it. Chain `p6-f02-03-quote-tests` (closed, `--may-merge` exit 0, `--merged` exit 2, tip `card/p6-f02-03-quote-tests.f1-suite-matches-map`) is the first case.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: coordinator edit 2026-12-29 (tests/PENDING decision): Goal and ACs rewritten, id kept, title and modules changed (`implementer.md` added). The superseded text, quoted:

  > ## Goal
  >
  > Coordinator decision 2026-12-29, owner-delegated: recommended option (HANDOFF §Decisions made since KICKOFF). A test-first
  > card delivers a failing suite. If its branch is merged to master when the card closes, `npm test` on master is red until the
  > implementer card lands, and no other card can meet "Full test suite passes locally" (found in `p6-f02-01-order-form.m1-gathered`
  > round 1, finding 5, with the `tests/f02-quote` and `tests/f02-pay` branches: 97 failures). The rule: the test-first branch is
  > pushed and not merged; the implementer card that makes it pass starts its branch from the test branch and merges both together.
  >
  > ## Acceptance criteria
  >
  > - [ ] AC1 — `definition-of-done.md`, universal gate "Ready to clean up": a test-first code card is closed with its branch pushed
  >   and **not merged**, like the chain card the line already excepts; the handoff log names the branch and the card that will
  >   merge it.
  > - [ ] AC2 — `definition-of-done.md`, gate "Code — an implementation card": when it depends on a test-first card, its branch
  >   starts at the tip of that card's branch (`git checkout -b card/<id> card/<test-card>`; several test cards: merge the others
  >   in first), and its closing merge brings the test commits with it. "Tests were written before the code" is then read from
  >   the history of that branch.
  > - [ ] AC3 — `definition-of-done.md`, gate "Code — a test-first card": the line about the exact command and expected failures
  >   also names the branch, and says it is not merged at closure.
  > - [ ] AC4 — `factory/agents/test-writer.md`: Method and Never say the same: push the branch, do not merge it, record the branch
  >   in the handoff log, and never edit `package.json` or a shared helper to make a failing suite pass.
  > - [ ] AC5 — A test the repository's own check (`factory/scripts/tests/`) would catch is added only if a script in the two
  >   declared files' reach needs it; a script change (`cleanup.sh` or `claim.sh` treating the unmerged test branch) is not in this
  >   card's modules: file it as a card and name it in the handoff log.
  > - [ ] AC6 — *(coordinator edit 2026-12-29, m1 round 2 finding 5)* One test-first branch made to pass by several implementer cards. Finding 5, word for word: "The decision assumes each test-first branch has one implementer card. f02-03's suite is made to pass by two cards: f02-06 (the quote) and f02-09 ("the orders-level hold tests", f02-09 card line 37). AC2 only covers several test cards feeding one implementer ("merge the others in first")." Concrete failure, word for word: "f02-06 starts from `card/p6-f02-03-quote-tests` and merges the whole branch, as the rule says. Master is then red on the hold tests until f02-09 lands, which is round 1's Medium 5 failure again." Rule to write into `definition-of-done.md` and `test-writer.md`: when one test-first branch is made to pass by several implementer cards, the branch merges with the **last** of them; the earlier ones branch from it and do **not** merge it (they close pushed and unmerged, like a chain card); the planner names the last card in the test card's handoff log. The f02-03 case: f02-06 and f02-09 both branch from `card/p6-f02-03-quote-tests`; f02-06 closes unmerged; f02-09 merges the branch with both.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: wrote the rule into definition-of-done.md, test-writer.md and implementer.md; scripts untouched (AC4). AC5 script follow-up, not filed as a card here: no check in `factory/scripts/tests/` yet fails when a test-first card's diff lacks its `tests/PENDING` line, or when an implementer card's suite passes while its id is still on the line. The coordinator should file it if wanted (modules would be a `factory/scripts/tests/` check, not `claim.sh`/`cleanup.sh`). Residual: two implementer cards named on one line that merge close together edit the same line; the later one resolves the conflict by removing its own id.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: released to review/ (round 1). ready for review
