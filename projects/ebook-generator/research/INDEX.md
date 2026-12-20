# research/ — INDEX

> Phase 1 domain research, and what a second party found when it checked every claim (`p1-07`).
> Specs may cite only claims that the verification files list as `CONFIRMED`, or as `PARTIAL` in the
> form that holds.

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
