---
id: p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english
title: "Fix surviving finding: spoken-English titles and headings are refused (round 2 High 1); how-to running text and story pages unpinned (Medium 2, folded)"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/writer, ebook-app/test/writer.test.ts]
depends_on: []
repo: ebook-app
severity: High
parent: p6-f03-01-write-course-book.m2-gathered
depth: 1
source: review of p6-f03-01-write-course-book.m2-gathered round 2, 2027-01-02
created: 2027-01-02
claimed_by: s-Prashants-MacBook-Pro-b97dc851
claimed_at: 2027-01-02T02:46:12+0530
branch: card/p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english
review_round: 1
review_lines: 1
---

# p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english — fix surviving finding: title-groups-keep-subject-english

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p6-f03-01-write-course-book.m2-gathered`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

Round 2, finding 1 (High):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | src/modules/writer/checks.ts:109, 130-134 (the `Titles` doc comment says "No English is taught there"), 207-208 (`chapterGroups` title and section headings) | The round 1 Critical is fixed for running text, tips, Q&A and callouts. The same class of defect survives in titles and headings, on the book type AC22a itself names. In a Hindi spoken-English book, a heading or title names the English being taught. The prompt (`prompts/shared.ts:34`) asks for that English to go inside “ ” while the title itself stays unquoted. So "no English is taught there" is false for this kind of book. Devanagari letters are undercounted because vowel signs are left out. As a result, one heading that is mostly quoted English outweighs the other Hindi headings, and the whole headings group is refused. The re-ask asks for "all of it in the Devanagari script". That contradicts f12 AC15's last sentence and AC22a: English shown as the subject stays in English letters. AC22 does not count headings at all. So the card's residual-risk line, "a title, heading … is refused once (a long quoted menu path or song title)", understates what happens. | I ran the fake writer on `chapterAnswer('hi',0)`, with the fake returning the same answer every call. I used the section headings `“How are you?” का सही जवाब` (masked), `“Thank you” और “Welcome”` (3 of 4 words, so counted whole) and `“Excuse me” कब कहें` (masked). At head this takes 3 calls and then throws `the section headings is not in Hindi: write all of it in the Devanagari script`. On base `cb63c4d` it is accepted in 1 call. The same happens with the grammar headings `“I am” और “I was”` / `“He is” और “He was”` / `अभ्यास`, and with the chapter title `“What is your name?” पूछना`: 3 calls and a throw at head, 1 call on base. A real model either writes the subject English in Devanagari (`“थैंक यू” और “वेलकम”` in a spoken-English book, against AC15) or keeps it, and then the chapter fails. |

Round 2, finding 2 (Medium), folded into this card verbatim as a coordinator exception to rule 6 (2027-01-02), in place of a follow-up card:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | test/writer.test.ts:1477, :1507 vs checks.ts:223 (`howToGroups` running text), :354 (`storyGroups`) | The card claims that set-apart English stays masked in a story page and in running text. Two over-marking mutants of that claim survive every suite. | If the how-to `'running text'` is turned into `{ titles: [...] }`, writer 110/110 and writer-how-to 40/40 still pass. If the story pages are turned into `{ titles: [p.text] }`, writer 110/110 and writer-picture 43/43 still pass. A later change that wrongly marks either group would refuse a quoted English dialogue there (the round 1 Critical again), and no test would catch it. |


## Reproduction

```sh
# in the app worktree at the parent's head 4676941, keys empty (DEEPSEEK_API_KEY= AI_API_KEY= ...):
# the fake writer answers every call with chapterAnswer('hi', 0) whose section headings are
#   “How are you?” का सही जवाब / “Thank you” और “Welcome” / “Excuse me” कब कहें
# or the grammar headings “I am” और “I was” / “He is” और “He was” / अभ्यास,
# or whose chapter title is “What is your name?” पूछना; then writer.writePart(spec, {kind: 'chapter', chapter: 0})
```

Observed 2027-01-02 (the round 2 reviewer): 3 calls, then `WriterError` `the section headings is not in Hindi: write all of it in the Devanagari script` (the title likewise); on base `cb63c4d`, 1 call.

## Acceptance criteria

Decision, owner-delegated 2027-01-02 (the coordinator; recommended option, reversible, on the owner's gate list): f12 AC15 and AC22a win in titles too. In title groups, Devanagari vowel signs (matras) count as Devanagari letters; each text is judged on its own, so one heading cannot fail the group; a title text counts whole, quotes included, only when no Devanagari word lies outside its quotes (on the back cover a byline after a dash does not count).

- [ ] AC1 — Given the reproduction, then each of its three answers (the spoken-English headings, the grammar headings, the chapter title `“What is your name?” पूछना`) is accepted in 1 call.
- [ ] AC2 — The **class** is addressed: every title group of every book type (book, chapter, section, step, case and part titles, the back cover) follows the decision; a title or back cover that is nothing but quoted English (the back cover's `“…” — राम` testimonials included) is still refused; the round 1 High 2 tests are updated to match, a case with several quotes is still refused so the first-quote-only mutant stays killed, and where `“Excel Made Easy” “for Beginners” गाइड` is now accepted the Pre-flight says why.
- [ ] AC3 — A regression check fails without the fix: the AC1 and AC2 tests fail on `4676941`.
- [ ] AC4 — Finding 2: a test fails when the how-to `'running text'` is given as titles, and one when the story pages are.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/writer/checks.ts` | the defect |
| `ebook-app/src/modules/writer/index.ts` | the back cover's group |
| `ebook-app/test/writer.test.ts` | the tests to extend |
| `projects/ebook-generator/board/done/p6-f03-01-write-course-book.m2-gathered.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Matras in groups that are not titles (running text, extras, case parts, story pages): their counting is unchanged.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (code and tests) on 2027-01-02, 5 items fixed: the group-vote test only reached 3 of its 4 headings; new tests for a title of code only, the spaced-hyphen byline and the last-dash byline; the M2 test's text, which first passed as a title too.

<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [x] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants))
- [x] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome
- [x] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend
- [x] 4. Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card
- [x] 5. (cannot apply: no layout or render change) Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently
- [x] 6. (no text is set or rendered; the test Hindi is natural headings and sentences) Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample
- [x] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one
- [x] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope
- [x] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break
- [x] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves
- [x] 11. (no external source cited) A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED`
- [x] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a)
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
<!-- self-review: end -->

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english at `af135e5` (base `4676941`), 2027-01-02: OK, all checks passed. Review tier: light (effort medium): 95 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 23 file(s), 23 pass, 0 fail: `test/book-schema-2.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `test/writer-how-to.test.ts` pass, `test/writer-language.test.ts` pass, `test/writer-picture.test.ts` pass, `test/writer.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/writer.test.ts:157` AC1: "Read the किताबें" is refused as a book title: 30% Devanagari letters, 46% with the vowel signs a title counts (pass, f143b40); `test/writer.test.ts:1363` AC1 (m2, as f1 decides): a title or back cover of nothing but quoted English is refused, a byline after a dash included; a Hindi word outside the quotes keeps them set apart (pass, f143b40); `test/writer.test.ts:1382` AC1 (m2, as f1 decides): in a title, quoted English is left out while a Devanagari word stands outside the quotes; with none, the text counts whole (pass, f143b40); `test/writer.test.ts:1503` AC1 (m2 round 1 High 2, as f1 decides): every quote of a text is left out or counted together: two English quotes with nothing Hindi outside are refused as a title and as a back cover; with a Hindi word between them, accepted (pass, f143b40); `test/writer.test.ts:1553` AC1 (f1): headings and a chapter title that name the English taught, in “ ”, are accepted in 1 call (pass, f143b40) | yes |
  | AC2 | `test/writer.test.ts:1519` AC2 (f1): every title, heading and cover group of every book type is judged as titles: a title half Devanagari with its vowel signs is accepted there, and not in running text (pass, f143b40); `test/writer.test.ts:1564` AC2 (f1): titles are judged each on its own, and the group by how many pass: one English heading among Hindi ones is accepted, two of three are refused, two of four accepted; a title of code only does not count (pass, af135e5); `test/writer.test.ts:1574` AC2 (f1): a byline is what follows the last dash, a spaced hyphen too: testimonials signed " - राम" are refused as a back cover; Hindi between two dashes is no byline (pass, af135e5) | yes |
  | AC3 | `f143b40` (tests first) fails 7 tests against the parent's source `4676941`: `test/writer.test.ts:1363`, `:1382`, `:1424`, `:1503`, `:1519`, `:1553`, `:1564`; all pass at `af135e5`. (The row the script wrote matched the label `AC3 (m2) (f)`, the parent's AC3, not this card's.) | yes |
  | AC4 | `test/writer.test.ts:1581` AC4 (f1, round 2 Medium 2): how-to running text and a story page are not judged as titles: English around quoted Hindi speech is refused there (pass, f143b40) | yes |

  ```
  pre-review p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english: origin/card/p6-f03-01-write-course-book.m2-gathered...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-36/p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (f143b40) precedes the first commit that touches src/ (f0f5da9)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  WARN (m) the card changes code (src/ or factory/scripts/) and its Pre-flight lists no mutant: break your own code, then list each as '- Mutant: <file:line> <change>, killed by <test>' (factory/standards/review-lessons.md, Self-run mutants)
  TESTS (t) 23 test file(s) are this card's: test/book-schema-2.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-being-made.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts test/writer-how-to.test.ts test/writer-language.test.ts test/writer-picture.test.ts test/writer.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/book-schema-2.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/library-being-made.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-order-words.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) test/writer-how-to.test.ts
  PASS (t) test/writer-language.test.ts
  PASS (t) test/writer-picture.test.ts
  PASS (t) test/writer.test.ts
  REVIEW light (effort medium): 95 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english: all checks passed
  ```
<!-- pre-review.sh: end -->

- Chain card: starts from `chain.sh --tip` = `origin/card/p6-f03-01-write-course-book.m2-gathered` (`4676941`). `chain.sh --check-base` printed `ok: HEAD holds every closed card of chain 'p6-f03-01-write-course-book.m2-gathered'` (exit 0). Commits: `f143b40` tests first (7 fail against the parent's source `4676941`); `f0f5da9` src; `af135e5` self-review tests (the group vote, a title of code only, bylines, M2).
- Full suite: GitHub Actions run https://github.com/kindimelokids/ebook-app/actions/runs/53202078881 on `af135e5` (tsc, `npm test`, build): Success.
- Local, one file at a time: `test/writer.test.ts` 114/114, `writer-language` 23/23, `writer-case` 66/66, `writer-how-to` 40/40, `writer-picture` 43/43, `book-schema-2` 16/16. `npx tsc --noEmit` is clean.
- Decision applied (owner-delegated 2027-01-02): in title groups (`Titles`, `checks.ts`), Devanagari vowel signs count as letters (`VOWEL_SIGN`, `lettersOf`). Each title is judged alone, and the group passes when at least half of its titles that have letters pass (`languageProblem`). A title counts whole only when no Devanagari word stands outside its quotes (`counted`). On the back cover a byline after the last dash does not count (`withoutByline`, `bylines: true` at `index.ts:371`). Running text, the extras, case parts and story pages are unchanged from base `cb63c4d`. So are their vowel signs (Out of scope).
  - Reading of "one heading cannot fail the whole group": a majority of titles, not each title. If any failing title failed the group, one heading would again fail the whole group.
- AC1: `test/writer.test.ts:1553`. The reproduction's three answers are each accepted in 1 call: the spoken-English headings, the grammar headings, and the chapter title `“What is your name?” पूछना` (also as a book title). This test failed on `4676941`.
- AC2:
  - A title or back cover of nothing but quoted English is refused: `:1363` (`“Excel Made Easy for Beginners”` as book and chapter title, the three `“…” — राम` testimonials), `:1503` (`“Excel Made Easy” “for Beginners”`, the two-quote testimonials), `:1574` (a ` - राम` byline). Each title group of every book type is judged as titles: `:1519`. Titles vote, and a title of code only has no vote: `:1564`.
  - Round 1's High 2 tests are updated (`:1503`). The many-quote cases with nothing Hindi outside are still refused. `“Thank you” और “Welcome”` is accepted, and it kills the first-quote-only mutant, which now masks only the first quote (`“[^”]*”/u`).
  - Why `“Excel Made Easy” “for Beginners” गाइड` and `“Excel Made Easy for Beginners” गाइड` are now accepted (`:1363`, `:1382`, `:1503`): a Devanagari word stands outside their quotes, so the quotes are masked. These titles cannot be told apart from a title that teaches, like `“What is your name?” पूछना` or `“Thank you” और “Welcome”`. The Hindi prompt asks for that English inside “ ” (f12 AC15, AC22a), and the decision puts those ACs first in titles too.
  - For the same reason the quoted Excel paragraph with `यह किताब।` after it is accepted as a title and as a back cover (`:1363`). Before, under the parent's round 2 code, it was refused there; in running text it was already accepted (`:1487`).
  - The AC2 brand-name test (`:1424`): `Microsoft Excel की बुनियादी बातें` is now half Devanagari with its vowel signs (14 of 28), so it is accepted in 1 call. The other listed titles and the Tally headings are still asked again once.
  - `:157` is renamed, because titles now count vowel signs: "Read the किताबें" is 46% with them and is still refused.
  - (f) `:1466` uses `A Guide to प्रश्नपत्र`, which has no vowel signs, so the one-letter capital still decides it.
- AC3: `f143b40` fails 7 tests against `4676941`'s source: `:1363`, `:1382`, `:1424`, `:1503`, `:1519`, `:1553`, `:1564`.
- AC4 (round 2 Medium 2): `:1581`. English narration around quoted Hindi speech is refused as how-to running text and as a story page, where it is read as written. It passes when read as titles (same test). Both mutants are killed.
- Mutant: `src/modules/writer/checks.ts:121` vowel signs not counted in titles, killed by `test/writer.test.ts:1424`, `:1519` (2 fail)
- Mutant: `src/modules/writer/checks.ts:138` vowel signs counted in written text too, killed by `test/writer.test.ts:141`, `:1519` (2 fail)
- Mutant: `src/modules/writer/checks.ts:189` titles judged by the group's letters, killed by `test/writer.test.ts:1564` (1 fail)
- Mutant: `src/modules/writer/checks.ts:189` any failing title fails the group, killed by `test/writer.test.ts:1564` (1 fail)
- Mutant: `src/modules/writer/checks.ts:189` `>` to `>=`, killed by `test/writer.test.ts:803`, `:1564` (2 fail)
- Mutant: `src/modules/writer/checks.ts:188` titles with no letters kept in the vote, killed by `test/writer.test.ts:1564` (1 fail)
- Mutant: `src/modules/writer/checks.ts:104` the title whole-count rule off, killed by `test/writer.test.ts:1363`, `:1503` (2 fail)
- Mutant: `src/modules/writer/checks.ts:104` a title always counted whole, killed by `test/writer.test.ts:165`, `:251`, `:1363`, `:1382`, `:1503`, `:1511`, `:1553` (7 fail)
- Mutant: `src/modules/writer/checks.ts:103` bylines not left out, killed by `test/writer.test.ts:1363`, `:1503`, `:1574` (3 fail)
- Mutant: `src/modules/writer/checks.ts:103` bylines left out of every title, killed by `test/writer.test.ts:1382` (1 fail)
- Mutant: `src/modules/writer/checks.ts:36` the byline's `$` dropped (the first dash's text taken), killed by `test/writer.test.ts:1574` (1 fail)
- Mutant: `src/modules/writer/checks.ts:36` the spaced-hyphen byline dropped, killed by `test/writer.test.ts:1574` (1 fail)
- Mutant: `src/modules/writer/checks.ts:146` no function-name recount in titles, killed by `test/writer.test.ts:775`, `:782`, `:791` (3 fail)
- Mutant: `src/modules/writer/checks.ts:30` only the first quote masked, killed by `test/writer.test.ts:1503`, `:1553` (2 fail)
- Mutant: `src/modules/writer/index.ts:371` the back cover without `bylines`, killed by `test/writer.test.ts:1363`, `:1503` (2 fail, run before `:1574` was added)
- Mutant: `src/modules/writer/checks.ts:235` how-to running text given as titles (round 2 Medium 2), killed by `test/writer.test.ts:1581` (1 fail)
- Mutant: `src/modules/writer/checks.ts:367` story pages given as titles (round 2 Medium 2), killed by `test/writer.test.ts:1581` (1 fail)
- Mutant: `src/modules/writer/checks.ts:220`, `:221`, `:232`, `:233`, `:253`, `:291`, `:292`, `:293`, `:301`, `:302`, `:362`, `:363`: each title group in turn given as a plain list. Each is killed by `test/writer.test.ts:1519` (1 fail each; section headings also by `:1564`, the outline title also by `:1424`)
- Mutant: round 1's six exclusion mutants (a) to (f) are killed by `test/writer.test.ts:1443`, `:1447`, `:1453`, `:1457` (with `:1424`, `:1519`), `:1462`, `:1466`, one each.
- Round 1 fold (coordinator exception to rule 6, 2027-01-02, tests only): `8063b13`. Then origin/master (`bcc49a8`) was merged in as `3fb32dd`. writer 116/116; the other writer files and tsc pass as before.
- Mutant: `src/modules/writer/checks.ts:36` `[—–]` to `[—]` in the byline (round 1 Medium 1), killed by `test/writer.test.ts:1581` (1 fail)
- Mutant: `src/modules/writer/checks.ts:36` `\s-` to `-` in the byline (round 1 Low 2), killed by `test/writer.test.ts:1585` (1 fail)
- Residual risk: a Hindi title that is English beside one Devanagari word (`“Excel Made Easy for Beginners” गाइड`) is accepted, and so is a title group in which half the titles are English. This is the cost the decision accepts so that a title can name the English a book teaches. Running text and the extras are as on base.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS (fresh `reviewer-code`, 2027-01-02). Coordinator exception to rule 6 (2027-01-02): Medium 1 and Low 2 folded in as tests only; the reviewer's two coordinator notes go to the follow-up `p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english.m1-vote-and-phrase-headings`.

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | src/modules/writer/checks.ts:36 (`withoutByline`, the `–` en dash in `[—–]`) vs test/writer.test.ts:1363, :1503, :1574 | Part of the new byline rule has no test. A mutant that drops the en dash from the byline pattern (`[—–]` to `[—]`) passes writer.test.ts 114/114. The tests only cover an em dash `—` and a spaced hyphen ` - `. | A back cover of three English testimonials signed with an en dash, `“This book changed the way I work…” – राम`, is refused at head. Under the mutant it is accepted and an English back cover ships, and no test fails. |
| 2 | Low | checks.ts:36 (the byline is applied to text that is not a byline) | On the back cover, Hindi after the last dash is always treated as a byline, even when it is a description. A paragraph like that is then counted whole. A second mutant also survives: `\s-` to `-`, so an unspaced hyphen starts a byline. | `“Good morning” — सुप्रभात` ×3, or `“Excel Made Easy” — गाइड` ×3, is refused as a back cover but accepted as a title. Realistic back covers pass: longer Hindi after the dash, or dash paragraphs in the minority. |

Notes:
- The round 2 High is fixed: the reproduction's answers and many untested spoken-English heading forms are accepted in 1 call.
- For the coordinator: a section-headings group made only of quoted English phrases (`“Good morning” / “Good afternoon” / “Good night”`) is still refused, as on base and as AC2 requires; in a spoken-English book that chapter is asked 3 times and throws.
- The group vote matches the decision text but lets through more than one English heading in groups of 4 or more (3 of 6 English accepted, against f12 AC14; base refused it).
- Bylines on the back cover only, and vowel signs in title groups only, are reasonable; English titles without quotes are still refused.
- English titles with one Hindi word and quotes are accepted, as on base; the decision accepts this.
- M2 (AC4) is killed by :1581. Own mutants: 7 killed, 2 equivalent, 3 survived (findings 1-2 and a pre-existing fallback).
- writer 114/114, writer-language 23/23, writer-case 66/66, writer-how-to 40/40, writer-picture 43/43, book-schema-2 16/16; tsc clean; head tests fail 9 against 4676941.
- chain.sh --check-base and --may-merge exit 0.
````

- Closure: Passed (round 1 `VERDICT: PASS`, one Medium, one Low), 2027-01-02. Medium 1 and Low 2 were folded on the card as tests only (`8063b13`), a coordinator exception to rule 6. The reviewer's two coordinator notes were filed as `todo/p6-f03-01-write-course-book.m2-gathered.f1-title-groups-keep-subject-english.m1-vote-and-phrase-headings.md`. This is the chain's last card: `--may-merge` exit 0, and `merge-base --is-ancestor` against `--tip` (`origin/card/p6-f03-01-write-course-book.m2-gathered`) succeeded. It merged the chain (rule 3) with `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`, `--ci`) as `1360e01` on the app's master; attempt 1 of 4, one lost race, re-merged. The branch head is `3fb32dd`, with origin/master `bcc49a8` merged in (head CI https://github.com/kindimelokids/ebook-app/actions/runs/53205768917, Success). Merge commit CI https://github.com/kindimelokids/ebook-app/actions/runs/53208552592, Success. coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53208552592.

## Handoff log

- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: created by split.sh from p6-f03-01-write-course-book.m2-gathered round 2 (depth 1).
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: pre-review at `af135e5`: OK, all checks passed; the card's tests 23 pass, 0 fail; review tier light (effort medium).
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: built test-first from the chain's tip `4676941`; head `af135e5`, CI Success (run 53202078881); `chain.sh --check-base` exit 0. Released to review/. The review tier is light (effort medium), per pre-review.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: released to review/ (round 1). 
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: merged the chain as `1360e01` (merge commit CI run https://github.com/kindimelokids/ebook-app/actions/runs/53208552592, Success). Parent `card/p6-f03-01-write-course-book.m2-gathered` (`4676941`) is in master.
- 2027-01-02 s-Prashants-MacBook-Pro-b97dc851: released to done/. round 1 PASS; M1 L2 folded; chain merged
