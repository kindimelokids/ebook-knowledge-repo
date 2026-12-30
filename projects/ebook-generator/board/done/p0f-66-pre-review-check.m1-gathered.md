---
id: p0f-66-pre-review-check.m1-gathered
title: "Pre-review check follow-ups: chain diff base, quoted-string test, lockfile, every hit, no index refresh, odd paths"
phase: 0
agent: implementer
reviewer: reviewer-code
status: done
modules: [factory/scripts/pre-review.sh, factory/scripts/tests/pre-review.sh, factory/agents/implementer.md]
depends_on: [p0f-66-pre-review-check]
milestone: side
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2026-12-31T01:05:45+0530
branch: 
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p0f-66-pre-review-check.m1-gathered — Pre-review check follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p0f-66-pre-review-check` rounds 1 and 2 (round 1 FAIL on two Highs, fixed on that card; round 2 PASS; both verdicts are on its `## Review`): round 2 findings 1-4 (AC1-AC4) and round 1 Lows 5 and 6 (AC5, AC6), each row word for word. Round 1 Mediums 3 and 4 were fixed on that card by the coordinator's decision of 2026-12-29 and are not here.

## Acceptance criteria

- [x] AC1 — Round 2 finding 2 (Medium), word for word, below. Done when each check of `pre-review.sh` reads the diff from the chain's tip, not from main, on a split-code chain card (`chain.sh --tip <card-id>` names it), and a test shows a chain fix card no longer fails (a) on a file only its parent changed and no longer passes (c) on its parent's test-first commit; then the line `On a split-code chain fix card, a FAIL caused only by the parent's commits is noted in Pre-flight, not fixed.` is removed from `factory/agents/implementer.md` step 6.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | factory/scripts/pre-review.sh:42, 112, 129 | Every check reads `origin/master...HEAD`. On a split-code chain card, that diff includes the parent card's commits, which are not yet on main. (AC1 sets this base, so this is not High.) | Reconstructed `p6-f02-05a-order-draft-kept.f1-language-cas-proven` at e340438 against 7e3901b. Result: `FAIL (a) src/instrumentation.ts`, a file only the root card changed. The f1 card cannot fix this, yet implementer.md step 6 says "Fix every FAIL". (c) also passes on the root's test-first commit f7d4602, so a chain fix card that commits src/ before its own tests passes (c). |

- [x] AC2 — Round 2 finding 1 (Medium), word for word, below. Done when a test shows (b) flags a relative `new URL` that follows a string holding `//` or `/*` on the same line, and the mutant the finding names is killed.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/scripts/pre-review.sh:78 (tests: none) | (b) relies on its comment blanker tracking quotes, so `//` or `/*` inside a string is not read as a comment. No test covers this. A mutant that deletes the quote-state line (`if (c == sq \|\| ...) q = c`) survives the whole test file with 0 failures. | `const api = 'https://api.example/'; const m = new URL('./migrations', import.meta.url);` The real script flags it (exit 0, line 1). The mutant returns nothing, because the `//` in the URL cuts off the rest of the line. A later edit could break this and no test would notice. |

- [x] AC3 — Round 2 finding 3 (Low), word for word, below. Done when a card that declares `package.json` is not failed for `package-lock.json` (or the script and `implementer.md` say that the card must declare the lockfile, with a test), and the decision is on this card.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Low | factory/scripts/pre-review.sh:55 | (a) flags `package-lock.json` when a card declares only `package.json`. | Merged cards `p6-f02-07-per-book-payment` (e83ce0c) and `p6-f02-02-topic-check` (14e521c) passed review, but each gets `FAIL (a) package-lock.json`. Any card that adds a dependency hits this, unless cards are told to declare the lockfile. |

  Decision (2026-12-31, implementer of this card): the lockfile goes with its manifest. (a) reads a
  `package-lock.json` as under any module that declares the `package.json` of the same directory
  (`demo/package-lock.json` needs `demo/package.json`), so no card has to name the lockfile. Chosen over
  "declare the lockfile too" because the lockfile is generated from `package.json` and the two never change
  apart; it needs no change to the cards already written.

- [x] AC4 — Round 2 finding 4 (Low), word for word, below. Done when (b) names every hit in a file, not the first, with a test of a file with two.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Low | factory/scripts/pre-review.sh:87 | (b) names only the first hit in each file. | `p6-f02-06-catalog-quote` (631e716): it names `catalog/index.ts:30` (migrations) and not line 31 (`seed.json`), which is the same defect. The author sees the second one only after fixing the first and running again. |

- [x] AC5 — Round 1 finding 5 (Low), word for word, below. Done when `pre-review.sh` leaves the worktree's `.git/index` as it found it (for example `git status --porcelain` with `GIT_OPTIONAL_LOCKS=0`, or `--no-optional-locks`), a test shows the index file's mtime unchanged after a run on a touched file, and the header says what is true.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 5 | Low | factory/scripts/pre-review.sh:18, 104 | The header says "writes nothing", but `git status` refreshes the worktree's index. | After `touch src/mod/old.ts`, a run changed `.git/index`'s mtime (1798566773 to 1798566776). Only cached file metadata changes; no content or refs. |

