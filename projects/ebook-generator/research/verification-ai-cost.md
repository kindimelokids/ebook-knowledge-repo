# Verification — AI cost

> One row for each of the 36 claims in [ai-cost.md](ai-cost.md), checked by 7 separate agents, one per
> cluster. The claims corrected on 21 December 2026 were checked again by fresh agents, named `-r2`. How it was
> done: [verification-log.md](verification-log.md). A spec may cite a claim that is
> `CONFIRMED`, or `PARTIAL` in the form that holds. Nothing else.

## INDEX
1. [What does not hold](#what-does-not-hold) — read it before you cite a `PARTIAL` claim
2. [Rows](#rows) — verdict and evidence per claim
3. [Notes](#notes) — limits of rows that passed

**Counts:** 18 `CONFIRMED` · 10 `PARTIAL` · 0 `CONTRADICTED` · 8 `UNSOURCED`. Open findings: 0.

**Corrected since the first pass, and checked again:** C1.6, C4.4.

## What does not hold

**Finding** is the severity by the table in the research skill, or why there is none. "None" means: no spec would rely on the part that fails, or the claim says so itself, or it is tagged `UNVERIFIED`.

| Claim | Verdict | What does not hold | What holds | Finding |
|---|---|---|---|---|
| C1.3 | PARTIAL | $0.25 is for text, image and video; audio input is $0.50 | All other prices | None: the product sends no audio |
| C3.1 | PARTIAL | Google names no language | About 4 characters a token at both | None: the number holds |
| C3.5 | PARTIAL | That thinking "cannot be read off a price list" has no source | The three sums; that thinking comes on top (C1.5) | None: only the sums would be used |
| C3.6 | PARTIAL | "Divide differently": the page says other languages "can have" other ratios. "For English only" is our own conclusion | That the ratio can differ by language | None: it only narrows where the sums may be used |
| C4.1 | PARTIAL | That the code layer calls no AI model is only implied by "programmatic" | The checks in the code layer; with no call, no token cost | None: KICKOFF §3 sets the code layer against the AI judge, so a spec already has to keep them apart |
| C5.4 | PARTIAL | ₹61.8 for Nano Banana Pro in batch is our inference | Every other price | None: the claim says so itself |
| C5.6 | PARTIAL | Every rupee figure rests on C3.4, so on C3.3. C1.5 does give an A5 figure, about 100 words a page | The words a page taken from `book-design` C1.1 to C1.4 | None: tagged |
| C6.3 | PARTIAL | OpenAI's 1.25 times is for GPT-5.6 and later; earlier models pay nothing to store | Claude and Gemini 4 | None: C1 prices only GPT-6 and later, for which it holds |
| C6.6 | PARTIAL | The batch saving of ₹18.4 rests on C5.2, so on C3.3 | The prompt cost with and without reuse, and the ₹3.1 saved | None: tagged |
| C7.1 | PARTIAL | The response does not name the European Central Bank | The rate, its date, and ₹20 = $0.2167 | None: the rate holds |

Also `UNSOURCED`, and tagged `UNVERIFIED` in the research file, so no finding: C3.3, C3.4, C4.2, C4.3, C4.4, C5.1, C5.2, C5.3.

## Rows

| Claim | Verdict | Verifier | Date | Evidence quote (≤25 words) |
|---|---|---|---|---|
| C1.1 | CONFIRMED | ai-cost-C1 | 2026-12-20 | "Claude Haiku 5.5 is priced by prompt length: a request whose prompt is over 100,000 tokens pays higher prices." |
| C1.2 | CONFIRMED | ai-cost-C1 | 2026-12-21 | "Above 272,000 input tokens, Long rates apply to all input and output tokens in that request."; Luna "$0.10", "$0.50"; Astra "$8.00", "$40.00" |
| C1.3 | PARTIAL | ai-cost-C1 | 2026-12-21 | Gemini 3.1 Flash-Lite input: "$0.25 (text / image / video)"; "$0.50 (audio)" |
| C1.4 | CONFIRMED | ai-cost-C1 | 2026-12-21 | "$0.75 through December 31, 2026. $1.50 starting January 1, 2027."; "$3.75 through December 31, 2026. $7.50 starting January 1, 2027." |
| C1.5 | CONFIRMED | ai-cost-C1 | 2026-12-20 | Claude: "Tokens Claude uses while thinking (billed as output tokens)". OpenAI: "are billed as output tokens". Google: "Output price (including thinking tokens)". |
| C1.6 | CONFIRMED | ai-cost-C1-r2 | 2026-12-21 | "invite-only and gives you 50% off Standard token rates" ... "Google may use your prompts and responses on participating models to improve our products." |
| C2.1 | CONFIRMED | ai-cost-C2 | 2026-12-21 | "Equivalent to $0.0336 per 1K image," "$0.0504 per 2K image," "$0.113 per 4K image"; batch "$0.0168 per 1K image"; Pro "$0.134 per 1K/2K image" |
| C2.2 | CONFIRMED | ai-cost-C2 | 2026-12-21 | Klein "$0.009/img", "$0.014/img"; Fast "$0.015", "$0.04"; Quality "$0.03", "$0.06"; "25% off until 31 Dec" |
| C2.3 | CONFIRMED | ai-cost-C2 | 2026-12-21 | "Ideogram 4.6, no source images"; "$0.008 very low, $0.03 low, $0.06 medium, $0.10 high up to 2K" |
| C2.4 | CONFIRMED | ai-cost-C2 | 2026-12-21 | "Attaching references to a generation creates a style and charges $0.005"; "Reusing the returned `style_id` costs generation only."; "but not V4.1 Flash V2" |
| C2.5 | CONFIRMED | ai-cost-C2 | 2026-12-21 | 2.5: "$30 per million image output tokens"; 2.6: "Image output costs $30 per million billable tokens."; GPT-Image-2 "$0.006", "$0.053", "$0.211"; "Status: Deprecated" |
| C3.1 | PARTIAL | ai-cost-C3 | 2026-12-20 | OpenAI: "1 token is approximately 4 characters."; Google: "For Gemini models, a token is equivalent to about 4 characters." |
| C3.2 | CONFIRMED | ai-cost-C3 | 2026-12-20 | "approximately 30 percent more tokens for the same text than earlier models, on which a token represents approximately 3.5 English characters" |
| C3.3 | UNSOURCED | ai-cost-C3 | 2026-12-20 | own test |
| C3.4 | UNSOURCED | ai-cost-C3 | 2026-12-20 | Right, but rests on C3.3 (5.46, 19%): 5.46 × 1.19 ÷ 4 = 1.62; ÷ 3.5 × 1.3 = 2.41 |
| C3.5 | PARTIAL | ai-cost-C3 | 2026-12-20 | Right, on C1.1 and C1.5: 0.001 MTok × $0.50, $10, $20. All but "cannot be read off a price list": no source |
| C3.6 | PARTIAL | ai-cost-C3; lowered by the session, 2026-12-21 | 2026-12-20 | "other languages can have different relationships between characters, words, and tokens." |
| C4.1 | PARTIAL | ai-cost-C4 | 2026-12-20 | "programmatic checks (counts, required sections, MCQ answers, readability, disclaimers) + independent LLM judge"; "no AI model" is only implied |
| C4.2 | UNSOURCED | ai-cost-C4 | 2026-12-20 | Right, but rests on C3.4 (C3.3): 26,244 × $0.10/M + 5,000 × $0.50/M = $0.0051 = ₹0.5 |
| C4.3 | UNSOURCED | ai-cost-C4 | 2026-12-20 | Right, but rests on C3.4 (C3.3): 34,133 in, 5,000 out = ₹10.9 Sonnet, ₹21.8 Opus, ₹43.7 Fable |
| C4.4 | UNSOURCED | ai-cost-C4-r2 | 2026-12-21 | Right (one of ten = a tenth), but rests on our own retry rule: one more writing and judge pass. No source |
| C5.1 | UNSOURCED | ai-cost-C5 | 2026-12-21 | Right, but rests on C3.4 (C3.3): Luna ₹1.41, Haiku ₹1.84, Gemini Flash-Lite ₹4.01 and ₹6.18 |
| C5.2 | UNSOURCED | ai-cost-C5 | 2026-12-21 | Right, but rests on C3.4 (C3.3): Terra ₹14.07, Hydrogen ₹21.11, Flash ₹10.56, Sol ₹28.15, Sonnet ₹36.89 |
| C5.3 | UNSOURCED | ai-cost-C5 | 2026-12-21 | Right, but rests on C3.4 (C3.3): Neon ₹42.22, Carbon ₹56.30, Opus ₹73.77, Astra ₹112.59, Fable ₹147.55 |
| C5.4 | PARTIAL | ai-cost-C5 | 2026-12-21 | Right, on C2.1 to C2.4 and C7.1: all but the ₹61.8 batch price, our inference. Pro: "$0.134 per 1K/2K image" |
| C5.5 | CONFIRMED | ai-cost-C5 | 2026-12-21 | Right, on C1.1, C1.2, C1.5 and C7.1: 10,000 tokens × $0.50, $10, $20 per MTok = ₹0.46, ₹9.23, ₹18.46 |
| C5.6 | PARTIAL | ai-cost-C5 | 2026-12-21 | Right, but every rupee figure rests on C3.4 (C3.3). Only the words a page hold: 225 to 330, 210 to 400 |
| C6.1 | CONFIRMED | ai-cost-C6 | 2026-12-21 | Anthropic: "Batches expire if processing does not complete within 24 hours"; Google: "running or pending for more than 48 hours" |
| C6.2 | CONFIRMED | ai-cost-C6 | 2026-12-21 | Anthropic: "Claude Opus 5.5 and Claude Sonnet 5.5 are priced at 0.05x"; Google, Gemini 3.8 Flash row: "90% (all tiers)" |
| C6.3 | PARTIAL | ai-cost-C6 | 2026-12-21 | OpenAI: "For GPT-5.6 and later, cache writes cost 1.25× the standard, uncached input-token rate for the default 30-minute lifetime"; Google: "no cache-write charges for now" |
| C6.4 | CONFIRMED | ai-cost-C6 | 2026-12-21 | OpenAI: "The minimum cacheable prompt length is 1,024 tokens for GPT-5.6 and later"; Anthropic: "Cache hits require 100 percent identical prompt segments"; Google: "4,096" |
| C6.5 | CONFIRMED | ai-cost-C6 | 2026-12-21 | "A cache entry becomes available only after the first response starts. To get cache hits on parallel requests, wait for the first response" |
| C6.6 | PARTIAL | ai-cost-C6 | 2026-12-21 | Right, all but the batch saving (₹18.4), which rests on C5.2 (C3.3): $0.040 to $0.0068 or $0.0098; saves ₹3.1 |
| C7.1 | PARTIAL | ai-cost-C7 | 2026-12-20 | `{"amount":1.0,"base":"USD","date":"2026-12-18","rates":{"INR":92.31}}` |
| C7.2 | CONFIRMED | ai-cost-C7 | 2026-12-20 | 2025-12-23 `89.56` (lowest), 2026-05-20 `96.83` (highest), 2026-12-18 `92.31` (last); mean of the 255 daily values: 93.87 |
| C7.3 | CONFIRMED | ai-cost-C7 | 2026-12-20 | Anthropic: "All payments are in USD." Google: "new self-serve signups in Brazil and India now use local currencies (BRL and INR)." |

## Notes

- **Every text cost of a whole book rests on C3.3, a count of one sample paragraph of our own.** A spec may cite the prices (C1, C2) and the image costs (C5.4), but not the rupees per book. Two of those rows are `PARTIAL`: ₹61.8 for Nano Banana Pro in batch is our inference (C5.4), and $0.25 for Gemini 3.1 Flash-Lite is not for audio input (C1.3).
- C2.3: the cited page copies the prices as of 15 November 2026 and calls another page the current source.
- C7.2: the mean is a sum over 255 daily values, done again by the verifier.
- C4.4 is now tagged and marked as our own assumption. The sum is right at any token price, if the chapters are of equal length and the retry passes.
- C1.6: the page calls the Contributor tier a paid one only through the heading of its column.
