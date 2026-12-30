---
id: p6-f03-01-write-course-book.m1-gathered.f3-masking-test
title: "The per-text masking test passes under the joined-masking mutant"
phase: 6
agent: implementer
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: [p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english]
reviewer: reviewer-code
milestone: D
repo: ebook-app
severity: High
parent: p6-f03-01-write-course-book.m1-gathered
depth: 1
source: review of p6-f03-01-write-course-book.m1-gathered round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-865e0122
claimed_at: 2026-12-30T17:44:40+0530
branch: card/p6-f03-01-write-course-book.m1-gathered.f3-masking-test
review_round: 1
review_lines: 1
---

# p6-f03-01-write-course-book.m1-gathered.f3-masking-test — fix surviving finding: masking-test

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

From `p6-f03-01-write-course-book.m1-gathered`'s round-2 verdict, unedited:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | High | test/writer.test.ts (test `AC1: each text is masked alone: a “ in one chapter title and a ” in a later one…`) | The test named for per-text masking passes without asserting it. The round 1 Medium 2 fix therefore has no regression protection, although the handoff log says joined masking is killed. (This is in the Critical-by-default class. I graded it High because the code under test is correct.) | Mutant `[texts.join(' ')].flatMap((text) => [...counted(text)]…)` passes all 58 writer tests. The test's three titles join into one text that is quoted from end to end, and the new fallback counts that whole. Under the mutant, chapter titles `['किताब “Getting Started', 'Formulas and Functions', 'Charts” किताब']` are accepted; the real code refuses them (checked). |

## Reproduction

From the app worktree, in `src/modules/writer/checks.ts` replace `texts.flatMap((text) => [...counted(text)]` by `[texts.join(' ')].flatMap((text) => [...counted(text)]` and run the writer tests:

```sh
node --import ./test/helpers/tsx-register.ts --test test/writer.test.ts
```

Observed 2026-12-30: all 58 writer tests pass under the mutant (the review reproduced it); with `['किताब “Getting Started', 'Formulas and Functions', 'Charts” किताब']` as chapter titles the real code refuses and the mutant accepts.

## Acceptance criteria

- [x] AC1 — Given the mutant in the reproduction, when the writer tests run, then at least one fails. Guidance: a test that the joined-masking mutant fails, with chapter titles `['किताब “Getting Started', 'Formulas and Functions', 'Charts” किताब']` refused and asked again.
  Evidence: new test `AC1: a “ in one chapter title and a ” in a later one, with Hindi outside, do not hide the English titles: refused and asked again` (`test/writer.test.ts`, commit `1fc032b`) uses exactly those titles; under the mutant it fails (5 of 79 writer tests fail, this one among them).