- [x] AC6 — Round 1 finding 6 (Low), word for word, below. Done when a file with a non-ASCII name and one with a space in it are read as their real names by checks (a), (b), (c) and (d) (for example `git -c core.quotepath=off`, `-z`, and a path read up to the line number), each with a test.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 6 | Low | factory/scripts/pre-review.sh:39, 62, 79, 92 | Git quotes non-ASCII paths in `--name-only` output, and adds a tab after a path containing a space on `+++` lines. | Adding `src/mod/café.ts` gives a false `FAIL (a) "src/mod/caf\303\251.ts"`, and (b) and (c) skip the file. A spaced file prints as `test/mod/my d.test.ts<TAB>:1:`. There are no such names in the app today. |

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/review/p0f-66-pre-review-check.md` or its `done/` copy §Review | the verdict these rows come from |
| `factory/scripts/pre-review.sh`, `factory/scripts/tests/pre-review.sh`, `factory/scripts/chain.sh` (`--tip`) | AC1-AC6 |
| `factory/agents/implementer.md` step 6 | AC1 |

## Out of scope

- Any other check or the checks' forms: those were settled on the parent card.
- `implementer.md` beyond the one line AC1 removes.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (Factory script card) on 2026-12-31, 0 items fixed.
  `pre-review.sh` itself does not apply: this card changes knowledge-repo files, not the app.
  Tests first: the new checks of `factory/scripts/tests/pre-review.sh` (§p0f-66.m1 AC1-AC6) ran against the
  unchanged script with 18 failures (AC2's string forms and AC6 (a)-(c) passed already, since p0f-67's
  `core.quotepath=off`; they stay as regression tests), then 0 after the fix. AC2's mutant (the quote-state
  line deleted) fails all four AC2 forms; the script was restored after.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `medium`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/INDEX.md:85; factory/agents/reviewer-code.md:38 | These two docs describe `pre-review.sh` as before the change. INDEX says "2 bad use. Read-only" and reviewer-code.md says "it writes nothing". On a chain card the script now runs `chain.sh --tip`, which does `fetch --prune` into the worktree's repo, and it exits 2 when the tip cannot be named. The script's own header (lines 12-16, 54-56) is correct. | A dangling `parent:` in the card's chain gives exit 2. Someone who reads INDEX's "2 bad use" looks for a typo in the command instead of the board fault. |
| 2 | Low | factory/scripts/pre-review.sh:97 | The exit-2 message keeps only the first line of chain.sh's stderr (`sed -n 1p`). That drops chain.sh's second line, which says what to do. | With a dangling parent, the output ends at "...which is in no column of the board." The line "Correct its 'parent:' line, or put the card back." is lost. The rule is that a refusal names the way out. |
| 3 | Low | factory/scripts/pre-review.sh:240-247 | Check (t) builds its test list as a space-separated string (`tests="$tests $f"`, `for f in $tests`), so a test path with a space splits in two. AC6 covers only checks (a)-(d), so this is outside the card. | If a card changes `test/mod/my c.test.ts`, the TESTS line counts 2 files, `test/mod/my` and `c.test.ts`, and `--tests` fails (t) on both. |
| 4 | Low | projects/ebook-generator/board/review/p0f-66-pre-review-check.m1-gathered.md:104 and its Pre-flight | Two process gaps. The Review line sets the reviewer at `medium`, but review-loop.md §Review depth says a factory script card gets a full review at `high`. The Pre-flight also has no `| AC | Evidence | Met? |` table, which review-loop.md §Pre-flight asks for. | Whoever starts the round-2 reviewer from this line would use a lower effort than the rule allows. The reviewer has to find each AC's evidence alone. |

Notes:
- AC1-AC6 each met, checked against the file.
- Dangling `parent:`: the separate review is right; chain.sh fails only cards in the broken chain, so pre-review's new exit 2 fires only there (correct).
- A card in no chain works as before.
- tests/pre-review.sh 361 ok, 0 failures; tests/chain.sh 195 ok. 9 mutants all killed.
- Not verified: a run against a real app chain.
````
- Closure: Passed (round 1, `VERDICT: PASS`, four Lows), 2026-12-31. Lows 2 and 3 folded on this card (coordinator exception to rule 6, 2026-12-31), test-first: `tests/pre-review.sh` 368 ok, 0 failures; `tests/chain.sh` 195 ok, 0 failures (/bin/bash 3.2.57). Low 1 filed as `todo/p0f-66-pre-review-check.m2-docs-say-fetch-and-exit2.md`. Low 4 acknowledged, no change on a closing card. No app code, so no merge.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: written from `p0f-66-pre-review-check` round 1, findings 5 and 6, on the coordinator's instruction. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-b497c1a2: round 2 findings 1-4 of `p0f-66-pre-review-check` added as AC1-AC4 (finding 2, the chain diff base, first); the round 1 Lows are now AC5 and AC6. `implementer.md` added to modules. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: AC1-AC6 done. `pre-review.sh`: a chain card's base is
  `chain.sh --tip` (exit 3: main; any other failure: exit 2), a lockfile goes with its directory's
  `package.json`, (b) names every line a hit starts on (once per line), (d) strips git's tab after a spaced
  path, and git runs with `--no-optional-locks` (header says so). `implementer.md` step 6's chain excuse line
  removed. Tests: `factory/scripts/tests/pre-review.sh` 361 ok, 0 failures (332 before this card; 18 of the new ones failed first) under /bin/bash 3.2.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). AC1-AC6 done: chain-tip diff base, every (b) hit, lockfile with its package.json, index untouched, odd paths; tests/pre-review.sh 361 ok, 0 failures
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: round 1 PASS recorded. L2 folded: the exit-2 message keeps every line `chain.sh --tip` wrote, the way out included. L3 folded: check (t) keeps its list one path per line (results `<path><TAB>pass|fail`), so a test path with a space runs as one file and is found as AC evidence. Each has a self-test that failed first (6 red, then 0). L1 filed as `p0f-66-pre-review-check.m2-docs-say-fetch-and-exit2`.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: round 1 L4 (Review line at `medium`, no AC table in Pre-flight) acknowledged; it needs no change on a closing card.
- 2026-12-31 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 1 PASS; L2-L3 folded, 1 follow-up
