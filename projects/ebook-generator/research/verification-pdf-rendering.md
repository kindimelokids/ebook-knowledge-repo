# Verification — PDF rendering

> One row for each of the 58 claims in [pdf-rendering.md](pdf-rendering.md), checked by 9 separate agents, one per
> cluster. The claims corrected on 21 December 2026 were checked again by fresh agents, named `-r2`. How it was
> done: [verification-log.md](verification-log.md). A spec may cite a claim that is
> `CONFIRMED`, or `PARTIAL` in the form that holds. Nothing else.

## INDEX
1. [What does not hold](#what-does-not-hold) — read it before you cite a `PARTIAL` claim
2. [Rows](#rows) — verdict and evidence per claim
3. [Notes](#notes) — limits of rows that passed

**Counts:** 42 `CONFIRMED` · 8 `PARTIAL` · 0 `CONTRADICTED` · 8 `UNSOURCED`. Open findings: 0.

**Corrected since the first pass, and checked again:** C4.3, C9.2.

## What does not hold

**Finding** is the severity by the table in the research skill, or why there is none. "None" means: no spec would rely on the part that fails, or the claim says so itself, or it is tagged `UNVERIFIED`.

| Claim | Verdict | What does not hold | What holds | Finding |
|---|---|---|---|---|
| C3.7 | PARTIAL | "Does not make a PDF" is not stated; nothing in the specification offers it | The rest; a cover file is needed as well | None: nothing is planned on Lulu making a PDF |
| C4.6 | PARTIAL | "Drafts": the page says standards "published by the W3C" | Free, runs in a browser, adds print features | None: no requirement rests on it |
| C5.3 | PARTIAL | $0.49, and that nearly all of it is for size, rest on C7.3 | The larger size costs more | None: tagged: the text above the table names C7.3 |
| C5.6 | PARTIAL | $0.006 and $0.004 rest on C7.3. $0.004 also needs all five books in one start: five starts would cost $0.013 | The 1-minute minimum | None: tagged: the text above the table names C7.3 |
| C5.7 | PARTIAL | $0.03 rests on C7.3. "A month" is not on the page, which gives no period | $0.025 per GB to store, $0.067 per GB to send | None: $0.03 is tagged, as the text above the table names C7.3; no spec relies on the period |
| C6.3 | PARTIAL | Solid borders are converted too. The page also names gradients, filters and blend modes as not converted | RGB from Chromium; photos must be swapped by hand | None: the limit that matters, photos, holds |
| C6.6 | PARTIAL | Typst only "tries to avoid" widows and orphans | Headers, numbering, bleed, breaks, PDF/A and PDF/UA but no PDF/X | None: no requirement rests on a guarantee |
| C9.5 | PARTIAL | "Without a request time limit": neither page speaks of a time limit. One says "An instance can stop at any time" | It runs "continuously"; sizes, both quotas, the 9 days, what stops a daemon | None: a spec may plan on long jobs, if each job can be repeated after a stop |

Also `UNSOURCED`, and tagged `UNVERIFIED` in the research file, so no finding: C5.2, C5.4, C5.5, C7.1, C7.2, C7.3, C7.4, C7.5.

## Rows

| Claim | Verdict | Verifier | Date | Evidence quote (≤25 words) |
|---|---|---|---|---|
| C1.1 | CONFIRMED | pdf-rendering-C1 | 2026-12-20 | Table: Hobby "300 seconds", "300 seconds"; Pro and Enterprise "300 seconds", "800 seconds", "1,800 seconds (30 minutes)"; "set `maxDuration` on that function" |
| C1.2 | CONFIRMED | pdf-rendering-C1 | 2026-12-20 | "If a function reaches its limit before it responds, Vercel returns 504 FUNCTION_INVOCATION_TIMEOUT" |
| C1.3 | CONFIRMED | pdf-rendering-C1 | 2026-12-20 | "the default memory size is 2 GB (1 vCPU) and can be upgraded to 4 GB / 2 vCPUs"; "Hobby users cannot configure this size" |
| C1.4 | CONFIRMED | pdf-rendering-C1 | 2026-12-20 | "250 MB, or 500 MB for Python"; "up to 5 GB"; "Large functions require fluid compute"; "Fluid compute is enabled by default for new projects" |
| C1.5 | CONFIRMED | pdf-rendering-C1 | 2026-12-20 | "Function responses are limited to 4.5 MB, except for streamed responses"; "up to 20 MiB"; "Performance (4 GB), available on Pro and Enterprise plans" |
| C1.6 | CONFIRMED | pdf-rendering-C1 | 2026-12-20 | "Mumbai, India (bom1)", "$0.140", "$0.0116"; "$0.60 per million"; "4 hours included"; "360 GB-hrs included" |
| C1.7 | CONFIRMED | pdf-rendering-C1 | 2026-12-20 | "You shall only use the Services under a Hobby plan for your personal or non-commercial use." |
| C2.1 | CONFIRMED | pdf-rendering-C2 | 2026-12-20 | "downloads a Chrome build of about 280 MB for Linux when you install it, which is larger than the standard bundle size limit" |
| C2.2 | CONFIRMED | pdf-rendering-C2 | 2026-12-20 | README: "`chromium.br` is over 50 MB". ScrapingBee: "a 67 MB Brotli archive that unpacks to a 209 MB executable in /tmp" |
| C2.3 | CONFIRMED | pdf-rendering-C2 | 2026-12-20 | "The function downloads the archive when it starts, which makes the first request to a new function instance slower." |
| C2.4 | CONFIRMED | pdf-rendering-C2 | 2026-12-20 | "You should allocate at least 512 MB of RAM to your instance; however, 1600 MB (or more) is recommended." |
| C2.5 | CONFIRMED | pdf-rendering-C2 | 2026-12-21 | "Billed total": "4.1 to 5.0 s"; "unpacks Chromium into /tmp": "2.43 to 3.19 s"; "1,024 MB": "11.8 s"; "3,008 MB": "5.2 s" |
| C2.6 | CONFIRMED | pdf-rendering-C2 | 2026-12-20 | "In a container image, that cut a 4.1 to 5.0 s ZIP cold start to 2.1 to 2.2 s." |
| C2.7 | CONFIRMED | pdf-rendering-C2 | 2026-12-20 | "Reduces the effects of cold starts through automatic bytecode optimization, and function pre-warming on production deployments." |
| C3.1 | CONFIRMED | pdf-rendering-C3 | 2026-12-21 | "all documents cost the same, regardless of their size"; "$15 mo", "125 mo"; "$75 mo", "1,250 mo"; "$1000 mo", "40,000 mo"; "unlimited watermarked test documents" |
| C3.2 | CONFIRMED | pdf-rendering-C3 | 2026-12-21 | "time limit of 60 seconds for synchronous creation"; "will extend the time spent on your job to 600 seconds" |
| C3.3 | CONFIRMED | pdf-rendering-C3 | 2026-12-21 | "One credit is consumed per document, counted per 5 MB of generated data"; free: "max file size 15 MB", "30 second timeout" |
| C3.4 | CONFIRMED | pdf-rendering-C3 | 2026-12-21 | "Up to 30 seconds of browser time"; "$25/month", "billed annually", "20k units per month", "$0.0020 per unit overages", "15 min. max session time" |
| C3.5 | CONFIRMED | pdf-rendering-C3 | 2026-12-21 | "browser tasks like screenshots, PDFs, and scraping"; "10 hours per month, then $0.09 per additional hour"; "10 minutes per day" |
| C3.6 | CONFIRMED | pdf-rendering-C3 | 2026-12-21 | "$1 / month"; "$0.001 per MB of bandwidth"; "$0.00019551 per second of compute"; "2 GB RAM and 90 s per request" |
| C3.7 | PARTIAL | pdf-rendering-C3 | 2026-12-21 | "Interior and cover files have to be specified with a URL from which Lulu can download the files." |
| C4.1 | CONFIRMED | pdf-rendering-C4 | 2026-12-21 | "A Docker-based API for PDF." · "Open source under the MIT license" · "Chromium prints a URL, HTML or Markdown." · "Merge, split, stamp" |
| C4.2 | CONFIRMED | pdf-rendering-C4 | 2026-12-21 | "wins clearly at under 500ms vs 2–5 seconds for Puppeteer" · "Cold starts take 3–6 seconds" · "Memory usage peaks at 400–600 MB" |
| C4.3 | CONFIRMED | pdf-rendering-C4-r2 | 2026-12-21 | "Tables are known to be slow, especially when they are rendered on multiple pages." |
| C4.4 | CONFIRMED | pdf-rendering-C4 | 2026-12-21 | "Typst is a new markup-based typesetting system" · "Apache-2.0 license" · typst.ts: "Run Typst in JavaScriptWorld." |
| C4.5 | CONFIRMED | pdf-rendering-C4 | 2026-12-21 | "start around USD $2000 per year for startups"; right: $2,000 ÷ 200 = $10; $2,000 ÷ 2,000 = $1 |
| C4.6 | PARTIAL | pdf-rendering-C4 | 2026-12-21 | "a free and open source JavaScript library" · "acts as a polyfill for the CSS modules" · "the Paged Media standards published by the W3C" |
| C5.1 | CONFIRMED | pdf-rendering-C5 | 2026-12-20 | Right: 5 × $15 ÷ 125 = $0.60; 5 × $1,000 ÷ 40,000 = $0.13. Page: "125 mo", "$15 mo"; "40,000 mo", "$1000 mo" |
| C5.2 | UNSOURCED | pdf-rendering-C5 | 2026-12-20 | Right, but rests on C7.3 (94.5 MB): 95 × $0.018 = $1.71; 95 × $0.00396 = $0.38. Page: "counted per 5 MB" |
| C5.3 | PARTIAL | pdf-rendering-C5 | 2026-12-20 | Right, but $0.49 rests on C7.3 (time, size). Only this holds: "switch to V2 XL endpoints at higher fees" |
| C5.4 | UNSOURCED | pdf-rendering-C5 | 2026-12-20 | Right, but both rest on C7.3 (19.5 s): 5 × "$0.0020 per unit"; 0.0271 h × "$0.09 per additional hour" |
| C5.5 | UNSOURCED | pdf-rendering-C5 | 2026-12-20 | Right, but rests on C7.3 (19.5 s): 0.0271 × (2 × "$0.140" + 4 × "$0.0116") = $0.009 |
| C5.6 | PARTIAL | pdf-rendering-C5 | 2026-12-20 | Right, but both prices rest on C7.3. Only this holds: billed "with a minimum of 1 minute" |
| C5.7 | PARTIAL | pdf-rendering-C5 | 2026-12-20 | Right, but $0.03 rests on C7.3 (size). These hold: "$0.025 per GB" storage, "$0.067 per GB" transfer; no period is given |
| C6.1 | CONFIRMED | pdf-rendering-C6 | 2026-12-21 | "From Chrome 131 you can use CSS to add content to the margins of pages when they are printed." |
| C6.2 | CONFIRMED | pdf-rendering-C6 | 2026-12-21 | "Future possibilities for paged media" (heading; its only subsections are "Set strings", "Cross-references", "Footnotes"; "Published: October 30, 2024") |
| C6.3 | PARTIAL | pdf-rendering-C6 | 2026-12-21 | "Solid fills and borders (`background-color`, `border-color`)" |
| C6.4 | CONFIRMED | pdf-rendering-C6 | 2026-12-21 | "the page `size`, `bleed` and `marks` properties"; "pdf/x-1a, pdf/x-3, pdf/x-4"; "Original high-quality images, faster, but generated PDF is larger" |
| C6.5 | CONFIRMED | pdf-rendering-C6 | 2026-12-21 | "By default, PDFs are generated with the highest resolution possible."; "defaulting filters to `96dpi` for reasons of compatibility with browsers" |
| C6.6 | PARTIAL | pdf-rendering-C6 | 2026-12-21 | "Pagination tries to avoid single lines of text at the top or bottom of a page (these are called _widows_ and _orphans_)." |
| C6.7 | CONFIRMED | pdf-rendering-C6 | 2026-12-21 | "its contents get squeezed into the space that is left, overlapping each other, and can disappear from the document entirely" |
| C7.1 | UNSOURCED | pdf-rendering-C7 | 2026-12-20 | own test |
| C7.2 | UNSOURCED | pdf-rendering-C7 | 2026-12-20 | own test |
| C7.3 | UNSOURCED | pdf-rendering-C7 | 2026-12-20 | own test |
| C7.4 | UNSOURCED | pdf-rendering-C7 | 2026-12-20 | own test |
| C7.5 | UNSOURCED | pdf-rendering-C7 | 2026-12-20 | own test |
| C8.1 | CONFIRMED | pdf-rendering-C8 | 2026-12-21 | "Get the number of pages contained in this document." / "pure JavaScript with no native dependencies" / "merge multiple PDFs into a single document" |
| C8.2 | CONFIRMED | pdf-rendering-C8 | 2026-12-21 | "`pageNumber` current page number" / "`totalPages` total pages in the document" / "By default, the Page.pdf() waits for fonts to be loaded." |
| C8.3 | CONFIRMED | pdf-rendering-C8 | 2026-12-21 | "Lay out and paginate the document, but do not (yet) export it." / "A list of Page objects." / "Fonts are automatically embedded in PDF files" |
| C8.4 | CONFIRMED | pdf-rendering-C8 | 2026-12-21 | Asynchronous Options, example status JSON: "number_of_pages": 2, "status": "completed" |
| C8.5 | CONFIRMED | pdf-rendering-C8 | 2026-12-21 | "called twice for `<Text />` elements" / "and another one after it's know how many pages the document will have." |
| C8.6 | CONFIRMED | pdf-rendering-C8 | 2026-12-21 | "The Prince.pageCount property can be accessed after document conversion has finished" / "logged as data for the calling process to access" |
| C9.1 | CONFIRMED | pdf-rendering-C9 | 2026-12-20 | "Work in a Function, including `waitUntil`, shares the function's maximum duration." |
| C9.2 | CONFIRMED | pdf-rendering-C9-r2 | 2026-12-21 | "On the default Node.js runtime, the run fails with `MAX_EVENTS_EXCEEDED` at 25,000 events." / "No limit on QuickJS with snapshotting enabled and `workflow` 5.2.3 or later." |
| C9.3 | CONFIRMED | pdf-rendering-C9 | 2026-12-20 | "a step that succeeds on its first attempt records three events"; "Workflow Data Retained isn't available on Hobby" |
| C9.4 | CONFIRMED | pdf-rendering-C9 | 2026-12-20 | "automatic retries, and at-least-once delivery"; "Consumers still need to handle repeated deliveries." |
| C9.5 | PARTIAL | pdf-rendering-C9; lowered by the session, 2026-12-21 | 2026-12-20 | Overview page: "An instance can stop at any time, so make jobs idempotent and interrupted jobs safe to retry." |
| C9.6 | CONFIRMED | pdf-rendering-C9 | 2026-12-20 | "HTTP/1.1 clients and intermediate network layers may still close idle connections. For those cases, stream progress or heartbeat data while work is running." |

## Notes

- C5.3: the book of C7.3 used 2.4 GB, above the 2 GB that the sum assumes.
- C1.5: the 20 MiB beta also needs a setting in the project and a new deployment.
- C9.5: the verifier had confirmed it, and read the missing limit from "runs without stopping". The session lowered it under
  the rule in the log, §How far a verdict reaches.
- C2.5 and C2.6 are measurements on AWS Lambda, not on Vercel.
