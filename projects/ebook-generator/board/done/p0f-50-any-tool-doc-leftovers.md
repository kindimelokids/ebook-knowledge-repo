---
id: p0f-50-any-tool-doc-leftovers
title: Three small gaps in the any-tool documents
phase: 0
agent: janitor
status: done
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
- Round 1:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/review-loop.md:301 | This card made the file 301 lines, over the 300-line cap in AGENTS.md rule 4. The other checkout, which I assume is the pre-card baseline, has 300 lines. The reworded bullet at lines 91-94 grew by one line. | The next edit to this standard starts over the cap. Any check of the "at most 300 lines" rule flags a document the card touched. |
| 2 | Medium | factory/standards/review-loop.md:96 | The same section still says a reviewer "sees the output and the card/spec it was written against, and nothing else". Lines 91-94 now allow the reviewer file's load table (module map, ADRs, rubric, cited files). AC2 asks that the definition allow what the reviewer file lists. | A reviewer who reads line 96 can conclude that a reviewer must not load the ADRs or the module map. The section contradicts itself, which is the gap AC2 targets. |
| 3 | Low | factory/INDEX.md:24 | This file cites the changed text and still says a reviewer "sees only the output, its card or spec, and its reviewer file". That is the old wording, and the card did not touch the file. | An agent in another tool that reads only factory/INDEX.md gets the stricter, outdated definition. |
| 4 | Low | KICKOFF.md:101 | The agent table still says researcher is "cheap/mid". KICKOFF is a locked document, and the card did not change it. | A reader who starts from KICKOFF sees a tier that factory/agents/researcher.md and factory/INDEX.md:38 no longer give. I am noting it, not asking for an edit. |

Notes:
- AC1 is met. researcher.md:9 reads `(tier: mid)`, which agrees with `model: sonnet`, `effort: medium` and the "mid" row at factory/INDEX.md:38. The other agent files use the same heading form.
- AC2 is met in lines 91-94, which now add "plus whatever that file's load table lists ... reference material, never the author's working". Findings 2 and 3 are the places that still disagree with it.
- AC3 is met. HANDOFF.md:297-298 says Codex claims only with `.git` writable, and that this is the owner's choice per session, not a default. It cites README §First time setup. `-s danger-full-access` appears only as an example of what makes `.git` writable, in the parenthesis, and the paragraph does not tell an agent to remove the sandbox. It matches the existing Decisions row at HANDOFF.md:199 and the line at 294.
- HANDOFF.md is now 312 lines against 309 in the other checkout, so the card added about 3 lines to a file that was already over the cap. That is minor but it goes the wrong way. The other files are researcher.md at 65 lines and factory/INDEX.md at 114, both under the cap.
- I did not run any-tool.sh and did not read the README or the card's diff. I took the 300 and 309 baselines from the other checkout, which I assumed matches the pre-card state. Under review-loop §Follow-up cards, Mediums and Lows on this factory document card become new cards.
````

- Round 1 closure: coordinator exception to rule 6, 2026-12-30: findings 1, 2, 3 folded now (review-loop.md reworded and back to 300 lines, line 96 merged into the independence bullet, factory/INDEX.md:24 matches). Finding 4 (KICKOFF.md:101, locked) accepted with no edit and no card.
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-22 s-Prashants-MacBook-Pro-312bee73: filed from `p0f-47` round 1. No card waits for it.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `factory/agents/researcher.md`, `factory/INDEX.md`, `factory/standards/review-loop.md`, `projects/ebook-generator/board/HANDOFF.md`, because AC1 edits researcher.md or factory/INDEX.md, AC2 review-loop.md, AC3 HANDOFF.md §How to start a session. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: three edits done, any-tool.sh passes; released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to review/ (round 1). 
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: round 1 PASS; M1-M2,L3 folded as a coordinator exception to rule 6; L4 accepted. factory/INDEX.md was already in modules (edited for L3). Closed.
- 2026-12-30 s-Prashants-MacBook-Pro-7bb55926: released to done/. round 1 PASS; M1-M2,L3 folded; L4 accepted
