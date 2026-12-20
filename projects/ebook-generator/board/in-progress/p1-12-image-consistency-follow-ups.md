---
id: p1-12-image-consistency-follow-ups
title: Close the Medium and Low gaps left in the image consistency research
phase: 1
agent: researcher
status: in-progress
modules: []
depends_on: []
repo: knowledge-repo
severity: Medium
source: review of p1-04-research-image-consistency rounds 1 and 2, 2026-12-19
created: 2026-12-19
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-20T09:08:01+0530
branch: card/p1-12-image-consistency-follow-ups
---

# p1-12-image-consistency-follow-ups — Close the Medium and Low gaps left in the image consistency research

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`research/image-consistency.md` had smaller gaps left after both rounds of its review. Closing them
**before `p1-07` verifies the file** saves verifying the same clusters twice.

## Acceptance criteria

- [ ] AC1 — C2.2 names the Ideogram version its seed claim covers, and says whether the 4.5
      and 4.6 generate endpoints take a seed.
- [ ] AC2 — C4.4 says whether Black Forest Labs has a batch job or discount, or the gap is
      listed as open. It also gives the lower limit for `flux-kontext-max`.
- [ ] AC3 — C4.2 says that an OpenAI batch can expire if it does not finish in time.
- [ ] AC4 — C5.1 says which way Ideogram's `image_weight` runs (higher is closer to the source).
- [ ] AC5 — DreamBooth is marked as a paper, C7.5 is marked as our own test, and C3.4 says
      which Ideogram API and model version custom training covers.
- [ ] AC6 — Brief row 4 says that OpenAI's pages disagree on batch for the 2.6 models, and
      that Google's 24 hours is a target with a 48-hour expiry.
- [ ] AC7 — C6.6 says that Recraft's price depends on the model, not on having a style: V4.1
      Pro and V4 Pro also accept styles, at their own price.
- [ ] AC8 — C2.1 says that `gemini-2.5-flash-image` is itself deprecated, with its shutdown
      date and replacement, and whether Imagen is already shut down.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/research/image-consistency.md` | the file to correct |
| the `p1-04-research-image-consistency` card, in `board/review/` or `board/done/` | §Review holds the verdict |

## Out of scope

- Generating images, and choosing a model.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-research.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: pending
- Round 2: pending (must be a **fresh** reviewer)

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed from rounds 1 and 2 of p1-04.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
