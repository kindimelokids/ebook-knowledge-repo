---
id: p0f-09-silent-exit-on-missing-flag-value
title: Fail loudly when a script flag is given without its value
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Low
source: factory review round 1, 2026-12-19 (findings 17)
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:39:57+0530
branch: card/p0f-09-silent-exit-on-missing-flag-value
---

# p0f-09-silent-exit-on-missing-flag-value — Fail loudly when a script flag is given without its value

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`release.sh` and `cleanup.sh` parse `-m` and `--card` with `shift 2`. Under `set -e`, a missing value makes `shift` return 1 and the script exits with no message at all: `release.sh <id> blocked -m` exits 1 printing nothing. An operator cannot tell whether the release happened, whether the destination was wrong, or whether the board changed.

## Acceptance criteria

- [ ] AC1 — Every flag that takes a value reports a usage error naming the flag when the value is missing.
- [ ] AC2 — No argument-parsing path exits without output.
- [ ] AC3 — A test covers each value-taking flag with its value omitted.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/release.sh` | `-m` |
| `factory/scripts/cleanup.sh` | `--card` |

## Out of scope

- Adding new flags.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: filed from the round-1 factory review. Medium/Low findings are never fixed inside the review loop (standards/review-loop.md).
- 2026-12-19 sess-loop-redesign: claimed.
- 2026-12-19 sess-loop-redesign: released to blocked/. waiting on production credentials that do not exist yet
- 2026-12-19 sess-loop-redesign: UNBLOCKED by sess-loop-redesign. test complete; credentials question was hypothetical
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
