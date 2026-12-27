# Verification — image consistency

> One row for each of the 41 claims in [image-consistency.md](image-consistency.md), checked by 7 separate agents, one per
> cluster. The claims corrected on 21 December 2026 were checked again by fresh agents, named `-r2`. How it was
> done: [verification-log.md](verification-log.md). A spec may cite a claim that is
> `CONFIRMED`, or `PARTIAL` in the form that holds. Nothing else.

## INDEX
1. [What does not hold](#what-does-not-hold) — read it before you cite a `PARTIAL` claim
2. [Rows](#rows) — verdict and evidence per claim
3. [Notes](#notes) — limits of rows that passed

**Counts:** 30 `CONFIRMED` · 10 `PARTIAL` · 0 `CONTRADICTED` · 1 `UNSOURCED`. Open findings: 0.

**Corrected since the first pass, and checked again:** C3.5.

## What does not hold

**Finding** is the severity by the table in the research skill, or why there is none. "None" means: no spec would rely on the part that fails, or the claim says so itself, or it is tagged `UNVERIFIED`.

| Claim | Verdict | What does not hold | What holds | Finding |
|---|---|---|---|---|
| C1.3 | PARTIAL | The field names up to `input_image_8` are not on the cited page | 10 images for FLUX 3.1, 8 through the API for FLUX.2 | None: a name to look up when coding; the limits hold |
| C1.6 | PARTIAL | `flexible` and `precise` are for V4 and V4.1 only; V2 and V3 take only `regular` | Style from 1 to 10 images, `style_id`, V4 Styles need a style | None: a parameter to look up when coding; the ability holds |
| C2.1 | PARTIAL | The date is for three Imagen 4.0 models, and is "the earliest possible"; others went on 10 November 2025 and 17 February 2026 | The seed rule, the notice, the replacement and its date | None: the claim itself opens with "Shut-down models only" |
| C2.4 | PARTIAL | A third model, the SD 2.0 inpainting model, was also used, for another experiment | All effects of seeds, and the quotation | None: the finding holds |
| C3.3 | PARTIAL | The comic example sets no hex colours (they are in another section), and does not repeat the description in every panel | Separate panels; the advice to repeat the details; hex colours in FLUX.2 | None: the method and the hex support both hold |
| C3.5 | PARTIAL | That the methods need access to the model is our own reading, on none of the pages | Sharing inside the model; ConsiStory without training; what IP-Adapter does | None: the claim marks it as our own reading |
| C4.1 | PARTIAL | The 2.6 page names the usage tier as well as the account. Only the `sunburst` pages are cited | Build 20, Launch 150, Grow 250 for 2.5 `sunburst` | None: no figure is lost; 2.6 limits stay unknown either way |
| C4.2 | PARTIAL | "The model pages" is one page, for 2.6 `sunburst`; the `flare` page is not cited | Half price, 24 hours, 2.5 support, and the conflict for 2.6 `sunburst` | None: the claim itself says that the sources disagree on 2.6 |
| C5.1 | PARTIAL | "Higher stays closer": Ideogram gives `image_weight` as "How closely the result should follow the source image, from 1 to 100" and does not say which end is closer | Google's restyling that keeps the composition; Recraft's `strength` from 0 to 1; Ideogram's `image_weight` from 1 to 100 | None: a parameter to look up when coding; one test call shows the direction |
| C5.2 | PARTIAL | "Restyling": the page speaks of a mode for repeated edits of one image, which "can help preserve" details, not of restyling | "Details can still change" in that mode | None: a caution only; no setting or figure rests on it |

Also `UNSOURCED`, and tagged `UNVERIFIED` in the research file, so no finding: C7.5.

## Rows

| Claim | Verdict | Verifier | Date | Evidence quote (≤25 words) |
|---|---|---|---|---|
| C1.1 | CONFIRMED | image-consistency-C1 | 2026-12-20 | "you can provide up to 16 images as URLs, base64 data URLs, or file IDs" / "Omit it for GPT Image 2 and later." |
| C1.2 | CONFIRMED | image-consistency-C1 | 2026-12-21 | "mix up to 14 reference images" / "Up to 3 images to be used as style references" / "Not optimized for multiple reference inputs" |
| C1.3 | PARTIAL | image-consistency-C1 | 2026-12-21 | "Up to 10 images (20 MB max each, URL or base64)" / "up to 8 via API, up to 10 in the playground" |
| C1.4 | CONFIRMED | image-consistency-C1 | 2026-12-20 | "max 10, max 25MB each" / "8-character hexadecimal codes" / "Ideogram 4.6 and 4.5 have no style reference setting." / "up to 5 source images" |
| C1.5 | CONFIRMED | image-consistency-C1 | 2026-12-20 | "Keeping one character consistent across images" / "One `character_reference_images` image and an optional mask" |
| C1.6 | PARTIAL | image-consistency-C1 | 2026-12-21 | "For V4 / V4.1 models there are two modes" / "For V2 / V3 models `regular` is the only valid value." |
| C2.1 | PARTIAL | image-consistency-C2 | 2026-12-21 | "The shutdown dates listed in the table indicate the earliest possible dates on which a model might be retired." |
| C2.2 | CONFIRMED | image-consistency-C2 | 2026-12-21 | Ideogram: "Random seed. Set for reproducible generation." Recraft: "Seed for reproducible generation." FLUX.2 [pro]: "Optional seed for reproducibility." |
| C2.3 | CONFIRMED | image-consistency-C2 | 2026-12-21 | Absence claim, nothing to quote: "seed" is not on any of the three pages, each read to its end |
| C2.4 | PARTIAL | image-consistency-C2 | 2026-12-21 | "For text-based image inpainting, we utilized the SD 2.0 inpainting model" |
| C2.5 | CONFIRMED | image-consistency-C2 | 2026-12-21 | "You can try to limit randomness, but it is not *guaranteed* even with an identical seed." |
| C3.1 | CONFIRMED | image-consistency-C3 | 2026-12-21 | "Reuse each model's generated character image and describe a new scene." "Repeat the appearance constraints so the character stays consistent." |
| C3.2 | CONFIRMED | image-consistency-C3 | 2026-12-21 | "For best results, include previously generated images in subsequent prompts to maintain consistency." |
| C3.3 | PARTIAL | image-consistency-C3 | 2026-12-21 | "Generate each panel separately while keeping character descriptions consistent:" "Repeat these details in every panel prompt." |
| C3.4 | CONFIRMED | image-consistency-C3 | 2026-12-21 | "at least 15 images, and can hold up to 100"; "costs $40 at the API pricing rate and usually takes a few hours" |
| C3.5 | PARTIAL | image-consistency-C3-r2; lowered by the session, 2026-12-21 | 2026-12-21 | 2312.02133: "minimal `attention sharing'"; 2402.03286: "training-free", "sharing the internal activations of the pretrained model"; 2308.06721: "achieve image prompt capability for the pretrained text-to-image diffusion models" |
| C3.6 | CONFIRMED | image-consistency-C3 | 2026-12-21 | "the model may occasionally struggle to maintain visual consistency for recurring characters or brand elements across multiple generations" |
| C4.1 | PARTIAL | image-consistency-C4 | 2026-12-21 | 2.5-sunburst table, IPM: Build "20", Launch "150", Grow "250". 2.6-sunburst: "Rate limits vary by usage tier and account." |
| C4.2 | PARTIAL | image-consistency-C4 | 2026-12-21 | "unfinished requests within that batch are cancelled"; "You will be charged for tokens consumed from any completed requests."; 2.6-sunburst, Batch: "Not supported" |
| C4.3 | CONFIRMED | image-consistency-C4 | 2026-12-21 | "Concurrent batch requests: 100"; "running or pending for more than 48 hours"; "Spend rate limit (per 10 minutes)" |
| C4.4 | CONFIRMED | image-consistency-C4 | 2026-12-21 | "limited to 24 active tasks"; "Batch requests multiply the base cost by the number of images"; "Custom pricing, volume discounts" |
| C4.5 | CONFIRMED | image-consistency-C4 | 2026-12-21 | "The default limit is 40 images and videos."; "A request for 4 images takes 4 places."; "There is no batch submission endpoint." |
| C4.6 | CONFIRMED | image-consistency-C4 | 2026-12-21 | "The Recraft API allows 100 generated images per minute and 5 requests per second per user, across all API tokens." |
| C4.7 | CONFIRMED | image-consistency-C4 | 2026-12-21 | "Complex prompts may take up to 2 minutes to process." |
| C5.1 | PARTIAL | image-consistency-C5; lowered by the session, 2026-12-21 | 2026-12-21 | Google: "Preserve the original composition". Recraft: "`1` is the least similar". Ideogram: "How closely the result should follow the source image, from 1 to 100" |
| C5.2 | PARTIAL | image-consistency-C5; lowered by the session, 2026-12-21 | 2026-12-21 | "This can help preserve details like a person's face or a product's shape." "Details can still change." |
| C5.3 | CONFIRMED | image-consistency-C5 | 2026-12-20 | `style_id`: "V3 only." `style_match`: "Image to image doesn't take V4 / V4.1 styles" |
| C5.4 | CONFIRMED | image-consistency-C5 | 2026-12-20 | "Tint the image using the provided colour"; "256 shades of grey"; "three (identical) colour channels" |
| C5.5 | CONFIRMED | image-consistency-C5 | 2026-12-21 | "by cropping/clipping to fit"; "using “letterboxing” where necessary"; "highest luminance frequency, colour saturation and presence of skin tones" |
| C5.6 | CONFIRMED | image-consistency-C5 | 2026-12-20 | "keeps the content the same"; "costs $0.004 per request"; "regenerates fine detail and faces"; "costs $0.25 per request" |
| C6.1 | CONFIRMED | image-consistency-C6 | 2026-12-21 | "Equivalent to $0.0336 per 1K image," "$0.0504 per 2K image," "$0.113 per 4K image"; Pro: "$0.134 per 1K/2K image", "$0.24 per 4K image" |
| C6.2 | CONFIRMED | image-consistency-C6 | 2026-12-21 | "Image output costs $30 per million billable tokens." (2.6); "$30 per million image output tokens" (2.5); "use the calculator in the image generation guide" |
| C6.3 | CONFIRMED | image-consistency-C6 | 2026-12-21 | "GPT-Image-2, Low, $0.006"; "Medium, $0.053"; "High, $0.211" (1024 × 1024 column; cell dividers replaced by commas); model page: "Status: Deprecated" |
| C6.4 | CONFIRMED | image-consistency-C6 | 2026-12-20 | "25% off until 31 Dec"; 2K rows: Fast "$0.04", Quality "$0.06", FLUX 3 Image "$0.10/img", Klein "$0.014/img" |
| C6.5 | CONFIRMED | image-consistency-C6 | 2026-12-21 | "$0.008 very low, $0.03 low, $0.06 medium, $0.10 high up to 2K"; "$0.03 turbo, $0.06 default, $0.09 quality"; "$0.10 turbo, $0.15 default, $0.20 quality" |
| C6.6 | CONFIRMED | image-consistency-C6 | 2026-12-20 | "Every V4 and V4.1 model (except V4.1 Flash V2) also accepts `style_id` or style references, at that model's own price." |
| C7.1 | CONFIRMED | image-consistency-C7 | 2026-12-20 | "should be at least 300 DPI."; right: 1024 ÷ 300 × 2.54 = 8.7 cm; A5 = 1748×2480 = 4.3 MP |
| C7.2 | CONFIRMED | image-consistency-C7 | 2026-12-20 | OpenAI: "control the compression level (0-100%)"; "neither edge may exceed 3840 pixels". Recraft: "raster images come back as lossless WebP by default, pass `image_format: png`" |
| C7.3 | CONFIRMED | image-consistency-C7 | 2026-12-20 | quality default "80"; "set to '4:4:4' to prevent chroma subsampling otherwise defaults to '4:2:0' chroma subsampling" |
| C7.4 | CONFIRMED | image-consistency-C7 | 2026-12-20 | "We observed that the average WebP file size is 25%-34% smaller compared to JPEG file size at equivalent SSIM index." |
| C7.5 | UNSOURCED | image-consistency-C7 | 2026-12-20 | own test |

## Notes

- C2.3 says that a word is missing from three pages, so there is nothing to quote. Each page was read to its end.
- C3.2: the sentence is about views of one character from several angles, not about scenes of a story.
- C6.3: "the last OpenAI model with a price per image" follows from the price tables, which list the newer models by token; no page says it.
