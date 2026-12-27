---
id: p1-04-research-image-consistency
title: Research how to keep AI image style consistent across a whole book
phase: 1
agent: researcher
status: done
modules: []
depends_on: []
repo: knowledge-repo
claimed_by: s-Prashants-MacBook-Pro-312bee73
claimed_at: 2026-12-19T22:56:11+0530
branch: card/p1-04-research-image-consistency
created: 2026-12-19
---

# p1-04-research-image-consistency — Research how to keep AI image style consistent across a whole book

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

KICKOFF §3 commits to per-book style guides (same model, same style prompt, same reference image) and §9 flags consistency as an unverified risk. Find out what actually holds style across 20–60 images, with sources.

## Questions to answer

1. Which image models support a reference image or style-locking, and how is it documented (name the parameter)?
2. What is documented about seed stability — does a fixed seed reproduce style across different prompts?
3. How do practitioners keep a character or style consistent across a long set? Cite the method, not a blog's opinion of it.
4. What does batch/parallel generation cost and rate-limit at, per provider?
5. How are user-uploaded images normalised to a book's theme (style transfer, recolour, framing)? What is lossy about each?
6. What are the per-image costs at book-quality resolution, and the compression trade-offs for a print-quality PDF?

## Acceptance criteria

- [x] AC1 — `projects/ebook-generator/research/image-consistency.md` exists, opens with a priority-sorted INDEX, and is ≤300 lines (split by question if longer).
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

- Picking the model → Phase 4 ADR, after a prototype generating a full book's images.
- Overall cost per book → `p1-05-research-ai-cost`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-research.md`'s checklist on 2026-12-19, 0 items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-research`
- Round 1: 2026-12-19, independent `reviewer-research` agent

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | image-consistency.md:27 | The brief's price range, "From $0.014 to $0.134 for a 2K image among the models with a listed price", is wrong at both ends. **Low end:** the file's own C6.5 (line 105) lists Ideogram 4.6 "up to 2K" at $0.008, and the Ideogram models page confirms it. **High end:** Recraft's price page, cited for C6.6, lists V4 Pro at $0.25, and the cited appendix puts V4 Pro in the 2K tier at 2048x2048. C6.6 gives only the V4 Styles prices and does not say the plain V4 Pro price was left out. | A spec or cost card that quotes the brief sets its 2K budget ceiling at $0.134. A book made on Recraft V4 Pro costs almost twice that per image. The floor is also overstated, by 75%. |
| 2 | High | image-consistency.md:52 (C2.1), also :23 | C2.1 presents "Google's Imagen guide" as live seed behaviour with no deprecation label. The cited page carries a deprecation notice. Its table maps every Imagen 3 and Imagen 4 generate endpoint it lists to `gemini-2.5-flash-image`, and it tells users to move before June 30, 2026, which is before the retrieval date. This is the file's only seed claim for Google. Nothing says whether the Nano Banana models in C1.2 and C6.1 take a seed, and that gap is not in the open questions. | A spec author choosing a Nano Banana model reads C2.1 as "Google supports repeatable seeds" and designs a stored seed around it. The evidence is for a deprecated product line. Card question 2 is unanswered for Google's current models. |
| 3 | High | image-consistency.md:58, also :55 (C2.4) and :124 | "None of these pages says that one seed keeps one style across different prompts" conflicts with the paper cited for C2.4. Section 3.4 of arXiv 2405.14828v2 says "certain seed groups consistently generate grayscale images irrespective of the prompt" and that "individual seeds exhibit distinct tendencies in style generation across varying prompts". C2.4 reports the grey images, skies and borders but drops the "across prompts" part, which is exactly what question 2 asks. Line 124 repeats "No source read says so (C2)". The paper does not promise a full style lock, and it studied only Stable Diffusion 2.0 and SDXL Turbo. The brief's narrower "no provider page" wording at line 23 is not contradicted. | A spec author concludes there is no published evidence of seed-linked style across prompts and drops the seed test, although a source in the file reports a partial effect. |
| 4 | Medium | image-consistency.md:53 (C2.2), also :23 | C2.2 says "Ideogram (`seed`)" without a version, but its source is the Ideogram 3.0 endpoint only. The Ideogram 4.5 remix page, cited for C5.1, has no `seed` request parameter; `seed` appears only in the response. | A reader who picks a 4.x model for its price plans to send a seed. I checked only the 4.5 remix page, not 4.5 or 4.6 generate. |
| 5 | Medium | image-consistency.md:80 (C4.4) | For Black Forest Labs, the file never says whether a batch job or batch discount exists, and the gap is not in the open questions. Every other provider has a batch statement. The cited page also limits `flux-kontext-max` to 6 active tasks, which is not mentioned. | Question 4 asks for batch cost per provider, so a cost card has no answer for FLUX. |
| 6 | Medium | image-consistency.md:78 (C4.2) | "Finish within 24 hours" reads as a guarantee. OpenAI's batch page says batches "that do not complete in time eventually move to an `expired` state". | A pipeline built on this claim has no path for an expired batch. |
| 7 | Low | image-consistency.md:89 (C5.1) | The direction of Ideogram's `image_weight` is missing. Higher means closer to the source, the reverse of Recraft's `strength`, which sits beside it. | A reader may set it backwards. |
| 8 | Low | image-consistency.md:67 (C3.4), :117 (C7.5), :3-5 | Some labels are off. DreamBooth is a paper inside a row marked `Vendor`. C7.5 is the project's own laptop test but is marked `Calc`, while the header says everything here is "not what we saw". C3.4 does not say that Ideogram's custom training sits on the v1 API and, judging by its endpoint paths, applies to Ideogram 3 only. | No failure scenario beyond confusion about the type of evidence. |

