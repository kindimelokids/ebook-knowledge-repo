# Research — Keeping image style consistent across a book

> Cards `p1-04`, `p1-12`, `p1-15` and `p1-21` (2026-12-21). Sources retrieved **2026-12-19**; those behind the later corrections
> were re-read on **2026-12-20**. Checked by a second party: the verdict on each claim is in [verification-image-consistency.md](verification-image-consistency.md). No image was
> generated and no account was opened: everything here is what providers and papers say, not what
> we saw, except C7.5, which is our own laptop test. Prices change often.

## INDEX
1. [Answers in brief](#answers-in-brief) — read this first; each line names its claims
2. [C1 — Reference images by provider](#c1--reference-images-and-style-parameters) — when choosing which models to test
3. [C2 — Seeds](#c2--seeds) — when deciding whether to store a seed
4. [C3 — Methods for a consistent set](#c3--methods-for-a-consistent-set) — when designing the image step
5. [C6 — Price per image](#c6--price-per-image) and [C7 — Print size and file size](#c7--print-size-and-file-size) — when costing a book
6. [C4 — Speed limits and batch jobs](#c4--speed-limits-and-batch-jobs) — when planning many images at once
7. [C5 — Normalising user uploads](#c5--normalising-user-uploads) — when designing upload handling
8. [Open questions](#open-questions--needs-measurement)
9. [Questions this file answers](#questions-this-file-answers) and [how to read the tables](#how-to-read-the-tables)

## Answers in brief

| Question | Answer | Claims |
|---|---|---|
| 1. Which models take a reference or lock a style? | All five providers read (OpenAI, Google, FLUX, Ideogram, Recraft) accept reference images. Recraft and Ideogram 3.0 also have reusable style settings: `style_id` and `style_codes` | C1 |
| 2. Does a fixed seed keep a style? | Sources promise the same image for the same input, not the same style for different prompts. No provider page read makes the second promise. One study found that some seeds lean towards a look whatever the prompt, on two older models. The OpenAI and FLUX 3.1 pages read mention no seed, and Google's current image models are an open question | C2 |
| 3. How do people keep a set consistent? | Make one reference picture and send it with every request, repeating the fixed details; or train a small custom model. OpenAI says consistency can still fail | C3 |
| 4. Limits and batch cost? | OpenAI and Google offer half-price batch jobs. OpenAI's unfinished requests expire after 24 hours, and its pages disagree on whether the 2.6 models can use batch. Google's 24 hours is a target; a job expires after 48. Published limits differ in kind: OpenAI allows 20 to 250 images a minute on GPT-Image-2.5 and gives no figure for 2.6; Recraft allows 100; Google allows 100 to 5,000 requests a minute on Nano Banana 3, with 1,000 a day on its lowest paid tier; FLUX allows 24 jobs at once (6 for one model); Ideogram allows 40 images or videos at once, so a request for 4 images counts as 4 | C4 |
| 5. How can uploads be matched to a theme? | AI restyling, tinting, cropping, or upscaling. Each loses something: detail, colour, or edges | C5 |
| 6. Cost at book quality? | From $0.008 to $0.25 for a 2K image at standard prices, among the models in C6 with a price per image. 2K prints about 17 cm wide at 300 DPI | C6, C7 |

## How to read the tables

**Kind:** `Vendor` = a company's statement about its own product, not checked in use.
`Paper` = a result reported by a paper's authors. `Seen` = our own laptop test. `Calc` = arithmetic from the claims named.
**Confidence** is how clearly the source supports the claim, not whether the product keeps it.

## C1 — Reference images and style parameters

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C1.1 | OpenAI GPT-Image-2.5 and 2.6 (Sunburst and Flare): the image edits endpoint takes up to 16 images in `images`. The older `input_fidelity` setting is to be left out from GPT Image 2 on | https://developers.openai.com/api/reference/resources/images/methods/edit.md · https://developers.openai.com/api/docs/guides/image-generation.md | Vendor | High |
| C1.2 | Google Nano Banana models mix up to 14 reference images. Nano Banana 3, 2.1 and 2 take up to 4 for characters and 10 for objects. Nano Banana Pro takes up to 5 for characters, 6 for objects and **3 as style references**. The Lite model is not built for several references | https://aistudio.google.com/docs/image-generation.md | Vendor | High |
| C1.3 | Black Forest Labs: FLUX 3.1 Image takes up to 10 reference images in `images`. FLUX.2 takes up to 8 through the API, as `input_image` to `input_image_8` | https://docs.bfl.ml/flux_3_1/flux31_image_overview.md · https://docs.bfl.ai/flux_2/flux2_image_editing | Vendor | High |
| C1.4 | Ideogram 3.0 takes up to 10 `style_reference_images`, or 8-character `style_codes`, plus a `color_palette`. Its newer models have no style reference setting; 4.5 and 4.6 take up to 5 source images | https://developer.ideogram.ai/v2/api-reference/images/generate/ideogram-3.md · https://docs.ideogram.ai/create/style-reference.md · https://developer.ideogram.ai/v2/ideogram-api/models.md | Vendor | High |
| C1.5 | Ideogram 3.0 Character keeps one character across images from one picture in `character_reference_images` | https://developer.ideogram.ai/v2/ideogram-api/models.md · https://developer.ideogram.ai/v2/api-reference/images/generate/ideogram-3-character.md | Vendor | High |
| C1.6 | Recraft builds a reusable style from 1 to 10 reference images with no training, then applies it by `style_id`. Its V4 Styles models refuse a request without a style. `style_match` can be `flexible` or `precise` | https://www.recraft.ai/docs/api-reference/styles.md | Vendor | High |

Midjourney's help pages refused automated reading, so its style options are not covered.

## C2 — Seeds

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C2.1 | **Shut-down models only.** Google's Imagen guide: a seed returns the same image each time **the same input values** are used. Its notice asked users to leave Imagen by 30 June 2026, and the Gemini API shut Imagen down on 17 August 2026. The replacement that notice names, `gemini-2.5-flash-image`, is itself due to shut down on 15 March 2027 at the earliest, replaced by `gemini-3.1-flash-lite-image` | https://docs.cloud.google.com/vertex-ai/generative-ai/docs/image/generate-deterministic-images · https://aistudio.google.com/docs/deprecations.md · https://aistudio.google.com/docs/imagen.md | Vendor | High |
| C2.2 | Ideogram's generate endpoints for 3.0, 4.5 and 4.6 (`seed`), Recraft (`random_seed`) and FLUX.2 (`seed`) describe the seed only as making a generation repeatable or reproducible. Ideogram's 4.5 and 4.6 remix endpoints return a seed but do not accept one | https://developer.ideogram.ai/v2/api-reference/images/generate/ideogram-3.md · https://developer.ideogram.ai/v2/api-reference/images/generate/ideogram-4-5.md · https://developer.ideogram.ai/v2/api-reference/images/generate/ideogram-4-6.md · https://developer.ideogram.ai/v2/api-reference/images/remix/ideogram-4-5.md · https://developer.ideogram.ai/v2/api-reference/images/remix/ideogram-4-6.md · https://www.recraft.ai/docs/api-reference/endpoints.md · https://docs.bfl.ai/api-reference/models/generate-or-edit-an-image-with-flux2-%5Bpro%5D.md | Vendor | High |
| C2.3 | OpenAI's image guide and image edit reference do not mention a seed, and neither does the FLUX 3.1 Image reference | https://developers.openai.com/api/docs/guides/image-generation.md · https://developers.openai.com/api/reference/resources/images/methods/edit.md · https://docs.bfl.ml/api-reference/utility/generate-an-image-with-flux-3-1.md | Vendor | High |
| C2.4 | A 2024 study of diffusion models found that seeds do leave a mark: some give grey images or borders whatever the prompt, and some tend to give large skies. The authors say seeds show "distinct tendencies in style generation across varying prompts". Seeds also affect where objects sit, their size and depth. Only Stable Diffusion 2.0 and SDXL Turbo were tested | https://arxiv.org/abs/2405.14828 · https://arxiv.org/html/2405.14828v2 (section 3.4) | Paper | High |
| C2.5 | Hugging Face's Diffusers guide, citing PyTorch, says identical results are not guaranteed even with an identical seed | https://huggingface.co/docs/diffusers/using-diffusers/reusing_seeds | Vendor | High |

No provider page here says that one seed keeps one style across different prompts. The study in
C2.4 found a partial effect, on two older open models, not a style lock.
**Google's current image models:** the image guide does not mention a seed. Google's general API
reference has an optional `seed` for "decoding" (https://aistudio.google.com/api-reference/generate-content.md)
but does not say whether it works for images, so this is listed as open.

## C3 — Methods for a consistent set

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C3.1 | **Reference picture, reused.** OpenAI's guide for illustrated books: first make one picture that sets the character's look and the art style, then send it with each new scene and repeat the fixed details in the prompt | https://developers.openai.com/cookbook/examples/multimodal/image-gen-models-prompting-guide.md | Vendor | High |
| C3.2 | Google's guide gives the same idea: include earlier generated images in later prompts to keep a character consistent | https://aistudio.google.com/docs/image-generation.md | Vendor | High |
| C3.3 | **Fixed wording.** Black Forest Labs' comic example generates each panel separately and repeats the full character description every time. It also sets exact colours by hex code | https://docs.bfl.ai/guides/prompting_guide_flux2.md | Vendor | High |
| C3.4 | **Training a small model.** Ideogram trains one on 15 to 100 of your images for $40, usually in a few hours; this trains an Ideogram 3 model through its older v1 API. Black Forest Labs publishes a guide to training a style LoRA on FLUX 3 Image Klein. The DreamBooth paper on subject training uses "just a few" images | https://developer.ideogram.ai/v1/tutorials/custom-model-training.md · https://docs.bfl.ai/llms.txt · https://arxiv.org/abs/2208.12242 | Vendor / Paper | High |
| C3.5 | **Sharing inside the model.** StyleAligned and ConsiStory keep a style or subject across a set by sharing the model's internal attention or activations; ConsiStory says it needs no training. IP-Adapter adds an image prompt to an existing model. All three work inside the model. That they therefore need access to it, which a hosted model may not give, is our own reading and on none of these pages | https://arxiv.org/abs/2312.02133 · https://arxiv.org/abs/2402.03286 · https://arxiv.org/abs/2308.06721 | Paper | Medium |
| C3.6 | OpenAI lists consistency as a known limitation: the model "may occasionally struggle to maintain visual consistency for recurring characters or brand elements across multiple generations" | https://developers.openai.com/api/docs/guides/image-generation.md | Vendor | High |

No source read measures how far a style drifts over a set of 50 or more images.

## C4 — Speed limits and batch jobs

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C4.1 | OpenAI GPT-Image-2.5 limits by account tier: Build 20 images a minute, Launch 150, Grow 250. The 2.6 pages say only that limits vary by account | https://developers.openai.com/api/docs/models/gpt-image-2.5-sunburst.md · https://developers.openai.com/api/docs/models/gpt-image-2.6-sunburst.md | Vendor | High |
| C4.2 | OpenAI batch jobs cost half and have a 24-hour window. A job not done by then expires: unfinished requests are cancelled, and finished ones are kept and charged. GPT-Image-2.5 supports them. For 2.6 the pages disagree: the price list gives batch prices, the model pages say batch is "Not supported" | https://developers.openai.com/api/docs/guides/batch.md · https://developers.openai.com/api/docs/pricing.md · https://developers.openai.com/api/docs/models/gpt-image-2.6-sunburst.md | Vendor | High |
| C4.3 | Google batch jobs cost half, aim to finish within 24 hours, and have limits of their own: 100 batch requests at once, and a cap on queued tokens for each of six image models (1 to 3 million on Tier 1, 250 to 400 million on Tier 2, 750 million to 1 billion on Tier 3; Nano Banana 3 has 2 million, 400 million and 1 billion). A job that runs or waits for more than 48 hours expires with no results. For one image model, Nano Banana 3, Google publishes request limits: 100 a minute and 1,000 a day on Tier 1, 1,000 and 15,000 on Tier 2, 5,000 and unlimited on Tier 3, and no free use. Its page gives no figure for images per minute, and no table of request limits for its other image models; it sends readers to AI Studio for their own limits. It also caps spending per 10 minutes: $10 on Tier 1, $200 on Tiers 2 and 3 | https://aistudio.google.com/docs/batch-api.md · https://aistudio.google.com/docs/rate-limits.md | Vendor | High |
| C4.4 | Black Forest Labs allows 24 active tasks at once, or 6 for `flux-kontext-max`. Its price page has a batch section, but a batch there means several images in one request, each at the full price. No batch discount and no delayed batch job was seen. Its enterprise plan offers custom prices with volume discounts | https://docs.bfl.ai/quick_start/generating_images.md · https://docs.bfl.ai/quick_start/pricing.md · https://bfl.ai/pricing | Vendor | High |
| C4.5 | Ideogram allows 40 images and videos in progress at once by default, counting each image and not each request, and has no batch endpoint | https://developer.ideogram.ai/v2/ideogram-api/rate-limits.md | Vendor | High |
| C4.6 | Recraft allows 100 images a minute and 5 requests a second per user. No batch discount was seen on its price page | https://www.recraft.ai/docs/api-reference/appendix.md · https://www.recraft.ai/docs/api-reference/pricing.md | Vendor | High |
| C4.7 | OpenAI says complex prompts may take up to 2 minutes each | https://developers.openai.com/api/docs/guides/image-generation.md | Vendor | High |

## C5 — Normalising user uploads

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C5.1 | **AI restyling.** Google documents redrawing a photo in another art style, asking in the prompt to keep the composition. Recraft's image-to-image has `strength` from 0 (almost identical) to 1 (least similar); Ideogram's remix has `image_weight` from 1 to 100, running the other way: higher stays closer to the source | https://aistudio.google.com/docs/image-generation.md · https://www.recraft.ai/docs/api-reference/tools/image-to-image.md · https://developer.ideogram.ai/v2/api-reference/images/remix/ideogram-4-5.md | Vendor | High |
| C5.2 | **What restyling loses.** OpenAI says that even its edit mode meant to preserve faces and product shapes can still change details | https://developers.openai.com/api/docs/guides/image-generation.md | Vendor | High |
| C5.3 | Recraft's image-to-image does not accept its V4 styles, only V3 ones, so a V4 book style cannot be applied to an upload that way | https://www.recraft.ai/docs/api-reference/tools/image-to-image.md | Vendor | High |
| C5.4 | **Recolouring without AI.** The sharp library can tint a picture with one colour or make it greyscale. Greyscale keeps 256 shades and drops the colour information | https://sharp.pixelplumbing.com/api-colour/ | Vendor | High |
| C5.5 | **Framing.** sharp fits a picture to a frame by cropping the edges (`cover`, the default, optionally around the most eye-catching area) or by adding empty bars (`contain`) | https://sharp.pixelplumbing.com/api-resize/ | Vendor | High |
| C5.6 | **Enlarging.** Recraft's crisp upscale keeps the content, at $0.004. Its creative upscale redraws fine detail and faces, at $0.25 | https://www.recraft.ai/docs/api-reference/tools/upscale.md | Vendor | High |

## C6 — Price per image

Output price for one image, standard speed. Reference images sent in can cost extra.

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C6.1 | Google Nano Banana 3 and 2.1: $0.0336 at 1K, $0.0504 at 2K, $0.113 at 4K; half that in batch. Nano Banana Pro: $0.134 at 1K or 2K, $0.24 at 4K | https://aistudio.google.com/docs/pricing.md | Vendor | High |
| C6.2 | OpenAI charges $30 per million image output tokens for GPT-Image-2.5 and 2.6. It gives no price per image for them, only a calculator | https://developers.openai.com/api/docs/pricing.md · https://developers.openai.com/api/docs/guides/image-generation.md | Vendor | High |
| C6.3 | The last OpenAI model with a price per image, GPT-Image-2 (now deprecated), cost $0.006 low, $0.053 medium and $0.211 high at 1024×1024 | https://developers.openai.com/api/docs/guides/image-generation.md · https://developers.openai.com/api/docs/models/gpt-image-2.md | Vendor | High |
| C6.4 | Black Forest Labs list prices at 2K: FLUX 3.1 Image Fast $0.04, Quality $0.06, FLUX 3 Image $0.10, FLUX 3 Image Klein $0.014. Both 3.1 models are 25% off until 31 December | https://bfl.ai/pricing | Vendor | High |
| C6.5 | Ideogram 4.6, up to 2K with no source images: $0.008 very low, $0.03 low, $0.06 medium, $0.10 high. Ideogram 3.0: $0.03 to $0.09, or $0.10 to $0.20 with a character reference | https://developer.ideogram.ai/v2/ideogram-api/models.md | Vendor | High |
| C6.6 | Recraft V4 Styles: $0.035 at 1K, $0.10 for the Pro model at 2K, plus $0.005 to create a style. Vector versions: $0.05 and $0.12. The price depends on the model, not on having a style: V4.1 Pro ($0.21 at 2K) and V4 Pro ($0.25 at 2K) also accept a style, at those prices. V4.1 Flash V2 ($0.007 at 1K) does not | https://www.recraft.ai/docs/api-reference/pricing.md · https://www.recraft.ai/docs/api-reference/models/recraft-v4-styles.md · https://www.recraft.ai/docs/api-reference/appendix.md | Vendor | High |

## C7 — Print size and file size

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C7.1 | At the 300 DPI that Amazon KDP asks for, a square 1K image (1024 pixels) prints 8.7 cm wide, 2K 17.3 cm, 4K 34.7 cm. A full A5 page needs 1748×2480 pixels, or 4.3 megapixels | https://kdp.amazon.com/en_US/help/topic/G202145060 (`book-design C6.4`) | Calc | High |
| C7.2 | OpenAI can return JPEG or WebP with a chosen compression level, at sizes up to 3840 pixels on a side. Recraft returns lossless WebP by default, or PNG | https://developers.openai.com/api/docs/guides/image-generation.md · https://www.recraft.ai/docs/api-reference/endpoints.md | Vendor | High |
| C7.3 | sharp saves JPEG at quality 80 by default and stores colour at reduced resolution (4:2:0). Setting `4:4:4` keeps full colour detail | https://sharp.pixelplumbing.com/api-output/ | Vendor | High |
| C7.4 | Google's own study found WebP files 25–34% smaller than JPEG at the same measured quality | https://developers.google.com/speed/webp/docs/webp_study | Vendor | High |
| C7.5 | `UNVERIFIED` — In our laptop test each photo stayed a JPEG at its full pixel size, and the file grew by about the size of the photos: 200 photos of 458 KB made a 94.5 MB book. Verify by repeating the `pdf-rendering C7` setup | own test, `pdf-rendering C7.3`, `C7.4` | Seen | Medium |

## Open questions / needs measurement

| Question | Why it is open | What would settle it |
|---|---|---|
| Which model holds one style best over a whole book? | Only vendors' claims were found (C1, C3) | Make the same 30 pictures on each of 3 or 4 models with one reference; have people score them blind |
| Does sharing a seed help when the prompts differ? | One study found a partial effect on two older models (C2.4); no provider claims it | Make 10 prompts with one seed and 10 with random seeds on one model; compare |
| Do Google's Nano Banana models accept a seed, and does it repeat an image? | The image guide is silent and the general reference does not say (C2) | Send the same request twice with one seed; compare the images |
| How far does style drift by picture 50? | Nobody read measures it (C3) | Make 50 from one reference; compare numbers 1, 25 and 50 |
| What does a GPT-Image-2.6 picture cost? | Only a token price is given (C6.2) | Make one at each quality and size and read `usage` in the reply |
| Does restyling an upload damage it when it carries facts, such as a chart or a medical photo? | Only a general warning was found (C5.2) | Restyle 10 real uploads and compare labels and details by eye |
| How low can JPEG quality go before print suffers? | Not found for printed books | Print one page at quality 60, 75, 85 and 95 and compare |
| Midjourney's style options and API access | Its pages refused automated reading | Read them in a browser |

## Questions this file answers

1. Which image models support a reference image or style-locking, and what is the parameter called?
2. What is documented about seed stability across different prompts?
3. How do practitioners keep a character or style consistent across a long set?
4. What does batch or parallel generation cost, and what are the rate limits, per provider?
5. How are user-uploaded images normalised to a book's theme, and what does each way lose?
6. What does an image cost at book quality, and what are the compression trade-offs for print?
