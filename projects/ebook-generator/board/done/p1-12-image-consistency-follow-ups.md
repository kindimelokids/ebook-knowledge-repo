---
id: p1-12-image-consistency-follow-ups
title: Close the Medium and Low gaps left in the image consistency research
phase: 1
agent: researcher
status: done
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

- [x] AC1 — C2.2 names the Ideogram version its seed claim covers, and says whether the 4.5
      and 4.6 generate endpoints take a seed.
- [x] AC2 — C4.4 says whether Black Forest Labs has a batch job or discount, or the gap is
      listed as open. It also gives the lower limit for `flux-kontext-max`.
- [x] AC3 — C4.2 says that an OpenAI batch can expire if it does not finish in time.
- [x] AC4 — C5.1 says which way Ideogram's `image_weight` runs (higher is closer to the source).
- [x] AC5 — DreamBooth is marked as a paper, C7.5 is marked as our own test, and C3.4 says
      which Ideogram API and model version custom training covers.
- [x] AC6 — Brief row 4 says that OpenAI's pages disagree on batch for the 2.6 models, and
      that Google's 24 hours is a target with a 48-hour expiry.
- [x] AC7 — C6.6 says that Recraft's price depends on the model, not on having a style: V4.1
      Pro and V4 Pro also accept styles, at their own price.
- [x] AC8 — C2.1 says that `gemini-2.5-flash-image` is itself deprecated, with its shutdown
      date and replacement, and whether Imagen is already shut down.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/research/image-consistency.md` | the file to correct |
| the `p1-04-research-image-consistency` card, in `board/review/` or `board/done/` | §Review holds the verdict |

## Out of scope

- Generating images, and choosing a model.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-20, 0 items fixed.

## Review

**What changed, per criterion**

| AC | Change | Checked by |
|---|---|---|
| 1 | C2.2 names Ideogram 3.0, 4.5 and 4.6 generate, and says the 4.5 and 4.6 remix endpoints do not accept a seed | Read the request and response parameters of all five endpoint pages |
| 2 | C4.4 says a FLUX "batch" is several images at full price, with no discount seen, and gives 6 tasks for `flux-kontext-max` | Re-read the price and generation pages |
| 3 | C4.2 says what happens when an OpenAI batch expires | Re-read the "Batch expiration" section |
| 4 | C5.1 says a higher `image_weight` stays closer to the source | Re-read the remix page |
| 5 | C3.4 marks the DreamBooth paper and names the Ideogram 3 model and v1 API; C7.5 is `Seen`, our own test, and the file header says so | Read the training endpoint paths |
| 6 | Brief row 4 gives the 2.6 disagreement, the 24-hour target and the 48-hour expiry | Compared with C4.2 and C4.3; re-read Google's batch page |
| 7 | C6.6 says the price depends on the model and that V4.1 Pro and V4 Pro accept styles | Re-read the V4 Styles page: "at that model's own price" |
| 8 | C2.1 gives the Imagen shutdown (17 August 2026) and the replacement's own shutdown and successor | Read Google's deprecations and Imagen pages |

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-20, independent `reviewer-research` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | image-consistency.md:84 (C4.3), repeated at :26 (brief row 4) | C4.3 says "Google shows image limits only inside its own console". The page it cites has a "Gemini Nano Banana 3 rate limits" table: Tier 1 is 100 requests a minute and 1,000 a day, Tier 2 is 1,000 and 15,000, Tier 3 is 5,000 and unlimited, Free is "Not supported". Only an images-per-minute figure is missing. Brief row 4 leaves these out. | A spec author is told Google publishes no limits, sizes the image queue on a false premise, and misses the 1,000-a-day cap on Tier 1, about five 200-image books a day. |
| 2 | Medium | image-consistency.md:53 (C2.1) | Gives 15 March 2027 as a firm shutdown date. The cited page says its dates are "the earliest possible dates". | A migration plan treats the date as fixed. |
| 3 | Medium | image-consistency.md:85 (C4.4) | Says no discount was seen for Black Forest Labs. Its pricing page, cited in C6.4, offers Enterprise "Custom pricing, volume discounts". | Someone costing many books does not ask for an enterprise quote. |
| 4 | Low | image-consistency.md:122 (C7.5) | Says Chrome put JPEGs in "unchanged"; pdf-rendering C7.4 says only that each stayed a JPEG at its full pixels, and the file grew by about their size. | None identified. |

Notes: all 8 criteria are met; finding 1 is in a claim the card changed but is not what a criterion
asked for. Structure passes. Every page opened, but through a tool that returns short quotes.
```

Findings 2 to 4 are in `p1-15-correction-leftovers`.

**Fixes before round 2**

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes. Downloaded Google's `rate-limits.md`: the "Gemini Nano Banana 3 rate limits" table gives 100, 1,000 and 5,000 requests a minute and 1,000, 15,000 and unlimited a day | C4.3 gives the three tiers and says what the page leaves out; brief row 4 separates images, requests and jobs | Searched the whole page: Nano Banana 3 is the only image model with such a table. "own console" no longer appears in any research file |

- Round 2: 2026-12-20, independent `reviewer-research` agent

```
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | image-consistency.md:84 (C4.3) | Right about request limits, but the same page publishes batch caps that C4.3 leaves out: 100 batch requests at once, and a cap on queued tokens per tier for six image models (Tier 1: 2,000,000 for Nano Banana 3). | A spec author planning half-price batch has no queue cap to size against, and may think Google publishes nothing for its other image models. |
| 2 | Low | image-consistency.md:26 (brief row 4) | "FLUX and Ideogram allow 24 to 40 jobs at once" merges two units. Ideogram counts images and videos, not requests; C4.5 has this right. | Someone sends 40 four-image requests to Ideogram and gets errors. |
| 3 | Low | image-consistency.md:26 (brief row 4) | The OpenAI range does not say that it covers GPT-Image-2.5 only; C4.1 does. | Someone applies it to a 2.6 model. |

Notes: round 1 finding 1 is fixed; every figure in C4.3 and brief row 4 matches its source. No other
line became inconsistent. Structure passes. Pages were read through a tool that returns extracts.
Sources for C3, C5 and C7 were not re-read.
```


All three round 2 findings are in `p1-15-correction-leftovers`.

## Handoff log

- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: filed from rounds 1 and 2 of p1-04.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: closed all 8 criteria. Google links now use the address they redirect to; every link in the file returned 200. Next: independent review by `reviewer-research`.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/. all 8 criteria closed; ready for round 1
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL; fixing finding 1
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: fixed finding 1. Next: round 2 by a fresh `reviewer-research` agent.
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to review/. finding 1 fixed; ready for round 2
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