Notes:
- Opened: nearly every page cited in C1 to C7, including the claims listed in the brief. WebFetch returns a model's extract, so quotes are fragments. Google's `ai.google.dev` links now redirect to `aistudio.google.com`, and I followed them there.
- Matched their sources: C1.1 to C1.6, C2.3, C2.5, C3.1 to C3.4, C3.6, C4.1, C4.3 to C4.7, C5.1 to C5.6, C6.1 to C6.6 and C7.2 to C7.4, apart from the omissions above. The negatives also held: no seed in the OpenAI guide, the OpenAI edit reference or the FLUX 3.1 reference; no Ideogram batch endpoint; 2.6 batch "Not supported" on both model pages while the price list gives batch prices.
- C7.1 arithmetic is correct: 8.67, 17.34 and 34.68 cm; A5 is 1748×2480 pixels, or 4.34 MP. KDP's "at least 300 DPI" is confirmed. C7.5 matches `pdf-rendering` C7.3 and C7.4 and is honestly tagged `UNVERIFIED`.
- Structure passes: sources and one retrieval date, clusters of 3 to 7, priority-sorted index, 138 lines, no recommendations. The new rows in `research/INDEX.md` are accurate.
- Not checked: the Midjourney pages, the full text of the C3.5 and DreamBooth papers (abstracts only), the BFL LoRA guide beyond its `llms.txt` entry, the values inside OpenAI's price calculator, and any generated image.
```

**Fixes after round 1** (Critical and High only)

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | Yes: Ideogram 4.6 is $0.008 in our own C6.5, and Recraft's price page lists V4 Pro at $0.25 | Brief now says $0.008 to $0.25, limited to the models in C6; C6.6 adds V4 Pro and V4.1 Pro | Read every 2K price in C6 and Recraft's full price and size tables |
| 2 | Yes: the page calls the Imagen endpoints deprecated | C2.1 is marked "Deprecated models only"; Google's current models are described after the table and listed as open | Searched the Gemini image guide, the model page and the API reference for "seed" |
| 3 | Yes: section 3.4 of the paper says so | C2.4, the note, the brief and the open question now report the partial effect and its limits | Read section 3.4 in the full paper |

Findings 4 to 8 are in `p1-12-image-consistency-follow-ups`.

- Round 2: 2026-12-19, independent `reviewer-research` agent

```
VERDICT: PASS

Zero Critical, zero High. All three round 1 High findings are fixed in the file.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | image-consistency.md:25 (brief, Q4) | The brief says more than its claims. "OpenAI and Google offer half-price batch jobs that take up to 24 hours" drops two limits. C4.2 says OpenAI's pages disagree on whether the 2.6 models support batch at all. C4.3 says Google only *aims* for 24 hours; Google's batch page calls it a "target" and says a job expires after "more than 48 hours" running or pending. | A cost card that quotes the brief halves the price of GPT-Image-2.6, although its model page says batch is "Not supported". It may also treat 24 hours as a hard limit. |
| 2 | Medium | image-consistency.md:111 (C6.6), introduced by the fix | "Without a custom style, the 2K models cost more: V4.1 Pro $0.21 and V4 Pro $0.25" ties the price to having a style. It depends on the model. Recraft's V4 Styles page says the other V4 and V4.1 models (except V4.1 Flash V2) also accept styles, "at that model's own price". Both figures are correct. | A reader budgets V4.1 Pro with a book's `style_id` at $0.10 an image. The real price is $0.21. |
| 3 | Medium | image-consistency.md:52 (C2.1) | The new label is right but incomplete. The migration target it names, `gemini-2.5-flash-image`, is itself deprecated: Google's deprecations page gives shutdown on 15 March 2027, replaced by `gemini-3.1-flash-lite-image`. Google's Gemini API docs also now say "Imagen models are shut down", not only deprecated. | A reader takes `gemini-2.5-flash-image` as Google's current replacement and tests a model with three months left. |

Notes:
- Price range tested against every row of C6 and correct at both ends. Imagen label, date and the note on Google's current models hold. The partial effect of seeds is reported in C2.4, the brief, the note and the open question.
- No other unlabelled deprecated or preview model found. Findings 4 to 8 of round 1 were not graded too low. For finding 5, https://docs.bfl.ai/quick_start/pricing.md says "Batch requests multiply the base cost by the number of images" and mentions no discount.
- Rows 1 to 3 are not covered by p1-12's current criteria.
- Not checked: Midjourney, Hugging Face (C2.5), the C3.5 and DreamBooth papers, KDP (C7.1), Google's and Ideogram's rate limits, the remix and upscale pages (C5.1, C5.6), our own laptop test (C7.5), and any generated image. WebFetch returns a model's extract, so "no seed mention" is strong but not proven.
```


## Handoff log

- 2026-12-19 phase-0-setup: card created.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: claimed.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: wrote research/image-consistency.md (7 clusters, 41 claims) from provider pages and papers. No image was generated. Next: independent review by `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. image-consistency.md ready for round 1
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to in-progress/. round 1 FAIL: fixing three High findings
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: fixed the three High findings from round 1; the rest are in p1-12. Next: round 2 by a fresh `reviewer-research`.
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to review/. round 1 High findings fixed; ready for round 2
- 2026-12-19 s-Prashants-MacBook-Pro-312bee73: released to done/. round 2 PASS
