---
id: p6-f04-01-dated-disclaimer-wording.m1-gathered
title: "Disclaimer wording follow-ups: a guard against draft wording shipping, truncate guard, refusal shapes, date forms, legal-effect sentence"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/content-policy, ebook-app/test]
depends_on: [p6-f04-01-dated-disclaimer-wording, p6-f02-02-topic-check.m1-gathered]
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-29
---

# p6-f04-01-dated-disclaimer-wording.m1-gathered — Disclaimer wording follow-ups

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p6-f04-01-dated-disclaimer-wording` round 1 (FAIL; verdict verbatim on that card), Mediums 3, 4, 6 and Lows 8, 9. Highs 1, 2 and Medium 5 and 7 were fixed on that card. Runs after `p6-f02-02-topic-check.m1-gathered`, which edits the same module.

## Acceptance criteria

- [ ] AC1 — Finding 3 (Medium): draft wording cannot ship unnoticed. The approval path is "add the approved wording as a new row effective from now" (safe for past orders since `setDisclaimer` refuses a past `effectiveFrom`). The module, or start-up, reports when the wording in force for a kind and language is still `draft`; `status` is read by something, or dropped.
- [ ] AC2 — Finding 4 (Medium): the append-only guarantee covers `truncate` (a statement trigger); the test name claims only what the trigger delivers.
- [ ] AC3 — Finding 6 (Medium): the refusal shapes (`{error:'invalid-text', rule, field}`, `{error:'invalid-input', field}`) and `disclaimer` throwing on a malformed `at` are decided with the map (a map edit is map-sync's, not this card's), and `disclaimer` returns an error for a malformed `at` if that is what is decided.
- [ ] AC4 — Finding 9 (Low): `disclaimer` accepts every RFC 3339 `date-time` the schema's `orderedAt` allows (lowercase `t` and `z`), or the schema is narrowed by its owner.
- [ ] AC5 — Finding 8 (Low): the legal drafts' "does not create a lawyer and client relationship" sentence is kept or removed by the owner's decision; if it stays, the owner approves it knowingly. UNVERIFIED legal wording: not decided by an implementer.
- [ ] AC6 — Finding 7 (Medium) is answered on the parent card (failing tests committed first); nothing to do here.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f04-01-dated-disclaimer-wording.md` | §Review: the verdict; §Handoff log |
| `ebook-app/src/modules/content-policy/` | the code |

## Out of scope

- Any module but `content-policy`.

## Pre-flight

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-29 implementer: seeded at the closure of `p6-f04-01-dated-disclaimer-wording`. Not claimed.
