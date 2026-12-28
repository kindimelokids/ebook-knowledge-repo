---
id: p0f-54-cost-levers
title: Write the owner's cost levers into the factory standards
phase: 0
agent: spec-writer
reviewer: reviewer-spec
status: done
modules: [factory/standards/review-loop.md, factory/standards/claim-protocol.md, factory/templates/task-card.md, factory/agents/orchestrator.md, .claude/agents]
depends_on: []
repo: knowledge-repo
severity: Medium
source: owner decision 2026-12-27 (HANDOFF §Decisions made since KICKOFF, "Cost levers")
created: 2026-12-27
review_round: 1
review_lines: 1
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-27T20:19:16+0530
branch: 
---

# p0f-54-cost-levers — Write the owner's cost levers into the factory standards

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

On 2026-12-27 the owner approved six cost levers. Measured that day: reviews were 34% of spend, the
coordinator 28%, first-pass work 27% and follow-ups 12%. Most of it was re-reading context. Levers 1
(batch follow-ups) and 5 (the model and effort table) are already recorded in HANDOFF. This card writes
levers 3, 4 and 6 into the standards, so any session and any tool follows them, and lever 2 into the
orchestrator's role.

## Acceptance criteria

- [x] AC1 — **Scoped follow-up reviews** (`review-loop.md`): the reviewer of a follow-up card (`.mN`, `.fN`)
  reads the card, its findings, the diff and the sections the diff touches, not whole documents. The
  INDEX and line-limit checks still run on each touched file. A first-pass card keeps the full review.
- [x] AC2 — **Tight briefs** (`task-card.md` template plus `claim-protocol.md` or `review-loop.md`): `Files to load`
  names sections (`file.md §Heading`) where a whole file is not needed. Agents keep command output short:
  `head`, `grep -n` or `sed -n` ranges, not whole-file dumps of files over 100 lines.
- [x] AC3 — **Stronger pre-flight** (`review-loop.md` §Pre-flight): before release, the author writes a short
  AC-to-evidence table (AC, file:line or command, met?) under the Pre-flight heading, beside the existing
  checklist line, and re-runs any number the README states.
- [x] AC4 — **Light coordination** (`factory/agents/orchestrator.md`): the coordinator starts a fresh session
  at each phase gate or at about 150k tokens of context, after updating HANDOFF. It runs no status
  watchers or polling unless the owner asks. It passes an explicit model and effort level to every
  agent, per HANDOFF's model and effort table.
- [x] AC6 — **Effort in every agent file** (`.claude/agents/*.md` frontmatter, beside `model:`): `effort: high` for
  the six reviewer-* agents, architect, planner, spec-writer, research-verifier and orchestrator; `effort: medium`
  for implementer, researcher, test-writer, ui-designer and e2e-tester; `effort: low` for janitor and monitor.
  The orchestrator's role (AC4) names the exceptions the coordinator passes itself: `xhigh` for reviews of
  design, payment and gate cards, and Sonnet 5.5 at `low` for wording follow-ups. One test run shows that an
  agent started without an effort override runs at its file's level.
