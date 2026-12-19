---
id: zz-split-test.f1-boundary-check
title: Fix surviving finding — boundary-check
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: High
parent: zz-split-test
depth: 2
source: review of zz-split-test round 2, 2026-12-19
created: 2026-12-19
claimed_by: sess-split-test
claimed_at: 2026-12-19T07:19:28+0530
branch: card/zz-split-test.f1-boundary-check
---

# zz-split-test.f1-boundary-check — fix surviving finding: boundary-check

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

Paste the reviewer's row and its concrete failure from `zz-split-test`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> <finding, verbatim>

## Reproduction

```sh
<the exact command or steps that show the defect>
```

Observed 2026-12-19: <what happens>

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing <what>.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| <the file the finding names> | the defect |
| `projects/ebook-generator/board/done/zz-split-test.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending — **not** a reviewer who graded either round of `zz-split-test`
- Round 2: pending — fresh

## Handoff log

- 2026-12-19 sess-split-test: created by split.sh from zz-split-test round 2 (depth 1).

## Review — round 2

VERDICT: FAIL

| # | Severity | Finding |
|---|---|---|
| 1 | High | still not checked |
- 2026-12-19 sess-split-test: claimed.
- 2026-12-19 sess-split-test: released to review/. round 1

## Review — round 2 outcome: ACCEPTED LIMITATION

VERDICT: FAIL (round 2) at decomposition depth 2. Further splitting was
judged not to help, so the surviving finding was **accepted and recorded**
rather than parked. This card is closed; the work proceeds.

| Surviving finding | Recorded as |
|---|---|
| boundary-still-unchecked | `risk-*-boundary-still-unchecked` in `todo/` |

See standards/review-loop.md#depth-guard. Nothing waits on this.
- 2026-12-19 sess-split-test: round 2 FAIL at depth 2; finding(s) accepted and recorded as risk cards. Closed, not parked.
- 2026-12-19 sess-split-test: released to done/. round 2 accepted at depth 2
