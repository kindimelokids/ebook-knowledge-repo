# research/ — INDEX

> Phase 1 domain research, and what a second party found when it checked every claim (`p1-07`, corrections to
> `p1-28`). This file closes the Phase 1 gate (`p1-08`, 2026-12-21). A spec cites a claim by file and id, and only
> as [What a spec may cite](#what-a-spec-may-cite) allows.

Sections below, most needed first:
1. [What a spec may cite](#what-a-spec-may-cite) — before you cite any claim
2. [KICKOFF §9 risks after Phase 1](#kickoff-9-risks-after-phase-1) — before you design around a risk
3. [What still needs a measurement or an answer](#what-still-needs-a-measurement-or-an-answer) — when planning Phase 4, or when a spec needs a number nobody has
4. [Verdict counts](#verdict-counts) — when you want the totals per file
5. [Cluster map](#cluster-map) — when you look for the cluster that covers a topic

| # | File | Read it when | Clusters | Lines |
|---|---|---|---|---|
| 1 | [competitors.md](competitors.md) | You need to know what rival tools do, charge, or fail at | C1–C11 | 227 |
| 2 | [book-design.md](book-design.md) | You are templating a book, setting words per page, or choosing a page size or export | C1–C9 | 173 |
| 3 | [pdf-rendering.md](pdf-rendering.md) | You are choosing how to make the PDF, sizing server work, counting pages, or pricing a render | C1–C9 | 202 |
| 4 | [image-consistency.md](image-consistency.md) | You are choosing an image model, keeping a book's pictures in one style, or handling uploads | C1–C7 | 144 |
| 5 | [ai-cost.md](ai-cost.md) | You are costing a book, choosing a text model, or testing the ₹20 target | C1–C7 | 186 |
| 6 | [payments-india.md](payments-india.md) | You are choosing a payment provider, pricing tiers or credits, or writing the refund policy | C1–C8 | 164 |
| 7 | [verification-log.md](verification-log.md) | You want the counts, the worst problem found, or how the claims were checked | all | 262 |
| 8 | [verification-competitors.md](verification-competitors.md) | You are about to cite a claim about a rival tool | C1–C11 | 118 |
| 9 | [verification-book-design.md](verification-book-design.md) | You are about to cite a claim about book layout, print or export rules | C1–C9 | 110 |
| 10 | [verification-pdf-rendering.md](verification-pdf-rendering.md) | You are about to cite a claim about rendering or Vercel limits | C1–C9 | 103 |
| 11 | [verification-image-consistency.md](verification-image-consistency.md) | You are about to cite a claim about image models | C1–C7 | 86 |
| 12 | [verification-ai-cost.md](verification-ai-cost.md) | You are about to cite a price or a cost per book | C1–C7 | 83 |
| 13 | [verification-payments-india.md](verification-payments-india.md) | You are about to cite a fee, a payment rule or a refund rule | C1–C8 | 99 |

## What a spec may cite

Cite by file and id. A `PARTIAL` claim may be cited only in the form in the last column; the row file has the detail and
the quote. `UNSOURCED` claims may not be cited: they are our own tests and counts, sums that rest on them,
and statements that nothing was found.

| File | `CONFIRMED`: cite as written | `UNSOURCED`: do not cite |
|---|---|---|
| competitors | C1.1, C1.2, C1.4–C1.7, C2.2–C2.4, C2.6, C3.1–C3.5, C3.7, C4.1–C4.5, C4.7, C5.1–C5.5, C5.7, C6.1–C6.5, C6.7, C7.1–C7.6, C8.1–C8.3, C9.1–C9.5, C10.1, C10.3–C10.7, C11.1, C11.2, C11.4–C11.7 | C6.6, C11.3 |
| book-design | C1.1, C1.4–C1.6, C2.2–C2.6, C3.2–C3.4, C4.1–C4.6, C5.1–C5.6, C6.1, C6.2, C6.4–C6.7, C7.1, C7.3, C7.4, C8.2, C9.3, C9.4, C9.6 | C4.7 |
| pdf-rendering | C1.1–C1.7, C2.1–C2.7, C3.1–C3.6, C4.1–C4.5, C5.1, C6.1, C6.2, C6.4, C6.5, C6.7, C8.1–C8.6, C9.1–C9.4, C9.6 | C5.2, C5.4, C5.5, C7.1–C7.5 |
| image-consistency | C1.1, C1.2, C1.4, C1.5, C2.2, C2.3, C2.5, C3.1, C3.2, C3.4, C3.6, C4.3–C4.7, C5.3–C5.6, C6.1–C6.6, C7.1–C7.4 | C7.5 |
| ai-cost | C1.1, C1.2, C1.4–C1.6, C2.1–C2.5, C3.2, C5.5, C6.1, C6.2, C6.4, C6.5, C7.2, C7.3 | C3.3, C3.4, C4.2–C4.4, C5.1–C5.3 |
| payments-india | C1.1, C1.2, C1.4–C1.7, C2.1–C2.5, C2.7, C3.1–C3.4, C3.7, C4.1, C4.3–C4.6, C5.1–C5.4, C6.1–C6.7, C7.1–C7.3, C7.6, C7.7, C8.2–C8.4 | — |

| File | `PARTIAL` claim | What does not hold | The form that is safe to cite |
|---|---|---|---|
| competitors | C1.3 | PDF import and ePub/Kindle export start at the Pro plan, transcription and web export at Premium; Standard lists no export | Every part, for the product as a whole |
| competitors | C2.1 | Not every book type gets all three exports: formats "depend on the book workflow" | The six workflows, the layout settings, and PDF, EPUB and DOCX as formats |
| competitors | C2.5 | "In India" and "its own" are inferences; the page states neither | Visual books and courses, priced in rupees; no tool for making a book. KICKOFF §10 does name it |
| competitors | C3.6 | "Not pages": the pricing page does not speak of pages at all | Extra words are free; a shortfall is refunded pro rata |
| competitors | C4.6 | "Used as it is" for a swapped picture is not stated | The character sheet drawn from one uploaded picture |
| competitors | C5.6 | "US dollars": the page shows only "$" | The five languages |
| competitors | C10.2 | The 20+ templates are on the pricing page, not tied to layout or to workbooks | The form fields; branding by logo, colours and fonts |
| book-design | C1.2 | Not from finished books alone: "our own templates, fonts, and finished books" | All averages and ranges |
| book-design | C1.3 | "For novels": the page gives the chart for any manuscript | The three numbers |
| book-design | C2.1 | "Type size only": the page does not say that trim, margins and leading stayed the same | The four page counts for 25,000 words at 11 to 12.5 pt |
| book-design | C3.1 | The page is about another book, *Core Cases*, and says this of the "at a Glance" series, and of chapters, not topics | The double-page spread with diagrams and short text |
| book-design | C5.7 | Both covers have four paragraphs, and both carry the website | Logo, quotation, photo and bio on one, app-store links on the other |
| book-design | C6.3 | "Must be set up with bleed": the page says "your entire file should be set up with bleed" | KDP advises bleed for the whole file if one page has art to the edge ("should"); 0.125 in wider and 0.25 in higher |
| book-design | C7.2 | "Must" for the font colour: the page says "Body text should not have an imposed font color throughout the book" | Default size and line height, no black or white background (both "must"); some colour allowed in sections |
| book-design | C8.1 | The screenshot is not full-page: two lines of text and a highlighted line share the page | Everything else in (a), and all of (b) |
| book-design | C8.3 | The eleven steps carry no numbers, only white squares on a line | Everything else in (a), and (b) to (d) |
| book-design | C8.4 | The chapter opener has neither toolbar nor icon strip | The frame on the other five pages seen, and the accent colours |
| book-design | C8.5 | The two pages do not face each other: they are numbered 22 and 55 | What is on each page |
| book-design | C8.6 | Not on every page: the 51TS opener has a plain top header, and five pages show neither number nor name | Most numbered pages |
| book-design | C8.7 | The preview sizes: FMH is 1177×1654 (one 1165×1637), 51TS 1293×1816, served at 1200×1685 | #FF5612 on buttons, the 1:1.4 shape, no printed size in the text, 270 and 436 |
| book-design | C9.1 | "Every page": the cover and the contents page hold no single case | One case on each of the 19 case pages seen |
| book-design | C9.2 | Complications have round photos on some pages only; others show organ pictures or icons | The order of the parts, and the rest of the description |
| book-design | C9.5 | Condition 6 has no Hindi in its title; condition 5 has a "PREVENTION" bar as well | Several pages per condition, the red bars in that order, bulleted boxes |
| pdf-rendering | C3.7 | "Does not make a PDF" is not stated; nothing in the specification offers it | The rest; a cover file is needed as well |
| pdf-rendering | C4.6 | "Drafts": the page says standards "published by the W3C" | Free, runs in a browser, adds print features |
| pdf-rendering | C5.3 | $0.49, and that nearly all of it is for size, rest on C7.3 | The larger size costs more |
| pdf-rendering | C5.6 | $0.006 and $0.004 rest on C7.3. $0.004 also needs all five books in one start: five starts would cost $0.013 | The 1-minute minimum |
| pdf-rendering | C5.7 | $0.03 rests on C7.3. "A month" is not on the page, which gives no period | $0.025 per GB to store, $0.067 per GB to send |
| pdf-rendering | C6.3 | Solid borders are converted too. The page also names gradients, filters and blend modes as not converted | RGB from Chromium; photos must be swapped by hand |
| pdf-rendering | C6.6 | Typst only "tries to avoid" widows and orphans | Headers, numbering, bleed, breaks, PDF/A and PDF/UA but no PDF/X |
| pdf-rendering | C9.5 | "Without a request time limit": neither page speaks of a time limit. One says "An instance can stop at any time" | It runs "continuously"; sizes, both quotas, the 9 days, what stops a daemon |
| image-consistency | C1.3 | The field names up to `input_image_8` are not on the cited page | 10 images for FLUX 3.1, 8 through the API for FLUX.2 |
| image-consistency | C1.6 | `flexible` and `precise` are for V4 and V4.1 only; V2 and V3 take only `regular` | Style from 1 to 10 images, `style_id`, V4 Styles need a style |
| image-consistency | C2.1 | The date is for three Imagen 4.0 models, and is "the earliest possible"; others went on 10 November 2025 and 17 February 2026 | The seed rule, the notice, the replacement and its date |
| image-consistency | C2.4 | A third model, the SD 2.0 inpainting model, was also used, for another experiment | All effects of seeds, and the quotation |
| image-consistency | C3.3 | The comic example sets no hex colours (they are in another section), and does not repeat the description in every panel | Separate panels; the advice to repeat the details; hex colours in FLUX.2 |
| image-consistency | C3.5 | That the methods need access to the model is our own reading, on none of the pages | Sharing inside the model; ConsiStory without training; what IP-Adapter does |
| image-consistency | C4.1 | The 2.6 page names the usage tier as well as the account. Only the `sunburst` pages are cited | Build 20, Launch 150, Grow 250 for 2.5 `sunburst` |
| image-consistency | C4.2 | "The model pages" is one page, for 2.6 `sunburst`; the `flare` page is not cited | Half price, 24 hours, 2.5 support, and the conflict for 2.6 `sunburst` |
| image-consistency | C5.1 | "Higher stays closer": Ideogram gives `image_weight` as "How closely the result should follow the source image, from 1 to 100" and does not say which end is closer | Google's restyling that keeps the composition; Recraft's `strength` from 0 to 1; Ideogram's `image_weight` from 1 to 100 |
| image-consistency | C5.2 | "Restyling": the page speaks of a mode for repeated edits of one image, which "can help preserve" details, not of restyling | "Details can still change" in that mode |
| ai-cost | C1.3 | $0.25 is for text, image and video; audio input is $0.50 | All other prices |
| ai-cost | C3.1 | Google names no language | About 4 characters a token at both |
| ai-cost | C3.5 | That thinking "cannot be read off a price list" has no source | The three sums; that thinking comes on top (C1.5) |
| ai-cost | C3.6 | "Divide differently": the page says other languages "can have" other ratios. "For English only" is our own conclusion | That the ratio can differ by language |
| ai-cost | C4.1 | That the code layer calls no AI model is only implied by "programmatic" | The checks in the code layer; with no call, no token cost |
| ai-cost | C5.4 | ₹61.8 for Nano Banana Pro in batch is our inference | Every other price |
| ai-cost | C5.6 | Every rupee figure rests on C3.4, so on C3.3. C1.5 does give an A5 figure, about 100 words a page | The words a page taken from `book-design` C1.1 to C1.4 |
| ai-cost | C6.3 | OpenAI's 1.25 times is for GPT-5.6 and later; earlier models pay nothing to store | Claude and Gemini 4 |
| ai-cost | C6.6 | The batch saving of ₹18.4 rests on C5.2, so on C3.3 | The prompt cost with and without reuse, and the ₹3.1 saved |
| ai-cost | C7.1 | The response does not name the European Central Bank | The rate, its date, and ₹20 = $0.2167 |
| payments-india | C1.3 | That an individual cannot have card payments from abroad is our own reading of two tabs | Bank approval, PayPal as a must for individuals, no NGOs, the FAQ's contradiction |
| payments-india | C2.6 | Tax is charged on "certain products and services", and by business or tax status too | 0.4% capped at ₹200, 0.7%, 0.4% per invoice |
| payments-india | C3.5 | Razorpay asks for the page links of a website only; for an app it asks for the app address and test login | Everything for a website; Stripe's list |
| payments-india | C3.6 | "Is also asked for": the page says "you may need to provide" an Import Export Code and a purpose code | Every paper listed for each kind of business; C7.3 gives the exception |
| payments-india | C4.2 | Not before each debit that tops up FASTag or NCMC balances | 24 hours, sent by the issuer, with a way to opt out |
| payments-india | C5.5 | The ₹1,00,000 list also has MCC 6012, Financial Institutions | INR only, ₹15,000, the FAQ's other answer, no UPI from Stripe (C1.5) |
| payments-india | C7.4 | "While signing up": a new user meets the question later, when activating international payments in the Dashboard | A purpose code is a must; HS or Import Export Code by business requirements; new users can answer "not applicable", existing ones see the field with certain codes only; P0802 for software |
| payments-india | C7.5 | "Must be set first": the page says only that it is "important" to set it | The certificate, and Stripe's bank email |
| payments-india | C8.1 | That a credit pack bought one at a time needs no mandate or 24-hour notice is our own reading. RBI's page neither says nor denies it | The rules cover recurring payments; one-time ones are not mentioned |


## KICKOFF §9 risks after Phase 1

`settled` = the research answers it; `narrowed` = it says what is possible and what it would cost, but only a
test can say whether it works for us; `still open` = the research cannot answer it. Every id below is
`CONFIRMED`, or `PARTIAL` and cited only in its safe form ([What a spec may cite](#what-a-spec-may-cite)).

| # | Risk in KICKOFF §9 | Label | What the research says | Claims |
|---|---|---|---|---|
| R1 | Long generation vs Vercel function time limits | **narrowed** | One function stops at 300 s, or 800 s on Pro, with a 504. Vercel Workflows has no limit on a run, saves each finished step and resumes after a crash; each step keeps the function limit, and a run on Node.js ends at 25,000 events. AI batch jobs run up to 24 hours at Anthropic and OpenAI; Google aims for 24 hours and expires a job after 48. Whether one book's steps fit is untested | `pdf-rendering` C1.1, C1.2, C9.1, C9.2, C9.3; `ai-cost` C6.1 |
| R2 | Headless-Chrome PDF rendering on Vercel | **narrowed** | Vercel documents Chrome in a function with a compressed build of 50 MB or more that unpacks to 209 MB. Cold start was measured only on AWS Lambda. Hosted services and engines to run elsewhere are priced. Our own render test ran on a laptop and is `UNSOURCED` | `pdf-rendering` C1.3, C2.1, C2.2, C2.5, C3.1, C4.1 |
| R3 | ≈ ₹20 per book for the Basic tier | **still open** | Image prices are confirmed: ten images cost from ₹6.5 to ₹46.5 at list price, more for the dearest model. No text cost of a whole book is confirmed: every one rests on one sample paragraph of ours. Razorpay takes ₹2.36 of each ₹100 domestic sale | `ai-cost` C2.1, C5.4 (safe form), C6.1, C6.2; `payments-india` C2.7 |
| R4 | Image style consistency across a whole book | **still open** | OpenAI, Google, Black Forest Labs and Ideogram take reference images, and OpenAI's and Google's guides advise sending an earlier picture with every new one. OpenAI itself lists consistency as a known limitation. Nobody read measures drift over a book | `image-consistency` C1.1, C1.2, C1.3 (safe form), C1.4, C3.1, C3.2, C3.4, C3.6 |
| R5 | Payment provider fit for India and abroad | **narrowed** | Razorpay takes sign-ups, individuals included; Stripe is invite only. Fees, RBI's rules on mandates and stored cards, and one-time payments are confirmed. Open: which business type we sell as. It decides foreign payments: Stripe serves individuals for domestic payments only, and Razorpay needs PayPal for an individual's; GST; the FX charges; whether our credits are a closed-system instrument | `payments-india` C1.1, C1.2, C1.3 (safe form), C2.1, C2.7, C3.7, C4.1, C4.4, C8.2, C8.4 |
| R6 | Legal and disclaimer requirements for AI-written medical, legal and financial content | **still open** | Only conventions: a disclaimer on the copyright page, one at the foot of each case page in one book seen, and rivals that add one. No Phase 1 card covered the law | `book-design` C5.5, C5.6; `competitors` C6.3 |

## What still needs a measurement or an answer

Every row of the six files' "Open questions" sections. The last column suggests the Phase 4 card that would
settle it. Rows marked *ask* need an answer from a person or company; rows marked *desk* need a person to buy,
sign up or read in a browser. Neither needs a prototype. The cards are suggestions: Phase 4 plans them.

| Suggested card | What it does | Risk |
|---|---|---|
| **P4-a** Render on Vercel | Row 1: deploy the `pdf-rendering` C7 book to a Vercel function at 2 GB and 4 GB; record time, memory, cold start and file size. Row 2: on the same deployment, 20 calls spaced far enough apart to start cold. Row 3: render the book in 25-page parts, merge, and compare memory, size and numbering | R1, R2 |
| **P4-b** Engines compared | Row 7: build the `pdf-rendering` C7 book in Prince, WeasyPrint, Typst and react-pdf and time each; price it at C5.5's rates (every 100 s for five books adds about $0.009), per 1000 pages | R2 |
| **P4-c** Real book cost | Row 8: generate 3 books per tier and add up the `usage` in every reply. Row 9: write 5 chapters per candidate model at its lowest and its default effort; read the output tokens. Row 10: count tokens for one real chapter in the final book format with each provider's own counter. Row 11: run the judge on 30 generated chapters. Row 12: make one GPT-Image-2.6 picture at each quality and size; read `usage` | R3 |
| **P4-d** Image consistency | Row 13: make the same 30 pictures on each of 3 or 4 models with one reference; have people score them blind. Row 14: make 50 from one reference; compare numbers 1, 25 and 50. Row 15: on one model, 10 prompts with one seed and 10 with random seeds; compare. Row 16: send the same Nano Banana request twice with one seed; compare. Row 17: restyle 10 real uploads; compare labels and details by eye. Row 18: generate one book in each rival tool; compare the images side by side | R4 |
| **P4-e** Print files | Row 19: convert one file to CMYK and submit it to a printer's checker. Row 20: print one page at JPEG quality 60, 75, 85 and 95 and compare | R2 |
| **P4-f** Writing quality | Row 21: have people score the same chapter from 4 or 5 models blind | R3 |
| **P4-g** Page fill | Row 4: run the adjust loop on 10 sample books and count re-renders. Row 5: render one sample chapter per book type in our template, count words and PDF pages, and repeat at 3 type sizes. Row 6: render the longest real case in a one-page template and check for overflow | page count |

| # | File | Question | Settled by |
|---|---|---|---|
| 1 | pdf-rendering | Does Chrome on Vercel finish a 200-page illustrated book, and on which plan? | P4-a |
| 2 | pdf-rendering | Cold start and memory of Chrome on Vercel | P4-a |
| 3 | pdf-rendering | Does rendering chapters apart and merging them cut memory and keep page numbers right? | P4-a |
| 4 | pdf-rendering | How many re-renders does hitting a page count take? | P4-g |
| 5 | book-design | How many words fit on our pages, per book type? | P4-g |
| 6 | book-design | Do case pages stay on one page when the text is long? | P4-g |
| 7 | pdf-rendering | How fast are Prince, WeasyPrint, Typst and react-pdf on 200 illustrated pages, and what does each cost? | P4-b |
| 8 | ai-cost | What does one real book cost? | P4-c |
| 9 | ai-cost | How many thinking tokens does a chapter use? | P4-c |
| 10 | ai-cost | How large is the JSON share? | P4-c |
| 11 | ai-cost | How often does a chapter fail the judge, and what does a retry cost? | P4-c |
| 12 | ai-cost, image-consistency | What does a GPT-Image-2.6 picture cost? | P4-c |
| 13 | image-consistency | Which model holds one style best over a whole book? | P4-d |
| 14 | image-consistency | How far does style drift by picture 50? | P4-d |
| 15 | image-consistency | Does sharing a seed help when the prompts differ? | P4-d |
| 16 | image-consistency | Do Google's Nano Banana models accept a seed, and does it repeat an image? | P4-d |
| 17 | image-consistency | Does restyling an upload damage it when it carries facts, such as a chart or a medical photo? | P4-d |
| 18 | competitors | Do character sheets really hold a style? | P4-d, with one book from each rival |
| 19 | pdf-rendering | Will Indian print services accept Chrome's RGB files? | P4-e |
| 20 | image-consistency | How low can JPEG quality go before print suffers? | P4-e |
| 21 | ai-cost | Which model writes well enough for each tier? | P4-f |
| 22 | competitors | How close do rivals get to the page count ordered? | *Desk*: order one book from MakePDFBook and InkStantAI and count its pages |
| 23 | competitors | Are the C6.6 and C11.3 features truly missing? | *Desk*: sign up to each tool and check |
| 24 | competitors | What do Reddit and Trustpilot users say first-hand? | *Desk*: a person opens the threads in a browser |
| 25 | competitors | Is MakePDFBook the only rupee-priced generator? | *Desk*: search Indian app stores and Product Hunt |
| 26 | book-design | Type size for an adult workbook | *Desk*: measure 2 or 3 bought workbooks |
| 27 | book-design | Image-to-text ratio of a visual workbook page | *Desk*: measure 20 pages of 2 or 3 bought workbooks |
| 28 | book-design | ZebraLearn's printed size, type size and words per page | *Desk*: buy one book and measure it |
| 29 | image-consistency | Midjourney's style options and API access | *Desk*: read its pages in a browser |
| 30 | book-design | What must a medical or financial disclaimer say in India? | *Ask* a lawyer (R6) |
| 31 | payments-india | Which business type will sell? | *Ask* the owner: it decides foreign cards (R5) |
| 32 | payments-india | Would Stripe invite us? | *Ask* Stripe, once the business exists |
| 33 | payments-india | What would PayPal cost an unregistered individual selling abroad? | *Desk*: read PayPal's India fees, only if we sell as an individual |
| 34 | payments-india | What does Razorpay's currency conversion really cost? | *Desk*, after row 31: take one small foreign payment and compare the settled amount with that day's rate. It needs a Razorpay account whose international payments the banks have approved (`payments-india` C1.3) |
| 35 | payments-india | When does Stripe charge 3%, and when 4.3%? | *Ask* Stripe |
| 36 | payments-india | Razorpay's fee for a domestic Amex, Diners or corporate card | *Ask* Razorpay |
| 37 | payments-india | Razorpay's fee for EMI | *Ask* Razorpay, only if we offer EMI |
| 38 | payments-india | Razorpay's fee for recurring UPI | *Ask* Razorpay |
| 39 | payments-india | GST: must we register, what rate applies, how are exports treated? | *Ask* an accountant |
| 40 | payments-india | Which purpose code fits an ebook service? | *Ask* Razorpay or an accountant |
| 41 | payments-india | Are our credits a closed-system instrument, and may they expire? | *Ask* a lawyer |
| 42 | ai-cost | What tax and card fees apply to our AI bills in India? | *Ask* an accountant; read the first real invoice |

## Verdict counts

From [verification-log.md](verification-log.md#counts), counted again row by row for this index.

| File | Clusters | Claims | `CONFIRMED` | `PARTIAL` | `CONTRADICTED` | `UNSOURCED` |
|---|---|---|---|---|---|---|
| competitors | 11 | 69 | 60 | 7 | 0 | 2 |
| book-design | 9 | 54 | 37 | 16 | 0 | 1 |
| pdf-rendering | 9 | 58 | 42 | 8 | 0 | 8 |
| image-consistency | 7 | 41 | 30 | 10 | 0 | 1 |
| ai-cost | 7 | 36 | 18 | 10 | 0 | 8 |
| payments-india | 8 | 50 | 41 | 9 | 0 | 0 |
| **All** | **51** | **308** | **228** | **60** | **0** | **20** |


## Cluster map

Cluster ids repeat across files, so always cite the file too: `competitors C3.2`.

| File | Cluster | Covers |
|---|---|---|
| competitors | C1, C2, C10 | What each tool accepts, makes and exports, and how far its layout can be changed |
| competitors | C3 | Page-count promises |
| competitors | C4 | Image style consistency |
| competitors | C5 | Tools and prices aimed at India |
| competitors | C6, C11 | KICKOFF §6 features found and not found, with a table of every item |
| competitors | C7, C8 | Prices: subscriptions; per book or pack |
| competitors | C9 | Public user complaints |
| book-design | C1, C2 | Words per page, and what moves the page count |
| book-design | C3, C4 | Per-case layout in reference books; workbook conventions |
| book-design | C5 | Front and back matter, disclaimers, back cover |
| book-design | C6, C7 | Print-on-demand rules; EPUB and Kindle reflow |
| book-design | C8, C9 | ZebraLearn and Digitotal preview pages, page by page |
| pdf-rendering | C1, C2 | Vercel function limits and prices; running Chrome inside a function |
| pdf-rendering | C3, C4, C5 | Hosted render services, engines to run yourself, and cost per 1000 pages |
| pdf-rendering | C6, C8 | Book features by engine; how to count pages after render |
| pdf-rendering | C7 | Our own laptop test of Chrome on books of 1 to 400 pages |
| pdf-rendering | C9 | Queues, workflows and workers for long jobs |
| image-consistency | C1, C2 | Reference images, style settings and seeds, by provider |
| image-consistency | C3 | Published methods for keeping a set consistent |
| image-consistency | C4, C6 | Rate limits and batch jobs; price per image |
| image-consistency | C5 | Matching user uploads to a theme, and what each way loses |
| image-consistency | C7 | Print size, compression and file size |
| ai-cost | C1, C2 | Text and image prices by provider |
| ai-cost | C3, C4 | Tokens per chapter, and what the validator adds |
| ai-cost | C5 | A worked 100-page book against ₹20 (calculated, not measured) |
| ai-cost | C6, C7 | Batch and caching savings; the rupee rate used |
| payments-india | C1, C2, C3 | Razorpay and Stripe in India: access, currencies, payout time, fees and onboarding |
| payments-india | C4, C5 | RBI rules for recurring and stored cards; what happens when a renewal fails |
| payments-india | C6, C7 | Refunds and chargebacks, with costs; what international cards need |
| payments-india | C8 | One-time credit packs, and RBI's prepaid rules |