- [x] AC5 — Every changed document stays at or under 300 lines with an exact INDEX.
  `factory/scripts/tests/any-tool.sh` and the board-script tests pass.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/spec-writer.md` | role |
| `factory/standards/review-loop.md` | §Pre-flight, §The rounds |
| `factory/templates/task-card.md` | Files to load |
| `factory/agents/orchestrator.md` | coordination |
| `.claude/agents/*.md` | frontmatter only |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF, the rows of 2026-12-27 |

## Out of scope

- Changing review rounds, severities or the rule that every card gets a review.
- Card-by-card model choices beyond pointing at HANDOFF's table.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-28, 0 items fixed. Numbers re-run 2026-12-28: line counts and effort counts as below; `any-tool.sh` exit 0; `board-scripts.sh` 0 failure(s).

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | `factory/standards/review-loop.md:101` scoped follow-up review; INDEX item 4 | yes |
| AC2 | `factory/templates/task-card.md:58`; `factory/standards/claim-protocol.md:43` | yes |
| AC3 | `factory/standards/review-loop.md:76-79` AC-to-evidence table, re-run numbers | yes |
| AC4 | `factory/agents/orchestrator.md:60-74` §Cost discipline | yes |
| AC5 | `wc -l`: review-loop 233, claim-protocol 219, task-card 124, orchestrator 87; `any-tool.sh` exit 0, `board-scripts.sh` 0 failure(s) | yes |
| AC6 | `grep -h '^effort:' factory/agents/*.md \| sort \| uniq -c` → 11 high, 5 medium, 2 low; test run 2026-12-28 from a session started in this repo: janitor with no override ran `"effort":"low"` on `claude-haiku-5-5` (6 of 6 requests in its transcript), its file's level | yes |

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: `reviewer-spec`, fresh agent, effort high, 2026-12-28

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/review-loop.md:76-79 | The new AC-to-evidence table and the "re-run every number" step are not enforced, and the text does not say who checks them. `release.sh:194` checks only the ticked `Checked against` line. No card skeleton has a place for the table: not `task-card.md:68`, `fix-card.md:89` or `bug-card.md:74`, nor the cards `split.sh:150,263` generates. | An author fills in a card that `split.sh` generated and ticks the Pre-flight line. `release.sh` accepts it without a table, so the reviewer hunts for evidence again and lever 6 quietly stops working. |
| 2 | Medium | factory/standards/review-loop.md:101-104 | Files that cite this rule were not updated to match it. Every `reviewer-*.md` "What you load" table says to load the whole output (reviewer-spec: the SPEC/feature file, verification files, KICKOFF §3 §6, then "Nothing else"). `factory/skills/review/SKILL.md:27-33` says to load "the file(s) the card produced" and does not mention scoped follow-up reviews. | A reviewer of a `.mN` spec card follows its own agent file or the review skill and loads the whole feature file plus the research and KICKOFF. Lever 3 only works when a coordinator's brief happens to quote it. |
| 3 | Medium | factory/standards/review-loop.md:101 | The scoped review applies only to "`.mN` or `.fN`" cards. `.f<n>` is defined (`review-loop.md:172`, `fix-card.md:23`); `.mN` is not defined anywhere in `factory/`. Real follow-up cards use other suffixes, such as `todo/p2-09-feature-08-library.l1-link-expiry-mid-download.md`. No id is defined for lever 1's batched follow-up cards (one per feature file). | The reviewer of the `.l1-` card, or of a batched follow-up card with a new id, finds it outside the rule and does a full review. |
| 4 | Medium | factory/INDEX.md:21,32 | `effort:` exists only in front matter. `factory/INDEX.md` tells any other tool that front matter is Claude Code's and that the tier comes from the heading. Only the six reviewer headings say "high effort". The card's Goal says the levers hold for "any session and any tool". | A Codex session acting as janitor, implementer or architect gets no effort level from the factory, so AC6's per-agent levels hold only in Claude Code. |
| 5 | Medium | projects/ebook-generator/board/review/p0f-54-cost-levers.md:82-91 | The document-card gate (`definition-of-done.md:123`) requires the card to name the search it used to check that citing files agree. The Pre-flight line and the table name none. | The mismatches in findings 1, 2 and 4 are what that search would have found. They reached review unnoticed. |
| 6 | Low | factory/standards/review-loop.md:103-104 | It adds an exception that neither AC1 nor the 2026-12-27 lever 3 contains: a follow-up whose diff adds, removes or reorders sections gets the full review. Nothing in either source supports it. | A batched spec follow-up card that adds a section gets a full review. The owner approved "read only the diff, the findings and the touched sections". |
| 7 | Low | factory/agents/orchestrator.md:68-69 | "pass these exceptions yourself" lists only xhigh reviews and Sonnet low for "wording follow-ups". The HANDOFF table also has Sonnet low for "small follow-ups" and Sonnet high for payment, refund, deletion and page-fit code. The pointer to the table softens this. | A coordinator who reads only this bullet's list starts an implementer on a refund card at the file default, medium. |

Notes: I had no shell, so I did not run `git show a01694d`. I read the five touched files and the agent front matter as they are at HEAD (a852f71).
I checked: effort lines 11 high / 5 medium / 2 low, which match AC6; line counts 233 / 219 / 124 / 87; every INDEX entry and anchor matches, including the new `#cost-discipline`; AC1-AC4 match the 2026-12-27 owner rows.
I did not run `any-tool.sh` or `board-scripts.sh`. I took the AC6 Haiku test as reported, as the brief allowed.
````

Closure: Passed. Findings 1-7 (5 Medium, 2 Low) gathered on `p0f-54-cost-levers.m1-gathered`.

## Handoff log

- 2026-12-27 s-Prashants-MacBook-Pro-fad310b9: filed from the owner's approval of the cost levers.
  Run it first after the 2026-12-29 reset, on Sonnet 5.5 at medium effort; review with Opus 5.5 at high.
- 2026-12-27 s-Prashants-MacBook-Pro-fad310b9: AC6 added on the owner's yes: an effort line in each agent file, so the
  model and effort table holds in every session, not only one that read HANDOFF or memory.
- 2026-12-27 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-27 s-bench-deepseek: claimed from the main checkout (the session started in the bench folder). Wrote AC1
  (`review-loop.md` §Reviewer constraints, scoped follow-up reviews), AC2 (`task-card.md` §Files to load note,
  `claim-protocol.md` §Claiming a card "read tight"), AC3 (`review-loop.md` §Pre-flight: AC-to-evidence table,
  re-run stated numbers), AC4 (`orchestrator.md` §Cost discipline) and AC6's effort lines (11 high, 5 medium, 2 low).
  `any-tool.sh` and `board-scripts.sh` pass (0 failures). AC6's test run is NOT done yet: a janitor started from this
  session ran at effort medium, because the session had loaded the bench copy of the agent files (no `effort:` lines);
  `claude -p` from the main repo has no API credit. Next: rerun the test from a session whose folder is this repo,
  then pre-flight (with the AC-to-evidence table) and release.
- 2026-12-27 s-bench-deepseek: AC6 test, after moving this session's folder to this repo: janitor with no override still
  ran `effort: medium` (Haiku); with an explicit `effort: low` it ran `low`. Inconclusive: the session may still hold the
  agent files it loaded at start. Proposed a fresh Haiku session in this repo to run the test (`effort-default-test`).
  If the file default is not honoured, AC4's rule (the coordinator passes an explicit effort to every agent) still holds.
  Pre-flight table drafted above; the checklist line stays unticked until AC6's test is settled.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: AC6 test settled. From this session (started in this repo, so it loaded the
  current agent files) a janitor started with no effort override ran at `effort: low` on Haiku in all 6 of its requests:
  the file default is honoured. The earlier `medium` came from stale agent files. Pre-flight ticked; to review.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). AC1-AC6 met; AC6 test: no-override janitor ran low on Haiku. Next: reviewer-spec, scoped.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: round 1 PASS (reviewer-spec, high); 5 Medium and 2 Low gathered on `p0f-54-cost-levers.m1-gathered`, to run with or right after `p0f-55` (same files). Done.
- 2026-12-28 s-Prashants-MacBook-Pro-312bee73: released to done/. Passed: round 1 VERDICT: PASS
