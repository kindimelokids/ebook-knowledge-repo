---
id: p0f-50-any-tool-doc-leftovers
title: Three small gaps in the any-tool documents
phase: 0
agent: janitor
status: review
modules: [factory/agents/researcher.md, factory/INDEX.md, factory/standards/review-loop.md, projects/ebook-generator/board/HANDOFF.md]
depends_on: []
milestone: side
repo: knowledge-repo
severity: Low
source: review of p0f-47 round 1, 2026-12-21 (findings 4, 5, 6, Low)
claimed_by: s-Prashants-MacBook-Pro-7bb55926
claimed_at: 2026-12-30T15:32:26+0530
branch: 
created: 2026-12-22
review_round: 1
review_lines: 1
---

# p0f-50 — Three small gaps in the any-tool documents

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Three Low findings from `p0f-47`'s round 1, each in a document a tool other than Claude Code relies on.

## Acceptance criteria

- [ ] AC1 — (finding 4) `factory/agents/researcher.md`'s heading says `tier: cheap/mid`, but `factory/INDEX.md` and its `model: sonnet` say mid, and other tools take the tier from the heading. The three agree, or the heading says which model to use.
- [ ] AC2 — (finding 5) `factory/standards/review-loop.md` §Reviewer constraints says an independent reviewer starts with "only the output, its card or spec, and its reviewer file", while each reviewer file's load table lists more (module map, ADRs, rubric, cited files). The definition allows what the reviewer file lists.
- [ ] AC3 — (finding 6) `board/HANDOFF.md` §How to start a session gives the Codex line without saying, on that line or the next, that Codex claims only with `.git` writable and that this is the owner's choice.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/janitor.md` | role |
| `factory/agents/researcher.md`, `factory/INDEX.md` | AC1 |
| `factory/standards/review-loop.md`, one `factory/agents/reviewer-*.md` | AC2 |
| `projects/ebook-generator/board/HANDOFF.md`, `README.md` §First time setup | AC3 |

## Out of scope

- Anything else in `p0f-47`'s review; each finding has its own card.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-30, 0 items fixed beyond the ACs.

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `factory/agents/researcher.md` heading now `(tier: mid)`; agrees with `model: sonnet` and `factory/INDEX.md` tier table (mid) | yes |
| AC2 | `review-loop.md` §Reviewer constraints: reviewer starts with output, card/spec, its reviewer file "plus whatever that file's load table lists ... reference material, never the author's working" | yes |
| AC3 | `HANDOFF.md` §How to start a session: new paragraph after the Codex line says Codex claims only with `.git` writable and that this is the owner's choice per session; owner-delegated 2026-12-30: recommended option (wording) | yes |
| any-tool.sh | all `ok`, both repos | yes |

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-312bee73: filed from `p0f-47` round 1. No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `factory/agents/researcher.md`, `factory/INDEX.md`, `factory/standards/review-loop.md`, `projects/ebook-generator/board/HANDOFF.md`, because AC1 edits researcher.md or factory/INDEX.md, AC2 review-loop.md, AC3 HANDOFF.md §How to start a session. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: three edits done, any-tool.sh passes; released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
