---
id: p4-18-adr-messages.m8-gathered
title: "Messages ADR: stop trimming facts (split evidence), restore Decision 6's marker"
phase: 4
agent: architect
reviewer: reviewer-architecture
status: in-progress
modules: [projects/ebook-generator/adr/0008-email-and-sms.md, projects/ebook-generator/adr/INDEX.md]
depends_on: [p4-18-adr-messages.m7-gathered]
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-fad310b9
claimed_at: 2026-12-25T12:46:28+0530
branch: 
created: 2026-12-24
---

# p4-18-adr-messages.m8-gathered — Messages ADR: stop trimming facts (split evidence), restore Decision 6's marker

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered per speed-up (b). Source: `p4-18-adr-messages.m7-gathered` round 1 (quoted on its done card). 0008 sits at 300 lines and each card has trimmed facts to fit; split it instead (e.g. Evidence into adr/0008-evidence.md, linked) so nothing more is lost.

## Acceptance criteria

- [ ] AC1 — Findings 1-4 of `p4-18-adr-messages.m7-gathered`'s round 1 are closed: Decision 6 carries '(author's choice)' and its Revisit-when pointer again; a phone-only account under F4 (b) gets one text per notice; the four trimmed phrases are restored; f01's silence on address changes is stated as silence, not a ban.
- [ ] AC2 — 0008 is split so that no restored fact needs a trim (each file ≤300 lines, both INDEXes exact, every E-number still resolves); OQ2 still equals ADR 0007's OQ1; the m6 inline check still passes.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/architect.md` | role |
| `factory/standards/definition-of-done.md` | §the four Architecture gates |
| `factory/agents/reviewer-architecture.md` | the checklist this card is graded against |
| `projects/ebook-generator/board/HANDOFF.md` | §Decisions made since KICKOFF |
| `projects/ebook-generator/research/INDEX.md` | which claims may be cited |
| `projects/ebook-generator/board/done/p4-18-adr-messages.m7-gathered.md` | the findings |
| `projects/ebook-generator/adr/0008-email-and-sms.md` | the ADR |

## Out of scope

- Owner answers.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending
- Round 2: pending (only after a round-1 FAIL; a fresh reviewer)

## Handoff log

- 2026-12-24 s-Prashants-MacBook-Pro-fad310b9: filed from `p4-18-adr-messages.m7-gathered`'s round-1 PASS.
- 2026-12-25 s-Prashants-MacBook-Pro-fad310b9: claimed.
