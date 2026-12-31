---
id: p0f-67-faster-card-cycle.m13-reach-docs-and-warn
title: "The documents describe the reach through app source files, and claim.sh's WARN names only directly reached tests"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
modules: [factory/scripts/pre-review.sh, factory/agents/reviewer-code.md, factory/agents/implementer.md, factory/scripts/claim.sh, factory/scripts/tests/board-scripts.sh]
depends_on: [p0f-67-faster-card-cycle.m6-reach-through-source, p0f-68-merge-and-review-use-ci]
milestone: side
repo: knowledge-repo
severity: Low
source: review of p0f-67-faster-card-cycle.m6-reach-through-source round 1, findings 1-3, 2026-12-31
created: 2026-12-31
claimed_by:
claimed_at:
branch:
---

# p0f-67-faster-card-cycle.m13-reach-docs-and-warn — the reach's documents, and a quieter claim WARN

## INDEX
1. [Findings](#findings)
2. [Goal](#goal)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Findings

Source: review of `p0f-67-faster-card-cycle.m6-reach-through-source` round 1, findings 1-3 (Low), word for word:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | factory/scripts/pre-review.sh:32-34 | The header of check (t) still says the reach goes "by its path ...; through helpers and support.ts; or through the running app". It now also goes through any app source file. | A reader of the header will not know that a test importing src/app/composition.ts is selected for src/modules/orders. This is outside the card's modules, as you said, so Low. |
| 2 | Low | factory/agents/reviewer-code.md:108 and factory/agents/implementer.md:44 | Both describe the reach as "through helpers or the running app". That is stale in the same way as finding 1. | An implementer or reviewer reads that a db card's tests are only those reached through helpers or the app. The tests reached through source files are not named. Both files are outside the card's modules. |
| 3 | Low | factory/scripts/claim.sh:48-58 | The WARN "test file(s) ... reach a module it declares and lie outside its modules" now counts tests reached only through source files. For db that is about 65 files. The WARN is capped at 15 names, never blocks a claim, and exits 0. | The warning gets noisier on widely imported modules, and "may need changing" carries less meaning. This is a nuisance, not a wrong result. |

## Goal

Since m6, `lib.sh`'s `app_tests_reaching` follows relative imports through any app source file (and, after m6's
round 1 L4, through an import call split across lines or with a comment before its path). Three places still describe
the older reach. `claim.sh` uses the full reach for a warning that is now noisy on widely imported modules such as
`src/modules/db`. This card fixes the three descriptions and narrows the warning.

The agent documents are held by `p0f-68-merge-and-review-use-ci`, so this card waits for it. `lib.sh` is not a module
here: `claim.sh` can find the directly reached tests with `lib.sh`'s `module_ref_pattern` and `git grep`, without changing `lib.sh`.
Factory script card; reviewer `reviewer-code`.

## Acceptance criteria

- [ ] AC1 — The header of `factory/scripts/pre-review.sh`, check (t), says that a test reaches a module through an import
  chain of any non-test app source file, as well as through helpers, support.ts and the running app. It gives
  `src/app/composition.ts` -> `src/modules/orders` as the example.
- [ ] AC2 — `factory/agents/reviewer-code.md` (§Implementation card, "Run the card's tests") and `factory/agents/implementer.md`
  (Method, step 4) describe the same reach in the same words, as those files stand after `p0f-68-merge-and-review-use-ci`.
- [ ] AC3 — `claim.sh`'s WARN names only the tests outside the card's modules that reach a declared module directly, meaning
  they name its path (`module_ref_pattern`). It still names at most 15 of them. Tests reached only through other files
  are summarised in one line by count ("and <n> more reach it through other files"), not named. A self-test in
  `factory/scripts/tests/board-scripts.sh` shows both the named direct tests and the count line, and a claim that still exits 0.
- [ ] AC4 — The card records the WARN for `src/modules/db` on the real app at origin/master before and after: the number
  of lines and the number of names.
- [ ] AC5 — Every file in `factory/scripts/tests/` exits 0 under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/scripts/pre-review.sh` header §(t) | finding 1 |
| `factory/agents/reviewer-code.md` §Implementation card | finding 2 |
| `factory/agents/implementer.md` §Method | finding 2 |
| `factory/scripts/claim.sh` §the outside-modules WARN | finding 3 |
| `factory/scripts/lib.sh` §app_tests_reaching, §module_ref_pattern (read only) | the reach |
| `factory/scripts/tests/board-scripts.sh` §claim's WARN tests | the self-test |

## Out of scope

- How `app_tests_reaching` resolves imports (`lib.sh`, done in m6).
- The tier rule.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-865e0122 (implementer of `p0f-67-faster-card-cycle.m6-reach-through-source`, at its round 1 PASS):
  filed from findings 1-3 of the round 1 review. Not claimed.
