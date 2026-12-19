---
id: p1-11-pdf-rendering-follow-ups
title: Close the Medium and Low gaps left in the PDF rendering research
phase: 1
agent: researcher
status: todo
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p1-03-research-pdf-rendering round 1, 2026-12-19
created: 2026-12-19
claimed_by:
claimed_at:
branch:
---

# p1-11-pdf-rendering-follow-ups — Close the Medium and Low gaps left in the PDF rendering research

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`research/pdf-rendering.md` had six smaller gaps in round 1 of its review. Closing them
**before `p1-07` verifies the file** saves verifying the same clusters twice.

## Acceptance criteria

- [ ] AC1 — Brief row 3 says which options the cost range covers. The cost of running
      Prince, WeasyPrint, Typst and react-pdf ourselves is calculated or listed as open, and
      the card's "print API" option is answered or listed as open.
- [ ] AC2 — The Prince and DocRaptor row says what https://www.princexml.com/doc/prince-output/
      says on embedded fonts and image resolution.
- [ ] AC3 — C6.3 says that Vivliostyle's step does not convert photos (JPEG, PNG), which
      must be supplied in CMYK.
- [ ] AC4 — C5.6 names the Cloud Run billing type it uses, or uses the request-based rate.
- [ ] AC5 — C5.3 says that the price assumes the book fits Api2Pdf's 2 GB size.
- [ ] AC6 — C1.5 gives the condition on 20 MiB requests, and C9.2 says that the event limit
      is for the default Node.js runtime. Both are checked on Vercel's pages.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/research/pdf-rendering.md` | the file to correct |
| the `p1-03-research-pdf-rendering` card, in `board/review/` or `board/done/` | §Review holds the verdict |

## Out of scope

- Deploying anything to Vercel, and choosing a renderer.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-research.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed from round 1 of p1-03.
