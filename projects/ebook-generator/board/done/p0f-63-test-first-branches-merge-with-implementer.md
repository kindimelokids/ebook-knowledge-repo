---
id: p0f-63-test-first-branches-merge-with-implementer
title: "A test-first suite merges at closure; npm test skips the directories in tests/PENDING"
phase: 0
agent: implementer
reviewer: reviewer-spec
status: done
modules: [factory/standards/definition-of-done.md, factory/agents/test-writer.md, factory/agents/implementer.md]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-c24486af
claimed_at: 2026-12-30T15:14:53+0530
branch: 
created: 2026-12-29
review_round: 2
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

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (document card, round 2: High 1 fixed, M2 and L5 folded) on 2026-12-30, 2 items fixed (definition-of-done.md went to 306 lines, trimmed back to 300; test-writer Never now bars removing the line).

| AC | Evidence | Met? |
|---|---|---|
| AC1 | definition-of-done.md implementation gate: "Full test suite passes locally, except the directories listed in `tests/PENDING`"; test-first gate item and closing paragraph: closes and merges like any code card, or like a chain card if it splits, with its `tests/PENDING` line in the merged diff | yes |
| AC2 | test-writer.md Method 8, Output (line in the same diff, exact hand-run command and expected failures in the handoff log), Never (no omitting the line, no `package.json`/helper edits) | yes |
| AC3 | implementer.md Method 5 and Never; implementation gate item "tests of `<test card>` pass unchanged": id removed, line too if last, same diff | yes |
| AC4 | `git diff --stat`: only the 3 declared files. Search `grep -rniE "test-first.*(not merge|unmerged)|test branch"` over AGENTS.md, factory, plans: no live text states the superseded rule (only HANDOFF's superseded decision row, history). split-code-cards, AGENTS.md, claim.sh, lib.sh untouched | yes |
| AC5 | No script changed. The script check is filed as `p0f-63-test-first-branches-merge-with-implementer.m1-gathered` (in `todo/`, with the reviewer-code.md checklist update) | yes |

`factory/scripts/tests/any-tool.sh` ok; definition-of-done.md is 300 lines (limit 300).

## Review

- Reviewer agent: `reviewer-spec`, Opus at `high` (corrected from `reviewer-code`, round 1 L5: definition-of-done.md §Which gate applies)
- Round 1: FAIL, 2026-12-30

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/agents/implementer.md:45-48 and :83-84; factory/standards/definition-of-done.md:268-270 (against ebook-app/tests/PENDING:6) | The removal rule is ambiguous and inconsistent when one `tests/PENDING` line names several implementer cards, which is the case for all three live lines. Method 5 says: "remove your card id ... and the whole line if yours was the last id on it". Never says: do not "remove the line while another card named on it is still open". The ebook-app/tests/PENDING header says: "The last implementer card ... removes its line". The DoD item for criteria saying "pass unchanged" requires that "suite, run by hand, passes". That can never hold for a non-last card. Nothing says who removes the id of an earlier card that has already closed, or whether the last card deletes the whole line. | `tests/f02-quote  p6-f02-06 p6-f02-09`. p6-f02-06 closes with the suite at 18 pass and 13 fail, and its log says "the line stays". It cannot meet the DoD item, and Method 5 gives it no step. p6-f02-09 then removes only its own id. Its id is not "the last id", because p6-f02-06's is still there. The line survives with a done card's id. `npm test` keeps skipping a suite that now passes, so master looks green while nothing runs. Only the ADR 0010 revisit trigger ("a suite whose cards are all done") would catch it, and only by hand. |
| 2 | Medium | factory/agents/test-writer.md:55 against :47-49 | Output still says "Test files beside the module", but Method 8 now needs a directory under `tests/`. The runner rejects any other path. | A test-writer follows line 55 and puts the suite in `src/modules/<m>/`. The `tests/PENDING` line then fails `npm test` as a path outside `tests/`, or the suite is never run. Either way the card cannot close or merge as the new rule says. |
| 3 | Medium | projects/ebook-generator/board/review/p0f-63-test-first-branches-merge-with-implementer.md:49 and :117 | AC5 says to file the script follow-up as a card and name it. The handoff log names the gap but says "not filed as a card here" and leaves it to the coordinator. The card still ticks AC5. The new rule has no script check and no named checker (document gate item 1). | No card exists. A test-first card can close without its `tests/PENDING` line, or an implementer can leave its id on a passing suite's line, and nothing flags it. |
| 4 | Medium | factory/agents/reviewer-code.md:64-73 and :75-86 | reviewer-code.md cites the test-first and implementation gates but was not updated. Its test-first checklist does not ask for the `tests/PENDING` line. Its implementation checklist does not ask for id or line removal. Document gate item 2 says every file that cites the changed text must agree. | A reviewer following its own checklist passes a test-first card with no line. After merge, `npm test` on master fails on the 13+ failures. Or it passes an implementer that left a stale id. |
| 5 | Low | projects/ebook-generator/board/review/p0f-63-test-first-branches-merge-with-implementer.md:6 and :82 | The card names `reviewer-code`. definition-of-done.md:101 maps a standard or agent-file card to reviewer `spec`, and says to name that reviewer on the card. | The card names the wrong reviewer. A code reviewer cannot grade the document-card checklist, which the card's own Pre-flight walked as `reviewer-spec`. |

Notes:
- Scope: I read the three changed files as they stand, the card, split-code-cards.md, review-loop.md, severity-rubric.md, reviewer-spec.md, reviewer-code.md, ebook-app/tests/PENDING, ADR 0010 and the pre-review.sh references. I did not read claim-protocol.md in full. I grepped it for merge and closure text and found no conflict.
- Consistent, with the one gap in finding 1: the rule is stated the same way across the three files. A test-first card adds its line, an implementer removes its id, a split chain's line merges with the chain, and the line is never edited later. It contradicts nothing in split-code-cards.md rules 1-6, claim-protocol.md or review-loop.md. AGENTS.md and the scripts are unchanged, as AC4 requires.
- definition-of-done.md is exactly 300 lines and still opens with its 8-entry priority-sorted INDEX, all sections present.
- Trims: I had no git, so I compared with knowledge-repo-p4-42's copy as a stand-in for the pre-change file. I found 4 condensations: the research-gate note, the themed-document note, the cost-model note, and the two "Not done" bullets merged into one. Each keeps its rule's content. I found no rule removed. I could not confirm the other 2 of the claimed 6.
````


- Round 2: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/agents/implementer.md:84 against :46-48; factory/standards/definition-of-done.md:269-270 | The removal rule is unambiguous for ids that are all still open. It does not say what to do with an id of a card already in `done/` that was never removed. The live `tests/f02-quote` line is in that state: `p6-f02-06-catalog-quote` is in `done/` (its log says "the line stays for p6-f02-09"), and the line still names it. That card closed before this rule existed. Never has two clauses that collide here: "leave a done card's id" and "delete the line while another card's id is still on it". DoD's "the line goes if no id is left (a done card's id never stays)" can be read either way. | The implementer of `p6-f02-09-price-shown-and-held` (criterion AC1: p6-f02-03's tests "each passes, unchanged") removes its own id. `p6-f02-06-catalog-quote` is left on the line. Following clause 2, it keeps the line. Following clause 1, it must remove a done id, and then the line is empty and goes. A literal reader keeps the line, and `npm test` goes on skipping a suite that now passes. This is the round-1 failure again, but only for ids left over from before the rule. It does not touch a line whose ids are all open. |
| 2 | Low | factory/standards/definition-of-done.md:269 against factory/agents/implementer.md:45-48, :84 and factory/agents/test-writer.md:70 | The DoD gate item and Method 5 apply only to a card whose criteria say "the tests of `<test card>` pass unchanged". The implementer Never and the test-writer Never say every implementer card removes its own id. A card with different wording has an unconditional Never but no gate item that a reviewer ticks. | An implementer card for a pending suite words its criterion "the hold tests pass". The gate item does not apply, a reviewer does not check the line, and the id stays. Only the Never catches it, and the Never is not on the reviewer's checklist. |
| 3 | Low | projects/ebook-generator/board/todo/p0f-63-test-first-branches-merge-with-implementer.m1-gathered.md:35-37 | AC1(b) makes the new check fail on any `tests/PENDING` line that names a done card. The live `tests/f02-quote` line does that today (finding 1). AC1(a) says "a test-first card's diff" without saying how a script finds that diff. | Added as written, the check is red on master from its first run, until someone edits the line by hand. The card lists no step for that. |

