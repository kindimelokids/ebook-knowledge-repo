# Verification — competitors

> One row for each of the 69 claims in [competitors.md](competitors.md), checked by 11 separate agents, one per
> cluster. How the pass was run: [verification-log.md](verification-log.md). A spec may cite a claim that is
> `CONFIRMED`, or `PARTIAL` in the form that holds. Nothing else.

## INDEX
1. [What does not hold](#what-does-not-hold) — read it before you cite a `PARTIAL` claim
2. [Rows](#rows) — verdict and evidence per claim
3. [Notes](#notes) — limits of rows that passed

**Counts:** 56 `CONFIRMED` · 11 `PARTIAL` · 0 `CONTRADICTED` · 2 `UNSOURCED`. Findings filed: 5, in `p1-18-correct-competitors`.

## What does not hold

**Finding** is the severity by the table in the research skill, or why there is none. "None" means: no spec would rely on the part that fails, or the claim says so itself, or it is tagged `UNVERIFIED`.

| Claim | Verdict | What does not hold | What holds | Finding |
|---|---|---|---|---|
| C1.3 | PARTIAL | PDF import and ePub/Kindle export start at the Pro plan, transcription and web export at Premium; Standard lists no export | Every part, for the product as a whole | None: no requirement rests on a rival's plan limits |
| C2.1 | PARTIAL | Not every book type gets all three exports: formats "depend on the book workflow" | The six workflows, the layout settings, and PDF, EPUB and DOCX as formats | None: no requirement rests on it |
| C2.5 | PARTIAL | "In India" and "its own" are inferences; the page states neither | Visual books and courses, priced in rupees; no tool for making a book. KICKOFF §10 does name it | None: no requirement rests on it |
| C10.2 | PARTIAL | The 20+ templates are on the pricing page, not tied to layout or to workbooks | The form fields; branding by logo, colours and fonts | None: no requirement rests on it |
| C3.1 | PARTIAL | The price does not follow from the page count alone. It follows the words written, which depend on pages, text size and paper size | 30 to 300 pages to choose from | **High**: a spec for price tiers by page count would copy the wrong model |
| C3.2 | PARTIAL | Left out: the buyer must write within 7 days of the order, and a refund comes only if the book cannot be corrected | The 90% limit, correct or refund, page counts "approximate" | **High**: a page-count promise and refund policy would copy a more generous rule than the source's |
| C4.6 | PARTIAL | "Used as it is" for a swapped picture is not stated | The character sheet drawn from one uploaded picture | None: it describes one rival's button; no requirement rests on it |
| C5.2 | PARTIAL | ₹139 is not the lowest price listed: Scan to Book is "25 pages ₹124". The page counts are for 9.5 pt text, which the claim does not say | All three price points, for an AI-written book | **High**: price tiers for India would be set against a wrong floor, and against pages of unusually small text |
| C5.6 | PARTIAL | "US dollars": the page shows only "$" | The five languages | None: no requirement rests on it |
| C11.4 | PARTIAL | No limit of 10 is given for AI images; 10 is the limit for the buyer's own photos | ₹5 an image, how images are placed, 10 own photos free, AIWriteBook's 15 credits | **High**: a limit on images per book would cite a limit that the source does not give |
| C8.1 | PARTIAL | It does not only charge per book: it also offers monthly plans | The four one-time prices and page limits | **High**: the choice between paying per book and a plan would cite it as a pure pay-per-book rival |

Also `UNSOURCED`, and tagged `UNVERIFIED` in the research file, so no finding: C6.6, C11.3.

## Rows

| Claim | Verdict | Verifier | Date | Evidence quote (≤25 words) |
|---|---|---|---|---|
| C1.1 | CONFIRMED | competitors-C1 | 2026-12-21 | Home page form: "Research seed & sources"; "Specific layout requirements"; "Content Type Select content type...". Docs: "Microsoft Word format via utils/docxgen.py." |
| C1.2 | CONFIRMED | competitors-C1 | 2026-12-21 | "You can preview each chapter and regenerate it as many times as you like"; "and edit it in your preferred writing tool." |
| C1.3 | PARTIAL | competitors-C1 | 2026-12-21 | Standard plan: "Import From the Web, MS Word & Google Docs". Pro: "Import From the Web, MS Word, Google Docs & PDF"; "Export to Kindle, iBooks, ePub" |
| C1.4 | CONFIRMED | competitors-C1 | 2026-12-21 | Free: "PDF only". Creator: "No watermark; PDF, EPUB and Word". Products: "Illustrated picture books"; "Workbooks and journals"; "Convert to audio" |
| C1.5 | CONFIRMED | competitors-C1 | 2026-12-21 | "You choose the trim size, the interior style, the paper and the front and back matter." |
| C1.6 | CONFIRMED | competitors-C1 | 2026-12-21 | "Youbooks is built for complete 15k–300k word books."; "across 1,000+ steps for 10,000–300,000 word books" |
| C1.7 | CONFIRMED | competitors-C1 | 2026-12-21 | "Visual books are their own book type, for picture books, coloring books, comics and manga." |
| C2.1 | PARTIAL | competitors-C2 | 2026-12-20 | "Available export formats depend on the book workflow; inspect the exported file, navigation, margins, and retailer preview before publishing." |
| C2.2 | CONFIRMED | competitors-C2 | 2026-12-20 | "Complete package ready for KDP upload: interior, covers, metadata, and checklist." / "Live trim, bleed and safe-area guides for KDP trim sizes" |
| C2.3 | CONFIRMED | competitors-C2 | 2026-12-20 | "EPUB for Kindle and Apple Books, and a 6×9 print-ready PDF" / "Three different covers" / "before you pay" / "Word file" |
| C2.4 | CONFIRMED | competitors-C2 | 2026-12-20 | "Chapter index shown for your approval before writing starts" / "contents page, page numbers and your footer on every page" |
| C2.5 | PARTIAL | competitors-C2 | 2026-12-20 | "Practical Visual Books & Courses for Finance & Business" / "₹ 4999 /Year" |
| C2.6 | CONFIRMED | competitors-C2 | 2026-12-20 | "log in with that email and a one-time code" / "kept for 6 months from the order for re-download" |
| C10.1 | CONFIRMED | competitors-C10 | 2026-12-20 | "Create eBooks, Kindle books, Leadmagnets, Flipbooks and Blog posts"; "Show Notes, Dynamic Flipbooks, Transcripts" |
| C10.2 | PARTIAL | competitors-C10 | 2026-12-21 | "Enter the topic, target audience, and learning objectives."; "20+ expertly designed templates for every niche and industry."; "Logo, colours, fonts" |
| C10.3 | CONFIRMED | competitors-C10 | 2026-12-21 | "Youbooks delivers a cohesive draft, not a print layout."; "Fact-check niche claims and format covers in Word, Atticus, or Vellum." |
| C10.4 | CONFIRMED | competitors-C10 | 2026-12-20 | "Pick your ebook topic and define chapters" |
| C10.5 | CONFIRMED | competitors-C10 | 2026-12-20 | "Choose chapter organization, page count, exercise types, and whether to include answer keys."; "100+ fonts and page-level layout controls" |
| C10.6 | CONFIRMED | competitors-C10 | 2026-12-21 | "What's your book about?"; "How long?"; "For my business"; "As a gift"; "Children's stories"; "3 cover designs"; "Word file to edit" |
| C10.7 | CONFIRMED | competitors-C10 | 2026-12-21 | "Self-help", "Memoir", "Stories", "How-to" (each on its own line); "Steps / Lists / Tables"; "Standard book"; "Colour edition" |
| C3.1 | PARTIAL | competitors-C3 | 2026-12-20 | "Choose the number of pages (30 to 300)?" / "The words depend on the pages, text size and paper size you choose" |
| C3.2 | PARTIAL | competitors-C3 | 2026-12-20 | "within 7 days of the order" / "has fewer than 90% of the pages you ordered" / "rebuild or extend the book" / "Page counts are approximate" |
| C3.3 | CONFIRMED | competitors-C3 | 2026-12-20 | "Short (50-100 pages) Medium (100-200 pages) Long (200-300 pages) Epic (300+ pages)" |
| C3.4 | CONFIRMED | competitors-C3 | 2026-12-20 | "Up to 50 pages" / "Up to 150 pages" / "Up to 300 pages" / "Up to 500 pages" |
| C3.5 | CONFIRMED | competitors-C3 | 2026-12-20 | "page count" / "Choose age range and page count" / "24–32 for picture books, 48–64 for early readers" / "10 to 16 story pages, 14 by default" |
| C3.6 | CONFIRMED | competitors-C3 | 2026-12-20 | "Over-delivery is free; under-delivery refunds pro-rata" |
| C3.7 | CONFIRMED | competitors-C3 | 2026-12-20 | "The number of words depends on the pages, text size and paper size you choose." / "for example, rebuild or extend the book" |
| C4.1 | CONFIRMED | competitors-C4 | 2026-12-21 | "it paints a character sheet before anything else, then paints every page and the cover from it." / "one of eight art styles" |
| C4.2 | CONFIRMED | competitors-C4 | 2026-12-21 | "references it for every page illustration." / "Consistent style across all pages." / "creates a detailed character model sheet" |
| C4.3 | CONFIRMED | competitors-C4 | 2026-12-21 | "Visual books are their own book type" / "You set the art style once and build a reference sheet for each character" |
| C4.4 | CONFIRMED | competitors-C4 | 2026-12-21 | "Review the story, image consistency, and age suitability before sharing the result." |
| C4.5 | CONFIRMED | competitors-C4 | 2026-12-21 | "the Visual Book studio has an illustrated nonfiction option. You pick the trim size and art style and it builds a storyboard for every page." |
| C4.6 | PARTIAL | competitors-C4 | 2026-12-21 | "Add one picture of them on the start screen and the sheet is drawn from it, so every page shows your characters" |
| C4.7 | CONFIRMED | competitors-C4 | 2026-12-21 | "A full-colour themed book: coloured chapter openers, page frame, tip boxes and tables" / "Choose your colour theme" |
| C5.1 | CONFIRMED | competitors-C5 | 2026-12-20 | terms: "All prices are in Indian Rupees (INR)." / "There is no subscription and no automatic renewal." / "Backyard Enterprises" (the "seller", "we", "us", "our") |
| C5.2 | PARTIAL | competitors-C5 | 2026-12-20 | "3,000 words ≈ 33 pages A5 (9.5 pt)" ₹139; Scan to Book: "25 pages ₹124" |
| C5.3 | CONFIRMED | competitors-C5 | 2026-12-20 | "₹49 plus ₹30 per 1,000 words" / "(₹25 per 1,000 beyond 20,000 words)" |
| C5.4 | CONFIRMED | competitors-C5 | 2026-12-20 | "Malayalam books cost about twice as much per page and Kannada books about three times as much" / "Books in 9 Indian languages." |
| C5.5 | CONFIRMED | competitors-C5 | 2026-12-20 | "the text is written with artificial intelligence, and the front cover image is created with an AI image tool." |
| C5.6 | PARTIAL | competitors-C5 | 2026-12-20 | home: "Hindi Indonesian Italian Japanese Korean Marathi Polish Portuguese Russian Spanish Tamil Telugu"; buy-tokens: "$9.00", "$29.00", "$49.00" |
| C5.7 | CONFIRMED | competitors-C5 | 2026-12-20 | "+₹99 up to 100 pages · +₹149 up to 200 · +₹199 up to 300" / "1 AI picture every 25 pages" / "a drawn graphic in every chapter" |
| C6.1 | CONFIRMED | competitors-C6 | 2026-12-20 | "The AI weaves these six into every section so each one moves from teaching to doing." |
| C6.2 | CONFIRMED | competitors-C6 | 2026-12-20 | Automateed: "Create educational workbooks with exercises, quizzes, crosswords, and answer keys." KDP Builder: "Workbooks include an answer key section at the back." |
| C6.3 | CONFIRMED | competitors-C6 | 2026-12-20 | MakePDFBook: "Books on health, money or astrology get a suitable disclaimer." Scrivibe, under "Book Sections": "Disclaimer" |
| C6.4 | CONFIRMED | competitors-C6 | 2026-12-20 | "Manual edits are included with every account; AI-powered actions inside the editors use credits." |
| C6.5 | CONFIRMED | competitors-C6 | 2026-12-20 | "open the image sidebar in the chapter editor: upload your own diagrams for free, or generate an illustration with AI." |
| C6.6 | UNSOURCED | competitors-C6 | 2026-12-20 | no source |
| C6.7 | CONFIRMED | competitors-C6 | 2026-12-20 | "practice questions, and self-assessment exercises"; "Goal-setting frameworks, self-assessment tools, and progress trackers." |
| C11.1 | CONFIRMED | competitors-C11 | 2026-12-20 | "Include an "Action Checklist" at the end of each chapter" / "chapter headings, tables and tip boxes" |
| C11.2 | CONFIRMED | competitors-C11 | 2026-12-20 | "Up to 2 sections in a ready-made frame." / "Front cover, spine art, back cover with blurb, barcode zone." |
| C11.3 | UNSOURCED | competitors-C11 | 2026-12-20 | no source |
| C11.4 | PARTIAL | competitors-C11 | 2026-12-20 | "₹5 per image" / "How many images?" / "up to 10 photos" / "Generate 1 AI illustration for a chapter" |
| C11.5 | CONFIRMED | competitors-C11 | 2026-12-20 | "Print-ready PDF: contents page, page numbers and your footer on every page" / "Page Numbering & Table Of Contents Generator" |
| C11.6 | CONFIRMED | competitors-C11 | 2026-12-20 | "Thumbnails appear as pages finish" / "each chapter is written to the database as it completes" |
| C11.7 | CONFIRMED | competitors-C11 | 2026-12-20 | "a preflight check lists anything a store would reject" / "check every factual claim, and edit the manuscript before export" |
| C7.1 | CONFIRMED | competitors-C7 | 2026-12-20 | "Monthly Plans"; "STANDARD" "$ 29"; "PRO" "$ 39"; "PREMIUM" "$ 49"; "BUSINESS" "$ 99"; "AGENCY PREMIUM" "$ 249" "monthly" |
| C7.2 | CONFIRMED | competitors-C7 | 2026-12-20 | "5 chapters, plus 5 more every month"; "$9.99 /month" "35 chapters a month"; "$19.99 /month" "Unlimited chapters and books" |
| C7.3 | CONFIRMED | competitors-C7 | 2026-12-20 | "$12/mo" "1,000 Credits/mo"; "$30/mo" "5,000"; "$120/mo" "25,000"; "Billed yearly"; "Illustration" "15 credits"; "Write Chapter (Gemini)" "15 credits"; "(Claude)" "30 credits" |
| C7.4 | CONFIRMED | competitors-C7 | 2026-12-20 | "€9.97 /mo"; "€24.97 /mo"; "€199.97 /mo"; "54,000 credits per 50,000 words (~€2.77 Pro, ~€3.30 Fan)" |
| C7.5 | CONFIRMED | competitors-C7 | 2026-12-20 | "Monthly plans are Standard at $25 for 8 ebook generations and Pro at $50 for 30." |
| C7.6 | CONFIRMED | competitors-C7 | 2026-12-20 | "$16/mo" "$190/yr — save 17% ($38)" "250 credits"; "$33/mo" "$390/yr" "700 credits/mo"; "$66/mo" "$790/yr" "1,500 credits/mo" |
| C8.1 | PARTIAL | competitors-C8 | 2026-12-20 | "Pay once when you're happy with it, or pick a plan if you publish every month." |
| C8.2 | CONFIRMED | competitors-C8 | 2026-12-20 | "≈ 1 complete book" (Basic Package, $9.00, 50,000 tokens; the other packs are $29.00 and $49.00) |
| C8.3 | CONFIRMED | competitors-C8 | 2026-12-20 | "A complete illustrated storybook typically uses 250–350 credits"; "from ~$15 in credits" |
| C9.1 | CONFIRMED | competitors-C9 | 2026-12-20 | "Approximately 10-20% of the book is written in English, despite the original language being different." Vendor: "Some inconsistencies do still slip through." |
| C9.2 | CONFIRMED | competitors-C9 | 2026-12-20 | "Not only did it hallucinate and make up fake stories and give false stats and information"; "it also started writing gibberish in weird characters" |
| C9.3 | CONFIRMED | competitors-C9 | 2026-12-20 | "the language detected is not one it can process"; "I did. Same issue."; title: "Was never able to use it" |
| C9.4 | CONFIRMED | competitors-C9 | 2026-12-20 | "it's generic fluff"; "I fully refunded it."; title: "Inkfluence AI Reviews 2026: 4.1/5 from 40 Buyers"; beside the stars: "4.0" |
| C9.5 | CONFIRMED | competitors-C9 | 2026-12-20 | "Reddit trusts AI book writing tools for outlining, editing and structure, not finished prose."; "Users report lost context, forgotten details" |

## Notes

- C5.5 points to C11.4. C11.4 is `PARTIAL`, but the part used here, that the order form offers pictures, holds.
- C6.6 and C11.3 say that something was not found. That cannot be confirmed from pages, so a spec may not say "no rival does this".
- C7.6: that $16, $33 and $66 are the annual-billing rates follows from the page's own figures ($190 ÷ 12); no sentence says it.
- C9.4: the two scores, 4.1 and 4.0, may both be a rounded 4.05.
- C4.5 and C6.5 rest partly on the end of a reply that only a browser shows.
