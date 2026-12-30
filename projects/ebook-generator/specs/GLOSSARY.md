# Glossary — the exact meaning of each term

> Every term SPEC.md and the feature files use with an exact meaning. Moved out of SPEC.md by `p2-20` to keep it
> within 300 lines; feature files may define a term of their own, and the main ones are listed here too.
> Last updated: 2026-12-31 by `p2-q3-curriculum-and-region` (curriculum and region terms)

## INDEX
1. [Terms](#terms) — SPEC.md's terms first, then those from the feature files

## Terms

| Term | Means exactly |
|---|---|
| Owner | The person KICKOFF calls Amit: the product owner, and the app's admin |
| Book type | One of the four section templates in F5 |
| Tier | Basic, Standard or Premium (R27): one price band, writing model, image allowance and maximum length |
| Credit | The unit a user spends on books and AI rewrites; bought in packs, given by a plan, or granted |
| Version | One saved state of a book, with its four files; every edit makes a new one |
| Screen PDF / print-ready PDF | The PDF for reading on screens / the print interior PDF plus its wrap cover (back, spine, front), which meet KDP's and IngramSpark's file rules for colour printing |
| Reader level | Child, teen, adult or expert (R25); sets the readability checks |
| Free checks | F4's programmatic checks; they cost no AI and run on every version |
| AI judge | F4's independent AI check of a generated or AI-rewritten version; also what the paid "check with AI" runs |
| Topic check | The check of an order's topic before payment, for refused topics (R16) and medical, legal or financial content (R24) |
| Check with AI | A paid action: the AI judge on a version the user chooses. It reports and changes nothing; it never adds a disclaimer page (R29) |
| Attempt | One run for an order, a fix, a rewrite or a check with AI; a failed one (it could not finish, or a generated version did not pass the validator) gets up to 3 more (R32, R38, R39) |
| Fix | A free regeneration or correction: of the whole book within 7 days of delivery, or of a chapter rewritten with AI within 7 days of the rewrite (R41) |
| Rewrite with AI | A paid action on one chapter, or its tips, worksheet or QnA, following the user's instructions (R47) |
| "How much did you learn" checklist | At the end of each chapter, its key points as statements the reader ticks off (R46); not in picture books |
| Part | A chapter, or one of its extras (MCQs, QnA, tips, worksheet, "how much did you learn" checklist), an image, the contents page, the cover text, or the disclaimer page (feature-04) |
| Kind | Medical, legal or financial: what the topic check and the AI judge look for (feature-04) |
| Theme | One type's fonts, colours and spacing, one per type; its values are designed in Phase 3 (feature-05) |
| Preset style | One of 4 to 6 image styles at launch, designed in Phase 3, each with a sample; the admin may add or retire one (feature-06) |
| Paid swap | Replacing an image with a restyled upload or a new AI image, for credits (feature-06) |
| Retired model | An image model its provider no longer serves, so no image can be made with it; the app moving a tier to another model, or no tier using a model any more, does not retire it (feature-06) |
| Running (an order) | Accepted, and neither delivered nor ended refunded (attempt 4 failed, or 24 hours passed); an order is running from acceptance until one of those happens, and never again after it (feature-03) |
| Balance | All of a user's credits: the allowance plus the credits that never expire (feature-09) |
| Allowance | The credits the plan adds each month; what is left of it is removed when the month ends (R22, feature-09) |
| Billing country | India or another country, picked by the user once; it sets rupees or US dollars (R8, feature-09) |
| Mandate | A payment method's registration, with extra authentication, for the plan's recurring debits (C7); every plan has one and keeps one (feature-09) |
| Renewal | The plan's debit for its next month, on its renewal date (feature-09) |
| Pending | A payment whose result the app has not yet received (feature-09) |
| Active / ending / paused | A plan that renews on its date / one the user cancelled, running to its end date / one whose renewal failed, with no allowance until paid (R37, feature-09) |
| App language / book language | The language the app's screens and emails use for a person (R5) / the language a book is written in, chosen when it is ordered (F2); each one of the nine (feature-12) |
| Curriculum | A board, a class and a subject as the board names it, such as CBSE Class 10 Science (086); at first CBSE classes 9 to 12 only, optional on a course / workbook order (feature-02 AC30) |
| Unit | A numbered part of a curriculum's syllabus as the board's document names it ("Unit III: Natural Phenomena"); an order chooses one or more |
| Syllabus list | The admin's record of one curriculum's syllabus for one academic year: its sources, units, topics and curriculum values, versioned (feature-02 AC41 to AC43) |
| Topic, list id | An entry of a syllabus list's unit, *required* or *optional*, with its excluded items and page figure; its list id stays the same in every version of the list while the topic stays (feature-02 AC43) |
| Chosen topics | The topics of the units chosen on an order; a curriculum book teaches every required one and nothing outside them (feature-04 §I) |
| Page figure, syllabus pages | The pages a topic needs, set by the admin (1 to 50) / the sum of the required chosen topics' figures, at least 24, below which an order is refused (feature-02 AC35, AC36) |
| Curriculum value | A value one of a list's sources fixes, with its place there, such as NCERT's mains supply of 220 V; it wins over the region sheet (feature-04 D21, D22) |
| Current academic year | The one that began on the latest 1 April, India time; a list for an earlier year is out of date (feature-02 AC34, AC44) |
| Region, region sheet | The country whose units, mains values, currency and examples a book follows: the account's billing country, India until one is set / the admin's sourced values for one country (feature-02 AC38, AC45) |
| Section line | The line per contents section, kept with the book and not printed, on what it teaches; in a curriculum book it names its topics' list ids, or marks the section *practice* (feature-03 AC20, AC21) |
