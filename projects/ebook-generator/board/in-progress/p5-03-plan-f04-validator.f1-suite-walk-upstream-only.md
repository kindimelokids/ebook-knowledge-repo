---
id: p5-03-plan-f04-validator.f1-suite-walk-upstream-only
title: Fix surviving finding — suite-walk-upstream-only
phase: 5
agent: planner
reviewer: reviewer-plan
status: in-progress
modules: [projects/ebook-generator/plans/feature-04-validator.md, projects/ebook-generator/board/todo/p6-f04-09-template-check.md, projects/ebook-generator/board/todo/p6-f04-11-characters-show.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p5-03-plan-f04-validator
depth: 1
source: review of p5-03-plan-f04-validator round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T08:25:36+0530
branch: 
---

# p5-03-plan-f04-validator.f1-suite-walk-upstream-only — fix surviving finding: suite-walk-upstream-only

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

Paste the reviewer's row and its concrete failure from `p5-03-plan-f04-validator`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

Finding 1 of round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high, at `52eab11`):

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 1 | High | board/todo/p6-f04-09-template-check.md:43 (AC5), :35 (Why: "`p6-f04-03` (through `p6-f04-05`)" called upstream); p6-f04-11-characters-show.md:41 (AC3: "G1 and G2 and the tests of `p6-f04-04` to `-10`"); card p5-03 Pre-flight suite walk (each group "needs only code at or before its card") | The fix added suite-walk criteria that require tests from cards that are not upstream to pass. 09's transitive `depends_on` is 08 → 06 → 04 → 03/01/f03-07, plus f03-05 and f01-02. It does not include `p6-f04-05` (G2's code, on `generation`), `p6-f04-07` (which now depends on 09) or `p6-f04-02`. 11's closure is missing 05, 07 and 02 too (I checked with a script over all 109 open cards). `claim.sh` only checks `depends_on`, so 09 can be claimed while 05 is still open. 09's claim that 03 through 05 are upstream is false. | 05 is the `high`-effort page-fit card and also waits on 02. It is still in progress or in review when 08 lands. 09 is claimed and its author runs G2 as AC5 says. G2's cases ("a ticked order's book is delivered with its page", "unticked + judged kind gets the page") fail because no card has built them yet. 07's tests cannot exist at 09's end, because 07 depends on 09. AC5 "each passes unchanged" cannot be met, so 09 cannot close without waiting or editing another card's suite, which its Out of scope forbids. 11 AC3 has the same problem whenever 05 or 07 is not yet done. This is the same kind of defect as round 1's High 2: a criterion that tests work no upstream card has built. |

## Reproduction

```sh
d=$(mktemp -d); git archive 52eab11 projects/ebook-generator/board | tar -x -C "$d"   # the board the reviewer read
python3 walkcheck.py "$d/projects/ebook-generator/board"   # the closure check, in full in §Pre-flight once filled
# for each p6-f04 card: every card a suite-walk criterion names (AC text with 'unchanged', 'suite', G1, G2;
# `p6-f0x-NN` ids, `… to `-NN`` ranges expanded; G1/G2 = p6-f04-03) must be in its transitive depends_on
```

Observed 2026-12-29: the check prints `p6-f04-09 AC5 … not upstream: [p6-f04-05, p6-f04-07]` and `p6-f04-11 AC3 … not upstream: [p6-f04-05, p6-f04-07]`, `violations 4`, exit 1.

## Acceptance criteria

- [ ] AC1 — Given the closure check of §Reproduction over every open card, when it is run after the fix, then it prints `violations 0` and exits 0: every suite 09 AC5 and 11 AC3 name is in that card's transitive `depends_on`.
- [ ] AC2 — Given every other criterion of `p6-f04-01` to `-13` that asks earlier tests to pass (04 AC1, 05 AC1, and any other), then the same check covers it, and the result for each is in this card's Pre-flight; the plan's suite walk (Risk 12) and card 09's Why name only upstream suites.
- [ ] AC3 — Given the check run on the board at `52eab11`, then it fails (`violations 4`), so it is a regression check that fails without the fix; the exclusivity check still finds no `p6-` pair and no cycle after any `depends_on` added.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p6-f04-09-template-check.md` | the defect: AC5, Why |
| `projects/ebook-generator/board/todo/p6-f04-11-characters-show.md` | the defect: AC3 |
| `projects/ebook-generator/plans/feature-04-validator.md` §Phase table, §Module exclusivity map, §Risks (rows 10, 12, 13) | the order and the walk |
| `projects/ebook-generator/board/todo/p6-f04-05-disclaimer-page-added.md` §Acceptance criteria, frontmatter | what 05 depends on (no cycle) |
| `projects/ebook-generator/board/todo/p6-f04-07-version-validation-record.md` frontmatter | 07 → 09: the cycle to avoid |
| `projects/ebook-generator/board/done/p5-03-plan-f04-validator.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- The characters rule (`badChars`, never-shown classes) → `p5-03-plan-f04-validator.f2-never-shown-not-pictographic`, after this card (both edit card 11).
- Findings 3-6 of round 2 → `known-issues-f04.md` §p5-03-plan-f04-validator round 2.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-plan.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper, as the parent; HANDOFF §Decisions 2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p5-03-plan-f04-validator`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p5-03-plan-f04-validator round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
