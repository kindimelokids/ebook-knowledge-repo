---
id: p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row.m1-gathered
title: "tests/PENDING id rule: who removes the id of a card that closes by split or accepted limitation, and one wording across implementer.md, definition-of-done.md and reviewer-code.md"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/agents/implementer.md, factory/standards/definition-of-done.md, factory/agents/reviewer-code.md]
depends_on: []
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-30T16:50:21+0530
branch: 
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row.m1-gathered — the two gaps round 1 found in the PENDING id rule

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Round 1 of `p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row` passed with a Medium and a Low. Source: review of `p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row` round 1. The findings are the acceptance criteria below, word for word.

Note: `factory/standards/definition-of-done.md` is at exactly 300 lines, so this card must trim wording elsewhere in that file to make room for any line it adds.

## Acceptance criteria

- [ ] AC1 — Medium: factory/agents/implementer.md:48-49, 86-87; factory/standards/definition-of-done.md:270-271. "A done card's id is removed by whichever implementer card next edits the line" names no one for two cases. (a) A line whose only ids are done cards has no open implementer card, so no "next" card exists. (b) A card that closes by SPLIT or ACCEPTED LIMITATION lands in done/ with its id still on the line, and its fix or `risk-` card is not named on that line, so Method 5 does not tell it to edit the line. Concrete failure: Implementer card A splits with `tests/x  A` on its line. `pending-rule.sh` (run on origin/master's PENDING) reports "A, a card in done/" until someone edits the line. The rule gives nobody that job. The same happens if the last card closes and forgets its id. Recovery then needs an ad hoc card, as the LEFTOVERS list in `pending-rule.sh` and the `f1-clean-pending-leftovers` card show.
  - Coordinator direction (owner-delegated 2026-12-30: recommended option): a card that closes by SPLIT or ACCEPTED LIMITATION removes its own id at closing, as any implementer does. A line left with only done ids is cleaned by whichever card next touches `tests/PENDING`, and `pending-rule.sh` failing on origin/master blocks the next merge until then.
- [ ] AC2 — Low: factory/standards/definition-of-done.md:269-271 vs factory/agents/reviewer-code.md:86-90 and implementer.md:49-51. The three files do not word the rule identically. Implementer says "no open id" and "`pending-rule.sh` must pass". Reviewer-code says "no id is left", "tests > 0", "tests unedited" and "`pending-rule.sh` is green". The DoD gate item has none of those four, and shortens "its own criteria's tests" to "its own tests". Concrete failure: A card closes against the DoD gate alone. It never runs `pending-rule.sh` and never reads "tests unedited". Only the reviewer-code walk catches either.
- [ ] AC3 — `bash factory/scripts/tests/any-tool.sh`, `known-issues-rule.sh` and `pending-rule.sh` each exit 0; every edited document is at most 300 lines.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` §Method 5, §Never | AC1, AC2 |
| `factory/standards/definition-of-done.md` §Per-card-kind gates (the implementation gate) | AC1, AC2 |
| `factory/agents/reviewer-code.md` §Test-first card, §Implementation card | AC2 |

## Out of scope

- `pending-rule.sh`, `test-writer.md`, the app, `factory/INDEX.md`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist and `reviewer-spec.md` on 2026-12-30, 0 items fixed beyond the ACs.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | The rule now says: a card that closes by split or accepted limitation removes its own id at closing, as any implementer does; a line left with only done ids is cleaned by whichever card next touches `tests/PENDING`; `pending-rule.sh` failing on origin/master blocks the next merge until then. In `implementer.md` Method 5 and Never, `definition-of-done.md` implementation gate item 3, `reviewer-code.md` Implementation card item 4. | yes |
| AC2 | The same paragraph, word for word, in all three files: "also one that closes by split or accepted limitation", "tests > 0", "The suite's tests are unedited", "`pending-rule.sh` exits 0", "its own criteria's tests", "only done ids", "blocks the next merge". Checked with grep -c, one hit each per file. The old "no open id", "is green" and "must pass" wordings are gone from the three files. | yes |
| AC3 | `any-tool.sh`, `known-issues-rule.sh`, `pending-rule.sh` each exit 0. `wc -l`: implementer.md 90, definition-of-done.md 300, reviewer-code.md 151. | yes |

## Review

- Reviewer agent: `reviewer-code`
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/agents/implementer.md:52; factory/agents/reviewer-code.md:91; factory/standards/definition-of-done.md:270 | "`pending-rule.sh` failing on origin/master blocks the next merge until then" is not enforced by any script. `pending-rule.sh` is called only from the three prose rules, `INDEX.md:98` and its own test. `merge-card.sh`, `release.sh`, `claim.sh` and `pre-review.sh` never call it. The only real gate is the reviewer's checklist step, so "blocks" means "the reviewer should fail the card". | Card A closes by split and forgets its id, so master's PENDING has `tests/x  A` with A in `done/`. `pending-rule.sh` goes red on origin/master. Card B, an unrelated card that does not touch `tests/PENDING`, passes review and merges anyway, because no script refuses. The rule doesn't say that the reviewer, not a script, is the block. |

Notes:
- Run: `pending-rule.sh` exits 0, including the origin/master check.
- AC1: met. The split / accepted-limitation case and the only-done-ids case are covered in implementer Method 5 and Never, the DoD implementation gate, and the reviewer-code item.
- AC2: met. definition-of-done.md and reviewer-code.md are identical character for character; implementer.md differs only in voice.
- Tightened lines in definition-of-done.md: all 12 changed lines checked; no rule dropped. One cosmetic loss in the gate-rules paragraph.
- Length: implementer.md 90, reviewer-code.md 151, definition-of-done.md exactly 300. Each file has an INDEX; the diff touched no headings.
````

Closure: Passed. M1 folded by wording only, as a coordinator exception to rule 6 (owner-delegated 2026-12-30: recommended option): the shared paragraph in all three files now says "until then the reviewer of any card fails it while `pending-rule.sh` is red on origin/master (no script enforces this)". No follow-up card. Wiring `pending-rule.sh` into `merge-card.sh` would be a script change and is not filed here.

## Handoff log

- 2026-12-30: filed from round 1 of `p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f2-done-id-rule-and-index-row` (review-loop.md §Follow-up cards). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: done. Coordinator direction taken as given (owner-delegated 2026-12-30: recommended option). definition-of-done.md grew by 4 lines (the one gate item) and was held at 300 by tightening wording only, no rule dropped, in: Closing order ("Cleanup comes last" paragraph, 3 lines to 2); The gate rules (closing paragraph, 3 lines to 2); Prototype card (first item, 2 lines to 1); Research verification card (last two items, 5 lines to 3); and a few words in "Split code cards" and "Which gate applies" (line count unchanged). Search for other citers of the old text: `grep -rn "next implementer\|no open id" factory projects`; only comments in pending-rule.sh (out of scope) say "no open id".
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: round 1 PASS; M1 folded. definition-of-done.md kept at 300 lines by re-wrapping the gate item (no other wording trimmed).
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS; M1 folded
