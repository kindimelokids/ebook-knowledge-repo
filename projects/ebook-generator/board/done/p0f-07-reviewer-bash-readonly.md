---
id: p0f-07-reviewer-bash-readonly
title: Make the reviewers' read-only Bash constraint real for all four, not one
phase: 0
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: factory review round 1, 2026-12-19 (findings 14)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:47:25+0530
branch: 
review_round: 1
---

# p0f-07-reviewer-bash-readonly — Make the reviewers' read-only Bash constraint real for all four, not one

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`factory/INDEX.md` states that `reviewer-code`, `reviewer-plan`, `reviewer-design` and `reviewer-architecture` "are told explicitly never to write with it [Bash]". Only `reviewer-code.md` says that. `reviewer-architecture.md` is told to **run the prototype**, which can write build output or install a dependency into the author's tree mid-review. A reader auditing read-only-ness against `factory/INDEX.md` gets a false answer for three of four agents.

## Acceptance criteria

- [x] AC1 — Each of the four Bash-carrying reviewers states the read-only-Bash constraint in its own `Never` section.
- [x] AC2 — `reviewer-architecture.md` says how to run a prototype without writing into the author's tree, or stops requiring it.
- [x] AC3 — `factory/INDEX.md`'s claim matches what the agent files actually say; verified by grep.
- [x] AC4 — The six reviewers still carry no `Write` or `Edit` tool.

## Files to load

| Path | Why |
|---|---|
| `factory/INDEX.md` | the claim |
| `factory/agents/reviewer-{architecture,plan,design,code}.md` | the four agents |

## Out of scope

- Removing Bash from the reviewers that need it to verify.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | The rule is in the `Never` section of all four | Script over the six reviewer files |
| 2 | It says to copy the prototype to a temp directory and run it there, and not to run one that needs a paid service, an account or a key | Read |
| 3 | `factory/INDEX.md` says each is told so under its own `Never` heading | Same script |
| 4 | None | Same script: no `Write` or `Edit` in any of the six |

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Low | standards/review-loop.md:79 | Still says review agents "have read-only tool sets"; four of the six have Bash | Someone auditing this from review-loop.md gets the false answer the card was filed to remove |
| 2 | Low | agents/reviewer-architecture.md:56 | `cp -R ... "$(mktemp -d)"` neither prints nor keeps the temp path | The reviewer runs it and does not know where the copy is |

Notes: all four criteria met. No reviewer has Write or Edit.
```

- Round 2: pending

Medium and Low findings are carried by `p0f-34-gates-and-reviewers-leftovers`.

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
