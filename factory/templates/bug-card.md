# Template: Bug Card

## INDEX
1. [The template](#the-template) — copy this
2. [Rules](#rules) — repro first, regression test always
3. [Triage](#triage)

## The template

```markdown
---
id: bug-<nnn>-<slug>
title: <what breaks, in user terms>
phase: 8
agent: implementer
status: todo
severity: <Critical | High | Medium | Low>    # per standards/severity-rubric.md
modules: []             # name the module: claim.sh uses this to keep two sessions apart
depends_on: []
repo: ebook-app
found_by: <monitor | e2e-tester | amit | session-id>
found_at: <YYYY-MM-DD>
created: <YYYY-MM-DD>
---

# bug-<nnn> — <title>

## INDEX
1. [Reproduction](#reproduction)
2. [Expected vs actual](#expected-vs-actual)
3. [Evidence](#evidence)
4. [Acceptance criteria](#acceptance-criteria)
5. [Files to load](#files-to-load)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Reproduction

1. <exact step>
2. <exact step>
3. <exact step>

Environment: <local | preview | production>, <date>, <user/tier if relevant>

## Expected vs actual

- **Expected:** <what the spec or card promised>
- **Actual:** <what happened>
- **Blast radius:** <who/what is affected; is any user data or money at risk>

## Evidence

- Log excerpt / error id: <...>
- Failing artifact: <path to PDF, screenshot, response body>
- First seen: <date>, frequency: <n occurrences / n attempts>

## Acceptance criteria

- [ ] A regression test reproduces this bug and **fails** before the fix.
- [ ] The test passes after the fix, and the full suite still passes.
- [ ] The root cause is named in the handoff log — not just the symptom.
- [ ] <behaviour-specific criterion>

## Files to load

| Path | Why |
|---|---|
| <module entry file> | suspected cause |
| <test file> | where the regression test goes |

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | <file:line, or the command and its result> | <yes/no> |

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- <YYYY-MM-DD> <session-id>: filed.
```

## Rules

- **No bug card without a reproduction.** If it cannot be reproduced, it is an
  investigation card, titled as one, with a time box. Its gate is "Prototype card" in
  `definition-of-done.md`, so its pre-flight and its review name `reviewer-architecture`.
- **Severity uses the same rubric as reviews.** A Medium bug does not jump the
  queue because it is a bug.
- **Every fix adds a regression test** that fails without the fix. A fix with no
  failing-first test does not meet the definition of done.
- **Fix the cause, not the symptom.** If the card's root cause note says
  "added a null check", say why the null was possible.

## Triage

The monitor files bug cards; it never fixes them. The orchestrator triages:

| Severity | Placement |
|---|---|
| Critical | Top of `todo/`, preempts planned work; Amit is told |
| High | Next free slot in the current phase |
| Medium / Low | `todo/`, scheduled with normal planning |
