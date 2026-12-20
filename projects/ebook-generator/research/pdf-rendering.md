# Research — PDF rendering under serverless limits

> Cards `p1-03`, `p1-11`, `p1-15`, `p1-16` and `p1-20` (2026-12-21). Sources retrieved **2026-12-19**; those behind the later corrections
> were re-read on **2026-12-20**. Checked by a second party: the verdict on each claim is in [verification-pdf-rendering.md](verification-pdf-rendering.md). No service was signed up to and nothing was deployed to Vercel. One test
> was run on a laptop with ordinary desktop Chrome (C7).

## INDEX
1. [Answers in brief](#answers-in-brief) — read this first; each line names its claims
2. [C1 — Vercel function limits](#c1--vercel-function-limits) — when sizing any server work
3. [C2 — Chrome inside a Vercel function](#c2--chrome-inside-a-vercel-function) — when judging risk 1 of KICKOFF §9
4. [C7 — Local Chrome test](#c7--local-chrome-test) — when estimating time, memory or file size
5. [C6 — Book features by engine](#c6--book-features-by-engine) — when designing running headers, contents pages or print export
6. [C8 — Counting pages](#c8--counting-pages-after-render) — when building the page-count guarantee
7. [C9 — Long-running work](#c9--long-running-work) — when designing the generation job
8. [C3 — Hosted render services](#c3--hosted-render-services) and [C4 — Engines you run yourself](#c4--engines-you-run-yourself) — when comparing options
9. [C5 — Cost per 1000 pages](#c5--cost-per-1000-pages) — when pricing
10. [Open questions](#open-questions--needs-measurement)
11. [Questions this file answers](#questions-this-file-answers) and [how to read the tables](#how-to-read-the-tables)

## Answers in brief

| Question | Answer | Claims |
|---|---|---|
| 1. Vercel limits? | Free plan, for non-commercial use only: 300 s, 2 GB memory. Pro: up to 800 s (1,800 s in beta), up to 4 GB. Code bundle 250 MB, or 5 GB in beta. A normal response is capped at 4.5 MB unless streamed | C1 |
| 2. Can Chrome run in a function? | Vercel documents how to do it, using a compressed build. We have not tried it. Cold start was 4.1–5.0 s in one third party's test on AWS Lambda. For Vercel, one developer's article says 3–6 s and 400–600 MB of memory, for invoices, without saying how either was measured | C2, C4.2 |
| 3. Alternatives and cost? | Five hosted services and six engines are listed. For an image-heavy 200-page book, the calculated cost per 1000 pages runs from under $0.01 to $1.71. That covers the five services, and Chrome in our own Vercel function or Cloud Run container, using a laptop timing that is `UNVERIFIED` (C7.3). Running Prince, WeasyPrint, Typst or react-pdf ourselves is not costed, because their speed is unknown (open question); Prince also needs a licence (C4.5). Lulu's print API prints a finished PDF and does not make one (C3.7) | C3, C4, C5 |
| 4. Which features does each support? | The five engines in the C6 table all do repeated headers and footers and page numbers. Page breaks are documented for four; for Chrome they rest on our own test (`UNVERIFIED`, C7.2). Chrome's own article lists running chapter titles and "see page N" references as future work, and neither printed in our test (`UNVERIFIED`). WeasyPrint documents both, Prince the running titles | C6, C7.2, C7.5 |
| 5. How to get the page count? | Read it from the finished PDF, or from the engine's own result. In our test (`UNVERIFIED`) Chrome's printed total matched a separate count of the file | C8, C7.2 |
| 6. What does long work need? | Work in one function must end within its time limit. Vercel offers workflows, and, both in beta, queues and always-on workers | C9 |

## How to read the tables

**Kind:** `Vendor` = a company's statement about its own product, not checked in use.
`Guide` = a third party's article. `Seen` = observed by the researcher in the local test.
`Calc` = arithmetic from the claims named. **Confidence** is how clearly the source supports
the claim, not whether the product keeps its promise.

## C1 — Vercel function limits

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C1.1 | Time limit. Hobby (free): 300 s default and maximum. Pro and Enterprise: 300 s default, 800 s maximum, 1,800 s as a beta set per function | https://vercel.com/docs/functions/configuring-functions/duration | Vendor | High |
| C1.2 | Going over the limit before responding returns a 504 error, `FUNCTION_INVOCATION_TIMEOUT` | https://vercel.com/docs/functions/configuring-functions/duration | Vendor | High |
| C1.3 | Memory. Hobby: 2 GB with 1 vCPU, not configurable. Pro and Enterprise: 2 GB with 1 vCPU by default, up to 4 GB with 2 vCPUs | https://vercel.com/docs/functions/configuring-functions/memory | Vendor | High |
| C1.4 | Uncompressed bundle: 250 MB (500 MB for Python). "Large functions", a beta, allow up to 5 GB and need fluid compute, which new projects have by default | https://vercel.com/docs/functions/limitations | Vendor | High |
| C1.5 | Responses are capped at 4.5 MB unless streamed. Request bodies are capped at 4.5 MB, or 20 MiB in a beta that needs fluid compute and the 4 GB memory setting, so Pro or Enterprise; larger uploads can go straight to Vercel Blob | https://vercel.com/docs/functions/limitations | Vendor | High |
| C1.6 | Price in Mumbai: $0.140 per hour of active CPU and $0.0116 per GB-hour of memory. Calls cost $0.60 per million. Hobby includes 4 CPU-hours and 360 GB-hours | https://vercel.com/docs/functions/usage-and-pricing | Vendor | High |
| C1.7 | Vercel's terms allow the Hobby plan only for "personal or non-commercial use" | https://vercel.com/legal/terms | Vendor | High |

## C2 — Chrome inside a Vercel function

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C2.1 | Vercel documents making PDFs in a function with `puppeteer-core` plus `@sparticuz/chromium`. The ordinary `puppeteer` package downloads about 280 MB of Chrome, over the standard bundle limit | https://vercel.com/docs/functions/limitations | Vendor | High |
| C2.2 | The compressed Chromium file is over 50 MB by its own README, 67 MB in a third party's check of version 153, unpacking to 209 MB in `/tmp` | https://github.com/Sparticuz/chromium · https://www.scrapingbee.com/blog/playwright-puppeteer-aws-lambda-web-scraping/index.md | Guide | High |
| C2.3 | A `-min` package leaves the browser out and downloads it at start-up, which makes the first request to a new instance slower | https://vercel.com/docs/functions/limitations | Vendor | High |
| C2.4 | The package asks for at least 512 MB of memory and recommends 1,600 MB or more | https://github.com/Sparticuz/chromium | Vendor | High |
| C2.5 | Cold start measured on **AWS Lambda, not Vercel**: 4.1–5.0 s at 2,048 MB, of which 2.4–3.2 s is unpacking Chromium. With a heavier page: 11.8 s at 1,024 MB and 5.2 s at 3,008 MB | https://www.scrapingbee.com/blog/playwright-puppeteer-aws-lambda-web-scraping/index.md | Guide | High |
| C2.6 | In the same test, unpacking Chromium at build time in a container image cut the cold start to 2.1–2.2 s | https://www.scrapingbee.com/blog/playwright-puppeteer-aws-lambda-web-scraping/index.md | Guide | High |
| C2.7 | Vercel says fluid compute reduces cold starts by reusing instances and pre-warming production functions. It gives no figure for a browser | https://vercel.com/docs/fluid-compute | Vendor | High |

## C3 — Hosted render services

C3.1 to C3.6 each take HTML and return a PDF over the web. C3.7 is a print API, a different thing.

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C3.1 | DocRaptor (runs Prince) charges per document at any size: 125 a month for $15, 1,250 for $75, 40,000 for $1,000. Test documents are free and watermarked | https://docraptor.com/signup · https://docraptor.com/ | Vendor | High |
| C3.2 | DocRaptor stops a normal request at 60 s and a background one at 600 s | https://docraptor.com/documentation/api | Vendor | High |
| C3.3 | PDFShift charges one credit per 5 MB of output: 500 credits for $9 a month, 25,000 for $99. Its free tier allows 50 credits, 15 MB files and 30 s | https://pdfshift.io/pricing | Vendor | High |
| C3.4 | Browserless charges one unit per 30 s of browser time. The $25 plan (billed yearly) has 20,000 units, then $0.0020 each, with sessions up to 15 minutes | https://www.browserless.io/pricing | Vendor | High |
| C3.5 | Cloudflare Browser Run has a PDF action. Paid plans include 10 browser-hours a month, then $0.09 an hour; the free plan has 10 minutes a day | https://developers.cloudflare.com/browser-run/ · https://developers.cloudflare.com/browser-run/pricing/ | Vendor | High |
| C3.6 | Api2Pdf charges $1 a month plus $0.001 per MB and $0.00019551 per second. Each request gets 2 GB of memory and 90 s, with a larger size at a higher price | https://www.api2pdf.com/pricing/ | Vendor | High |
| C3.7 | Lulu's print API does not make a PDF. It takes the web address of a finished interior PDF, checks the file, and prices and places a print order | https://api.lulu.com/api-docs/openapi-specs/openapi_public.yml | Vendor | High |

## C4 — Engines you run yourself

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C4.1 | Gotenberg is a free (MIT) Docker container that prints HTML with Chromium and can also merge and convert files. It needs a host that runs containers | https://gotenberg.dev/ | Vendor | High |
| C4.2 | `@react-pdf/renderer` is free (MIT) and builds PDFs from React components, without a browser. One developer reports under 500 ms for an invoice, against 2–5 s for Puppeteer. The same article says Puppeteer on Vercel has cold starts of 3–6 s and peaks at 400–600 MB, and does not say how that was measured | https://github.com/diegomura/react-pdf · https://dev.to/iurii_rogulia/pdf-generation-on-the-server-puppeteer-vs-react-pdfrenderer-a-production-comparison-44cg | Guide | Medium |
| C4.3 | WeasyPrint is free (BSD), runs on Python 3.11+ and turns HTML and CSS into PDF without a browser engine. Its documentation says that tables are slow, most of all when they run over several pages, and advises a common block layout where possible | https://github.com/Kozea/WeasyPrint · https://doc.courtbouillon.org/weasyprint/stable/common_use_cases.html | Vendor | High |
| C4.4 | Typst is free (Apache 2.0) and has its own markup language instead of HTML. A separate project, typst.ts, runs it from JavaScript | https://github.com/typst/typst · https://github.com/Myriad-Dreamin/typst.ts | Vendor | High |
| C4.5 | Prince is commercial: for start-ups, fees "start around" $2,000 a year on any number of servers, based on the type and volume of documents made. Spread over 1,000 books of 200 pages a year, that is at least $10 per 1000 pages; over 10,000 books, at least $1, and more if the fee rises with volume | https://www.princexml.com/purchase/ | Vendor / Calc | High |
| C4.6 | Paged.js is free, runs inside a browser and adds print features from the W3C drafts that browsers lack | https://pagedjs.org/en/about/ | Vendor | High |

## C5 — Cost per 1000 pages

**Basis:** five books of 200 pages with one photo on each page, at the time and size
measured in C7.3: 19.5 s and 94.5 MB a book, so 97.5 s and 472.5 MB in all. C7.3 is
`UNVERIFIED` and its time is from a laptop, so every time-based row shifts with the real server. Monthly minimums are left out.

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C5.1 | DocRaptor: 5 documents × $0.12 on the $15 plan = **$0.60**; × $0.025 on the $1,000 plan = **$0.13** | https://docraptor.com/signup (C3.1) | Calc | High |
| C5.2 | PDFShift: 94.5 MB is 19 credits, so 95 credits. × $0.018 on the $9 plan = **$1.71**; × $0.00396 on the $99 plan = **$0.38** | https://pdfshift.io/pricing (C3.3) | Calc | Medium |
| C5.3 | Api2Pdf: 97.5 s × $0.00019551 + 472.5 MB × $0.001 = **$0.49**, nearly all of it for file size. This assumes that the book renders within the standard 2 GB and 90 s; the larger size costs more | https://www.api2pdf.com/pricing/ (C3.6) | Calc | Medium |
| C5.4 | Browserless: 5 units × $0.0020 = **$0.01**. Cloudflare: 0.0271 h × $0.09 = **$0.002** | https://www.browserless.io/pricing · https://developers.cloudflare.com/browser-run/pricing/ (C3.4, C3.5) | Calc | Medium |
| C5.5 | Our own Vercel function in Mumbai, 4 GB and both CPUs busy throughout: 0.0271 h × (2 × $0.140 + 4 × $0.0116) = **$0.009** | https://vercel.com/docs/functions/usage-and-pricing (C1.3, C1.6) | Calc | Medium |
| C5.6 | A container on Google Cloud Run in Iowa, 2 vCPU and 4 GiB, before any free allowance. Billed per request: 97.5 s × (2 × $0.000024 + 4 × $0.0000025) = **$0.006**. As a job or an always-allocated instance: 97.5 s × (2 × $0.000018 + 4 × $0.000002) = **$0.004**, with a 1-minute minimum each time one starts | https://cloud.google.com/run/pricing | Calc | Medium |
| C5.7 | Storing and sending the file is extra. Vercel Blob in Mumbai costs $0.025 per GB a month to store and $0.067 per GB to send, so one download of all five books is **$0.03** | https://vercel.com/docs/pricing/regional-pricing/bom1 | Calc | High |

Text-only books are far smaller and faster (C7.1), which lowers every row except DocRaptor's.

## C6 — Book features by engine

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C6.1 | Chrome, since version 131, can print text, page numbers and the total page count in the page margins, with different left and right pages | https://developer.chrome.com/blog/print-margins | Vendor | High |
| C6.2 | That 2024 article lists running chapter titles (`string-set`), page cross-references (`target-counter`) and footnotes as "future possibilities" for Chrome | https://developer.chrome.com/blog/print-margins | Vendor | High |
| C6.3 | Every colour in a PDF made by Chromium is RGB. Vivliostyle, a book tool built on Chromium, converts colours to CMYK in a later step. That step covers text and solid vector fills only. It does not convert photos (JPEG, PNG): CMYK versions must be prepared and swapped in | https://docs.vivliostyle.org/en/cookbook/cmyk/ | Vendor | High |
| C6.4 | WeasyPrint supports controlled page breaks, page margin boxes, running titles, page cross-references, footnotes, bleed and crop marks. It can output PDF/X-1a, X-3 and X-4 and CMYK colour, and can cap image DPI. Its guide shows the default settings as keeping "original high-quality images" | https://doc.courtbouillon.org/weasyprint/stable/api_reference.html · https://doc.courtbouillon.org/weasyprint/stable/common_use_cases.html | Vendor | High |
| C6.5 | Prince supports forced page breaks, page margin boxes with page numbers, and running titles and elements, and outputs PDF/X-1a, X-3 and X-4. It embeds fonts by default, as subsets. Its default of "the highest resolution possible" affects media queries and the choice among `srcset` images. Filters are the exception: they default to 96 DPI, and rise only when a fixed DPI is set (`--pdf-dpi`) or their own resolution is changed. The page does not say whether an ordinary photo keeps all its pixels | https://www.princexml.com/doc/paged/ · https://www.princexml.com/doc/prince-output/ | Vendor | High |
| C6.6 | Typst has headers, footers, "page 1 of N" numbering, bleed and manual page breaks, and avoids widows and orphans. It lists PDF/A and PDF/UA output but no PDF/X | https://typst.app/docs/reference/layout/page/ · https://typst.app/docs/guides/page-setup/ · https://typst.app/docs/reference/layout/pagebreak/ · https://typst.app/docs/reference/pdf/ | Vendor | High |
| C6.7 | react-pdf has forced breaks, unbreakable blocks, elements repeated on every page, and page totals. Fonts must be TTF or WOFF and images JPG or PNG. An unbreakable block taller than a page is squeezed and can vanish | https://react-pdf.org/docs/v4/advanced/page-wrapping · https://react-pdf.org/docs/v4/advanced/dynamic-content · https://react-pdf.org/docs/v4/fonts · https://react-pdf.org/docs/v4/components/image | Vendor | High |

Lookup for question 4. "Not checked" means no page read for this file settles it. **Every
cell marked † rests only on our own laptop test, so it is `UNVERIFIED`.**

| Engine | Precise breaks | Repeated header and footer | Page count | Embedded fonts | Print-quality images | Running chapter title |
|---|---|---|---|---|---|---|
| Chrome | Yes † (C7.2) | Yes (C6.1) | Yes (C6.1) | Yes † (C7.4) | Yes † (C7.4), RGB only (C6.3) | Not in 2024 (C6.2), nor in our test † (C7.5) |
| WeasyPrint | Yes (C6.4) | Yes (C6.4) | Yes (C8.3) | Yes (C8.3) | Yes (C6.4) | Yes (C6.4) |
| Prince, DocRaptor | Yes (C6.5) | Yes (C6.5) | Prince: by a script (C8.6). DocRaptor: in the job result (C8.4) | Yes, documented for Prince (C6.5) | Not stated on the page read (C6.5) | Yes (C6.5) |
| Typst | Yes (C6.6) | Yes (C6.6) | Yes (C6.6) | Not checked | Not checked | Not checked |
| react-pdf | Yes (C6.7) | Yes (C6.7) | Yes (C6.7) | Not checked | JPG or PNG (C6.7) | Not checked |

Browserless, Cloudflare, Api2Pdf (https://www.api2pdf.com/) and Gotenberg print with Chrome
or Chromium, so the Chrome row is the nearest guide. The PDFShift pages read do not name its
engine. None of these services was tested.

## C7 — Local Chrome test

**Setup:** a synthetic A5 book, each page holding a heading, 150 words and one JPEG of
1500×1000 pixels (458 KB), printed by headless Chrome 159 on an Intel i7-8850H laptop with
16 GB of memory. Three runs each, two for 400 pages. Memory is the sum over all Chrome
processes, which counts shared memory more than once, so it overstates the true figure.

**To repeat it:** run `chrome --headless=new --no-pdf-header-footer --print-to-pdf=out.pdf
book.html` with a fresh `--user-data-dir`. The page CSS sets `@page {size: 148mm 210mm}`, a
bottom margin box with `counter(page)` and `counter(pages)`, a top one with `string(chap)`, and
`break-before: page` on each section. Each section was short enough to fit one page. A local
test has no URL, so these five claims stay `UNVERIFIED` until someone else repeats it.

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C7.1 | `UNVERIFIED` — 200 pages of text only: 1.4 s, a 0.6 MB file, about 380 MB of memory | own test, setup above | Seen | High |
| C7.2 | `UNVERIFIED` — At 1, 50, 200 and 400 pages, with a forced break before each section, the count read from the file by macOS PDFKit equalled the number of sections. The printed "p 3 of 200" matched it | own test, setup above | Seen | High |
| C7.3 | `UNVERIFIED` — With one photo a page: 50 pages 4.2 s, 24 MB, 0.9 GB of memory; 200 pages **19.5 s, 94.5 MB, 2.4 GB**; 400 pages 55 s, 189 MB, 3.6–3.9 GB | own test, setup above | Seen | High |
| C7.4 | `UNVERIFIED` — Fonts were embedded as subsets. Each photo stayed a JPEG at its full 1500×1000 pixels, and the file grew by about the size of the originals | own test, setup above | Seen | High |
| C7.5 | `UNVERIFIED` — Margin text using `string-set` and a reference using `target-counter` did not print, so both gaps in C6.2 remain in Chrome 159 | own test, setup above | Seen | High |

**These memory figures do not show whether a book fits in 2 GB or 4 GB (C1.3).** They are
overstated by an unknown amount, so the 200-page photo book may need more or less than 2 GB.
Set against C1.5, its 94.5 MB file is far over the 4.5 MB response cap.
Vercel's build of Chromium and its processors differ from this laptop's.

## C8 — Counting pages after render

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C8.1 | `pdf-lib`, a JavaScript library needing no native code, opens a finished PDF and returns its page count with `getPageCount()`. It can also merge PDFs | https://pdf-lib.js.org/docs/api/classes/pdfdocument · https://pdf-lib.js.org/ | Vendor | High |
| C8.2 | Puppeteer's header and footer templates can print the current page and the total. Its PDF call waits for fonts to load by default | https://pptr.dev/api/puppeteer.pdfoptions · https://pptr.dev/guides/pdf-generation | Vendor | High |
| C8.3 | WeasyPrint can lay out a book without writing a file and gives the list of pages, so the count is known before export. It also lists the fonts used and embeds them | https://doc.courtbouillon.org/weasyprint/stable/api_reference.html | Vendor | High |
| C8.4 | DocRaptor returns `number_of_pages` with a background job's result | https://docraptor.com/documentation/api | Vendor | High |
| C8.5 | react-pdf runs its text callbacks twice, the second time once the total page count is known | https://react-pdf.org/docs/v4/advanced/dynamic-content | Vendor | High |
| C8.6 | Prince does not need DocRaptor for this: a script can read `Prince.pageCount` once conversion has finished and pass it to the calling program | https://www.princexml.com/doc/javascript/ | Vendor | High |

## C9 — Long-running work

| id | Claim | Source | Kind | Confidence |
|---|---|---|---|---|
| C9.1 | Work started in a function, including work continued after the response with `waitUntil`, shares that function's time limit | https://vercel.com/docs/background-workers | Vendor | High |
| C9.2 | Vercel Workflows splits a job into steps and saves each finished step, so a run resumes after a crash. A run has no time limit, but each step keeps the normal function limit (C1.1). On the default Node.js runtime a run fails at 25,000 events. There is no event limit only on QuickJS with snapshotting turned on and `workflow` 5.2.3 or later. A run allows 2 GB of stored data, and 50 MB per payload, both without counting stream data | https://vercel.com/docs/workflows · https://vercel.com/docs/workflows/pricing | Vendor | High |
| C9.3 | A workflow step that succeeds first time is three events. Events cost $0.02 per 1,000, with 50,000 a month included on Hobby. Data written costs $0.50 per GB, with 1 GB included on Hobby; data kept costs $0.50 per GB-month and is not offered on Hobby. The functions and queues it uses are billed separately | https://vercel.com/docs/workflows/pricing | Vendor | High |
| C9.4 | Vercel Queues, a beta on all plans, delivers each message at least once and retries when a worker fails, so workers must cope with repeats. Messages last up to 7 days and 100 MB | https://vercel.com/docs/queues · https://vercel.com/docs/queues/pricing | Vendor | High |
| C9.5 | Vercel Daemons, a beta on all plans, keep a container running without a request time limit, with up to 8 GiB of memory. Hobby allows 1 or 2 GiB, with two monthly quotas: 5 hours of active CPU and 420 GB-hours of memory. One 2 GiB instance left running uses up the memory quota in about 9 days. Reaching **either** quota stops the daemons until the next month or an upgrade to Pro. Idle time counts towards memory, not CPU | https://vercel.com/docs/daemons · https://vercel.com/docs/daemons/limits | Vendor | High |
| C9.6 | For functions that hold a connection open for long, Vercel warns that HTTP/1.1 clients and networks in between may close idle connections, and says to stream progress or heartbeat data | https://vercel.com/docs/functions/configuring-functions/duration | Vendor | High |

What the limits force: a job longer than C1.1 allows has to be split or run outside a
function (C9.1). A file over 4.5 MB has to be streamed or stored and linked (C1.5). Nothing
found forces a choice between polling and streaming for showing progress.

## Open questions / needs measurement

| Question | Why it is open | What would settle it |
|---|---|---|
| Does Chrome on Vercel finish a 200-page illustrated book, and on which plan? | C2.1 is documentation and C7 is a laptop | Deploy the C7 book to a Vercel function at 2 GB and 4 GB; record time, memory, cold start and file size |
| Cold start and memory of Chrome on Vercel | The one article with Vercel figures gives no method and is about invoices (C4.2); the measured ones are from AWS Lambda (C2.5) | Same deployment: 20 calls spaced far enough apart to start cold |
| Does rendering chapters apart and merging them cut memory, and keep page numbers right? | Not tested; `pdf-lib` can merge (C8.1) | Render the C7 book in 25-page parts, merge, compare memory, size and numbering |
| How fast are Prince, WeasyPrint, Typst and react-pdf on 200 illustrated pages, and so what does each cost per 1000 pages? | No published figure was looked for beyond one invoice test (C4.2). Their server cost depends on that time | Build the C7 book in each and time it. At C5.5's rates, every 100 s for five books adds about $0.009 |
| Will Indian print services accept Chrome's RGB files? | Pothi asks for greyscale or CMYK (`book-design C6.6`); conversion is untested | Convert one file to CMYK and submit it to a printer's checker |
| How many re-renders does hitting a page count take? | Depends on our templates | Run the adjust loop on 10 sample books and count |

## Questions this file answers

1. What are Vercel's current function time, memory and bundle-size limits, per plan?
2. Can headless Chrome run inside a Vercel function today, and at what bundle size and cold start?
3. What are the alternatives, and what does each cost per 1000 pages?
4. Which support precise page breaks, repeating headers and footers, accurate page counting, embedded fonts and print-quality images?
5. How is a page count obtained reliably after render?
6. What does a long-running generation need, and what do the limits force?
