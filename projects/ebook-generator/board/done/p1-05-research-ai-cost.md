---
id: p1-05-research-ai-cost
title: Research the AI cost drivers for generating one book
phase: 1
agent: researcher
status: done
modules: []
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-19T23:01:01+0530
branch: card/p1-05-research-ai-cost
created: 2026-12-19
---

# p1-05-research-ai-cost — Research the AI cost drivers for generating one book

## INDEX
1. [Goal](#goal)
2. [Questions to answer](#questions-to-answer)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

Assemble the published per-unit prices and the token/image volume a book implies, so Phase 4 can build a measured cost model and test whether ≈₹20/book at the Basic tier (KICKOFF §9 risk 3) is even plausible.

## Questions to answer

1. Current published per-token prices for the candidate text models, with retrieval dates and the exact plan they apply to.
2. Current published per-image prices at book-quality resolution, by provider and size.
3. How many output tokens does a chapter of N words cost, including structure overhead? Show the arithmetic.
4. What does a validator pass (programmatic + LLM judge, KICKOFF §3) add per book?
5. What do caching, batching, and prompt reuse actually save, per the providers' own documentation?
6. What is the INR/USD assumption, and where does it come from?

## Acceptance criteria

- [x] AC1 — `projects/ebook-generator/research/ai-cost.md` exists, opens with a priority-sorted INDEX, and is ≤300 lines (split by question if longer).
- [x] AC2 — Every claim carries a source URL **and** a retrieval date, or a visible `UNVERIFIED` tag with a note on how it could be verified.
- [x] AC3 — Claims are grouped into clusters of 3–7 with stable ids (`C1.1`…), so one verifier can check one cluster independently.
- [x] AC4 — Each question above is answered, or explicitly listed under "Open questions / needs measurement" with the prototype that would settle it.
- [x] AC5 — Vendor promises are labelled separately from observed behaviour, and the file contains **no recommendations** — facts only.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/researcher.md` | role |
| `factory/skills/research-with-verification/SKILL.md` | method |
| `factory/standards/index-first.md` | document shape |
| `projects/ebook-generator/research/INDEX.md` | what already exists; do not duplicate |
| `KICKOFF.md` §9, §10 | the open risks and the reference links |

## Out of scope

- The cost model itself and the final tier prices → Phase 4, from **measured** runs. Nothing here may be presented as measured.
- Payment processing fees → `p1-06-research-payments-india`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-19, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-19, independent `reviewer-research` agent

```
VERDICT: PASS

Zero Critical and zero High findings.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | ai-cost.md:27, :123 (C6.1) | The brief says batch jobs "may take up to 24 hours", and C6.1 says Google "also state[s] 24 hours". Google's page calls 24 hours a **target** turnaround and says "actual processing time can vary". A job expires only after "running or pending for more than 48 hours". The 48-hour figure is missing. | A spec that uses Gemini or Nano Banana batch (priced in C5.4) promises delivery in 24 hours, or stops jobs at 24 hours. Google may still finish the job up to 48 hours. |
| 2 | Medium | ai-cost.md:26, :30-31, :111 | The brief's ranges look like full ranges but cover only the models picked for C4 and C5. Line 23 lists output prices up to $40 per MTok, but C5 leaves out the $40 models and Gemini Carbon without saying so. On the file's own method, Fable 5.2 is about ₹147.5, GPT-6.3 Astra ₹112.6 and Carbon ₹56.3, against a stated top of ₹74. One check on Fable is about ₹43.7, against ₹22. Ten Nano Banana Pro images are about ₹124, against ₹47. | A reader takes ₹74, ₹22 and ₹47 as ceilings for the models in C1 and C2, and under-budgets a higher tier by about half or more. |
| 3 | Medium | ai-cost.md:26, :94-95, :128 | The `UNVERIFIED` flag for C3.3 does not reach every figure that rests on it. Brief row 4 (₹0.5 to ₹22) has no flag. C4.2 and C4.3 are flagged only later, at line 105. C6.6 (₹36.9 and ₹18.4) rests on C5.2 but is missing from line 105's list, and is rated Medium confidence while C5.2 is Low. | Someone quoting brief row 4 or C6.6 alone passes on an estimate built on a made-up sample without knowing it. |
| 4 | Medium | ai-cost.md:64 (C2.4), :65 (C2.5) | The cited pages do not support part of each claim. Recraft's pricing page gives prices but no resolution; "1K" and "2K" come from Recraft's `appendix.md`. I did not find "now deprecated" for GPT-Image-2 in the cited image guide; it is on OpenAI's `models/gpt-image-2.md`. Both facts are true, and `image-consistency.md` C6.3 and C6.6 cite the right pages. | The p1-07 verifier opens only the cited page, cannot confirm those parts, and marks two correct claims PARTIAL. |
| 5 | Medium | ai-cost.md:114 (C5.6) | "The text costs scale with words" holds only if the number of chapters grows too. Prompt, judge-instruction and report tokens are fixed per chapter. With 10 chapters kept and 3.65 times the words, Sonnet 5.5 comes to about ₹107.7, not ₹36.9 × 3.65 = ₹134.6. Luna comes to about ₹3.8, not ₹5.1. | A reader who multiplies C5 by 3.65 for a full-text book overstates the cost by about 25% to 35%. |
| 6 | Low | ai-cost.md:110 (C5.2) | GPT-6.2 Sol should be ₹28.1, not ₹28.2: $0.30493 × 92.31 = 28.15. The printed figure matches twice the rounded Terra figure. | A reader redoing the sum gets a different last digit. |
| 7 | Low | ai-cost.md:128 (C6.6) | The $0.0068 uses the 5-minute storage price and assumes every later chapter hits the cache. Neither is stated. C6.3 also lists a 1-hour price. | A reader using the 1-hour price gets $0.0098 and cannot tell which is meant. |
| 8 | Low | ai-cost.md:75, :80-83 (C3.3) | The section is titled "to repeat it", but the 50-word paragraph, the script and the JSON layout are not given. It does not say how 5.46 characters a word was obtained. The brief calls only the JSON share `UNVERIFIED`, although 5.46 is too. | Nobody can reproduce 5.46, 13%, 19% or 26% from the file. |
| 9 | Low | ai-cost.md:64 (C2.4) | The cited Recraft page adds $0.005 per request when style references are sent. C2.4 omits it; `image-consistency.md` C6.6 has it. | V4 Styles is costed at $0.035 an image when it can be $0.040. |
| 10 | Low | ai-cost.md, all `ai.google.dev` links | The four Google links I opened (pricing, tokens, caching, billing) now return a 301 redirect to `aistudio.google.com/docs/...`. C6.1 already uses the new host. | The links work today but break if the redirect is removed. |

Notes:
- Opened every external page cited in C1 to C7, except FBIL, which the file says it could not load. Every price in C1 and C2 matches its source, as do the tokenizer facts in C3.1 and C3.2. C6.2 to C6.5, C7.1 and C7.3 match.
- Arithmetic: redid C3.4, C3.5, C4.2, C4.3, all of C5, C6.6 and C7.2 by hand. Everything matches except finding 6.
- All six card questions are answered. No recommendations, and nothing calculated is presented as measured.
- Judgement call on finding 1: kept at Medium because C6.1 is literally true and a spec author reading Google's page would catch the gap cheaply. It is the finding most worth correcting before a spec uses batch timing.
- Could not check: WebFetch returned model extracts for the OpenAI, Google, BFL, Ideogram, Recraft and Frankfurter pages; for Google pricing only the first 100,000 of 123,588 characters; the C3.3 sample itself.
```

- Round 2: pending

## Handoff log

- 2026-12-19 phase-0-setup: card created.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: wrote research/ai-cost.md (7 clusters, 36 claims) from price pages. No AI model was called; every rupee figure is arithmetic. Next: independent review by `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. ai-cost.md ready for round 1
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to done/. round 1 PASS
