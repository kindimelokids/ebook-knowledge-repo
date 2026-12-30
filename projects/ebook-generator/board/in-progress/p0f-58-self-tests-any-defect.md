---
id: p0f-58-self-tests-any-defect
title: Make any-tool.sh self-tests fail only for the defect each one plants
phase: 0
agent: implementer
status: in-progress
modules: [factory/scripts/tests/any-tool.sh]
depends_on: []
milestone: side
repo: knowledge-repo
severity: Low
claimed_by: s-Prashants-MacBook-Pro-8ed7bbeb
claimed_at: 2026-12-30T15:24:15+0530
branch: 
created: 2026-12-29
---

# p0f-58-self-tests-any-defect — make any-tool.sh self-tests fail only for the defect each one plants

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: AC2 of `p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest` (2026-12-29), the class of its finding:
a self-test that `expect ... some` satisfies with any defect at all, so a stray defect can make it pass for the wrong
reason. `factory/scripts/tests/any-tool.sh:55, :58, :61, :64` use `some`. Today the `bad` scratch repo carries a sound
`AGENTS.md`, so each defect does come from the planted `CLAUDE.md` or agent line; nothing fails now, but nothing keeps
it so. `known-issues-rule.sh` now uses `only:<ERE>` (at least one defect, every defect line matches) for this.

## Acceptance criteria

- [ ] AC1 — Each `some` self-test in `any-tool.sh` asserts the message of the check it targets, and every defect line it
      sees matches that message.
- [ ] AC2 — A mutation that disables each check (routers, names) turns its self-tests red; recorded on the card.
- [ ] AC3 — Planting a second, unrelated defect in a self-test's scratch repo turns that self-test red.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/tests/any-tool.sh` | the self-tests |
| `factory/scripts/tests/known-issues-rule.sh` §expect | the `only:` form to reuse |

## Out of scope

- `board-scripts.sh` (its `sed -i.bak` edits delete the `.bak` at once; checked 2026-12-29).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-f577650c: filed from `p0f-55-lean-review.f1-load-every-list.f1-tag-check-selftest` AC2.
- 2026-12-30 s-Prashants-MacBook-Pro-8ed7bbeb: claimed.
