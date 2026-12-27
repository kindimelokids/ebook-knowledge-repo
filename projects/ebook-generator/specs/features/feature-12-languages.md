---
id: feature-12-languages
title: Use the app and its books in nine languages
flow: F12
priority: must
status: draft
spec: ../SPEC.md
created: 2026-12-22
---

# feature-12 — Use the app and its books in nine languages

## INDEX
1. [User story](#user-story)
2. [Acceptance criteria](#acceptance-criteria) — the contract; read first
3. [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out)
5. [Out of scope](#out-of-scope)
6. [Open questions](#open-questions) — ten answered by the owner, two delegated to the recommended option, 2026-12-22
7. [Traceability](#traceability)

"The nine" are English, Hindi, Marathi, Bengali, Tamil, Telugu, Urdu, Malayalam and Kannada (R4). "The eight
Indian languages" are the nine without English. The **app language** is the one the app's screens and emails use
for a person (R5); the **book language** is the one a book is written in, chosen when it is ordered (F2). The two
may differ. "Owner 2026-12-22" marks an answer the owner gave to this card's questions; "owner-delegated
2026-12-22" marks the recommended option taken because the owner said to go ahead with recommended options;
"Assumption" marks a point with one real answer, stated here and not asked.

## User story

As a reader of any of nine Indian-market languages, I want to use the app and get my books in my own language and
script, so that I can order, read, sell and print books my readers understand, with every character shown right.

## Acceptance criteria

### The app language (R5)

- **AC1** — Given a visitor who is not signed in and has not picked a language, whose browser's preferred language
  is one of the nine, when they open any public page (home, prices, refused-topics list, sign-up, sign-in), then
  the page is in that language. Given a browser whose preferred language is not one of the nine, then it is in
  English.
- **AC2** — Given any public page, when the visitor uses its language switcher, then it lists the nine, and after
  they pick one, that page and every public page they open next are in it.
- **AC3** — Given a visitor whose public pages are in language X (AC1 or AC2), when they sign up and reach F1
  step 2, then X is already selected as the app language and they may pick any other of the nine; when sign-up
  completes, their library and credit balance are shown in the language they kept or picked (F1 success).
- **AC4** — Given a signed-in user, when they change the app language to another of the nine, then every screen
  they open from then on, and every email and in-app notice sent after the change, is in the new language; their
  books, their book languages and their credits are unchanged.
- **AC5** — Given a user whose app language is X, for each X of the nine, when they open every screen of F1 to F10
  (and the owner every screen of F11, the admin view), then every heading, label, button, message, warning, error
  and help text is in X. The only text in another language is text a person typed (a topic, a book title, an
  author's name, a book's content), which is shown as typed.
- **AC6** — Given a user whose app language is X, when any email or in-app notice is sent to them (book ready,
  delayed, refunded, fixed, preview ready, receipt, plan renewal failed, credits returned, account deleted), then
  its subject and body are in X, whatever the language of the book it is about. A book title inside it is shown
  as typed, in its own script.
- **AC7** — Given a user whose app language is English and who owns books in Urdu, Tamil and Hindi, when they open
  "My Library", the editor, a receipt or an email about those books, then each title and each piece of book text
  shows in its own script and direction, with no empty boxes, question marks or broken letters.
- **AC8** — Given the app language Urdu, when the user opens any screen or email, then its text reads right to
  left and is aligned to the right, and the screen's layout is mirrored (what sits on the left in the other eight
  languages sits on the right). Numbers and English words inside an Urdu line keep their own left-to-right order.
- **AC9** — Given any of the nine, when a screen, email, receipt or book shows a number (a page number, a chapter
  or question number, a price, a credit balance, a date, a page count), then it uses the digits 0 to 9, never a
  script's own digits.
- **AC10** — Given a user whose app language is Hindi and who is outside India, when they see any price, then it
  is in US dollars; given a user in India whose app language is English, then it is in rupees. The app language
  never changes the currency (R8).

### The book language (R4)

- **AC11** — Given the F2 order form, when the user picks the book language, then all nine are offered for every
  book type, tier and reader level; the language picked is recorded with the order and shown on the order summary
  before paying. It may differ from the app language.
- **AC12** — Given two orders that differ only in their book language, when the user sees the price before
  ordering (F2 step 3), then the price in credits and the per-book price are the same for all nine languages.
- **AC13** — Given an order whose topic is typed in one language (say English) and whose book language is another
  (say Telugu), when the book is delivered, then the book is written in Telugu. Rewrite instructions (F7) and fix
  requests (F10) may also be typed in any language; what they produce is in the book's language.
- **AC14** — Given a delivered version in book language X, for each X of the nine, when the user opens any of its
  four files (screen PDF, print-ready interior PDF and its wrap cover, EPUB), then every page the app wrote is in X:
  front cover and back cover (in the print-ready files these are on the wrap cover, and the interior has a title
  page in the front cover's place; feature-08 D3; owner 2026-12-23, [SIGN-OFF.md](../SIGN-OFF.md) X7; an Urdu
  book, bound on the right (answer 1), has its wrap cover run front, spine, back from left to right), contents page, chapter headings and text, tips, worksheets, MCQs and their answers, QnA and model answers, the
  "how much did you learn" checklist, image captions, the disclaimer page, and the template's own fixed words
  (such as "Contents", "Chapter", "Answers"). The same holds for the free contents page and chapter 1 (F2 step 4).
  Text the user typed (a title, subtitle, author's name or their own edit) appears as they typed it.
- **AC15** — Given a generated or AI-rewritten version in one of the eight Indian languages, when it uses a
  technical term that has an English form, then the term is written in the book's script, and the English term
  may follow it in brackets, written in English letters. English the book shows as its subject matter (AC22a) is
  not a term and stays in English letters.
- **AC16** — Given a delivered book, when the user looks for a way to change its language, then there is none: a
  book's language is fixed at its order, and every version (edit, rewrite, fix) stays in it. A book in another
  language is a new order.

### Urdu books (R4)

- **AC17** — Given a book in Urdu, of any of the four types, when the user opens its files, then the text is set
  in the Nastaliq style of Urdu script and reads right to left; each page's layout is the type's template mirrored;
  and the book opens from the right: viewed two pages at a time, each page sits to the left of the page
  before it, pages turn from right to left, and the binding is on the right. In the print-ready PDF each page's inner margin is on its binding side as mirrored;
  in the EPUB a reading app turns the pages right to left. Numbers and English terms inside an Urdu line keep
  their own left-to-right order.

### Characters and consistency in every language (N3, N5)

- **AC18** — Given a version in any of the nine, when its four files are made, then every character on every page
  is drawn as its letter: no empty boxes, no question marks or blank spaces in its place, Indian-script letters
  joined into their combined forms, and Urdu letters joined as the script joins them. The validator checks every
  page of every version for characters the page cannot show and records the result with the version.
- **AC19** — Given a version in any of the nine, when the validator compares it with its type's template (N5),
  then 0 pages of the PDFs and fixed-layout EPUB differ in fonts, colours or spacing, each script set in the
  template's font for that script; and a reflowing EPUB meets N5's rules for reflowing books. For Urdu the
  template is the mirrored one (AC17).
- **AC20** — Given an order for N pages in any of the nine, when the version is delivered, then its screen PDF,
  print-ready PDF and any fixed-layout EPUB have N to N+2 pages (N3, R18), whatever the script's length per page.

### Error paths

- **AC21** — Error path: Given a generated, AI-rewritten or fixed version with a page that cannot show one or more
  of its characters (AC18), when the validator runs (F4), then that version fails; the part is regenerated up to
  2 times (R49); still failing, the attempt fails and the failure path of what made the version follows: for an
  order, F3's further attempts, then the delayed notice and refund; for a rewrite, F7's further attempts, then the
  credits back and the version unchanged; for a fix, F10's further attempts, then what F10
  gives back (R39, R41, R50). In every case the user
  is never delivered a file with such a page.
- **AC22** — Error path: Given a generated or AI-rewritten version in one of the eight Indian languages that has a
  whole sentence or paragraph written in English outside brackets, when the free checks run (F4), then the version
  fails them and follows AC21's path from regeneration on.
- **AC22a** — Given a generated or AI-rewritten version in one of the eight Indian languages whose content shows
  English as its subject (program code and commands, an English sentence quoted or taught, as in a "spoken
  English" or "Python for beginners" book), when that English is set apart from the running text as an example,
  a quotation or code, then it stays in English letters exactly as written, is not counted by AC22, and the version
  passes that check. An English sentence in the running text, outside brackets and outside such set-apart text,
  still fails (AC22).
- **AC23** — Error path: Given a user editing a version (F7), when the text they type or paste holds characters
  the book's language cannot show (for example an emoji, or Chinese text in a Tamil book), then the edit cannot be
  saved; the editor names each such character and where it is; once they are removed the edit saves as F7 says.
- **AC24** — Given a user editing a version in one of the eight Indian languages, when they type a whole sentence
  in English, then it saves, with a warning that the sentence is not in the book's language (R28: failed free
  checks other than page count and AC23 are warnings).

### Disclaimer wording in nine languages (R13, N7)

- **AC25** — Given the admin writes or edits the disclaimer wording for a topic in one of the nine, when they save
  it, then the app offers its translation into each of the other eight, each shown to the admin to approve or
  edit; a translation is used in books only once the admin has approved it.
- **AC26** — Given a ticked or judge-flagged book in language X (N7), when it is delivered, then its disclaimer
  page carries the admin's approved wording for its topic in X. Until a new translation in X is approved, books in
  X keep the last approved wording in X.
- **AC26a** — Given the app before launch, when the disclaimer wording is checked, then each of the three topics
  (medical, legal, financial; R24) has an approved wording in each of the nine languages, and the app does not
  open to users until it has. So every ticked or judge-flagged book, in any of the nine, has an approved
  wording in its language (AC26).

### Checked before launch (R5, N1, N6)

- **AC27** — Given the app before launch, when every screen and email text is checked in each of the nine, then
  none is missing, none shows in another language or as an internal name, and one fluent reader per language has
  read every screen and email in it and signed off, with their fixes made first.
- **AC28** — Given Phase 4's cost model (N1), when a 50-page Basic book is measured, then it is measured in each
  of the nine languages, and each costs at most ₹10 to make.
- **AC29** — Given a generated or AI-rewritten version in any of the nine, when the AI judge scores it (F4), then
  it judges simplicity in the book's language, and each chapter needs 4 or more of 5 (N6, R31).

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | A visitor with no choice yet: public pages in the browser's language, else English | AC1 |
| loading | Progress and "taking longer" messages in the app language | AC5, AC6 |
| partial / in progress | The free contents page and chapter 1 in the book language | AC14 |
| error (recoverable) | An edit with characters the book cannot show: not saved, each character named | AC23 |
| error (recoverable) | An edit with an English sentence in an Indian-language book: saved with a warning | AC24 |
| error (fatal for the attempt) | A generated page that cannot show its characters, or an English sentence in the running text: the attempt fails, then F3, F7 or F10 | AC21, AC22 |
| edge | English code, quotations or lessons set apart in an Indian-language book: kept in English, passes | AC22a |
| success | Every screen in the app language; every book page in the book language, every character drawn | AC5, AC14, AC18 |
| edge | App language and book language differ; titles keep their own script everywhere | AC7, AC13 |
| edge | Urdu: right to left, mirrored, opens from the right, Nastaliq; numbers and English stay left to right | AC8, AC17 |
| edge | A disclaimer edited but not yet approved in a language: the last approved wording is used | AC26 |

## Data in / data out

**In:** the browser's preferred language (visitors); the app language, one of the nine, per account, changeable
at any time; the book language, one of the nine, per order, required; text the user types in any language
(topic, rewrite instructions, fix requests, edits); the admin's disclaimer wording per topic in one language and
the approved translations.
**Out:** screens, emails and in-app notices in the app language; every page of every file in the book language;
the validator's per-version result for characters it cannot show and for English sentences (AC18, AC22).
**Persisted:** the account's app language; each order's book language, fixed for every version of that book;
each topic's approved disclaimer wording per language, and which wording each version used.

## Out of scope

- Book languages beyond the nine, and right-to-left scripts other than Urdu (SPEC §Scope).
- Translating an existing book into another language; changing a book's language (AC16).
- Telling apart two languages that share a script (Hindi and Marathi) inside one book: AC22 checks English only.
- Fonts, the way characters are checked, and how translations are stored: ADRs in Phase 4; the look of each
  script's template: Phase 3.
- Prices as numbers (Phase 4); the per-book price's other inputs → feature-02.

## Open questions

**Kept by the owner, 2026-12-23:** at the Phase 2 sign-off the owner kept every answer marked "owner-delegated" below as their own ([SIGN-OFF.md](../SIGN-OFF.md) §1).

None is open. 1–10 were answered by the owner; 11–12 came from round 1 of the review, after the owner told
the sessions to go ahead with their recommended options, and are owner-delegated (reviewed at the Phase 2 sign-off).

| # | Question | Blocks | Asked of the owner on | Answer |
|---|---|---|---|---|
| 1 | Does an Urdu book also open from the right? | AC17 | 2026-12-22 | Yes: text, layout and page order right to left; binding on the right |
| 2 | A user's edit with characters the book cannot show? | AC23 | 2026-12-22 | Cannot be saved; the editor names them |
| 3 | English words in Indian-language books? | AC15, AC22 | 2026-12-22 | In the book's script, English in brackets; whole English sentences fail |
| 4 | Which digits? | AC9 | 2026-12-22 | 0 to 9 everywhere, books and screens |
| 5 | A visitor's language? | AC1–AC3 | 2026-12-22 | The browser's if one of the nine, else English; switcher; carried into sign-up |
| 6 | Disclaimer wording in nine languages? | AC25, AC26 | 2026-12-22 | AI-translated, approved by the admin before use |
| 7 | How are screen and email translations checked? | AC27 | 2026-12-22 | One fluent reader per language signs off before launch |
| 8 | Does price depend on language? | AC12 | 2026-12-22 | No: one price for all nine |
| 9 | Urdu script style? | AC17 | 2026-12-22 | Nastaliq |
| 10 | Does N1's ₹10 hold in every language? | AC28 | 2026-12-22 | Yes, measured in each of the nine |
| 11 | English as a book's subject (code, quotations, English lessons) in an Indian-language book? | AC15, AC22a | owner 2026-12-23 (delegated 2026-12-22, kept) | owner-delegated 2026-12-22: recommended option: allowed when set apart as example, quotation or code |
| 12 | A disclaimer topic with no approved wording in a book's language? | AC26a | owner 2026-12-23 (delegated 2026-12-22, kept) | owner-delegated 2026-12-22: recommended option: every topic approved in all nine before launch |

## Traceability

| AC | Source |
|---|---|
| AC1, AC2 | R5; owner 2026-12-22 (visitor language) |
| AC3 | F1 step 2, success; R5; owner 2026-12-22 (the choice carries into sign-up, still changeable) |
| AC4 | R5; owner 2026-12-22 (the app language stays changeable). Assumption: emails follow the language at sending |
| AC5 | R5; F12 steps ("every screen"); SPEC roles (the admin view is a screen) |
| AC6 | R5; F12 steps ("every email"). Assumption: an email is in the reader's app language, not the book's |
| AC7 | F12 success ("no missing or broken characters"); R4 |
| AC8 | F12 steps ("Urdu right to left"). Assumption: screens mirror as Urdu books do (owner 2026-12-22, Urdu books) |
| AC9 | owner 2026-12-22 (digits) |
| AC10 | R8 |
| AC11 | R4; F2 step 1; `competitors` C5.4 (CONFIRMED: a rival writes books in these nine) |
| AC12 | owner 2026-12-22 (one price for all nine); `competitors` C5.2 (CONFIRMED: a rival charges more per page for Malayalam and Kannada) |
| AC13 | R4; R47; F10 steps. Assumption: the book language, not the typing language, decides what is written |
| AC14 | R4; F12 steps ("every book page"); F5 steps (the book's parts); R15, R33, R46; feature-08 D3; owner 2026-12-23 (X7); answer 1 (binding on the right) for the Urdu wrap cover |
| AC15 | owner 2026-12-22 (English words); owner-delegated 2026-12-22: recommended option (English as subject matter) |
| AC16 | R4; F2 step 1; SPEC §Scope (translation is not in v1). Assumption: a version keeps its book's language |
| AC17 | R4; F12 steps; owner 2026-12-22 (Urdu books open from the right; Nastaliq) |
| AC18 | F12 success; F12 failure modes; R10 |
| AC19 | N5; F12 success ("every page passes N5"); `book-design` C7.2 |
| AC20 | N3; R18 |
| AC21 | F12 failure modes; F4; R49; F3 (R32, R40); F7 (R38); F10 (R39) |
| AC22 | owner 2026-12-22 (whole English sentences fail); F4; R49 |
| AC22a | owner-delegated 2026-12-22: recommended option (English as subject matter, set apart); F2 (a topic not refused before payment is not refused after it, R16) |
| AC23 | owner 2026-12-22 (cannot be saved; narrows R28); F12 success; F7 |
| AC24 | R28; owner 2026-12-22 (English words). Assumption: the English-sentence check, a free check, runs on every version (SPEC glossary), so on a user's edit it is a warning |
| AC25, AC26 | R13; N7; owner 2026-12-22 (AI-translated, admin approves). Assumption: the last approved wording stays until a new one is approved |
| AC26a | owner-delegated 2026-12-22: recommended option (all three topics approved in all nine before launch); R24; N7; SPEC §Left to Phase 4 (wording approved before launch) |
| AC27 | R5; owner 2026-12-22 (fluent reader per language) |
| AC28 | N1; R34; owner 2026-12-22 (N1 in every language) |
| AC29 | N6; R31 |