- [x] AC2 — The class: the same check for the other places that group several texts (section headings, running text, an extra's items), by the same kind of test, or a note in the handoff log of why one is not needed.
  Evidence: same kind of test for each other group of several texts, one per group: `AC2: in a chapter's section headings|running text|tips, a “ in the first text and a ” in the last…` and `AC2: a back cover whose English paragraphs lie between a “ in the first and a ” in the last…`. Each fails under the `lettersOf` join mutant, and each one alone fails when its own group is joined where it is built (`chapterGroups` headings, running text, extras; `outlineGroups` chapter titles; the back-cover call in `index.ts`): one failure per mutant, the right test each time. One extra (tips) stands for all extras: every extra goes through the same `prose(extra)` line.
- [x] AC3 — The new test passes on the current code and fails under the mutant (checked by applying it).
  Evidence: writer tests 79 pass, 0 fail on the branch; with the reproduction's mutant applied, 74 pass, 5 fail (the five new tests). The old test `AC1: each text is masked alone…` passes under the mutant, as the finding said; it is renamed to what it shows: `AC1: English chapter titles quoted from a “ in the first to a ” in the last, with nothing outside, are refused`.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/modules/writer/checks.ts` | the defect |
| `ebook-app/test/writer.test.ts` | the tests to extend |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.m1-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- The sibling fix cards' findings: `.f1-all-caps-english`, `.f2-code-in-extras`, `.f3-masking-test`; and the follow-up `p6-f03-01-write-course-book.m1-gathered.m2-gathered` (Mediums 4 to 6).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on 2026-12-30, 1 item fixed (the old test's name said more than it showed: renamed).
- Branch `card/p6-f03-01-write-course-book.m1-gathered.f3-masking-test`, head `1fc032b`, cut from `chain.sh --tip` = `origin/card/p6-f03-01-write-course-book.m1-gathered.f1-all-caps-english.f1-all-caps-code-only` (`--no-track`); pushed. Test-only card: no `src/` change (the code was already right, the finding is about the test).
- Full suite (`.github/workflows/test.yml` is not on origin/master, so run once locally, `--test-concurrency=1`, AI keys empty): `npm test` 431 tests, 431 pass, 0 fail, 0 skipped. `npx tsc --noEmit` exit 0. Not in `tests/PENDING`.
- `chain.sh --check-base`: `ok: HEAD holds every closed card of chain 'p6-f03-01-write-course-book.m1-gathered'`, exit 0.
- `pre-review.sh` final output:
  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review p6-f03-01-write-course-book.m1-gathered.f3-masking-test: all checks passed
  ```

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: PASS (reviewer-code, 2026-12-30), verdict verbatim:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| — | — | — | No findings. | — |

Notes:
- Branch head `1fc032b`, parent `841a18a` (the chain tip). The diff changes only `test/writer.test.ts` (+60/-1); no `src/`, no `.only`, `.skip` or `TODO`.
- `npx tsc --noEmit` exit 0. `test/writer.test.ts` 79 pass, 0 fail. `chain.sh --check-base` exit 0. `chain.sh --may-merge` exit 2 (.f2 open): closes unmerged, not a finding.
- AC1 and AC3 met: the `lettersOf` join mutant fails exactly the five new tests. AC2 met: a per-group join mutant for each group fails exactly its matching test.
- "One extra stands for all" holds: every extra is built by the single `prose(extra)` expression at `checks.ts:133`.
- The rename is honest.
- Surviving mutants (joining only the `namesCounted` fallback; a join inside one group) need hypothetical inputs, so they are not findings.
- 431 against about 890 tests comes from the older base; no tests went missing. The chain has never been tested against current master; that is checked when the chain merges.
````

- Round 2: not needed.

**Closure:** Passed; closed unmerged; branch head 1fc032b kept. Per `split-code-cards.md` §Closing a chain card rule 1: `chain.sh --may-merge` exit 2 (`open p6-f03-01-write-course-book.m1-gathered.f2-code-in-extras todo`). Merge item unticked: the chain merges when `.f2-code-in-extras`, its last open card, passes.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: created by split.sh from p6-f03-01-write-course-book.m1-gathered round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-dedd060d: filled in. Chain order f1, then f3, then f2: every card edits `checks.ts` and `writer.test.ts`. Start from `factory/scripts/chain.sh --tip p6-f03-01-write-course-book.m1-gathered.f3-masking-test` (`split-code-cards.md` §Starting a chain card); implementer Sonnet 5.5 at `high`; milestone M2. Guidance: A test that the joined-masking mutant fails.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: finding confirmed real (the reproduction's mutant passes the old test). Five tests added, each a group of several texts with a “ in its first text, a ” in its last and Hindi outside, so only joined masking hides the English: chapter titles (AC1, the card's exact titles), section headings, running text, tips, back cover (AC2). Mutants checked by applying each and reverting: the `lettersOf` join (5 fail), `found` only joined (5 fail), and a join where each group is built (1 fail each, the matching test). node_modules cloned from p4-28's worktree: its lock adds `sharp` over this branch's (no identical lock exists; superset, unused here). Released to review/; not merged (chain card; f2 still open). Owner-delegated 2026-12-30: recommended options taken (rename the old test rather than delete it; one extra stands for all extras).
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to review/ (round 1). test-only: five per-text masking tests kill the joined-masking mutant; 431 tests green locally, check-base ok
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: round 1 PASS, no findings. Closed unmerged (`--may-merge` exit 2, `.f2` open). Held scope: step 1, Known gaps line added to HANDOFF; step 2, no re-point: the only card naming this one in `depends_on` is `.f2-code-in-extras`, the chain's own last open card (no other open card to point it at); step 3, this session claims `.f2` next. Medium/Low follow-ups: none.
- 2026-12-30 s-Prashants-MacBook-Pro-865e0122: released to done/. round 1 PASS; closed unmerged (chain open)
