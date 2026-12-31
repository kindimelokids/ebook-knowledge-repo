# Template: Fix Card

## INDEX
1. [What it is](#what-it-is) — produced by a split, not written by hand
2. [The template](#the-template)
3. [Rules](#rules)

## What it is

A fix card is created by `factory/scripts/split.sh` when a Critical or High
finding survives round 2 of a review. The parent card closes with the scope that
passed; this card carries the one finding that did not.

It is not written from scratch — the script stamps the frontmatter and the
skeleton. The author fills in the finding verbatim, its reproduction, and the
acceptance criteria. The script copies the parent's reviewer (its `reviewer:` field, else its `Reviewer agent:` line,
else reviewer-code): name the one for what the finding is about, in all three places: the `reviewer:` field, the
Pre-flight line and `Reviewer agent:`.

## The template

````markdown
---
id: <parent-id>.f<n>-<slug>
title: <the finding, as the thing to fix>
phase: <parent's phase>
agent: <agent>
reviewer: <reviewer-kind, copied from the parent>
status: todo
modules: <the parent's>
depends_on: []
repo: <parent's repo>
severity: <Critical | High>
parent: <parent-id>
depth: <parent depth + 1>
source: review of <parent-id> round 2, <YYYY-MM-DD>
created: <YYYY-MM-DD>
claimed_by:
claimed_at:
branch:
---

# <id> — <title>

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

> <paste the reviewer's row and its concrete failure, unedited>

## Reproduction

```sh
<the exact command or steps that show the defect>
```

Observed <YYYY-MM-DD>: <what happens>

## Acceptance criteria

- [ ] AC1 — Given <the input from the reproduction>, when <action>, then <the
      defect is gone>, shown by the reproduction above now producing <what>.
- [ ] AC2 — <the class, not only the instance: where else does this shape occur?>
- [ ] AC3 — A regression check fails without the fix.

If the finding is **disputed**, AC1 is instead: "determine whether the finding is
real, with evidence". Closing it with "it was not, and here is why" is a valid
outcome.

## Files to load

| Path | Why |
|---|---|
| <the file the finding names> | the defect |

## Out of scope

- The parent card's other scope — it passed and is closed.
- <anything already covered by another card, by id>

## Pre-flight

- [ ] Checked against `factory/agents/<reviewer>.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | <file:line, or the command and its result> | <yes/no> |

## Review

- Reviewer agent: `<reviewer>`
- Round 1: pending — must not be a reviewer who graded either round of the parent
- Round 2: pending — must be fresh

## Handoff log

- <YYYY-MM-DD> <session>: created by split.sh from <parent-id> round 2.
````

## Rules

- **The finding goes in verbatim.** Rewriting it in the author's words is how a
  finding quietly becomes a different, easier problem.
- **A reproduction is mandatory.** If the finding cannot be reproduced, AC1 becomes
  "determine whether it is real".
- **AC2 asks for the class.** The parent's finding was an instance; a fix card that
  only patches the instance leaves the next one to be found by a later review.
- **Fresh reviewers.** Nobody who graded either round of the parent grades this card.
- `depth` is stamped by the script. At depth 2, a surviving finding is accepted and
  recorded rather than split again — see
  [review-loop.md](../standards/review-loop.md#depth-guard). It still never parks.
