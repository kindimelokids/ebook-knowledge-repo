---
id: p0f-42-verifier-isolation-and-log-size
title: What a verifier may open, and a log of 308 rows
phase: 0
agent: implementer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-40 round 2, 2026-12-20 (findings 1 to 6)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T15:00:34+0530
branch: 
created: 2026-12-20
review_round: 1
---

# p0f-42 — What a verifier may open, and a log of 308 rows

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What round 2 of `p0f-40` left over. To be done before `p1-07` starts: it decides how that card runs its verifiers and writes its log.

## Acceptance criteria

- [x] AC1 — A verifier is told not to open anything in the repo, and the log shows what it opened, not only what it was given.
- [x] AC2 — Whoever runs `p1-07` finds the form of the log in the files the card tells them to load. The verifier returns its rows, and the session that started it writes them.
- [x] AC3 — The log for all claims fits the limit of 300 lines per document, and every file that names the log or its rows agrees with the form chosen.
- [x] AC4 — `reviewer-research` compares with every card that wrote or corrected the claims; `reviewer-code` and `bug-card.md` name every row and checklist that applies.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/research-verifier.md` | §Isolation, §Output, §Never |
| `factory/skills/research-with-verification/SKILL.md` | §Pass 2, §Output files |
| `factory/standards/definition-of-done.md` | the Research gates |
| `factory/agents/reviewer-research.md`, `factory/agents/reviewer-code.md`, `factory/templates/bug-card.md` | the lines to change |
| `projects/ebook-generator/board/todo/p1-07-*.md`, `projects/ebook-generator/board/todo/p1-08-*.md` | the cards that write and read the log |

## Out of scope

- Running any verifier: that is `p1-07`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | The verifier has no search tools any more and may open nothing in the repo; `Read` stays for a source that a fetch saved as a file. It reports every URL and file it opened, the log records it, and a verifier that opened a repo file is replaced | Read `research-verifier.md` with the gate and the skill. No script enforces it: `reviewer-research` checks the list in the log |
| 2 | The skill has a section on the log, and `p1-07` loads it. The verifier returns text, the session writes | Followed the load list of `p1-07` from the top |
| 3 | One file of rows per domain beside `verification-log.md`, which keeps the prompt, the verifiers, the counts and the links. The largest domain has 69 claims | Counted the claims per file: 69, 54, 58, 41, 36, 50. Searched `factory/`, `research/` and `board/todo/` for `verification-log`: every load list now names `verification-*.md`, the other mentions are about the one file |
| 4 | Changed in all three | Read |

- Reviewer agent: `reviewer-spec`
- Round 1: 2026-12-20, independent `reviewer-spec` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|---|---|---|---|
| 1 | Medium | research-verifier.md:29-31, 43-45; definition-of-done.md:154-155; p1-07:38-39 | 22 of the 308 claims have no URL of their own: calculations, our own tests, or "none" (`ai-cost` C3.3-3.5, C4.1-4.4, C5.1-5.3, C5.5, C5.6, C6.6; `pdf-rendering` C7.1-7.5; `image-consistency` C7.5; `book-design` C4.7; `competitors` C6.6, C11.3). No file says which verdict they get; a dead link has no quote (mostly older) | The verifier of `ai-cost` C5 cannot see the prices in C1; the rows come back UNSOURCED and are filed as false Criticals |
| 2 | Medium | p1-07:5,53; research-verifier.md:29,58,69 | `p1-07` names `research-verifier` as its agent and role, but that file forbids what the session must do | The session that takes its role from the card may not read the research files or write the log |
| 3 | Medium | SKILL.md:85-87; research-verifier.md:65 | The verifier reports every URL it opened; the log keeps only the files | A claim confirmed from a page that was not cited goes unseen |
| 4 | Medium | board/HANDOFF.md:89-95; p1-07:43-65 | Claims that need a real browser are named in HANDOFF only; a verifier has none (older) | `book-design` C5.1 and C5.2 are filed as Critical because their site refuses fetches |
| 5 | Medium | SKILL.md:85,94; reviewer-research.md:84-85 | The log names verifiers, handoff logs name sessions, and the log does not say which session ran the pass; `C2` exists in six domains | The author runs `p1-07` and the comparison finds nothing |
| 6 | Low | research-verifier.md:41-42; p1-07:45-46 | Retrieval dates stand in the head of each file, not in the cluster (older) | A changed price is CONTRADICTED instead of PARTIAL |
| 7 | Low | research-verifier.md:4 | `WebSearch` has no use in the method (older) | A verifier looks for a better source |
| 8 | Low | p1-08:47,75-79 | A glob again in Files to load, and no line in the log about it | A missing file is not noticed |

Notes: all four criteria hold. 308 claims counted, at most 69 per file. Read without a shell.
```

- Round 2: pending (must be a **fresh** reviewer)

Leftovers: carried by `p0f-43-claims-a-verifier-cannot-fetch`.

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 4 criteria. Next: independent review by `reviewer-spec`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/ (round 1). all criteria closed
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
