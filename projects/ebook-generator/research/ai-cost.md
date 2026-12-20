# Research — AI cost per book

> Cards `p1-05`, `p1-13`, `p1-15`, `p1-16`, `p1-17` and `p1-22` (2026-12-21). Sources retrieved **2026-12-19**; those behind the later corrections
> were re-read on **2026-12-20**. Checked by a second party: the verdict on each claim is in [verification-ai-cost.md](verification-ai-cost.md). **Nothing here is a measured cost.** No AI model was called. Every
> rupee figure is arithmetic from list prices and the assumptions in C3. The measured cost
> model is Phase 4's job.

## INDEX
1. [Answers in brief](#answers-in-brief) — read this first; each line names its claims
2. [C5 — A worked 100-page book](#c5--a-worked-100-page-book) — when testing the ₹20 target
3. [C1 — Text prices](#c1--text-prices) and [C2 — Image prices](#c2--image-prices) — when changing a model in the sums
4. [C3 — Tokens per chapter](#c3--tokens-per-chapter) — when the book's length or structure changes
5. [C4 — Validator pass](#c4--validator-pass) — when designing the quality checks
6. [C6 — Caching and batching](#c6--caching-and-batching) — when looking for savings
7. [C7 — Rupees and dollars](#c7--rupees-and-dollars) — when converting any price
8. [Open questions](#open-questions--needs-measurement)
9. [Questions this file answers](#questions-this-file-answers) and [how to read the tables](#how-to-read-the-tables)

## Answers in brief

| Question | Answer | Claims |
|---|---|---|
| 1. Text prices? | Output costs from $0.50 to $40 per million tokens among the models listed; thinking tokens are charged as output | C1 |
| 2. Image prices? | From $0.007 (Recraft V4.1 Flash V2) to $0.134 (Nano Banana Pro) for one image of about 1K, among the current models with a price per image in C2 | C2 |
| 3. Tokens per chapter? | By calculation, a 1,000-word chapter in JSON is about 1,620 output tokens on GPT or Gemini and 2,410 on current Claude models, before any thinking. `UNVERIFIED`: both rest on our own sample text (C3.3) | C3 |
| 4. Validator cost? | By calculation, one AI check of a 10,000-word book costs from ₹0.5 (GPT-6 Luna) to ₹44 (Claude Fable 5.2), or ₹22 on Claude Opus 5.5, before any thinking. `UNVERIFIED`, as it rests on C3.3. Checks done by our own code use no AI tokens | C4 |
| 5. Savings? | Batch jobs halve the price but have no promised finish time. Anthropic says most end within 1 hour, and Google says most end well before its 24-hour target. Unfinished jobs are cut off at 24 hours (Anthropic, OpenAI) or 48 (Google). Cached input costs 90% to 97.5% less. Neither caching nor prompt reuse lowers the cost of output | C6 |
| 6. Rupee rate? | ₹92.31 to the dollar, the European Central Bank rate for 18 December 2026. Over the past year it ran from ₹89.56 to ₹96.83 | C7 |

**On the ₹20 target:** ₹20 is $0.217. In the worked book, with no thinking, text and one
check cost from ₹1.4 (GPT-6 Luna) to ₹147.5 (Claude Fable 5.2), over every text model in C1. Ten
images cost from ₹6.5 (Recraft V4.1 Flash V2) to ₹123.7 (Nano Banana Pro). The text figures are
`UNVERIFIED`, because they rest on our own sample text in C3.3. Some pairs of models come in
under ₹20 and some do not. The sums leave out thinking, retries, tax and everything that is
not AI.

## How to read the tables

**Kind:** `Vendor` = a company's published price or statement. `Calc` = arithmetic from the
claims named. `Rate` = a published exchange rate. `Own` = our own count, with the setup given.
**Confidence** is how clearly the source supports the claim. MTok = one million tokens.

## C1 — Text prices

Standard pay-as-you-go API prices per MTok, in US dollars.

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C1.1 | Claude, input / output: Haiku 5.5 $0.10 / $0.50 for prompts up to 100,000 tokens ($0.50 / $2.50 above that); Sonnet 5.5 $2 / $10; Opus 5.5 $4 / $20; Fable 5.2 $8 / $40 | https://platform.claude.com/docs/en/about-claude/pricing.md | Vendor | High |
| C1.2 | OpenAI, for requests up to 272,000 input tokens: GPT-6 Luna $0.10 / $0.50; GPT-6.1 Terra $1 / $5; GPT-6.2 Sol $2 / $10; GPT-6.3 Astra $8 / $40. Longer requests cost more | https://developers.openai.com/api/docs/pricing.md | Vendor | High |
| C1.3 | Google: Gemini 3.1 Flash-Lite $0.25 / $1.50; 3.5 Flash-Lite $0.30 / $2.50; Gemini 4 Hydrogen $1.50 / $7.50; Neon $3 / $15; Carbon $4 / $20 | https://aistudio.google.com/docs/pricing.md | Vendor | High |
| C1.4 | **A dated price rise.** Gemini 3.8 Flash is $0.75 / $3.75 until 31 December 2026, then $1.50 / $7.50 | https://aistudio.google.com/docs/pricing.md | Vendor | High |
| C1.5 | All three charge thinking (reasoning) tokens as output tokens. Claude charges for them even when they are hidden from the reply | https://platform.claude.com/docs/en/build-with-claude/thinking-steering-and-cost.md · https://developers.openai.com/api/docs/guides/reasoning.md · https://aistudio.google.com/docs/pricing.md | Vendor | High |
| C1.6 | Google has a free tier for some models, but its batch table says free-tier data is used to improve its products. Standard, Batch, Flex and Priority data on the paid tier is not. One paid tier is the exception: in the Contributor tier, which is by invitation only and takes 50% off the Standard token rates, Google may use prompts and responses to improve its products | https://aistudio.google.com/docs/pricing.md | Vendor | High |

## C2 — Image prices

Output price for one image. `image-consistency` C6 has more sizes and models.

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C2.1 | Google Nano Banana 3: $0.0336 at 1K, $0.0504 at 2K, $0.113 at 4K; half in batch. Nano Banana Pro: $0.134 at 1K or 2K | https://aistudio.google.com/docs/pricing.md | Vendor | High |
| C2.2 | Black Forest Labs at 1K: FLUX 3 Image Klein $0.009, FLUX 3.1 Image Fast $0.015, Quality $0.03. At 2K: $0.014, $0.04 and $0.06. These leave out a 25% discount on the 3.1 models that ends on 31 December | https://bfl.ai/pricing | Vendor | High |
| C2.3 | Ideogram 4.6, up to 2K with no source images: $0.008 very low, $0.03 low, $0.06 medium, $0.10 high | https://developer.ideogram.ai/v2/ideogram-api/models.md | Vendor | High |
| C2.4 | Recraft V4 Styles: $0.035 at 1K, $0.10 for the Pro model at 2K, plus $0.005 each time a style is created, which includes sending reference images with a request. Reusing a saved `style_id` adds nothing. V4.1 Flash V2, which takes no style: $0.007 at 1K | https://www.recraft.ai/docs/api-reference/pricing.md · https://www.recraft.ai/docs/api-reference/appendix.md · https://www.recraft.ai/docs/api-reference/models/recraft-v4-styles.md · https://www.recraft.ai/docs/api-reference/styles.md | Vendor | High |
| C2.5 | OpenAI's GPT-Image-2.5 and 2.6 are charged by token ($30 per MTok of image output) with no price per image. The older GPT-Image-2, now deprecated, cost $0.006, $0.053 or $0.211 at 1024×1024 for low, medium or high | https://developers.openai.com/api/docs/guides/image-generation.md · https://developers.openai.com/api/docs/models/gpt-image-2.md | Vendor | High |

A 1K image prints 8.7 cm wide at 300 DPI and a 2K image 17.3 cm (`image-consistency` C7.1).

## C3 — Tokens per chapter

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C3.1 | OpenAI and Google both say a token is about 4 characters of English | https://help.openai.com/en/articles/4936856-what-are-tokens-and-how-to-count-them · https://aistudio.google.com/docs/tokens.md | Vendor | High |
| C3.2 | Claude: about 3.5 English characters a token on older models. From Claude 4.7 on, the same text makes about 30% more tokens | https://platform.claude.com/docs/en/about-claude/glossary.md | Vendor | High |
| C3.3 | `UNVERIFIED` — Our one sample paragraph and its headings average about 5.46 characters a word, spaces included. Storing it as JSON adds 13% to 26% when compact (19% in the middle case) and 30% to 56% when indented | own count, setup below | Own | Low |
| C3.4 | `UNVERIFIED` — Output tokens for a chapter of **N** words in compact JSON: GPT and Gemini N × 5.46 × 1.19 ÷ 4 = **1.62 N**. Current Claude N × 5.46 × 1.19 ÷ 3.5 × 1.3 = **2.41 N**. For 1,000 words: 1,624 and 2,413. For 10,000 words: 16,244 and 24,133 | C3.1, C3.2, C3.3 | Calc | Low |
| C3.5 | Thinking comes on top and cannot be read off a price list. Each 1,000 thinking tokens cost $0.0005 at $0.50 per MTok, $0.01 at $10 and $0.02 at $20 | C1.1, C1.5 | Calc | High |
| C3.6 | Other languages divide into tokens differently, so these sums are for English only | https://help.openai.com/en/articles/4936856-what-are-tokens-and-how-to-count-them | Vendor | High |

**C3.3 setup, to repeat it.** We built one JSON object per sample chapter, then divided its
characters by those of the text a reader sees. The sample paragraph **P** is:

> Saving is easier when the money leaves your account before you can spend it. Set up an automatic transfer for the day after your salary arrives, even if the amount is small. After three months, look at the balance and raise the amount a little. The habit matters more than the size of the first transfer.

`P[:n]` is its first n characters. The object, with `i` counting from 0 in each list:

```
{"chapter_id":"ch-03","number":3,"title":"Make saving automatic","summary":P[:160],
 "sections":[{"id":"s{i}","heading":"Set the date and the amount","blocks":[
   {"type":"paragraph","text":P},   … then one image per section:
   {"type":"image","image_id":"img-{i}","alt":"A phone showing a transfer","caption":"Set it once"}]}],
 "tips":[{"id":"t{i}","text":P[:120]}],
 "mcqs":[{"id":"q{i}","question":"When should the transfer happen?",
   "options":["On payday","The day after payday","At month end","Whenever you remember"],
   "answer_index":1,"explanation":P[:110]}],
 "qna":[{"id":"a{i}","question":"What if my income changes every month?","answer":P[:200]}]}
```

| Sample | Sections × paragraphs | MCQs, tips, Q&A | Words | Compact | Indented by 2 |
|---|---|---|---|---|---|
| Long paragraphs | 4 × 10 | 0, 0, 0 | 2,329 | +13% | +30% |
| Middle case | 4 × 6 | 10, 5, 5 | 2,138 | +19% | +42% |
| Short blocks, many quizzes | 6 × 2 | 20, 10, 10 | 2,199 | +26% | +56% |

Words are counted by splitting on spaces, so a word cut short by `P[:n]` still counts. The JSON is
written by Python's `json.dumps`: compact with `separators=(",",":")`, indented with `indent=2`.
Reader text = every string except `id`, `type`, `image_id` and `chapter_id`, joined by spaces. The
real book format does not exist yet, so its share will differ.

## C4 — Validator pass

KICKOFF §3 asks for two layers: checks by our own code, and an independent AI judge.
Assumed for the judge: it reads the whole book once, chapter by chapter, with 1,000 tokens of
instructions each time, and writes a 500-token report on each of 10 chapters. No thinking.

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C4.1 | The code layer (counts, required sections, quiz answers, disclaimers) calls no AI model, so it adds no token cost | KICKOFF §3 | Calc | High |
| C4.2 | `UNVERIFIED` — One judge pass over a 10,000-word book, GPT-6 Luna: (16,244 + 10,000) × $0.10 + 5,000 × $0.50, per MTok = $0.0051 = **₹0.5** | C1.2, C3.4, C7.1 | Calc | Low |
| C4.3 | `UNVERIFIED` — The same on Claude Sonnet 5.5: (24,133 + 10,000) × $2 + 5,000 × $10 = $0.118 = **₹10.9**. On Claude Opus 5.5: $0.237 = **₹21.8**. On Claude Fable 5.2, the dearest here: $0.473 = **₹43.7** | C1.1, C3.4, C7.1 | Calc | Low |
| C4.4 | `UNVERIFIED` — Our own assumption, with no source: each chapter that fails costs one more writing pass and one more judge pass for that chapter. Only if that holds does one failed chapter in ten add about a tenth to the text cost of the worked book. A retry that also sends the failed text or the judge's report costs more | C5 setup | Calc | Low |

## C5 — A worked 100-page book

**Assumed book:** 100 A5 pages at 100 words a page (`book-design` C1.5, one seller's own
table), so 10,000 words in 10 chapters. Each chapter's writing prompt is 2,000 tokens. The same
model writes and judges (C4). 10 images. One attempt at everything, no thinking.

Total = writing output (C3.4) + 20,000 prompt tokens + the judge pass, converted at C7.1.
Every row tagged `UNVERIFIED` rests on C3.3. C5.1 to C5.3 cover every text model in C1.

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C5.1 | `UNVERIFIED` — Text and one check, lowest-priced models: GPT-6 Luna **₹1.4**, Claude Haiku 5.5 **₹1.8**, Gemini 3.1 Flash-Lite **₹4.0**, Gemini 3.5 Flash-Lite **₹6.2** | C1, C3.4, C4 | Calc | Low |
| C5.2 | `UNVERIFIED` — Middle models: GPT-6.1 Terra **₹14.1**, Gemini 4 Hydrogen **₹21.1**, Gemini 3.8 Flash the same at its 2027 price and **₹10.6** until then, GPT-6.2 Sol **₹28.1**, Claude Sonnet 5.5 **₹36.9** | C1, C3.4, C4 | Calc | Low |
| C5.3 | `UNVERIFIED` — Higher-priced models: Gemini 4 Neon **₹42.2**, Gemini 4 Carbon **₹56.3**, Claude Opus 5.5 **₹73.8**, GPT-6.3 Astra **₹112.6**, Claude Fable 5.2 **₹147.5** | C1, C3.4, C4 | Calc | Low |
| C5.4 | Ten images: Recraft V4.1 Flash V2 **₹6.5**, Ideogram 4.6 very low **₹7.4**, FLUX 3 Image Klein 1K **₹8.3**, FLUX 3.1 Fast 1K **₹13.8**, Nano Banana 3 1K **₹31.0** (**₹15.5** in batch), the same at 2K **₹46.5**, Nano Banana Pro **₹123.7**. In batch that would be **₹61.8**, which is our inference: the model page lists batch as supported and C6.1 gives half price, but the price page shows no batch price for this model | C2, C6.1, C7.1, https://aistudio.google.com/docs/models/gemini-3-pro-image.md | Calc | Medium |
| C5.5 | Thinking adds to the text cost: 1,000 thinking tokens a chapter while writing adds ₹0.5 on Luna or Haiku, ₹9.2 on Sonnet 5.5 or GPT-6.2 Sol, and ₹18.5 on Opus 5.5 | C3.5, C7.1 | Calc | Medium |
| C5.6 | `UNVERIFIED` — Only part of the text cost grows with words: writing the chapters, and the judge reading them. The prompt (2,000 tokens), the judge's instructions (1,000) and its report (500) are fixed per chapter. `book-design` C1 gives no full-text figure for A5; its nearest size is 5.5×8.5 in, where the typical figures in C1.1 to C1.4 run from 225 to 330 words a page. At 290, our pick (the average in C1.2 and the rule of thumb in C1.3), the same 100 pages would hold 29,000 words. Kept in 10 chapters, the cost rises to **₹3.1** on GPT-6 Luna and **₹87.7** on Claude Sonnet 5.5, about 2.2 and 2.4 times C5.1 and C5.2. From 225 to 330 words a page, Sonnet 5.5 runs from ₹70.3 to ₹98.4. Over the wider range that C1.2 calls common, 210 to 400, it runs from ₹66.3 to ₹117.1 | `book-design` C1.1 to C1.4; here C1.1, C1.2, C3.4, C4, C7.1 | Calc | Low |

Left out: thinking, retries, the style reference picture, reference images sent with each
request, tax, payment fees, PDF rendering (`pdf-rendering` C5), storage and hosting.

## C6 — Caching and batching

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C6.1 | **Batch:** Anthropic, OpenAI and Google each charge half price for input and output. Anthropic says most batches finish within 1 hour, but a batch can take up to 24 hours and expires after that. OpenAI's window is also 24 hours, then unfinished requests are cancelled. Google's 24 hours is a target, and it says most jobs are "much quicker"; a job expires, with no results, after running or waiting for more than 48 hours | https://platform.claude.com/docs/en/build-with-claude/batch-processing.md · https://developers.openai.com/api/docs/guides/batch.md · https://aistudio.google.com/docs/batch-api.md | Vendor | High |
| C6.2 | **Cached input, price of a repeat read:** Claude Opus and Sonnet 5.5 5% of normal, Fable 5.2 2.5%, Haiku 5.5 10%. GPT-6.1 to 6.3 5%, GPT-6 Luna 10%. Gemini 4 5%, Gemini 3.8 Flash 10% | https://platform.claude.com/docs/en/about-claude/pricing.md · https://developers.openai.com/api/docs/pricing.md · https://aistudio.google.com/docs/caching.md | Vendor | High |
| C6.3 | **Storing costs extra:** Claude charges 1.25 times the input price to store for 5 minutes, or 2 times for 1 hour. OpenAI charges 1.25 times for 30 minutes. Gemini 4 is free to store until 12 January 2027, then 1.25 times, batch jobs excepted | https://platform.claude.com/docs/en/about-claude/pricing.md · https://developers.openai.com/api/docs/guides/prompt-caching.md · https://aistudio.google.com/docs/caching.md | Vendor | High |
| C6.4 | **Smallest text that can be cached:** 512 tokens on the Claude 5.5 models, 1,024 on GPT-5.6 and later, 4,096 on Gemini 4 and 3.8 Flash. Only an identical opening part of the prompt is reused | https://platform.claude.com/docs/en/build-with-claude/prompt-caching.md · https://developers.openai.com/api/docs/guides/prompt-caching.md · https://aistudio.google.com/docs/caching.md | Vendor | High |
| C6.5 | On Claude, requests sent at the same moment do not share a cache: it is ready only once the first reply starts | https://platform.claude.com/docs/en/build-with-claude/prompt-caching.md | Vendor | High |
| C6.6 | `UNVERIFIED` — Prompt reuse in the worked book: if all 2,000 prompt tokens repeat across 10 chapters on Sonnet 5.5, the prompt cost falls from $0.040 to $0.0068. This uses the 5-minute storage price and assumes that chapters 2 to 10 all reuse the stored text; at the 1-hour price it is $0.0098. That saves ₹3.1 of ₹36.9. Batch would save ₹18.4 | C1.1, C5.2, C6.2, C6.3 | Calc | Low |

## C7 — Rupees and dollars

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C7.1 | Rate used here: **₹92.31 = $1**, dated 18 December 2026, from Frankfurter's European Central Bank data. So ₹20 = $0.2167 | https://api.frankfurter.dev/v1/latest?base=USD&symbols=INR | Rate | High |
| C7.2 | From 19 December 2025 to 18 December 2026 the same source ran from ₹89.56 to ₹96.83, with a mean of ₹93.87. Across that range ₹20 is worth $0.207 to $0.223 | https://api.frankfurter.dev/v1/2025-12-19..2026-12-18?base=USD&symbols=INR | Rate | High |
| C7.3 | Anthropic's price page says all payments are in US dollars. Google says new self-serve accounts in India are now billed in INR | https://platform.claude.com/docs/en/about-claude/pricing.md · https://aistudio.google.com/docs/billing.md | Vendor | High |

India's official daily rate is published by FBIL (https://www.fbil.org.in). Its page did not
load for us, so it was not compared. A card's own rate and fees would come on top.

## Open questions / needs measurement

| Question | Why it is open | What would settle it |
|---|---|---|
| What does one real book cost? | C5 is arithmetic on assumptions | In Phase 4, generate 3 books per tier and add up the `usage` figures in every reply |
| How many thinking tokens does a chapter use? | No price page can say (C3.5) | Write 5 chapters per candidate model at its lowest and default effort; read the output tokens |
| How large is the JSON share? | C3.3 is a made-up sample | Count tokens for one real chapter in the final book format with each provider's own counter |
| How often does a chapter fail the judge? | Nothing to base it on; what a retry costs is an assumption too (C4.4) | Run the judge on 30 generated chapters |
| Which model writes well enough for each tier? | Price says nothing about quality | Have people score the same chapter from 4 or 5 models blind |
| What does a GPT-Image-2.6 picture cost? | Only a token price (C2.5) | Make one at each quality and read `usage` |
| What tax and card fees apply to these bills in India? | Not researched; `p1-06` covers payments we receive, not bills we pay | Ask an accountant; read the first real invoice |

## Questions this file answers

1. What are the current per-token prices for the candidate text models, and on which plan?
2. What are the current per-image prices at book-quality resolution, by provider and size?
3. How many output tokens does a chapter of N words cost, with structure overhead?
4. What does a validator pass add per book?
5. What do caching, batching and prompt reuse save?
6. What is the INR/USD assumption, and where does it come from?
