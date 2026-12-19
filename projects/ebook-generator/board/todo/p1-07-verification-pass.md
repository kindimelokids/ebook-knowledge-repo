---
id: p1-07-verification-pass
title: Independently verify every research claim cluster
phase: 1
agent: research-verifier
status: todo
modules: []
depends_on: [p1-01-research-competitors, p1-02-research-book-design, p1-03-research-pdf-rendering, p1-04-research-image-consistency, p1-05-research-ai-cost, p1-06-research-payments-india]
repo: knowledge-repo
claimed_by:
claimed_at:
branch:
created: 2026-12-19
---

# p1-07-verification-pass — Independently verify every research claim cluster

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [How to run it](#how-to-run-it)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Re-check every claim in every Phase 1 research file against its cited source,
using fresh agents that see one cluster each and nothing else. This is the gate
that lets Phase 2 rely on the research: without it, the whole spec sits on
unverified assertions.

## Acceptance criteria

- [ ] AC1 — `research/verification-log.md` exists and has **one row per claim id** across all six domain files: claim, verdict, verifier, date, evidence quote (≤25 words).
- [ ] AC2 — Every verdict is one of `CONFIRMED` / `PARTIAL` / `CONTRADICTED` / `UNSOURCED`, with a quote from the source — never a paraphrase-only verdict.
- [ ] AC3 — Each cluster was checked by an agent that saw only that cluster and its URLs: no researcher notes, no other clusters, no spec.
- [ ] AC4 — No claim was verified by the session that wrote it.
- [ ] AC5 — A summary table gives counts per verdict per domain, and names the single most consequential problem found.
- [ ] AC6 — Every `CONTRADICTED` and every `UNSOURCED` claim a spec would rely on is filed as a Critical finding against its domain card.

## How to run it

One `research-verifier` subagent **per cluster**, launched with only that
cluster's claims and URLs in its prompt. Do not hand a verifier a whole file —
seeing the surrounding argument is exactly what the pass is designed to avoid.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/research-verifier.md` | role |
| `factory/skills/research-with-verification/SKILL.md` §Pass-2 | method |
| `research/*.md` | the clusters to dispatch (ids only; do not reason about content yourself) |

## Out of scope

- Fixing the research. Verifiers report; the domain card's author fixes.
- Finding replacement sources for a weak claim.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-research.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: card created.
