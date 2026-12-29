---
id: feature-08-library
title: Keep every version and download its files
flow: F8
priority: must
status: draft
spec: ../SPEC.md
created: 2026-12-22
---

# feature-08 — Keep every version and download its files

## INDEX
1. [User story](#user-story)
2. [Acceptance criteria](#acceptance-criteria) — the contract; read first
3. [States and edge cases](#states-and-edge-cases)
4. [Data in / data out](#data-in--data-out)
5. [Assumptions](#assumptions) — points with one real answer, stated by the writer, not the owner
6. [Out of scope](#out-of-scope)
7. [Open questions](#open-questions) — answered by the owner on 2026-12-22; five choices delegated (D1–D5), two more added at planning (D6, D7)
8. [Traceability](#traceability)

"Owner Qn" below is the answer to question n in [Open questions](#open-questions), given on 2026-12-22.
N is the page count ordered; "the print files" are the print interior PDF and the print wrap cover PDF.

## User story

As a user, I want every version of every book I have made kept in one place and downloadable any time as a
screen PDF, print files and an EPUB, so that I can read, print, sell and publish my books wherever I like.

## Acceptance criteria

### My Library

- **AC1** — Given a signed-in user with delivered books, when they open My Library, then every book is listed
  with every one of its versions, and each version shows when it was made and what made it: the order, an
  edit, a rewrite with AI, or a fix.
- **AC2** — Given a book with versions 1 to k, when a new version k+1 is made by an edit (F7), a rewrite with AI
  (F7) or a fix (F10), then versions 1 to k are still listed and each still downloads its files as in AC7.
- **AC3** — Given an order still being generated (F3), when the user opens My Library, then the order is listed
  as being made, with a link to its progress page, and no file is offered for it.
- **AC4** — Given an order that failed and was refunded (F3), when the user opens My Library, then the order is
  listed marked "refunded", and no file is offered for it: the entry is the order, with a link to its page, and
  My Library holds no book, version or file from it (feature-03 AC16; A7).
- **AC5** — Given a free preview (contents page and chapter 1, F2) that the user has not ordered, when they open
  My Library, then the preview is listed and its screen PDF downloads; no print files or EPUB are offered for
  it. Given the user then orders that book, then it is listed as that order, and the paid book keeps the
  previewed contents and chapter 1 (R45).
- **AC6** — Given a book that could not be fixed and was refunded (F10), or a delivered book whose order the admin
  refunded (feature-11 AC23, AC25; D7), when the user opens My Library, then
  the book and every version are still listed, marked "refunded", and every version still downloads its files.
- **AC7** — Given a delivered version, when the user chooses it and one of its formats, then that format's file
  of that version downloads: the screen PDF, the print interior PDF, the print wrap cover PDF, or the EPUB.
- **AC8** — Given a user with no credits, or whose plan is paused after a failed renewal (R37), when they
  download any file of any of their versions, any number of times, then it downloads and no credit, allowance
  or payment is taken.

### Who may download

- **AC9** — Given a signed-in user, when they start a download of one of their own versions, then the link the
  app gives them downloads the file for 15 minutes from when it was given. The 15 minutes bound the opening of
  the link: a download it started before they end is not cut off when they end (D6).
- **AC10** — Error path: given a download link given more than 15 minutes ago, when anyone opens it, then no
  file is served and the page says the link has expired and the file can be downloaded again from My Library.
- **AC11** — Error path: given user B signed in, when B asks for a file of user A's book by any means other
  than a link A was given in the last 15 minutes, then B is refused, and B's My Library never lists A's books.
  One window is accepted (owner G12, 2026-12-29: ADR 0006 Decision 3, OQ3): if the holder of the storage address a
  link opens (live 60 seconds) deliberately edits it, a cached copy of the file may be served for up to 60 seconds
  more, so an expired link passed on may work within a minute of the owner's own download of the same file.
- **AC12** — Error path: given a visitor who is not signed in, when they open My Library or ask for a file
  other than through a link given in the last 15 minutes, then no book or file is shown and they are asked
  to sign in.
- **AC13** — Given the admin signed in, when they open any user's book in the admin view (F11), then they can
  download any version's files, each through a link that works for 15 minutes as in AC9 and AC10.

### The files of a version

- **AC14** — Given a version, when its screen PDF, print files and EPUB are downloaded, then all of them carry
  the same content: the content stored for that version (title, subtitle, author, chapters, extras, images and
  the disclaimer page when there is one).
- **AC15** — Given a version of a book ordered at N pages, when its screen PDF and, for a picture book, its
  EPUB are opened, then each has N to N+2 pages (N3). The print interior PDF has as many pages as the screen
  PDF, so also N to N+2 and never fewer than 24 (R11), and page for page it is the screen PDF, except two: the
  front cover's page is a title page with the book's title, subtitle and author and no cover art, and the back
  cover's page is blank. The front and back covers are printed only on the wrap cover (owner-delegated
  2026-12-22: recommended option, D3).
- **AC16** — Given a version of a course / workbook, reference / case book or how-to / guide, when its EPUB is
  opened in a reading app and the reader's font size is changed, then the text reflows to fit; body text uses
  the reading app's default size and line height, with no black or white background and no font colour
  imposed throughout the book (N5).
- **AC17** — Given a version of a children's picture book, when its EPUB is opened in a reading app and the
  reader's font size is changed, then the pages stay fixed: each page shows the same text and images, in the
  same place, as the same page of the screen PDF.
- **AC18** — Given a version, when its print interior PDF is checked, then it meets the file rules of both
  Amazon KDP and IngramSpark: every font embedded, every image at least 300 ppi at its printed size, no text
  under 7 pt, transparency flattened, no spot colours, no ICC profiles, every text style of 24 pt or below in
  100% black ink, on screen and in print (owner G8, 2026-12-29: option (a); feature-05 D12); at least 24 pages (KDP's minimum); margins at least 0.5 in on every side, and on the inner side at least KDP's minimum for the page
  count (0.625 in from 301 pages, which a 300-page order can reach at N+2); and where art reaches the page
  edge, 0.125 in of bleed on the three outer edges.
- **AC19** — Given a version and a chosen printer, KDP or IngramSpark, when the user downloads the print wrap
  cover, then it is one PDF holding the back cover, the spine and the front cover; its spine width is the one
  that printer's rule gives for the print interior's page count, printed in colour on white paper; it has
  0.125 in of bleed on all four sides, uses CMYK colour, embeds every font and has every image at at least
  300 ppi. When the print interior has 80 pages or more, the spine carries the book's title and author; below
  80 pages the spine carries no text (owner-delegated 2026-12-22: recommended option, D1).
- **AC20** — Error path: given a user downloading the print wrap cover, when they have not chosen KDP or
  IngramSpark, then no cover downloads and they are asked to choose one.
- **AC21** — Given any file of any version, when it is opened, then it carries no watermark, logo, "made with"
  line or other mention of the app, and no copy protection: it can be opened, printed and copied without the
  app. The app's terms, linked from My Library, say the user owns the book and may sell, print and publish it
  anywhere.

### A file that cannot be served

- **AC22** — Error path: given a version whose stored file of a format cannot be served, when the user asks to
  download it, then the user is told the file is being made again; it is made again from the version's stored
  content, with no AI call and no charge, with the same content and page count as AC14 and AC15; and within
  5 minutes of the request it is ready, the user gets an in-app notice (not an email), and it downloads as
  in AC7.
- **AC23** — Error path: given a file being made again as in AC22, when an attempt fails, then it gets up to 3
  more attempts; at the latest 30 minutes after the request, either the file is ready as in AC22, or the user
  is told in the app that the file is not available yet, and the admin view lists that version and format.
  A later request to download the same file starts AC22 again.

### Deleting a book

- **AC24** — Given a delivered book with no fix, rewrite with AI or check with AI running, when the user asks
  to delete it, then they are told it cannot be undone, that no credits or money come back and that any open
  7-day fix window ends; and when they confirm, the book and all its versions and files leave My Library, and
  no link to its files works, even one given less than 15 minutes before, apart from G12's window: a storage
  address edited by its holder may serve a cached copy for up to 60 seconds after the deletion (owner G12,
  2026-12-29; ADR 0006 Decision 3, OQ3).
- **AC25** — Given a book with several versions, when the user looks for a way to delete one version, then
  there is none: a book is deleted whole or not at all.
- **AC26** — Error path: given a book on which a fix, a rewrite with AI or a check with AI is running, when the
  user asks to delete it, then the deletion is refused, the user is told the action must end first, and the
  action goes on by its own rules (F7, F10); once it has ended, the user may delete the book as in AC24.
- **AC27** — Error path: given an order still being generated, when the user asks to delete it, then the
  deletion is refused until the order is delivered or refunded (F3), and the user is told why.
- **AC28** — Given a user whose account deletion has finished (F1), then no My Library is left, no file of any
  of their versions can be downloaded by anyone, the admin included, and no link given before works (R14,
  R48), apart from G12's window of up to 60 seconds after the deletion, as in AC24.

## States and edge cases

| State | What the user sees | Notes |
|---|---|---|
| empty | My Library with no books, previews or orders, and a way to start a book (F2) | AC1 |
| loading | My Library being fetched; no book or file offered yet | — |
| partial / in progress | Orders being made, with links to progress (AC3); a file being made again, with a "being made" notice (AC22) | — |
| error (recoverable) | Expired link (AC10); no printer chosen (AC20); deletion refused while something runs (AC26, AC27); file remade (AC22) | — |
| error (fatal) | A file still not made after 30 minutes: "not available yet", and the admin view lists it (AC23); another user's book refused (AC11) | AC23: a later request tries again |
| success | The chosen file of the chosen version downloads (AC7) | — |
| refunded | A failed order marked "refunded", nothing to download (AC4); an unfixable book marked "refunded", every version downloadable (AC6) | — |
| plan paused / no credits | Every download works as usual (AC8) | R37 |

## Data in / data out

**In:** the version and the format chosen (screen PDF, print interior PDF, print wrap cover PDF, EPUB); for the
wrap cover, the printer (KDP or IngramSpark); for a book's deletion, the user's confirmation.
**Out:** the chosen file, through a link that works for 15 minutes; in-app notices for a remade file.
**Persisted:** every version's stored content and its files, for as long as the book and the account exist
(C2); refunded orders and books stay listed. A deleted book or account leaves nothing to download.

## Assumptions

Points with one real answer, stated by the writer of this file, not decided by the owner.

| # | Assumption | Rests on |
|---|---|---|
| A2 | A remade file needs no AI call and costs nothing, since it comes from the stored content | C2, C3; KICKOFF §3 Editable by users (re-render with no AI cost) |
| A3 | A version saved with warnings (R28) downloads like any other | R28 (the user may save anyway); SPEC F8 ("every version … each downloadable any time") |
| A7 | AC4's entry is the failed order, not a book: feature-03 AC16 leaves no book, version or file of it, and AC4 still lists the order (added by `p5-06-plan-f08-library`) | feature-03 AC16; owner 2026-12-22 (Q5) |

A1, A4, A5 and A6 of earlier drafts had more than one real answer; they are now the delegated choices D2 to
D5 in [Open questions](#open-questions) (`p2-09-feature-08-library.f1-print-interior-covers`, AC2).

## Out of scope

- Making the content and laying it out: what pages a book holds, its page size and template → feature-05; the
  characters of the nine languages and Urdu's right-to-left pages → feature-12.
- Starting an order, a free preview's content and its monthly limit → feature-02; the progress page → feature-03.
- Making versions: edits, rewrites, checks with AI → feature-07; fixes and refunds → feature-10.
- Account deletion's own steps → feature-01; the admin view's other powers → feature-11.
- Black-and-white print files (owner Q15), Pothi.com's rules (owner Q2), and deleting one version (owner Q4).
- Publishing to stores or printing for the user (SPEC §Scope).

## Open questions

**Kept by the owner, 2026-12-23:** at the Phase 2 sign-off the owner kept every answer marked "owner-delegated" below, D1 to D5 included, as their own: each is now "owner
2026-12-23" ([SIGN-OFF.md](../SIGN-OFF.md) §1).

All asked of the owner with `AskUserQuestion` on 2026-12-22, and answered the same day.

| # | Question | Blocks | Answer (owner 2026-12-22) |
|---|---|---|---|
| Q1 | What the print-ready download holds, when printers take the cover as its own PDF (C6.7) | AC7, AC15, AC19 | An interior PDF plus a separate wrap-cover PDF sized to the page count; a version has four files, so R9 is reworded |
| Q2 | Whose file rules the print-ready files meet | AC18, AC19 | KDP and IngramSpark |
| Q3 | What happens in My Library to a book refunded as unfixable (F10) | AC6 | It stays, every version downloadable, marked "refunded" |
| Q4 | May a user delete a single book or version | AC24, AC25 | A whole book, after confirming it cannot be undone; never one version |
| Q5 | What My Library lists besides delivered books | AC3, AC4, AC5 | Orders being made (link to progress), refunded failed orders (nothing to download), free previews (screen PDF) |
| Q6 | How fast a file that cannot be served is made again, how the user is told, and what if it fails | AC22, AC23 | Within 5 minutes, in-app notice, no email, no charge; up to 3 more attempts; then the user is told it is not available and the admin view lists it |
| Q7 | May the files mention the app | AC21 | No mention at all: no watermark, logo, "made with" line or copy protection |
| Q8 | Deleting a book while a fix, rewrite or check with AI runs | AC26 | Refused until the action ends by its own rules; the user is told why |
| Q9 | Who may use a download | AC9–AC12 | Only the signed-in owner starts one; the link it gives expires |
| Q10 | Deleting an order still being generated | AC27 | Refused until it is delivered or refunded |
| Q11 | What comes back when a delivered book is deleted | AC24 | Nothing; open fix windows end (as R48) |
| Q12 | How long a download link lasts | AC9, AC10 | 15 minutes |
| Q13 | By when a remade file ends, ready or reported | AC23 | At the latest 30 minutes after the request |
| Q14 | How the wrap cover's spine is sized, as KDP and IngramSpark may differ (UNVERIFIED) | AC19, AC20 | The user picks KDP or IngramSpark at download; that printer's rule, colour on white paper |
| Q15 | Black-and-white print files too | AC19 | Colour only |
| Q16 | May the admin download a user's files | AC13 | Yes, from the admin view, with the same 15-minute links |

**Owner-delegated choices** (the owner asked on 2026-12-22 for the recommended option, without waiting;
each is recorded as "owner-delegated 2026-12-22: recommended option", and the owner reviews them at the Phase 2
sign-off):

| # | Choice | Taken (recommended) | Weighed against |
|---|---|---|---|
| D1 | What goes on the wrap cover's spine (`book-design` C6.4: KDP prints spine text only above 79 pages, or from 79, by two wordings; its Cover Creator needs 80) | Title and author when the interior has 80 pages or more; no spine text below 80 | No spine text ever (thick books look bare on a shelf); spine text from 79 pages (refused under KDP's "more than 79" wording) |
| D2 | Whether downloading costs anything or is limited (AC8) | Free, any number of times | A small charge per download (every download becomes a payment, against KICKOFF's "downloadable any time"); a daily cap (limits serving costs, but may refuse a user their own book) |
| D3 | What the print interior holds where the screen PDF has its front and back covers, as the covers are printed on the wrap cover (Q1) (AC15) | The same page count as the screen PDF: a title page (title, subtitle, author, no cover art) in the front cover's place and a blank page in the back cover's; covers only on the wrap cover | Covers repeated inside the interior (every printed copy shows each cover twice); covers left out (the interior has N-2 to N pages: under KDP's 24-page minimum, `book-design` C6.1, at N = 24, and N3 and feature-04's page count would change). Recommended: keeps N3, R11's floor and KDP's minimum, and prints like an ordinary book |
| D4 | What a later download request does after AC23's "not available yet" (AC23) | It starts the remake again (AC22) | The file stays unavailable until the admin acts (the user waits on a person); a retry only after a set wait (one more timer rule) |
| D5 | What each version shows in My Library (AC1) | When it was made and what made it: the order, an edit, a rewrite with AI or a fix | Date and time only (versions harder to tell apart); names the user gives (one more editable field and its checks) |
| D6 | Whether the 15 minutes bound a download's start or its end (AC9, AC10; known-issues-f08 l1). Owner-delegated 2026-12-28: recommended option, added by `p5-06-plan-f08-library` | The start: the link must be opened within 15 minutes; a download it started then is not cut off | The end (a large file started at minute 14 fails on a slow line); a longer link (against Q12) |
| D7 | What My Library shows for a delivered book whose order the admin refunded (AC6; feature-11 AC25). Owner-delegated 2026-12-28: recommended option, added by `p5-06-plan-f08-library` | As AC6: listed, marked "refunded", every version downloadable | Unmarked (the user was told the money is coming back; known-issues-f11 §4 finding 4); hidden (against feature-11 AC25, the book stays) |

**Done by `p2-20` (dated note, 2026-12-29, known-issues-spec p2-20.m8):** the "three files" to "four files" edits below
were made by `p2-20-spec-reconcile`; the note is kept as the record. **For `p2-15` to carry into SPEC.md and TRACEABILITY.md:** Scope ("Three files per book"), R9, F3 step 4
("All three files are made"), F7 Success ("with its three files"), F8 and the glossary's "Version" say three
files; Q1 makes them four (screen PDF, print interior PDF, print wrap cover PDF, EPUB). N3's "print-ready PDF"
is the print interior, with D3's title page and blank page in the covers' places (AC15). F5 names only a front
and a back cover: it gains the wrap cover, its spine, D1's spine text, and D3's print title page and blank last
page (feature-05 defines their layout). F11 gains Q6's list of files not made and Q16's downloads. F1 and R14 gain Q4, Q8, Q10
and Q11 for one book. The Users and roles row of a User gains "delete a book".

## Traceability

| AC | Source |
|---|---|
| AC1 | SPEC F8 Steps; KICKOFF §3 Book storage ("versioned", "My Library"); R9; owner-delegated 2026-12-22 (D5) |
| AC2 | SPEC F8 Steps ("every version … stays"); C2; F7, F10 |
| AC3 | owner 2026-12-22 (Q5); F3 |
| AC4 | owner 2026-12-22 (Q5); F3; R32; feature-03 AC16 (A7) |
| AC5 | owner 2026-12-22 (Q5); R15, R45 |
| AC6 | owner 2026-12-22 (Q3); R12, F10; feature-11 AC25, owner-delegated 2026-12-28 (D7) |
| AC7 | SPEC F8 Success; R9; owner 2026-12-22 (Q1) |
| AC8 | KICKOFF §3 Book storage ("downloadable any time"); R37 ("books untouched"); owner-delegated 2026-12-22 (D2) |
| AC9 | owner 2026-12-22 (Q9, Q12); KICKOFF §3 Book storage ("via signed links"); owner-delegated 2026-12-28 (D6) |
| AC10 | owner 2026-12-22 (Q9, Q12) |
| AC11 | SPEC Users and roles (a user cannot see another user's books); owner 2026-12-22 (Q9); owner G12 2026-12-29 (ADR 0006 Decision 3, OQ3) |
| AC12 | SPEC Users and roles (a visitor generates nothing); R1; owner 2026-12-22 (Q9) |
| AC13 | owner 2026-12-22 (Q16); R23, F11 |
| AC14 | C2; R9; KICKOFF §3 Layout principle |
| AC15 | N3, R18, R11; owner 2026-12-22 (Q1); `book-design` C6.1, C6.7; owner-delegated 2026-12-22 (D3) |
| AC16 | R20; `book-design` C7.1; N5; `book-design` C7.2 (PARTIAL, used in its safe form: "must" for size, line height and background, a stricter check for font colour) |
| AC17 | R20; `book-design` C7.1; N3 |
| AC18 | owner 2026-12-22 (Q2); R9, R11; `book-design` C6.1, C6.2, C6.4, C6.5 (IngramSpark's 0.5 in is a recommended minimum, applied here as a rule); owner G8 2026-12-29 (feature-05 D12) |
| AC19 | owner 2026-12-22 (Q1, Q14, Q15); owner-delegated 2026-12-22 (D1); `book-design` C6.4, C6.5, C6.7 |
| AC20 | owner 2026-12-22 (Q14) |
| AC21 | R21; owner 2026-12-22 (Q7) |
| AC22 | SPEC F8 Failure modes; C2; owner 2026-12-22 (Q6); A2 |
| AC23 | owner 2026-12-22 (Q6, Q13); owner-delegated 2026-12-22 (D4) |
| AC24 | owner 2026-12-22 (Q4, Q11); R48; owner G12 2026-12-29 (ADR 0006 Decision 3, OQ3) |
| AC25 | owner 2026-12-22 (Q4) |
| AC26 | owner 2026-12-22 (Q8); R38, R39 |
| AC27 | owner 2026-12-22 (Q10); R32 |
| AC28 | SPEC F8 Failure modes; R14, R48; owner G12 2026-12-29 |