Notes:
- High 1 is closed. Walk of `tests/f02-quote p6-f02-06 p6-f02-09` with both cards open:
  - Whichever card closes first removes its own id. The line is not empty, so it stays, and that card logs its pass and fail counts.
  - The card that leaves no id deletes the line and shows the suite passing by hand.
  - The reverse order gives the same result, so there is no order dependence.
  - The three files say the same thing: DoD :269-271, implementer Method 5 (:45-49) with Never (:84), and test-writer Never (:70-71). Of the three, only DoD's "the last card shows ..." sentence is worded differently, and it says the same.
- Finding 1 is the live-line case. It comes from legacy data, not from the rule, so I graded it Medium. The `ebook-app/tests/PENDING` header wording is excluded, as you asked.
- M2 and L5 are folded. test-writer.md:55 now says "a directory under `ebook-app/tests/`", and the card names `reviewer-spec` (frontmatter :6 and the Review line :82). The fold is a recorded exception to rule 6, made on the coordinator's instruction (handoff log :142). I treated it as authorised.
- M3 and M4 are carried by the new todo card.
  - AC1 is the script check (M3).
  - AC2 and AC3 are the reviewer-code.md checklists (M4).
  - Its dependency `p0f-26-merge-policy-for-split-code-cards.m2-gathered` is in `done/`.
  - It names reviewer-code, as DoD :114-119 requires for a card with a script part. Its Pre-flight date is still a `<date>` placeholder, as expected in `todo/`.
