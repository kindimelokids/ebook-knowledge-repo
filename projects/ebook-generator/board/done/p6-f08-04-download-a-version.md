---
id: p6-f08-04-download-a-version
title: "Download a version's screen PDF through a 15-minute link; an expired link, another user and a visitor are refused"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/app/api/library, ebook-app/src/app/d, ebook-app/src/app/blob, ebook-app/src/app/link-refused, ebook-app/src/app/composition.ts, ebook-app/src/modules/library, ebook-app/src/modules/blob-store, ebook-app/src/modules/languages/catalogue/f08, ebook-app/src/modules/ui-kit, ebook-app/test/library-link.test.ts, ebook-app/tests/PENDING]
depends_on: [p6-f08-01-download-link-tests, p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts, p6-languages-catalogue-per-feature]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2027-01-02T00:38:10+0530
branch: card/p6-f08-04-download-a-version
created: 2026-12-29
review_round: 1
review_lines: 1
---

# p6-f08-04-download-a-version — Download a version's screen PDF through a 15-minute link; refused or expired otherwise

## INDEX
1. [Goal](#goal)
2. [Why these dependencies](#why-these-dependencies)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## Goal

The owner of a version gets from `POST /api/library/download` a link that serves its stored screen PDF for 15 minutes from issue: `GET /d/<token>` checks the link in the database and redirects to a 60-second `fresh` storage address (ADR 0006 Decision 3). It adds `library.download`, `library.open`, the table `library_links`, `blob-store.signedUrl` with the local adapter's route, and A13 (plan §Library interface rows 1-5). A surface split, verified by its tests: the book page's button is `p6-f08-05`'s.

## Why these dependencies

`p6-f08-01` is its test-first card. `p6-f05-07` no longer comes first (README §Edge list, ADR 0013): it ended B's type cards on `languages`, which now hold `catalogue/f05`, this card `catalogue/f08`. `p6-f03-15-library-being-made` is the card before this one on `src/app`, `library`, `ui-kit`, `orders` and `languages`; `p6-f03-02` is the last on `blob-store` (done) (`p5-reorder-milestones-b-to-e` round 2: B before C before D before E).

Re-moduled 2026-12-30 by `p5-a22-remodule-screens` (ADR 0011, ADR 0013): `src/app` is now `src/app/api/library`, `src/app/d`, `src/app/blob`, `src/app/link-refused`, `src/app/composition.ts`; `languages` is now `catalogue/f08`. Where a sentence above says `src/app` or `languages`, read these entries. The entry behind each edge it keeps, as it now stands: `p6-f08-01-download-link-tests` (done); `p6-f03-15-library-being-made` (`library`, `ui-kit`); `p6-languages-catalogue-per-feature` (it moves the words into the catalogue folders named here, ADR 0011 Follow-ups).

## Acceptance criteria

- [ ] AC1 — Given `p6-f08-01`'s suite, then each test passes; the tests `p6-f03-02` and `p6-f03-15` wrote pass unchanged; the commands and results are in this card's handoff log.
- [ ] AC2 — Given a signed-in owner, when they ask for a version's screen PDF, then `library.download({userId}, versionId, 'screen')` answers as plan §Library interface row 1 with a `library_links` row (row 3, made by `library`'s own migration, rule 2), and `GET /d/<token>` redirects to `blob-store.signedUrl('library', key, 60, {fresh: true})`; nothing is charged, counted or limited (feature-08 AC7-AC9, D2).
- [ ] AC3 — Given a link opened at 900 s or later, then A13's expired page (`/link-refused?reason=expired`, `#s-recov`: download again from My Library) and no file; an unknown token, A13 `#s-fatal`; a storage address given before 900 s completes (AC10, D6; known-issues-f08 l1).
- [ ] AC4 — Given user B, then A's version answers `404 {error: 'not-found'}`, as a version that does not exist; a visitor's request answers `401 {error: 'sign-in'}`; `{admin: adminId}` gets a link for any version with no owner check, for `p6-f08-09` (AC11-AC13).
- [ ] AC5 — Given `blob-store`'s local adapter, then `signedUrl` and `src/app/blob/[...path]/route.ts` follow row 5, wired by the same setting that picks the adapter (known-issues-f03 §4 finding 4); `BLOB_LOCAL_SIGNING_KEY` is optional, so local runs and the test runner start as before (known-issues-f09 §5 finding 13); A13's words come from `languages` in English and Hindi, and its phone view has no sideways scroll at 360 px, as `p6-f02-01` AC5.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries, §Determinism over cleverness | rules the code is reviewed against |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface (rows 1-5), §Risks rows 3, 4, 7, 10, 20 | the shapes; the choices |
| `projects/ebook-generator/specs/features/feature-08-library.md` §Acceptance criteria (AC7-AC13), §Open questions (D2, D6) | the behaviour |
| `projects/ebook-generator/adr/0006-data-and-storage.md` §Decision (2, 3, 5) | never-overwritten keys; the link and the 60 s address; the boundary |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `blob-store`, `app`), §Rules every module keeps (1-4, 9) | interfaces and rules |
| `projects/ebook-generator/board/done/p6-f08-01-download-link-tests.md` §Acceptance criteria | the suite to pass |
| `projects/ebook-generator/design/app/direction-2/a13-link-or-access-refused.html` (`#s-recov`, `#s-fatal`, `#s-phone`) | A13 |
| `projects/ebook-generator/design/app/direction-2/tokens.md` | the only values a screen uses |
| `projects/ebook-generator/specs/features/known-issues-f08.md` whole | by the rule (its header names `library`); l1 is AC3; §4 (p5-06-plan-f08-library round 1, findings 1-14, this plan's review) added 2026-12-29 by the coordinator's loading edit |
| `projects/ebook-generator/specs/features/known-issues-f03.md` §p5-02-plan-f03-generation round 1, findings 4-9; §p5-02-plan-f03-generation round 2, findings 3-7; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 1, findings 2, 4-6; §p5-02-plan-f03-generation.f2-fence-decides-outcome round 2, findings 1-5 | by the rule (tagged `library`, `blob-store`, `app`); §4 finding 4 is AC5 |
| `projects/ebook-generator/specs/features/known-issues-f02.md` §p5-01-plan-f02-order round 1, findings 4-7 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f04.md` §p5-03-plan-f04-validator round 1, findings 4-13; §p5-03-plan-f04-validator round 2, findings 3-6; §p5-03-plan-f04-validator.f1-suite-walk-upstream-only round 1, findings 1-2; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 1, findings 4-5; §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 2, findings 1-5 | by the rule; each entry is accounted in the plan, none is this card's criterion; §6-§8 (tagged `validator`, `languages`) added 2026-12-29 by the coordinator (p5-06 round 1 finding 1) |
| `projects/ebook-generator/specs/features/known-issues-f01.md` §p5-07-plan-f01-accounts round 1, findings 4-6; §p5-07-plan-f01-accounts round 2, findings 3-6; §p5-07-plan-f01-accounts.f2-link-reason-after-24h round 1, findings 1-6 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f05.md` §p5-04-plan-f05-book-types round 2, findings 2-5 | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f09.md` §p5-05-plan-f09-payments round 2, findings 11-15 | by the rule (tagged `app`, `languages`); §5 finding 13 is AC5 |
| `projects/ebook-generator/specs/features/known-issues-f12.md` whole | by the rule; each entry is accounted in the plan, none is this card's criterion |
| `projects/ebook-generator/specs/features/known-issues-f11.md` §p5-09-plan-f11-admin round 1, findings 1-7 | by the rule; each entry is accounted in the plan, none is this card's criterion |

Known-issues lists by the rule for `library`, `blob-store`, `app`, `languages`, `ui-kit` (re-run 2026-12-29): the 9 above; no other list or section names them (re-checked 2026-12-29 after p5-06 round 1 finding 1). `specs/known-issues-spec.md` is read at planning cards, not build cards; `architecture/known-issues-architecture.md` §5 and §7 are tagged none.

## Out of scope

- The book page and its button → `p6-f08-05`. A missing file → `p6-f08-07`. The admin's route → `p6-f08-09`.
- Print files and EPUB → feature 08's later slice. Deleting a book and G12's edge window → later; `p4-07` (plan Risk 20).

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2027-01-02, 3 items fixed: `library` wrote `Date.now`/`new Date(`,
      which p6-f03-02's "AC3: library reads no clock" refuses (the clock is now injected by `configure({clock})` from the app's wiring, and
      the database converts the times, as `list` does); the A13 branches were components the conditionals scan cannot follow (now helper
      functions, listed in `src/app/link-refused/conditionals.known.ts`); a surviving mutant (M17, `exp`'s edge) got a test.

Full suite: CI run 299 on `698b41d` (this head), Success: https://github.com/kindimelokids/ebook-app/actions/runs/53188035728 (tsc, `npm test`
with `tests/f08-download` no longer skipped, the build). `pending-rule.sh` exit 0.

<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->
Self-review (`factory/standards/review-lessons.md`): tick each class once checked, or say on its line why it cannot apply.
- [x] 1. A change to the code leaves its tests green (a mutant survives): For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants))
- [x] 2. A test does not assert what its name says: Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome (the in-app test's name over-claimed "routes bundled apart": under `next dev` the routes share one module, so it now says what it checks; the two-copies claim is the unit test at `test/library-link.test.ts:165`)
- [x] 3. A shape, name or URL clashes with the module map, surface map or a later card: Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend (surface rows `POST /api/library/download`, `GET /d/<token>`, `/link-refused` (a visitor `302 /sign-in?returnTo=`), `GET /blob/...`, table `library_links`; p6-f08-05 calls the route and opens `link`, p6-f08-09 calls `download({admin})`, p6-f08-07 adds `{remaking}` and `render` to `configure`: no strict-equality test pins `configure`'s options or `open`'s answer beyond row 2)
- [x] 4. Figures measured on a stale base, not on today's master: Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card (no figure stated; base `02f2bff`)
- [x] 5. Layout checked by the text present, not by the page under real Typst: Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently (cannot apply: no layout or render)
- [x] 6. Hindi or other non-Latin text set wrong: No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample (A13's Hindi read at 360 px in Chrome; no letter-spacing rule added)
- [x] 7. Count everything the card names: List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one
- [x] 8. Two texts disagree after the change: Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope (the map and surface rows this changes are listed for the coordinator in the handoff log)
- [x] 9. A fix covers one path and the class stays (half-fixed, or a fix that breaks something): After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break
- [x] 10. An AC is ticked but not met: For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves
- [x] 11. A claim the cited source does not support: Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED` (cannot apply: no external claim)
- [x] 12. A file outside the card's declared modules is changed: Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a) (pre-review (a) PASS, after `modules:` gained the new test file and `tests/PENDING`: handoff log)
  Mutants, one line each: `- Mutant: <file:line> <change>, killed by <test file:line>`.
- Mutant: src/modules/library/links.ts:91 `>= WINDOW_MS` → `>`, killed by tests/f08-download/link.test.ts:72 (2 fail)
- Mutant: src/modules/library/links.ts:61 owner check `b.user_id = $3` → `true`, killed by tests/f08-download/who.test.ts:19, :52
- Mutant: src/modules/library/links.ts:62 `who.kind === 'user' ? who.id : null` → `who.id` (the admin owner-checked), killed by tests/f08-download/who.test.ts:63
- Mutant: src/app/api/library/download/route.ts:19 the requester from the body's `userId` when given, killed by test/library-link.test.ts:221
- Mutant: src/modules/library/links.ts:26 a requester with extra keys accepted, killed by test/library-link.test.ts:235
- Mutant: src/modules/library/links.ts:54 the format check dropped, killed by test/library-link.test.ts:208
- Mutant: src/modules/library/links.ts:70 `hashOf(token)` → `token` (stored plain), killed by tests/f08-download/link.test.ts:31 (7 fail)
- Mutant: src/modules/library/links.ts:92 the gone-file check dropped, killed by test/library-link.test.ts:255
- Mutant: src/modules/library/links.ts:93 `{ fresh: true }` dropped, killed by test/library-link.test.ts:190
- Mutant: src/modules/library/links.ts:15 `ADDRESS_SECONDS` 60 → 61, killed by tests/f08-download/address.test.ts:21
- Mutant: src/modules/blob-store/adapters/local-folder.ts:85 the `exp` check dropped, killed by tests/f08-download/address.test.ts:43, :90
- Mutant: src/modules/blob-store/adapters/local-folder.ts:85 `now() >= exp` → `>`, killed by test/library-link.test.ts:114 (added for it: it survived the first run)
- Mutant: src/modules/blob-store/adapters/local-folder.ts:84 the `sig` check dropped, killed by tests/f08-download/address.test.ts:56
- Mutant: src/modules/blob-store/adapters/local-folder.ts:46 HMAC over `<key>:<exp>` without the prefix, killed by tests/f08-download/address.test.ts:56 and test/library-link.test.ts:97
- Mutant: src/modules/blob-store/adapters/local-folder.ts:29 a random key per module copy, not on `globalThis`, killed by test/library-link.test.ts:165
- Mutant: src/modules/blob-store/adapters/local-folder.ts:45 `BLOB_LOCAL_SIGNING_KEY` ignored, killed by test/library-link.test.ts:97, :165
- Mutant: src/app/d/[token]/route.ts:12 every refusal → `reason=expired`, killed by tests/f08-download/link.test.ts:121
- Mutant: src/app/d/[token]/route.ts:13 `referrer-policy` dropped, killed by test/library-link.test.ts:284
- Mutant: src/app/blob/[...path]/route.ts:12 the local-mode check dropped, killed by test/library-link.test.ts:299
- Mutant: src/app/link-refused/link-refused-screen.tsx:61 `===` → `!==`, killed by test/library-link.test.ts:331, :340 (4 fail)
- Mutant: src/app/link-refused/page.tsx:21 the visitor's redirect dropped, killed by test/library-link.test.ts:426
- Mutant (round 1 M2): src/modules/library/links.ts:43 `if (!clock) throw …` → `if (!clock) return 0;`, survived round 1; killed at `acf9e7f` by test/library-link.test.ts:284 "AC2 (round 1 M2): with no clock configured…"
- Mutant (round 1 L5): src/app/blob/[...path]/route.ts:25 `'private, no-store'` → `'private'`, survived round 1; killed at `acf9e7f` by test/library-link.test.ts:307
- Round 1 L6: the malformed-token test (test/library-link.test.ts:267) now claims only that such a token is refused, not that the database is unread.
<!-- self-review: end -->

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f08-04-download-a-version at `698b41d` (base `cb63c4d`), 2027-01-02: OK, all checks passed. Review tier: full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/blob-store/adapters/local-folder.ts.
  The card's tests (`pre-review.sh --tests`): 49 file(s), 49 pass, 0 fail: `test/accounts.test.ts` pass, `test/agents-md-untouched.test.ts` pass, `test/blob-store.test.ts` pass, `test/conditionals.test.ts` pass, `test/content-policy-disclaimer.test.ts` pass, `test/content-policy-refused-topics.test.ts` pass, `test/content-policy.test.ts` pass, `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/images-picture.test.ts` pass, `test/images-settings.test.ts` pass, `test/images.test.ts` pass, `test/instrumentation.test.ts` pass, `test/languages-catalogue.test.ts` pass, `test/languages.test.ts` pass, `test/layout-case.test.ts` pass, `test/layout-how-to.test.ts` pass, `test/layout.test.ts` pass, `test/library-being-made.test.ts` pass, `test/library-download-local.test.ts` pass, `test/library-link.test.ts` pass, `test/library.test.ts` pass, `test/order-form-app.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-form.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-order-words.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/render-case.test.ts` pass, `test/render-how-to.test.ts` pass, `test/render.test.ts` pass, `test/rendered-words.test.ts` pass, `test/server-helper.test.ts` pass, `test/start-up-database-app.test.ts` pass, `test/start-up-database.test.ts` pass, `test/startup-refusal.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/ui-kit.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass, `test/writer-case.test.ts` pass, `tests/f08-download/address.test.ts` pass, `tests/f08-download/invariants.test.ts` pass, `tests/f08-download/link.test.ts` pass, `tests/f08-download/who.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | p6-f08-01's suite unchanged, run by hand with tests/PENDING's header command: `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f08-download/**/*.test.ts'`: 24 tests, 24 pass, 0 fail (`link` 9, `who` 5, `address` 5, `invariants` 5); its line left `tests/PENDING` (`23f97ad`), so `npm test` runs it (CI run 299). p6-f03-02's and p6-f03-15's tests unchanged and green: `test/library.test.ts` 44/44, `test/blob-store.test.ts` 10/10, `test/library-download-local.test.ts` 14/14, `test/library-being-made.test.ts` 25/25 (no assertion there updated: the local route stays, see the handoff log) | yes |
  | AC2 | `test/library-link.test.ts:190` AC2: open asks blob-store for a 60-second fresh address of the version's screen file under library/ (pass, bda839a); `test/library-link.test.ts:208` AC2: a format other than screen is refused as {refused: format} and 400 {error: format}, writing nothing (pass, bda839a); `test/library-link.test.ts:284` AC2: the link and its redirect are not cached and send no referrer, so the token does not leave in a header (pass, bda839a); `test/library-link.test.ts:399` AC2, AC5: in the app as npm run dev runs it, with no key setting, the owner's link leads through /d to the stored bytes; a visitor is asked to sign in (pass, 698b41d) | yes |
  | AC3 | `test/library-link.test.ts:255` AC3: a link whose version or file row is gone opens as refused (A13 #s-fatal), serving nothing (pass, bda839a); `test/library-link.test.ts:267` AC3: the link is expired from exactly 900 s after issue, by library's clock; a token that is not 43 base64url characters is refused unread (pass, bda839a); `test/library-link.test.ts:331` AC3, AC5 (${lang}): reason=expired is A13 #s-recov, download again from My Library, in the catalogue's words (pass, bda839a); `test/library-link.test.ts:340` AC3, AC5 (${lang}): reason=invalid, or any other or none, is A13 #s-fatal, in the catalogue's words (pass, bda839a); `test/library-link.test.ts:426` AC3: a visitor opening /link-refused is sent to sign in, returning to the page after (pass, bda839a) | yes |
  | AC4 | `test/library-link.test.ts:221` AC4: the route asks as the session's user only: a body naming another user or an admin gets no link to A's version (pass, bda839a); `test/library-link.test.ts:235` AC4: library.download refuses a requester that is neither {userId} nor {admin}, and writes nothing (pass, bda839a); `test/library-link.test.ts:243` AC4: user B's own link to B's version never opens A's file; each link leads to its own version's file only (pass, bda839a) | yes |
  | AC5 | `test/library-link.test.ts:97` AC5: signedUrl signs "<prefix>/<key>:<exp>" with BLOB_LOCAL_SIGNING_KEY, as wired by the setting that picks the local adapter (pass, bda839a); `test/library-link.test.ts:108` AC5: signedUrl refuses a ttl that is not a whole number of seconds above 0, and a name that is not plain (pass, bda839a); `test/library-link.test.ts:114` AC5: readSigned serves the bytes for the address signed; a changed sig, key, prefix or exp, a passed exp or a bad name is refused (pass, bda839a); `test/library-link.test.ts:158` AC5 (plan Risk 4): with no key setting a random key is made once per process: two processes sign apart, and neither with an empty key (pass, bda839a); `test/library-link.test.ts:165` AC5: with no key setting, every copy of the adapter in one process signs with the same key, so a route bundled apart accepts it (pass, bda839a); `test/library-link.test.ts:175` AC5: an adapter with no signed addresses answers signedUrl with an error naming it, not an address (pass, bda839a); `test/library-link.test.ts:299` AC5: the storage route is the local adapter's: in any other mode it answers 404 and serves nothing (pass, bda839a); `test/library-link.test.ts:315` AC5: a signed address whose file is gone answers 404, not the file and not 403 (pass, bda839a); `test/library-link.test.ts:331` AC3, AC5 (${lang}): reason=expired is A13 #s-recov, download again from My Library, in the catalogue's words (pass, bda839a); `test/library-link.test.ts:340` AC3, AC5 (${lang}): reason=invalid, or any other or none, is A13 #s-fatal, in the catalogue's words (pass, bda839a); `test/library-link.test.ts:352` AC5: the Hindi words of A13 are all Devanagari and differ from the English (pass, bda839a); `test/library-link.test.ts:399` AC2, AC5: in the app as npm run dev runs it, with no key setting, the owner's link leads through /d to the stored bytes; a visitor is asked to sign in (pass, 698b41d); `test/library-link.test.ts:446` AC5 (${lang}, ${reason}): at 360 px A13 has no sideways scroll, in the page's language, its title the catalogue's (pass, bda839a) | yes |

  ```
  pre-review p6-f08-04-download-a-version: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-30/p6-f08-04-download-a-version
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) the failing tests came from p6-f08-01-download-link-tests, a done test-writer card this card depends on
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  WARN (m) the card changes code (src/ or factory/scripts/) and its Pre-flight lists no mutant: break your own code, then list each as '- Mutant: <file:line> <change>, killed by <test>' (factory/standards/review-lessons.md, Self-run mutants)
  TESTS (t) 49 test file(s) are this card's: test/accounts.test.ts test/agents-md-untouched.test.ts test/blob-store.test.ts test/conditionals.test.ts test/content-policy-disclaimer.test.ts test/content-policy-refused-topics.test.ts test/content-policy.test.ts test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/images-picture.test.ts test/images-settings.test.ts test/images.test.ts test/instrumentation.test.ts test/languages-catalogue.test.ts test/languages.test.ts test/layout-case.test.ts test/layout-how-to.test.ts test/layout.test.ts test/library-being-made.test.ts test/library-download-local.test.ts test/library-link.test.ts test/library.test.ts test/order-form-app.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-form.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-order-words.test.ts test/orders-topic-refusal.test.ts test/render-case.test.ts test/render-how-to.test.ts test/render.test.ts test/rendered-words.test.ts test/server-helper.test.ts test/start-up-database-app.test.ts test/start-up-database.test.ts test/startup-refusal.test.ts test/tsx-modules.test.ts test/ui-kit.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts test/writer-case.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f02-pay/billing-events.test.ts tests/f02-pay/billing-invariants.test.ts tests/f02-pay/billing-pay.test.ts tests/f02-pay/jobs.test.ts tests/f02-pay/orders-pay.test.ts tests/f02-pay/worker-kill.test.ts tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f09-refund/alerts.test.ts tests/f09-refund/answers.test.ts tests/f09-refund/capture-nudge-past-mark.test.ts tests/f09-refund/capture-nudge.test.ts tests/f09-refund/close-race.test.ts tests/f09-refund/decide.test.ts tests/f09-refund/invariants.test.ts tests/f09-refund/issue.test.ts tests/f09-refund/owner.test.ts tests/f09-refund/startup.test.ts tests/f09-refund/sweep-and-stop.test.ts
  PASS (t) test/accounts.test.ts
  PASS (t) test/agents-md-untouched.test.ts
  PASS (t) test/blob-store.test.ts
  PASS (t) test/conditionals.test.ts
  PASS (t) test/content-policy-disclaimer.test.ts
  PASS (t) test/content-policy-refused-topics.test.ts
  PASS (t) test/content-policy.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/images-picture.test.ts
  PASS (t) test/images-settings.test.ts
  PASS (t) test/images.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/languages-catalogue.test.ts
  PASS (t) test/languages.test.ts
  PASS (t) test/layout-case.test.ts
  PASS (t) test/layout-how-to.test.ts
  PASS (t) test/layout.test.ts
  PASS (t) test/library-being-made.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/library-link.test.ts
  PASS (t) test/library.test.ts
  PASS (t) test/order-form-app.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-form.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-order-words.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/render-case.test.ts
  PASS (t) test/render-how-to.test.ts
  PASS (t) test/render.test.ts
  PASS (t) test/rendered-words.test.ts
  PASS (t) test/server-helper.test.ts
  PASS (t) test/start-up-database-app.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/startup-refusal.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/ui-kit.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  PASS (t) test/writer-case.test.ts
  PASS (t) tests/f08-download/address.test.ts
  PASS (t) tests/f08-download/invariants.test.ts
  PASS (t) tests/f08-download/link.test.ts
  PASS (t) tests/f08-download/who.test.ts
  REVIEW full (effort xhigh): a module that holds money or deletion, always reviewed in full: src/modules/blob-store/adapters/local-folder.ts
  OK pre-review p6-f08-04-download-a-version: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at xhigh (round 1 L8: pre-review's tier, full at xhigh). Author: `implementer`, Opus 5.5 at xhigh (plan Risk 10: who may download is a security rule).
- Round 1: PASS, 2027-01-02 (fresh `reviewer-code`, Opus 5.5 at xhigh). 4 Medium, 4 Low. Folded test-first on this card as a coordinator exception to rule 6 (2027-01-02): M2, L5, L6 (ebook-app `acf9e7f`), M3 (module-map.md's `library` and `blob-store` rows), L8 (the reviewer line above). Follow-up cards: M1 with L7 → `p6-f08-04-download-a-version.m1-retire-direct-route`; M4 → `p6-f08-04-download-a-version.m2-link-retention`.

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | `src/app/library/library-screen.tsx:90`, `src/modules/orders/order-screen.tsx:19`, `src/app/library/versions/[versionId]/screen.pdf/route.ts:21` | The milestone-A direct route is not retired, and no planned card retires it. Four documents say this card removes it: the map's `screenPdf` note, the surface row, p6-f08-12's Out of scope and the route's own comment. But this card's `modules:` do not include `src/app/library` or `orders`, so it could not. f08-05 only adds the book page's button. f08-06 AC2 only links each book to its page, and its AC1 ("p6-f03-15's tests pass unchanged") pins the old link at `test/library-being-made.test.ts:289` and `:390`. | After merge, in local mode, My Library's "Download" and the order page's PDF link serve the file from a URL with no 15-minute limit and no `library_links` row (feature-08 AC9). The new link has no screen that uses it until f08-05. Outside local mode both links answer 404. The route checks the owner, so no file leaks to another user. |
| 2 | Medium | `src/modules/library/links.ts:43` | No test checks that `library` refuses when no clock was given. My mutant `if (!clock) return 0;` survived `library-link`, `f08-download/link` and `library.test.ts`. | With that change, links are issued at 1970 and `open` computes 0 − 0 < 900 s, so links never expire and every test stays green. Today every route calls `libraryStore()`, so this path is not reached. A later caller (the f08-07 worker, the f08-09 admin route) relies on the throw. |
| 3 | Medium | `module-map.md` rows `library` and `blob-store` vs `links.ts:38`, `blob-store/index.ts:77`, `adapters/local-folder.ts:43` | New public interfaces with no map edit (rule 7): `library.configure({clock})` (the map says "built with {clock, render}"), `blob-store.readSigned`, and `localFolder(folder, {signingKey, now})`. The author listed them for the coordinator; no edit exists yet. | No failure scenario identified beyond this: f08-07, which extends `configure`, and a future hosted-store adapter would read a map that does not describe them. |
| 4 | Medium | `src/modules/library/links.ts:67`, `migrations/005-links.sql:4` | `library_links` has no retention rule. Expired rows stay until their version is deleted, and AC8/D2 allow any number of requests. | A signed-in script posting once a second adds about 86,400 permanent rows a day. Nothing in the plan, the map or account-deletion removes expired rows. |
| 5 | Low | `src/app/blob/[...path]/route.ts:25`; `test/library-link.test.ts:295` | No test checks `no-store` on the served file; the test only matches `/private/`. My mutant that drops it survived. | Without `no-store`, a browser may keep the PDF after its 60-second address expires, and no test fails. |
| 6 | Low | `test/library-link.test.ts:267` | The test name says a malformed token is "refused unread", but nothing checks that the database is not read. My mutant that drops the 43-character check survived (class 2). | The answer is the same `{refused}` either way; only the test name claims more than it checks. |
| 7 | Low | `catalogue/f08/en.ts:10-11` | The `#s-fatal` page says "This is not a download link we gave… check that you copied all of it". It is also shown for a link we did give whose version or file row is gone (plan row 2). | Today nothing deletes those rows, so the case cannot happen. Once deleteBook lands, the page will wrongly tell the user they copied the link badly. |
| 8 | Low | card `## Review`, line 207 | The Reviewer agent line says `Opus 5.5 at high`, but `pre-review.sh` says `REVIEW full (effort xhigh)`. | The effort on record does not match the required tier; whoever records this verdict should put the effort actually used. |

Notes:
- Full tier at xhigh; tests first (bda839a); not a chain card; pending-rule exits 0; tsc clean; f08-01 suite 24/24; library-link 28/28; the other 44 files pass.
- Access and security: no way to reach another user's file; HMAC-SHA256 with timingSafeEqual; replay by design; path traversal refused; no-store and no-referrer present; restart and built-app runs checked.
- The clock rule holds; with no configure the code throws, but no test pins it (finding 2).
- Interface fits f08-05, f08-06 and f08-07; expiresAt ISO 8601 UTC with milliseconds.
- The old route needs a Medium follow-up in milestone B after f08-06 (finding 1).
- Migration 005 is forward-only and safe on existing data.
- Mutants: 12 run, 8 killed, 3 survived (findings 2, 5, 6), 1 equivalent.
````

Closure: Passed. Round 1 PASS (4 Medium, 4 Low); M2, M3, L5, L6, L8 folded (ebook-app `acf9e7f`, module-map.md), M1 with L7 and M4 filed as `p6-f08-04-download-a-version.m1-retire-direct-route` and `.m2-link-retention`. Merged at ebook-app master `ede3326` (merge-card.sh, `--suite` test/library-link.test.ts 29/29; branch head `15a00bd` CI https://github.com/kindimelokids/ebook-app/actions/runs/53195706604; merge commit CI https://github.com/kindimelokids/ebook-app/actions/runs/53197784197). coordinator 2027-01-02: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/53197784197.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: written by `p5-06-plan-f08-library` (plan `plans/feature-08-library.md`). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-b497c1a2: coordinator-delegated loading edit after `p5-06-plan-f08-library` round 1 (PASS): Files to load now names known-issues-f08 §4 (p5-06-plan-f08-library round 1, findings 1-14) named in its whole-list row; known-issues-f04 §6, §7, §8. Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 2): Files to load names this upstream card in `board/done/`, not `board/todo/` (`p6-f08-01`; each is upstream, so it is in `done/` when this card can be claimed). No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: B`. `p6-f08-12-download-the-pdf-locally` (A) serves a version's screen PDF to its owner by a direct route, in local mode only; this card's link replaces that route, and removes it. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-312bee73 (planner, `p5-reorder-milestones-b-to-e` round 2): re-cut into `p5-reorder-milestones-b-to-e`'s `modules:` (round 2): depends_on += `p6-f03-15` (the card before it on `src/app`, `library`, `ui-kit`, now that `p6-f05-11` is C). Why rewritten; no criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-5f62ec3d (planner, `p5-reorder-milestones-b-to-e.f1-f03-15-waits-on-failed-order` AC2, the class; criterion change by coordinator decision, the fix card's AC1 (b), an exception to the parent's "no criteria change"): AC1 no longer names `tests/f01-signin` (`p6-f01-01`, C) and `tests/f03-e2e` (`p6-f03-16`, E): neither suite exists before this card, which reaches neither (known-issues-plans §p5-reorder-milestones-b-to-e round 2, finding 4). Each of those cards runs the whole `npm test`, this card's tests included, when it lands. depends_on unchanged.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC3, AC5, AC6; ADR 0011 and ADR 0013 accepted): modules: `src/app`, `languages` → `src/app/api/library`, `src/app/d`, `src/app/blob`, `src/app/link-refused`, `src/app/composition.ts`; `catalogue/f08`. depends_on: − `p6-f05-07-lay-out-picture-book` (README §Edge list, ADR 0013); + `p6-languages-catalogue-per-feature`. Why gains the entry behind each edge. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer, `p6-f03-15-library-being-made` round 1, Medium 5; owner-delegated 2026-12-31: recommended option): `p6-f03-15`'s tests assert My Library's "Download" link as the local route `/library/versions/<versionId>/screen.pdf` and open it in local mode (`test/library-being-made.test.ts`, round 1 review at :210 and :294, now :243 and :343-349 at branch head `d478953`, each under a comment naming `p6-f08-04` as the card to replace it). When this card replaces that route with the 15-minute link, its AC1 ("`p6-f03-15`'s tests pass unchanged") allows updating those link assertions, and only those. No criterion changed.
- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer, `p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts`): the link assertions of the line above are now at `test/library-being-made.test.ts` :280 and :380-386 (branch `card/p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts` at `5422b12`), each still under its comment naming `p6-f08-04`. `entryOf` now finds a card by its `data-book`, whatever its last control, so a Download button in place of the link leaves the card's other assertions standing; `listFor`'s `acceptedAt` and `endedAt` are ISO 8601 UTC strings (`endedAt` null while running), as the f08 plan's §Library interface says.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: pre-review at `698b41d`: OK, all checks passed; the card's tests 49 pass, 0 fail; review tier full (effort xhigh).
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer, Opus 5.5 at xhigh, the coordinator's tier for library and delivery cards): branch `card/p6-f08-04-download-a-version` at `698b41d` from `02f2bff`: tests first `bda839a` (`test/library-link.test.ts`, 28 tests), code `33e742b`, `tests/PENDING` line removed `23f97ad`, self-review `698b41d`. `modules:` += `ebook-app/test/library-link.test.ts` (a new file, which no other card holds: the card declared no test path, and its own tests had to go somewhere) and `ebook-app/tests/PENDING` (the closing edit implementer.md asks for; as the coordinator did for `p6-f08-01`). AC1 commands and results: `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1 'tests/f08-download/**/*.test.ts'`: 24 tests, 24 pass; `test/library.test.ts` 44/44, `test/library-being-made.test.ts` 25/25, `test/blob-store.test.ts` 10/10, `test/library-download-local.test.ts` 14/14 (each run alone, `--test-concurrency=1`); `pre-review.sh --tests` 49 files, 49 pass; CI run 299 Success.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: what it built. `library`: `download(requester, versionId, format)` and `open(token)` (`src/modules/library/links.ts`), `configure({clock})` (the injected clock; `library` still reads none: p6-f03-02's test), migration `005-links.sql` (`library_links`, `token_hash` = hex SHA-256 of the token's text, primary key; `version_id` references `library_versions` on delete cascade). `blob-store`: `signedUrl(prefix, key, ttlSeconds, {fresh})`, `readSigned(prefix, key, {exp, sig})` → `{bytes}` \| `{refused: true}` \| `{missing: true}`, `localFolder(folder, {signingKey?, now?})`; with no key, one random key per process on `globalThis` (`Symbol.for('ebook-app.blob-local-signing-key')`), so route bundles with their own module copies accept each other's addresses. App: `POST /api/library/download`, `GET /d/[token]` (`302`, `no-store`, `referrer-policy: no-referrer`), `GET /blob/[...path]` (local mode only, else `404`), `/link-refused` (A13; a visitor `302 /sign-in?returnTo=<path>` per module-map-surface), `composition.libraryStore()` passes `BLOB_LOCAL_SIGNING_KEY` and the clock. Words: `catalogue/f08` (`meta.linkRefused`, `library.link.*`), English and Hindi.
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: for the coordinator. (1) Map edits (map rule 7): `blob-store` row gains `readSigned(prefix, key, {exp, sig})` and `localFolder`'s options; `library` row: `configure({clock})` is how "built with {clock, render}" is given today (07 adds `render`), `open` answers `{url}` \| `{expired: true}` \| `{refused: true}`. (2) Not done, outside this card's modules: milestone A's local route `/library/versions/<id>/screen.pdf` (`src/app/library`), `library.screenPdf`, My Library's Download link (`src/app/library/library-screen.tsx:90`) and the order page's PDF link (`src/modules/orders/order-screen.tsx:19`) still use the local route; replacing and removing them touches `src/app/library`, `orders`, `test/library-download-local.test.ts`, `test/library-being-made.test.ts` :280 and :380-386 and `test/orders-local-make.test.ts:710`. The route is local mode only, so production has one download path. Needs a card (or `p6-f08-05`/`-06`, which hold `src/app/library` and `orders`). (3) Outside local mode `POST /api/library/download` and `/d` fail (`libraryStore()` is local only, as `accounts.session`'s stand-in) until ADR 0006's hosted store has an adapter with signed addresses. (4) The file downloads as `<uuid>.pdf`, not the book's title as the local route named it: the address carries `exp` and `sig` only (row 5).
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1). round 1: 15-minute link, local signed address, A13; tests/f08-download 24/24 unchanged, own tests 28/28; CI run 299 Success on 698b41d; branch card/p6-f08-04-download-a-version at 698b41d
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: round 1 PASS (4 Medium, 4 Low), folded as the coordinator asked (exception to rule 6, 2027-01-02): M2, L5, L6 test-first at ebook-app `acf9e7f` (the `if (!clock) return 0;` and no-`no-store` mutants now fail: test/library-link.test.ts:284, :307; `test/library-link.test.ts` 29/29); M3 in module-map.md (`library` row: `configure({clock})`, `open`'s answers; `blob-store` row: `readSigned`, `localFolder(folder, {signingKey?, now?})`; still 300 lines); L8 on the reviewer line. Filed `p6-f08-04-download-a-version.m1-retire-direct-route` (M1, L7; B, after `p6-f08-06`) and `p6-f08-04-download-a-version.m2-link-retention` (M4; C). Merged origin/master `cb63c4d` into the branch (`15a00bd`).
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: merged at ebook-app master `ede3326` (merge commit CI run https://github.com/kindimelokids/ebook-app/actions/runs/53197784197, Success).
- 2027-01-02 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/. round 1 PASS; M2 M3 L5 L6 L8 folded; 2 follow-ups
