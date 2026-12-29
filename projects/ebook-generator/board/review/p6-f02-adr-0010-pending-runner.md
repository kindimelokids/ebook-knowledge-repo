---
id: p6-f02-adr-0010-pending-runner
title: "ADR 0010 describes the tests/PENDING runner that the test script now is"
phase: 6
agent: architect
reviewer: reviewer-architecture
status: review
modules: [projects/ebook-generator/adr/0010-test-tooling.md]
depends_on: [p6-f02-pending-test-suites]
repo: knowledge-repo
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T16:28:47+0530
branch: 
review_round: 1
review_lines: 1
---

# p6-f02-adr-0010-pending-runner — ADR 0010 describes the `tests/PENDING` runner

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`p6-f02-pending-test-suites` (round 1, finding 2) made the `test` script of `ebook-app/package.json` an inline runner that
reads `tests/PENDING` and hands `node --test` the test files outside the listed directories. ADR 0010 still describes the
old glob command. Amend it. **Gate prerequisite:** ADR 0010 is `proposed` and is accepted at the next gate that takes it; that
gate does not take it until this card passes (HANDOFF §Known gaps).

## Acceptance criteria

- [x] AC1 — Finding 2 of round 1 of `p6-f02-pending-test-suites`, verbatim, and its fix: "ADR 0010 now contradicts the shipped
  script. Decision 2 says `npm test` runs "exactly" the glob command. Decision 8 says a change to the script's runner is a new,
  superseding ADR. E4 still cites `package.json` `test` at `6e01f17`. The ADR is `proposed` (templates/adr.md: it becomes
  accepted only at the gate), and AGENTS.md forbids editing only accepted ADRs, so amending Decisions 2, 8 and E4 is enough;
  superseding is not needed. No card on the board does it." Concrete failure to prevent: "If Amit accepts 0010 as written, it
  records a command `npm test` no longer runs, and from then on only a new ADR can fix it. A session that follows Decision 2 by
  running the glob on master gets 31 quote failures (plus the pay suite's once it lands) and takes them for regressions. A later
  card reading Decision 8 treats the `tests/PENDING` runner as an unauthorised runner change." So: amend Decisions 2, 8 and E4
  of ADR 0010 to describe the `tests/PENDING` runner (the file's format, the checks that fail `npm test` loudly, the node
  flags and the hook unchanged, the hand-run command that still runs a pending suite); do **not** supersede the ADR, and do not
  change its status.
- [x] AC2 — Every other mention of the old command in ADR 0010 (Decisions 4-5, Consequences, Context) still reads true after
  AC1, and `adr/INDEX.md`'s line count for 0010 is updated.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/adr/0010-test-tooling.md` | the document to amend |
| `projects/ebook-generator/board/done/p6-f02-pending-test-suites.md` | the finding, the runner as built, its tests |
| `ebook-app/package.json` (on master after that card merges) | the script as shipped |
| `ebook-app/tests/PENDING` | the file format |

## Out of scope

- Superseding ADR 0010 or accepting it.
- The factory documents for test-writers and implementers (`p0f-63-test-first-branches-merge-with-implementer`).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card) on 2026-12-29, 2 items fixed: Decision 2 pointed at Decision 4's single-file command for the hand-run of a whole suite (reworded), and the `todo` alternative misstated `node:test`'s `todo` semantics (corrected; E3 extended with its source). One decision (test tooling, unchanged in scope); Alternatives rejected non-empty, four rows added, each with a reason and a trigger; no cost claim; the runner's behaviour re-measured in a temp folder (E20); no accepted ADR contradicted (0002 Decision 6 untouched); no new abstraction. Status stays `proposed`; not superseded. 169 lines, INDEX kept. `known-issues-rule.sh` and `gate-records.sh` pass.

## Review

- Reviewer agent: `reviewer-architecture`, Opus at `high`. Author: `architect`, Opus at `high`.
- Round 1: pending

## Handoff log

- 2026-12-29 implementer of `p6-f02-pending-test-suites`: seeded from that card's round 1 finding 2, on the coordinator's instruction. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3 (architect, Opus 5.5 high): amended `adr/0010-test-tooling.md` in place (still `proposed`), read-only against ebook-app master `8e07e63`.
  - AC1: Decision 2 now gives the command with `<files>` = the glob minus `tests/PENDING` directories, the line format, the loud failures (every bad line named, exit 1 before any test; empty file list refused), the unchanged flags and hook, the hand-run command for a pending suite, and the two Low gaps carried by `p6-f02-pending-test-suites.m1-gathered`. Decision 8 defines a runner change (runner, flags, which files are tests, Decision 2's `tests/PENDING` rules) and what is not one (a `tests/PENDING` line; a fix that makes the script match Decision 2). E4 cites `6b329e8`, merged `07bc831`, unchanged at `8e07e63`. New E20: the `8e07e63` script re-run in a scratch temp folder (skip, no-file, four bad lines) plus the master runs from the pending-test-suites card. E3 gains the default-pattern, `todo` and `--test-skip-pattern` lines (nodejs.org/api/test.html).
  - Alternatives added: do not merge test-first branches (the superseded HANDOFF row; dropped because `claim.sh` exits 3 on a closed unmerged chain and the chain rules require the merge), `todo` marks, glob exclusion, a runner file of its own.
  - AC2: Decision 4 (hand-run, now "pending or not"), Consequences (two new accepted costs: pending suites unseen by `npm test`; a 1,685-character inline script pinned by 21 tests), the `tsconfig` constraint (was "the card that lands the first `tests/` suite adds it"; that suite landed at `8e07e63` without it, so now an uncarded follow-up), Revisit when (a runner change; a stale line) and Context checked. `adr/INDEX.md`: line count 135 -> 169, trigger names `tests/PENDING`.
  - For the coordinator: the `tsconfig.json` `include` of `tests/**` is not carded; it is listed under the ADR's Follow-ups.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). round 1: ADR 0010 Decisions 2, 8, E4 amended for the tests/PENDING runner
