---
id: 0005
title: Make every image locally with a placeholder adapter behind the images port, chosen by setting; the image AI provider waits for p4-09
status: proposed
date: 2026-12-29
deciders: s-Prashants-MacBook-Pro-fe54cef2 (author), amit (accepts or rejects at the Phase 4 gate)
modules: [images]   # also constrains app (reads the settings, wires the adapter) and metering (a placeholder image's cost)
supersedes:
---

# ADR-0005 — Make every image locally with a placeholder adapter behind the images port, chosen by setting; the image AI provider waits for p4-09

## INDEX
1. [Decision](#decision) — read this alone if you only need the outcome
2. [What a placeholder picture is](#what-a-placeholder-picture-is) — when building the adapter, a layout, a print check or the editor
3. [Choosing the adapter by setting](#choosing-the-adapter-by-setting) — when running the app locally, or switching in a real provider
4. [What p4-09 must settle](#what-p4-09-must-settle) — before the provider is chosen, before launch
5. [Alternatives rejected](#alternatives-rejected) — each with what would change our mind
6. [Consequences](#consequences) — costs, constraints, follow-ups, risks for the gate packet
7. [Context](#context) — the forces
8. [Evidence](#evidence) — every fact, with its source and date
9. [Revisit when](#revisit-when) — the triggers that reopen this

Who chose what: "local first, outside services later", placeholder pictures until the owner gives an image AI key, and
`p4-09` deferred until before launch are the owner's (2026-12-28, `board/HANDOFF.md` §Decisions, E1, E2). The `images`
module and its port are the module map's (E3). **Every other choice here is the author's**, owner-delegated 2026-12-28:
recommended option, for the owner's bulk review at the `p4-12` gate; the options weighed are in
[Alternatives rejected](#alternatives-rejected). `E<n>`: [Evidence](#evidence).

## Decision

1. **One placeholder adapter, inside `images`.** The image-AI port of the `images` module (module map, the `images`
   row, rank 4: `make`, `restyle`, `checkUpload`) gets one adapter now, `src/modules/images/adapters/placeholder/`.
   It draws a raster picture for every request, on this Mac, with no account, key or network call. It is also the port's fake for tests (module
   map §Ports: "every port has a fake"), so there is one stand-in, not two.
2. **It replaces only the vendor call.** Everything the `images` module does around that call runs unchanged on a
   placeholder: the style guide and its model id, storage under `images/` (ADR 0006), the asset row, metering, the
   remake and fallback rules (f06 AC21, AC22), swaps, deletion. Layout, page fit, the print checks and the editor
   receive a placeholder exactly as they will receive a real image: same file type, same pixel size, same frame.
3. **Chosen by setting, like the demo's text AI.** `IMAGE_PROVIDER` picks the adapter; it has no default
   ([Choosing the adapter by setting](#choosing-the-adapter-by-setting)). Switching in a real provider is a new adapter
   folder plus settings; no caller, table or screen changes.
4. **The port carries reference pictures from day one.** A `make` request carries the style guide's reference image and
   the book's character reference pictures (f06 AC2, AC5); the placeholder honours them visibly. Callers are built
   around references, so a provider without them is a problem for its adapter and `p4-09`, not for the callers.
5. **The provider and model per tier are not chosen here.** They wait for `p4-09` (deferred by the owner until before
   launch, E2), with the questions in [What p4-09 must settle](#what-p4-09-must-settle). They are recorded in a new
   ADR then; it does not supersede this one, because the placeholder stays the local stand-in and the test fake.
6. **Never in production, failing closed.** (a) An unset or empty `IMAGE_PROVIDER` stops start-up with the setting
   to add: a deploy that leaves it out never runs on placeholders. The placeholder runs only where someone wrote
   `IMAGE_PROVIDER=placeholder` (this Mac's `ebook-app/.env.local`). (b) Even then, each process that wires the adapter
   (web, and ADR 0002's worker) stops at start-up when its host reports production: `VERCEL_ENV=production`, set by
   Vercel at build and run time (E23). (c) Every placeholder picture carries the stand-in mark (Decision 7) and its
   `PLACEHOLDER` band, so one that got through is seen on its first picture.
7. **A stand-in mark, read by the judge.** The judge's image checks run on `validator` → `ai-text`, on whatever
   vision-capable text model is set (DeepSeek's page shows vision for `deepseek-flash`, E19), not on the image AI, so a
   local run does reach them. The port's answer carries `standIn`, a vendor-neutral true/false: true for every picture
   the placeholder draws or restyles, false from every real adapter. `images` stores it with the asset and returns it
   with the picture; callers pass it to `validator` with the picture. **Rule for `validator`:** a picture marked
   `standIn` is not sent to the model; each of its image checks (f06 AC5, AC6, AC20, AC23) is recorded
   `skipped: stand-in` in the report, neither passed nor failed, and starts no remake (AC21); the version is judged on
   its other checks. `validator` reads the mark, never a provider or adapter name.

## What a placeholder picture is

| Property | The placeholder | Why it matches a real image's path |
|---|---|---|
| File | A JPEG, sRGB, 8-bit, at the quality the `images` module stores every image at; the module's own normalising step (format, colour space, size check) runs on it as on a provider's output | Real outputs are raster (E10); a vector stand-in would skip every pixel check |
| Size | Exactly the pixel size the request asks for: the image place's frame at 300 ppi, taken from `layout`'s theme. Examples: workbook opener 2067 × 1240, section 1394 × 661, picture-book page 2130 × 1380, case photo 2001 × 600, how-to step 450 × 338 (E4, [arithmetic](#evidence)) | The print rule is 300 ppi (E9); the same numbers drive f06 AC14's blur warning |
| Aspect | The frame's: 1.667 for a workbook opener, 2.107 for a section, 1.543 for a picture-book page, 3.335 for a case photo | Layout fills each frame cropped from the centre, never stretched (E4); uploads, any aspect, already exercise the crop |
| Weight | A seeded illustration-like drawing (gradient, flat shapes, per-pixel noise), so the file is photo-sized, not a few kilobytes of flat colour | `p4-04` drew 126 such pictures at the frames' sizes: 45,556,553 bytes, a mean of 0.36 MB, 0.27 to 0.74 MB each (E5). PDF size, render time and the download path see realistic files |
| Style marker | The colours come from the book's preset style (a palette fixed per preset id), so all pictures of one book look alike and two presets differ. A diagonal band reads `PLACEHOLDER` with the preset's name | One style per book (SPEC C4, f06 AC2, AC3) can be seen by eye; nobody mistakes a placeholder book for a finished one |
| Place label | In big type: the place (cover, chapter 3 opener, section 2.1, page 14), the pixel size and the attempt number; the first words of the image's description under it | Placement, order and remakes are checked by looking at the PDF, as `p4-04` did (E5) |
| Corner mark | A filled square at the top left | Shows a flip or a rotation: the Urdu picture book flips its pictures (E4, indian-languages) |
| References | Each reference picture the request carries is named in a strip at the foot (`style ref`, `character: <name>`) | Shows that f06 AC2 and AC5's references reached the port |
| Caption | None is drawn or added. A required place has no caption; an optional place's caption is the writer's text in the book (`Figure.caption`, E6), unchanged | Captions are book content, not image output |
| Alt text | The image's description, the prompt made for that place, kept with the asset in `images_assets` for a placeholder and a real image alike | It exists whatever the provider; whether an EPUB uses it as alt text is `layout`'s |
| Repeatable | The same guide, description, size and attempt give the same bytes; another attempt gives a visibly different picture | Re-renders are stable for tests; a remake (f06 AC21) shows |
| Restyle | `restyle` returns the upload at its own pixel size, tinted towards the preset's palette (E11), with a `RESTYLED (placeholder)` band | f06 AC14's warning reads the upload's real pixels; f06 AC18 to AC22 run |
| Upload check | `checkUpload`'s refused-content check passes every upload and logs `checked-by: placeholder`; the fake used by tests can be told to refuse one | f06 AC13's refusal path stays testable; see risk G3 |
| Speed and failure | It answers in about a second (`p4-04`'s method took 1.03 s a picture on this Mac, E22), or after `IMAGE_PLACEHOLDER_DELAY_MS`; tests can make the fake fail on a chosen attempt | A real picture may take up to 2 minutes (E7): the delay lets a local run reach f06 AC32's 5-minute notice; failures exercise AC21, AC22, AC33 |
| Model id | `placeholder-1`, recorded in the book's style guide like any model; every tier routes to it while the placeholder is the adapter | f06 AC2, AC3 keep one model per book. With another adapter set, `placeholder-1` counts as a retired model, so f06 AC36 remakes a test book's pictures on its next swap or fix |
| Stand-in mark | `standIn: true` on every answer, stored with the asset | The judge skips and records its image checks (Decision 7) instead of failing every picture |
| Cost | Metering records each picture as one image at `IMAGE_PRICE_PER_IMAGE` (USD, default 0), marked as a placeholder price | The admin's cost per book works; no real image cost is claimed |

The marker text and labels would fail f06 AC6 (no lettering) and AC23 (fits its place) if the judge's model saw them;
the stand-in mark keeps them from it (Decision 7). So locally no image check runs on a generated or restyled picture:
they are first exercised with a real provider, before launch ([Consequences](#consequences)).

## Choosing the adapter by setting

The same shape as `ebook-app/demo/src/ai-config.js` (E8): settings in `ebook-app/.env.local` or the shell (the shell
wins), read once by `app`, which wires the adapter (module map, the `app` row). `images` sees only vendor-neutral settings.

| Setting | Meaning | Default |
|---|---|---|
| `IMAGE_PROVIDER` | `placeholder`, or the name of an adapter folder in `images/adapters/`; `placeholder` is refused under `VERCEL_ENV=production` | none: unset or empty stops start-up (Decision 6) |
| `<NAME>_API_KEY`, or `IMAGE_API_KEY` | the provider's key, e.g. `GOOGLE_API_KEY` | none; not read for `placeholder` |
| `IMAGE_MODEL` | the model for every tier, until `images`' routing table names one per tier | the adapter's own; `placeholder-1` |
| `IMAGE_PRICE_PER_IMAGE` | USD per picture, for metering | the adapter's list price, with its source URL; 0 for `placeholder` |
| `IMAGE_PLACEHOLDER_DELAY_MS` | the placeholder's wait before answering | 0 |

Unlike text AI there is no catch-all: the demo's "any other name" means an OpenAI-style text API, and no common image
API is assumed (author), so an unknown `IMAGE_PROVIDER` stops start-up with the folders that exist. A missing key names
the setting to add, as the demo does.

## What p4-09 must settle

Deferred by the owner until before launch (E2). Its acceptance criteria are on `board/todo/p4-09-image-consistency.md`
(restored by `1ee502c`) and in research checks P4-d, rows 13 to 18 (E12). Each question below names what it blocks.

| # | Question | Blocks | Starting facts |
|---|---|---|---|
| Q1 | Which model holds one style over a whole book? Drift from picture 1 to 25 to 50, scored blind by a stated rubric | the provider choice; f06 AC2, AC3; N8 | Only vendor claims; OpenAI lists consistency as a known limitation (E13); nobody measured drift (E12) |
| Q2 | Does it take a style reference picture and character references, how many, and does a character stay the same? | f06 AC2, AC5; **the owner's recorded risk: without them part of feature 06 may need rework** (E2) | OpenAI 16, Google up to 14 (3 as style), FLUX 3.1 10, Ideogram 3.0 10 style references, Recraft 1 to 10 for a style (E14) |
| Q3 | Cost per picture at each tier's quality and at the frames' sizes, with reference pictures sent in | N1 (≤ ₹10 a Basic book, images included); `p4-11` | Ten images cost ₹6.5 to ₹46.5 at list price, more on the dearest model (E15). Batch halves the price but is promised only within 24 hours (E16), so N2's 30 minutes cannot count on it: orders pay full price |
| Q4 | Are its pictures large enough? A 2048-pixel-wide picture gives 297 ppi in the workbook opener and 288 in the picture-book page, under 300 (arithmetic below); is a wider output, or an upscale, needed? | f06 AC14's rule applied to our own pictures; print | 2K square = 2048 px (E9); whether wide outputs are wider is `UNVERIFIED` |
| Q5 | Speed and limits: a book's pictures within N2's 30 minutes at its rate limit | N2; how many pictures run at once | Up to 2 minutes a picture (E7); limits differ by provider and account (E16) |
| Q6 | Does a seed help when prompts differ? Does Google's model accept one? | whether the style guide stores a seed | No provider promises a style across prompts (E17) |
| Q7 | Restyling an upload that carries facts (a chart, a photo): when to refuse or warn | f06 AC18 to AC22 | Even preserving edits can change details (E18) |
| Q8 | How uploads are checked for refused content (R16): the provider's own check, or a separate vision check | f06 AC13; risk G3 | none read |
| Q9 | Does it keep lettering out when asked? | f06 AC6 | none read |
| Q10 | How large are its files next to a placeholder's 0.36 MB? | that the placeholder's weight stays honest | `UNVERIFIED` until a real picture is made |

## Alternatives rejected

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| **A real image provider now** (Google, OpenAI, FLUX, Ideogram or Recraft) | Needs an account, a key and spending the owner has not given; the owner chose local first, keys later (E1). Choosing without `p4-09`'s measurements would lock a provider on vendor claims alone (E12, E13) | The owner gives a key: `p4-09` runs and the provider ADR follows |
| **DeepSeek for images**, as the owner first asked | Impossible: DeepSeek's API lists two text models and no image generation (E19) | DeepSeek ships an image model; it then enters `p4-09` as a candidate |
| **No pictures locally**: empty frames, or the image step skipped | Layout, page fit and print checks would run on books unlike real ones: a workbook page holds 492 words of plain text but 269 as the theme lays a chapter out, image places among the reasons (E20); a 200-photo book weighed 94.5 MB (`UNVERIFIED`, E10). Swaps, remakes, storage and deletion of images would go untested until the provider arrives, all at once | Never for the app. Acceptable for a one-off demo (`demo-01` had no images) |
| **The Phase 3 placeholder art, or a fixed set of bundled pictures** | The theme art is SVG, vector: no pixel size, so no 300 ppi check, no realistic file size, no crop (E4). A fixed set cannot match every frame's aspect, show a book's preset, a remake or a reference | Drawing proves too slow for a local run: `p4-04`'s method took 129.4 s for 126 pictures (E22), about 30 s for a 30-picture book |
| **An open-weights model on this Mac** (e.g. FLUX 3 Image Klein, E21) | Gigabytes of weights and a model we would not ship on a hosted app, so its consistency and cost tell `p4-09` nothing about the hosted one; laptop speed and licence terms are `UNVERIFIED` | `p4-09` picks an open-weights model to host ourselves, or the owner wants realistic pictures before giving any key |
| **Check uploads with DeepSeek's vision input now** (the price page shows vision for `deepseek-flash`, E19) | The table was read flattened, so the claim is `UNVERIFIED`; it would put a second vendor behind one port before its provider is chosen, and a new call from `images` to `ai-text` the module map does not allow (E3) | `p4-09`'s provider has no content check (Q8) and DeepSeek's vision is confirmed |
| **Placeholders drawn to pass the judge**: no band or labels, shapes only | The judge would still fail them on AC23 (a gradient does not fit "a fox under a tree"), or pass or fail at random, so local orders end on noise; and with no visible marker a placeholder book can be mistaken for a real one | A placeholder that a vision model judges as fitting its prompt becomes cheap to draw locally |
| **One switch that turns the judge's image checks off** (a `validator` setting) | A second setting to forget at launch, failing open as any remembered-only variable does; it would also skip real pictures in a mixed run. The mark travels with each picture, so only stand-ins are skipped | Never while the mark exists |
| **`validator` asks `images` whether an asset is a stand-in** | `validator` may not call `images` (module map §Allowed calls, E3); the picture's caller already holds the mark | The map allows that call for another reason |
| **Production told by `APP_ENV`, or by `NODE_ENV=production`** | `APP_ENV` is set by nobody unless remembered, so a deploy without it fails open. `NODE_ENV` is `production` for every `next start`, a local one too (`UNVERIFIED`), so it would refuse local runs and still prove nothing about the host | The host changes: its own production marker joins (b) |

## Consequences

**Accepted costs**
- Placeholder books look unfinished, so N8 (looks) cannot be scored and no preset style can be judged until real
  pictures exist; the Phase 3 sample art stays the only view of the styles.
- Image cost is 0, or a figure someone typed, on every local book: `p4-11`'s image line rests on E15, not on metering.
- Locally the judge's image checks (f06 AC5, AC6, AC20, AC23) never judge a generated or restyled picture; they are
  first exercised with the real provider, before launch. Their reports show them `skipped: stand-in`.
- A second adapter is written once `p4-09` picks a provider; this ADR saves no work on it, only on everything around it.

**Constraints this imposes**
- No module outside `images` names a provider, model or vendor type; the adapter folder is never exported (module map
  §Ports). The port returns bytes, pixel size, usage and the `standIn` mark only.
- Callers always pass the place's pixel size and the reference pictures; none may assume a picture arrives at a size
  other than the one asked for. The port does not let a caller skip references to save cost.
- Nothing may branch on `placeholder` outside `images` and `app`, except that tests may choose the fake. `validator`
  and the callers read only the vendor-neutral `standIn` mark (Decision 7).

**Follow-ups**
- Module map: `make` needs the place's pixel size; the `images` row has `make(guide, prompt, costRef)`. Character
  references are already the module's data (`architecture/book-schema.md` line 152). To the next module-map revision;
  not yet carded.
- After `p4-09`: a new ADR naming the provider, the model per tier, its measured consistency and cost per picture
  (this card's original AC2). Not yet carded; it follows `p4-09`.
- Module map: `validator.judge` takes each picture with its `standIn` mark, and its report has a `skipped` state for
  an image check; `generation` and `edits` pass the mark from `images`. To the next module-map revision; not yet carded.
- `ebook-app/.env.example` carries `IMAGE_PROVIDER=placeholder` for a local run (Decision 6a). With the first app card.

**Risks for the `p4-12` gate packet**
- G1 (owner, E2): if the chosen model takes no reference pictures, feature 06's AC2 and AC5 may need rework.
- G2: if no model can hold a style over a book within N1's ₹10 (Q1, Q3), tiers' image counts or N1 change.
- G3: uploads are not checked for refused content locally (Q8); the check must exist before launch.
- G4: two frames need more than 2048 pixels of width for 300 ppi (Q4).

## Context

- **Owner, 2026-12-28 (E1):** the product runs end to end on this Mac before any account or paid service; every outside
  service sits behind its module on a local stand-in, switched for the real one later "without changing the rest".
  Images: placeholder pictures until the owner gives an image AI key.
- **Owner, 2026-12-28 (E2):** the Phase 4 gate passes with `p4-09` deferred until before launch; its risk is recorded.
- **Spec:** one style guide per book, its model fixed at acceptance, references for main characters (SPEC C4, f06 AC2,
  AC3, AC5, E6); every picture fills a fixed frame (E4); 300 ppi for print (E9); N1 and N2 include images.
- **Module map (E3):** `images` declares the image-AI port; adapters live inside it and are never exported.
- **Prior art:** `p4-04` built and placed seeded, photo-sized placeholder JPEGs in all three renderers (E5).

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Local first; images placeholder until the owner's key | `board/HANDOFF.md` §Decisions, row "Local first, outside services later" | 2026-12-28 |
| E2 | Gate passes with `p4-09` deferred; risk: a model without reference pictures may force rework in f06 | `board/HANDOFF.md` §Decisions, row "Phase 4 gate passes with `p4-07` and `p4-09` deferred" | 2026-12-28 |
| E3 | `images` declares the image-AI port (`make`, `restyle`, `checkUpload`); its allowed calls exclude `ai-text` | `architecture/module-map.md` §Modules (`images`, rank 4), §Allowed calls (`images` row), §Ports | read 2026-12-29 |
| E4 | Frames, filled cropped from the centre: workbook 160×120, 175×105, 118×56 mm; how-to 6×4.1, 1.5×1.125 in; case 6.67×6.0 in and text width × 2.0 in; picture book 7.1×4.6 in. Theme art is placeholder SVG; Urdu pictures flipped | `design/book-themes/course-workbook/tokens.md` §Image frames; `how-to-guide/tokens.md` §Image frames and boxes; `reference-case-book/tokens.md` §Cover, spine and wrap; `picture-book/tokens.md` §Image frame; `indian-languages/style-spec.md` line 105 | read 2026-12-29 |
| E5 | 126 seeded noise JPEGs (q 0.85) at the frames' 300 ppi sizes, 0.27 to 0.74 MB each, 45,556,553 bytes in all; placed by all three renderers. Re-run 2026-12-29 (E22): 45,556,536 bytes, 265,626 to 735,380 each | `prototypes/renderer-bench/README.md` lines 88, 158–160; `summary.json` `image_files`, `image_bytes`; script `ebook-app` branch `card/p4-04-renderer-bench`, `prototypes/renderer-bench/images.py` | 2026-12-28 |
| E6 | `Image` is `{asset, source}`; a caption lives in `Figure.caption`, book text | `architecture/book-schema.json` `$defs.Image`, `$defs.Figure` | read 2026-12-29 |
| E7 | Complex prompts may take up to 2 minutes (`image-consistency` C4.7, CONFIRMED) | https://developers.openai.com/api/docs/guides/image-generation.md | 2026-12-19 |
| E8 | The demo picks its text AI by `AI_PROVIDER`, keys `<NAME>_API_KEY` or `AI_API_KEY`, in `.env.local`, shell wins | `ebook-app/demo/src/ai-config.js`, app commit `1fb3160` | read 2026-12-29 |
| E9 | 300 DPI for KDP; a square 2K picture (2048 px) prints 17.3 cm (`image-consistency` C7.1, CONFIRMED) | https://kdp.amazon.com/en_US/help/topic/G202145060 | 2026-12-19 |
| E10 | Providers return JPEG, WebP or PNG (C7.2, CONFIRMED); a 200-photo book weighed 94.5 MB (C7.5, `UNVERIFIED`) | https://developers.openai.com/api/docs/guides/image-generation.md · https://www.recraft.ai/docs/api-reference/endpoints.md; own test | 2026-12-19 |
| E11 | sharp tints a picture with one colour (C5.4, CONFIRMED) | https://sharp.pixelplumbing.com/api-colour/ | 2026-12-19 |
| E12 | P4-d rows 13–18; nobody read measures drift over a book (R4 still open) | `research/INDEX.md` rows R4, P4-d; `board/todo/p4-09-image-consistency.md` §Acceptance criteria | 2026-12-21 |
| E13 | OpenAI: the model "may occasionally struggle to maintain visual consistency" (C3.6, CONFIRMED); send one reference with each new scene (C3.1, C3.2) | https://developers.openai.com/api/docs/guides/image-generation.md · https://developers.openai.com/cookbook/examples/multimodal/image-gen-models-prompting-guide.md · https://aistudio.google.com/docs/image-generation.md | 2026-12-19 |
| E14 | Reference inputs: C1.1, C1.2, C1.4 CONFIRMED; C1.3, C1.6 PARTIAL, cited in their safe form | `research/image-consistency.md` §C1 (URLs there) | 2026-12-19 |
| E15 | Ten images cost ₹6.5 to ₹46.5 at list price, more for the dearest model | `research/INDEX.md` row R3 | 2026-12-21 |
| E16 | Batch: half price, 24-hour window (C4.2 PARTIAL safe form, C4.3 CONFIRMED); limits by provider (C4.3–C4.6) | https://developers.openai.com/api/docs/guides/batch.md · https://aistudio.google.com/docs/batch-api.md | 2026-12-19 |
| E17 | Seeds promise repeats, not a style across prompts (C2.2, C2.3, C2.5 CONFIRMED; C2.4 PARTIAL) | `research/image-consistency.md` §C2 | 2026-12-19 |
| E18 | Preserving edits "can still change details" (C5.2, PARTIAL safe form) | https://developers.openai.com/api/docs/guides/image-generation.md | 2026-12-19 |
| E19 | DeepSeek lists `deepseek-flash` and `deepseek-v4-pro`, text chat, no image generation; its features table, read flattened, shows Vision ✓ for `deepseek-flash` (`UNVERIFIED`) | https://api-docs.deepseek.com/quick_start/pricing | 2026-12-29 |
| E20 | Workbook: 492 words a page of plain text, 269 as the theme lays a chapter out | `prototypes/page-fit/README.md` line 25 | 2026-12-28 |
| E21 | FLUX 3 Image Klein exists, $0.014 at 2K; BFL publishes a LoRA guide for it (C3.4, C6.4 CONFIRMED) | https://bfl.ai/pricing · https://docs.bfl.ai/llms.txt | 2026-12-19 |
| E22 | `p4-04`'s `images.py` re-run for 126 pictures (25 openers, 100 sections, 1 cover): 129.44 s wall, 126 files, 45,556,536 bytes, 265,626 to 735,380 each; Intel i7-8850H, macOS 15.7.9, installed Chrome | In a scratch folder: `git -C ebook-app show origin/card/p4-04-renderer-bench:prototypes/renderer-bench/images.py > images.py && /usr/bin/time -p python3 -I images.py out 25 100` | 2026-12-29 |
| E23 | Vercel's system variables: `VERCEL_ENV`, "The environment that the app is deployed and running on", `production`, `preview` or `development`, at build and run time; exposed when "Enable access to System Environment Variables" is ticked | https://vercel.com/docs/environment-variables/system-environment-variables | 2026-12-29 |

**Arithmetic.** Pixels at 300 ppi = inches × 300; mm ÷ 25.4 = inches. Workbook opener 175 mm = 6.890 in → 2067 px;
picture-book page 7.1 in → 2130 px; case photo 6.67 × 2.0 in → 2001 × 600 px, aspect 3.335. A picture 2048 px wide in
those frames: 2048 ÷ 6.890 = 297.3 ppi; 2048 ÷ 7.1 = 288.5 ppi. Mean placeholder: 45,556,553 ÷ 126 = 361,560 bytes. Drawing time: 129.44 s ÷ 126 = 1.03 s a picture, Chrome's start-up
included (11 launches of 12 pictures or fewer); a 30-picture book's count is the author's example, not a tier's (`UNVERIFIED`).

## Revisit when

- The owner gives an image AI key: `p4-09` runs, and its provider ADR is written. Before launch at the latest (E2);
  Decision 6 stops a production start until then.
- `p4-09` finds no affordable model that takes reference pictures (Q2): re-plan feature 06's AC2 and AC5 (risk G1).
- A real picture's file is more than twice or less than half the placeholder's size for the same frame (Q10): change
  the placeholder's weight so file-size and render-time checks stay honest.
- Any process that wires the adapter, ADR 0002's worker included, runs on a host other than Vercel, or Vercel's system
  variables are not exposed (E23): 6b needs that host's production marker; 6a still stops an unset `IMAGE_PROVIDER`.
- A layout, print check or editor flow behaves differently with real pictures than with placeholders: that is a defect
  in this ADR's [placeholder spec](#what-a-placeholder-picture-is), fixed by a superseding ADR.