- AC1 to AC5 are met on the files as they stand.
  - AC4 rests on my search finding no script or router change, since I had no git command and could not diff.
  - AC5: the follow-up card is filed and named in the log.
- definition-of-done.md is 300 lines (line 300 is the last) and opens with its 8-entry priority-sorted INDEX.
  - Lines 1-120 are identical to the p4-42 copy.
  - The trims since then are: the research-gate note, the themed-document note, the cost-model note, and the Not done bullets. I read each of these and none lost a rule.
  - That copy is a stand-in, not the true pre-change file, so a trim in lines 121 onward that the stand-in already contained would not show.
````

Closure: Passed. Findings 1-3 to `p0f-63-test-first-branches-merge-with-implementer.m1-gathered` (new ACs 4-6) and `p6-f02-09-price-shown-and-held` (log line).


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
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: released to in-progress/. round 1 FAIL: fixing High 1
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: round 1 FAIL (verdict pasted under Round 1). Fixing it, with the coordinator's decision (owner-delegated 2026-12-30: recommended option): every implementer card named on a `tests/PENDING` line removes its own id when it closes; the card whose removal leaves no id deletes the line; the DoD "passes unchanged" item applies to that last card only, an earlier card logs the suite's pass and fail counts and shows its own criteria's tests pass; a done card's id is never left on a line. Stated the same way in definition-of-done.md (implementation gate), implementer.md (Method 5, Never) and test-writer.md (Never).
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: M2 (test-writer.md Output now names a directory under `ebook-app/tests/`) and L5 (reviewer is `reviewer-spec`) are folded into this card as a recorded exception to rule 6, on the coordinator's instruction. M3 and M4 are seeded as `p0f-63-test-first-branches-merge-with-implementer.m1-gathered` (depends on `p0f-26-merge-policy-for-split-code-cards.m2-gathered`, which holds reviewer-code.md). Follow-up for an app card (not edited here, the app repo is out of scope): the header of `ebook-app/tests/PENDING`, line 6, says "The last implementer card to make the suite pass removes its line". It should say each implementer card removes its own id and the one that leaves none deletes the line; as written it agrees with the new rule only for the last card. It is not filed as a card by me; the coordinator may add it to an app card on `ebook-app/tests/PENDING`.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: released to review/ (round 2). round 2 ready
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: round 2 PASS. Findings 1-3 carried verbatim into `.m1-gathered` as AC4-AC6, on the coordinator's instruction (no new card); the coordinator's clean-up note for the live `tests/f02-quote` line is in `p6-f02-09-price-shown-and-held`'s log. Not merged: a factory document card has no branch.
- 2026-12-30 s-Prashants-MacBook-Pro-c24486af: released to done/. round 2 PASS; findings to .m1-gathered
