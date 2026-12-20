---
id: p0f-43-claims-a-verifier-cannot-fetch
title: Claims a verifier cannot fetch, and who runs the pass
phase: 0
agent: implementer
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p0f-42 round 1, 2026-12-20 (findings 1 to 8)
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T15:04:26+0530
branch: 
created: 2026-12-20
---

# p0f-43 — Claims a verifier cannot fetch, and who runs the pass

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

What the review of `p0f-42` left over. To be done before `p1-07` starts.

## Acceptance criteria

- [ ] AC1 — For a claim that is a calculation, a test of our own, or has no source, and for a page that cannot be fetched, the method says what the verifier gets, which verdict follows and what stands in place of the quote. The gate and `p1-07` allow it.
- [ ] AC2 — `p1-07` names a role that may do its work, and lists the claims that need a browser.
- [ ] AC3 — The log shows the session that ran the pass, and per verifier the domain, the cluster, everything it was given and everything it opened.
- [ ] AC4 — The verifier gets the retrieval date of each claim, and has no tool that its method forbids.
- [ ] AC5 — `p1-08` lists the files of the log by name, and its log records the change.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/research-verifier.md` | §Method, §Verdicts, §Output |
| `factory/skills/research-with-verification/SKILL.md` | §Pass 2, §The verification log |
| `factory/standards/definition-of-done.md` | the gate for the verification card |
| `factory/agents/reviewer-research.md` | the verification card |
| `projects/ebook-generator/board/todo/p1-07-*.md`, `projects/ebook-generator/board/todo/p1-08-*.md` | the cards that write and read the log |

## Out of scope

- Running any verifier: that is `p1-07`.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: filed from the reviews of `p0f-31` to `p0f-35`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
