# Known issues — feature 08, library

> Folded by `p0f-55-lean-review` on 2026-12-28 from the 7 open `p2-09-feature-08-library.…` follow-up cards
> (`.f1-print-interior-covers.m*` and `.l1` included), under `factory/standards/review-loop.md` §Follow-up cards. One
> entry per card: its id, severity, source, title, Goal and acceptance criteria, copied word for word. "This card" in a
> criterion means the entry.

## INDEX
1. [How to use this list](#how-to-use-this-list) — read first, when you plan or build feature 08
2. [Medium](#medium) — 6 entries; print files (colour, bleed, spine, covers) and a `p2-15` record
3. [Low](#low) — 1 entry; a download that outlives its link
4. [p5-06-plan-f08-library round 1, findings 1-14](#p5-06-plan-f08-library-round-1-findings-1-14) — `library`, `languages`, `orders`, `blob-store`, `images`, `notifications`, `admin`, `app`, `tests`: three lists left out of the accounting, remake entries not fenced to their round, 08's walk and version 1's `disclaimer_rev`, the f03-16 and f03-15 wording unheld, module-map edits with no deadline, sizes measured on placeholder pictures, opens per link unbounded, a raced record's disclaimer; Lows: orphan blobs on the raced path, `freeChecks` unavailable, f03 §4 f4 mis-mapped, no title in `unavailableFiles`, the signing key across processes, a slow paid e2e re-run

## How to use this list

- Read it when you plan (Phase 5) or build (Phase 6) feature 08, beside
  [feature-08-library.md](feature-08-library.md). Its Phase 5 planning card lists this file in `Files to load`.
- An entry that still applies becomes a criterion of a code card or a spec edit the planning card makes, citing its
  card id; one that no longer applies is dropped with a line why, on the planning card. No card is filed per entry.
  The rule, and who grades a spec edit: `factory/standards/review-loop.md` §Follow-up cards.
- `p2-15`, which the criteria name, is done: an owner answer goes into [ANSWERS-F07-F12.md](../ANSWERS-F07-F12.md),
  as `p2-15`'s did. The cards themselves are in `board/done/` once released.
- The print entries meet `p4-10` (print files); read them with its result.

## Medium

### f1.m2-interior-vs-screen-pages
`p2-09-feature-08-library.f1-print-interior-covers.m2-interior-vs-screen-pages` · Medium · review of p2-09-feature-08-library.f1-print-interior-covers round 1, 2026-12-22 (finding 2, Medium)
**Feature 08: "page for page the screen PDF" against the print interior's bleed and margins**

AC15 says the print interior is "page for page" the screen PDF except two pages, which reads as identical pages, while AC18 gives the interior bleed and inner margins by page count (mirrored for Urdu, feature-12 AC17) that the screen PDF need not have.

- [ ] AC1 — AC15 says what "page for page" compares (the same content in the same order, one page for one page) and that page size, bleed and margins follow AC18 for the interior; traced to the existing sources.

### f1.m3-p2-15-reads-d3
`p2-09-feature-08-library.f1-print-interior-covers.m3-p2-15-reads-d3` · Medium · review of p2-09-feature-08-library.f1-print-interior-covers round 1, 2026-12-22 (finding 3, Medium)
**p2-15 must read D3, not the parent's Q1 row, for the print interior**

The parent card's closed "Owner answers for p2-15" Q1 row still says "N3's print-ready PDF is the print interior, covers included (A4)"; only its "A4 (OPEN)" row and the f1 card's D3 override it, and `p2-15`'s `depends_on` does not name the f1 card.

- [ ] AC1 — `p2-15` lists `p2-09-feature-08-library.f1-print-interior-covers` among the cards whose owner answers it carries, and says D3 replaces the parent's Q1 "covers included" wording (a dated note, the closed record unchanged).

### m1-small-text-black-vs-template
`p2-09-feature-08-library.m1-small-text-black-vs-template` · Medium · review of p2-09-feature-08-library round 1, 2026-12-22 (finding 4, Medium)
**Feature 08: 100% black small print text against the templates' colours**

AC18 requires all print-interior text of 24 pt or below in 100% black (IngramSpark, `book-design` C6.5), while the print files are colour only (owner Q15), N5 holds every PDF to its type template's colours, and AC14/AC15 require the same pages in every file. Coloured 10 to 18 pt text in a template (tip labels, picture-book text) would fail AC18, or fail N5 and AC15 if dropped from the print file only.

- [ ] AC1 — The owner chooses (spec-interview, or "owner-delegated" if delegated) between limiting every template's text of 24 pt or below to 100% black, letting the print interior differ from the screen PDF in text colour only, or not applying IngramSpark's rule; the feature file's AC18 (and AC15 if it changes) follows, traced to that answer.
- [ ] AC2 — The answer is recorded on this card for `p2-15` to carry into SPEC.md (N5, F5) and for feature-05.

### m2-bleed-whole-file
`p2-09-feature-08-library.m2-bleed-whole-file` · Medium · review of p2-09-feature-08-library round 1, 2026-12-22 (finding 5, Medium)
**Feature 08: bleed per page or for the whole print file, and margins on full-bleed art**

AC18 gives bleed "where art reaches the page edge", page by page, and margins of 0.5 in "on every side". KDP sets up the whole file with bleed when any page has art to the edge (`book-design` C6.3, not on research/INDEX.md's citable list: check its status first), and the text does not say whether the margin applies to art at the edge. A test writer either accepts mixed page sizes, which KDP refuses, or fails every full-bleed picture-book page on the margin.

- [ ] AC1 — AC18 says whether bleed applies to every page once any page has art to the edge, and that margins apply to text and not to edge-to-edge art; each traced to a citable research claim or an owner answer (asked, or "owner-delegated").
- [ ] AC2 — Any SPEC change is recorded on this card for `p2-15`.

### m3-kdp-ink-for-spine
`p2-09-feature-08-library.m3-kdp-ink-for-spine` · Medium · review of p2-09-feature-08-library round 1, 2026-12-22 (finding 6, Medium)
**Feature 08: which KDP colour ink the wrap cover's spine width follows**

AC19 sizes the wrap cover's spine by the chosen printer's rule "in colour on white paper", but KDP offers both standard colour and premium colour (`book-design` C6.1), and whether their spine rules differ is not in research (UNVERIFIED). (The page count the spine uses, the print interior's, was settled in the round-1 fixes.) A builder and a test writer may pick different inks, and a user's KDP setup then gets a cover of the wrong width.

- [ ] AC1 — Research (or the owner, by spec-interview or "owner-delegated") settles whether KDP's standard and premium colour give different spine widths; if they do, AC19 names the ink, or lets the user pick it, traced to the source or the answer.
- [ ] AC2 — Any SPEC change is recorded on this card for `p2-15`.

### m4-wrap-cover-stored-or-made
`p2-09-feature-08-library.m4-wrap-cover-stored-or-made` · Medium · review of p2-09-feature-08-library round 1, 2026-12-22 (finding 7, Medium)
**Feature 08: are both printers' wrap covers stored, or made when asked for**

The printer is chosen at download (owner Q14), so each version may have two wrap covers (KDP and IngramSpark). The file says "four files" and does not say whether both covers are made and kept with the version, or one is made when asked for. The feature-03 and feature-08 builders cannot tell which files generation makes, and AC22's "stored file of a format" is ambiguous for the cover.

- [ ] AC1 — The feature file states, from an owner answer (asked, or "owner-delegated"), what a version's stored files are for the wrap cover, and AC22 says how a cover that cannot be served is made again; traced to that answer.
- [ ] AC2 — The answer is recorded on this card for `p2-15` (R9, F3 step 4).

## Low

### l1-link-expiry-mid-download
`p2-09-feature-08-library.l1-link-expiry-mid-download` · Low · review of p2-09-feature-08-library round 1, 2026-12-22 (finding 8, Low)
**Feature 08: a download started before the 15-minute link expiry ends**

AC9 says a link "downloads the file for 15 minutes", without saying whether a download that starts before the 15 minutes end but finishes after them must complete. A large colour PDF started at minute 14 may be cut off, and tests cannot tell whether that is right.

- [ ] AC1 — AC9 and AC10 say whether the 15 minutes bound the start of a download or its end, traced to the owner's Q12 answer or a new answer (asked, or "owner-delegated").

## p5-06-plan-f08-library round 1, findings 1-14

Source: `board/*/p5-06-plan-f08-library.md` §Review, round 1 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high, PASS), on
`2c07d957` and the cards `p6-f08-01` to `-11`. Copied word for word (`review-loop.md` §Follow-up cards); not fixed by that
card, except finding 1, closed by the coordinator-delegated loading edit of 2026-12-29 (each card's handoff log). Findings 4,
5 and 7 are coordinator items in that card's handoff log.
Modules: `library`, `languages`, `orders`, `blob-store`, `images`, `notifications`, `admin`, `app`, `tests` (`module-map.md`; `tests` is the f08 test cards 01, 02, 03, 11; finding 1 `languages`,
`orders`: cards 04-07, 09, 10; 2 `library`, `tests`: 02, 07; 3 `library`, `tests`: 08, 05, 06; 4 `app`, `library`, `orders`: 06;
5 `library`, `orders`, `images`, `notifications`: 04, 05, 07; 6 `tests`, `blob-store`: 11; 7 `library`, `blob-store`: 04; 8
`library`, `app`: 08, 05; 9 `library`, `blob-store`: 08, 07; 10 `library`: 08; 11 `app`, `blob-store`: 04; 12 `admin`,
`library`: 10; 13 `blob-store`, `app`: 04; 14 `tests`, `app`, `languages`: 04, 06).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | plans/feature-08-library.md:127, :128; board/todo/p6-f08-04…:69, -05…:70, -06…:70, -07…:73, -09…:67, -10…:67 | The known-issues accounting misses three sections whose tags name modules this plan schedules. known-issues-f04 §6 and §7 are tagged `validator`, `languages`; known-issues-f05 §6 is tagged `orders`. None of the three is loaded or skipped: the f04 row lists only §4, §5 (§2, §3 skipped), and the f05 row only §2, §4, §5 (§3 skipped). All three existed before the plan commit: f05 §6 at 2626e49 08:29, f04 §6 at 9251fa3 08:32, f04 §7 at 77f1676 08:46; plan 2c07d95 at 08:51. Cards 04, 05, 06, 07, 09 and 10 touch `languages`, and 05 and 06 touch `orders`. Each leaves these sections out of Files to load and says "no other list or section names them". | The builders of 04-10 never read f04 §6 finding 1, which says the suite-walk closure script misses f10+ ids, continuation lists and unworded walks. The pre-flight's AC3 and AC5 evidence ("checked by script") rests on that kind of script. My own check, which covers those cases, found no gap today. The entries still go unaccounted (step 4). |
| 2 | Medium | board/todo/p6-f08-02…:41 (AC3); p6-f08-07…:41-43 (AC3-AC5); plan :57 (row 8), :211 (Risk 5) | Remake queue entries are not fenced to their round. The deadline entry ends the round when "run while `making`", and `giveUp` "ends the round as AC4". No criterion says an entry acts only when its payload's `round` equals `remake_round`, or that an attempt checks its round is current before it renders. | Round r fails 4 times in 2 minutes and the user asks again at minute 5, so round r+1 is `making`. At minute 30, round r's deadline marks r+1 `unavailable`, sends "not available" and puts it on the admin's list while r+1 is still rendering. When r+1 finishes, its round is no longer `making`, so its good file is removed. Also, a crash-retried attempt from an ended round (ADR 0002: 5,000 tries, ≤540 s apart, about 31 days) re-renders a 300-page book on every try; ADR 0003 E5 measured Typst at 824 MB for 50 pages. |
| 3 | Medium | p6-f08-08…:39 (AC1); p6-f08-05…:40 (AC2); plan :61 (row 12) | Two gaps together leave 05's and 06's tests exposed to 08. First, 08's suite walk leaves out every earlier group that builds books with several versions: 01's suite and the tests of 04, 05 and 06. Second, row 12 does not say whether version 1's kinds raise `disclaimer_rev`. 05 AC2 makes versions 2..k as copies, but it cannot read `disclaimerOf` (08 creates it), so it passes some fixed `disclaimerRev`. | Suppose 05's version 1 carries a disclaimer page and row 12 counts version 1's kinds. After 08, 05's later versions arrive stale and take the raced path: a re-render through the render port and `freeChecks` on test content. They are then refused or changed. 08's named walk does not catch this. DoD's full-suite rule catches it at 08, and 05's and 06's tests are not 08's to change. 05 AC2's "08's rules keep them valid" is not guaranteed. |
| 4 | Medium | plan :212 (Risk 6); card handoff log; p6-f08-06…:39 (AC1) | Changing `p6-f03-16` AC4 is only noted, not enforced. Nothing on f03-16's card, on the board or in HANDOFF.md holds the change. f03-16 becomes claimable once f03-15 and f02-15 close, long before 06. f03-15 AC3 ("the book is gone from My Library") has the same exposure, and Risk 6 does not name it. | If f03-16's e2e asserts that My Library shows no entry for the failed order, 06 cannot satisfy AC1 ("passes unchanged") and AC3 (the failed order listed as "refunded") together. 06 splits. |
| 5 | Medium | plan :222 (Risk 16); architecture/module-map.md:113 (`library` row: `download(versionId, format)`) | The module-map edits in Risk 16 have no deadline. f03's Risk 12 said "before 02 is reviewed"; f11's Risk 7 said "before 01 is claimed". 04 adds `download(requester, …)`, `open` and `library_links`; 05 adds `orders.listFor`; 07 adds `images.read`, `notify {inAppOnly}` and `unavailableFiles`. None of these is in the map. | At 04's review, DoD §Code "Public interfaces match what the module map declares" fails, or the drift is waved through. `library_links` holds `requester_id` but would have no account-deletion.md row (rule 8) when it is created. |
| 6 | Medium | p6-f08-11…:42 (AC4); plan :218 (Risk 12) | The measurement Risk 12 relies on does not measure what it needs. 11 AC4 records screen PDF sizes from books "made on the fakes", that is, with p6-f03-03's placeholder JPEGs (a flat band, a label and the preset's palette). These compress to a fraction of a photo-like picture. | ADR 0006 E20 gives 94.5 MB for 200 pages with a photo on every page, so a 300-page picture book is about 140 MB. At $0.317/GB from origin that is about ₹4.1 per download (0.14 × 0.317 × ₹92.31) against a ₹122 price. A placeholder book records a small fraction of that, and the coordinator carries the understated figure into the cost model before G4's prices. |
| 7 | Medium | plan :51 (row 2), :218 (Risk 12) | Opens per link are unbounded and not recorded as a risk. For 15 minutes anyone holding the link can open it any number of times, and each open is a new `fresh` read from origin. Risk 12 prices a download, not a link. D2 (free, any number of times) covers the user's own downloads; it does not decide what others may do with one passed-on link. | A link posted publicly and opened 500 times in 15 minutes on a 140 MB book is 70 GB × $0.317 ≈ $22, about ₹2,050, against ₹122. |
| 8 | Medium | plan :56, :61, :62 (rows 7, 12, 13); p6-f08-08…:42 (AC4); p6-f08-05…:41 (AC3) | For a raced version, the fresh `freeChecks` result is stored "beside the caller's", but nothing defines how the record's `disclaimer` and `kinds` then read back through `version(id)`. 05 AC3 shows "a disclaimer page was added and why" from those fields. | A raced version (from F7 or F10) carries the merged page, but its record's `disclaimer` is still the caller's (null, or fewer kinds). The book page then says there is no page, or gives the wrong reason. No core flow races (Risk 18), so this appears only with F7 and F10. |
| 9 | Low | p6-f08-08…:42-43 (AC4, AC5) | Two gaps on the raced path. 08 never says what happens to a re-rendered file it put outside the lock when the next locked try answers `sealed` or a refusal; 07 AC3 removes the loser's file only for remakes. 08 also does not say the `originRef` check-before-put covers the re-render's put. | Every raced refusal or seal leaves an orphaned blob in `library/`. |
| 10 | Low | p6-f08-08…:42 (AC4) | `freeChecks` can answer `{passed: false, unavailable: true}` (f04 §Validator interface), and 08 defines no outcome for that on the raced content. | The implementer picks a refusal rule, or none, that the tests do not pin down. |
| 11 | Low | plan :165 | The row "f03 §4 f4 → 04 AC5" mis-maps the entry. f03 §4 f4 is about wiring `render`'s and `blob-store`'s adapters into the worker, which f03-16 (upstream of 04) already needs. 04 AC5 wires only the web route. | f03's wiring gap looks carried here when it is not. |
| 12 | Low | p6-f08-10…:40 (AC2); plan :57 (row 8) | 10 shows "the book's title", but `unavailableFiles()`'s shape has no title. | 10 needs a second read the interface does not name. |
| 13 | Low | plan :54 (row 5), :210 (Risk 4) | In the planned topology, `BLOB_LOCAL_SIGNING_KEY` breaks nothing. One Next.js process both signs (`GET /d/`) and verifies (the `/blob` route), the worker never signs, and hosted runs use Vercel Blob's own presigned GET. Risk 4's "harmless at 60 s" is true for restarts only. | Any local run with two web processes (two `next start` behind a proxy, or a cluster mode) answers 403 to every download, with no start-up warning. |
| 14 | Low | p6-f08-04…:39, p6-f08-06…:39 (AC1) | Both cards re-run `tests/f03-e2e` "unchanged". That suite includes f03-16 AC2's run on a real clock (at least 30 minutes) against DeepSeek with the owner's key. | Each of the two cards makes a slow, paid run, inside the local-first setting. |
