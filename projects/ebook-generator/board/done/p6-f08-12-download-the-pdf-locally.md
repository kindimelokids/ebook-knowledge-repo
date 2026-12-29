---
id: p6-f08-12-download-the-pdf-locally
title: "Download a saved book's PDF from the library, in local mode"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/app, ebook-app/src/modules/library, ebook-app/test/library-download-local.test.ts, ebook-app/test/library.test.ts, ebook-app/test/helpers/conditionals.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f02-16-form-refuses-what-a-cannot-make]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-30T03:28:21+0530
branch: card/p6-f08-12-download-the-pdf-locally
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-f08-12-download-the-pdf-locally — The book's PDF, from the library, locally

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

In local mode the owner of a book downloads the screen PDF of a version straight from the file the library stored for
it, by `GET /library/versions/<versionId>/screen.pdf`. Milestone A's order page links here when the book is ready
(`p6-f02-17`). The route is local only: milestone B's link (`p6-f08-04`, 15-minute tokens, ADR 0006) replaces it, so
production never has two download paths. Tested on a version made by `library.addVersion` directly, so it needs no
generation.

## Why these dependencies

`p6-f02-16-form-refuses-what-a-cannot-make` is the card before this one on `src/app` and the shared screen test files.
`library.addVersion` and `library.version` exist (`p6-f03-02`, done).

## Acceptance criteria

- [ ] AC1 — Given `APP_MODE=local` and a version `library.addVersion` kept with its screen PDF, when its book's owner
  (the signed-in user; locally the stand-in user) requests `GET /library/versions/<versionId>/screen.pdf`, then the
  answer is the stored file, byte for byte, as `application/pdf`, with a download file name made from the book's title
  in ASCII; `app` gets it through a `library` read that checks the owner and reads the file `fresh` (ADR 0006), never
  by reading `blob-store` or `library`'s tables itself (map rule 2).
- [ ] AC2 — Given another user's version, or a version id that does not exist or is not an id, then each answers `404`
  with one and the same body, so the answer does not tell whether the version exists (feature-08 AC11); given no
  session, `401` (AC12).
- [ ] AC3 — Given any `APP_MODE` but `local` (`production`, unset), then the route answers `404` and reads nothing; a
  test shows each.
- [ ] AC4 — Given the owner's version whose file is missing from storage, then the answer is `404` with a body naming
  the file as missing, and nothing is remade (remaking is `p6-f08-07`, B).
- [ ] AC5 — Given the tests, then each of AC1-AC4 is shown in `ebook-app/test/library-download-local.test.ts` on the
  shared test Postgres and the local-folder `blob-store`, and the `library` read added has its own tests in
  `ebook-app/test/library.test.ts`.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `factory/standards/design-principles.md` §Tests first, §Module boundaries | rules the code is reviewed against |
| `projects/ebook-generator/plans/milestones.md` §A My first book, locally | why the route is local only |
| `projects/ebook-generator/specs/features/feature-08-library.md` §Who may download | AC2's answers |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `blob-store`, `app`), §Rules every module keeps, §Files no module owns | interfaces, rule 2, test files |
| `projects/ebook-generator/plans/feature-08-library.md` §Library interface | B's `library.download`, which this route must not pre-empt |
| `projects/ebook-generator/adr/0006-data-and-storage.md` §Decision | files read `fresh` |
| `projects/ebook-generator/specs/features/known-issues-f08.md` INDEX only | f08's entries are carried by f08's cards (B); none is this route's |

## Out of scope

- The 15-minute link, `library.download`, `library_links`, `blob-store.signedUrl` → `p6-f08-04` (B), which removes this route.
- My Library's list and the book page → `p6-f08-05`, `-06` (B). Remaking a missing file → `p6-f08-07` (B).
- The map's `library` row gains this card's read → the next card that holds `architecture/module-map.md`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-30, 2 items fixed (a test's header list typed for
  `tsc`; a `resolve` of the blob folder made Turbopack trace the whole project, now `turbopackIgnore`d, so `build` shows only
  master's 4 edge-runtime warnings).
- App branch `card/p6-f08-12-download-the-pdf-locally` at `415a6d5`, on `origin/master` `c61c7b8`; tests committed first
  (`58ae4ec`, 4 `library.test.ts` tests failing and the route test file failing to load), then the code (`a33f7f3`, `415a6d5`).
- `npm test` 584/584 pass, 0 skipped (run after the last commit); `tsc --noEmit` 0; `npm run build` 0, the route listed as
  `ƒ /library/versions/[versionId]/screen.pdf`.
- `pre-review.sh` output:
  ```
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit precedes the first commit that touches src/
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  OK pre-review p6-f08-12-download-the-pdf-locally: all checks passed
  ```

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: PASS, 2026-12-30 (fresh `reviewer-code`, Opus 5.5 at `high`)

  ````
  VERDICT: PASS

  | # | Severity | File:line | Finding | Concrete failure |
  |---|----------|-----------|---------|------------------|
  | 1 | Medium | `src/app/library/versions/[versionId]/screen.pdf/route.ts` `fileName()`; `test/library-download-local.test.ts` | No test checks that the file name is safe against header injection. Mutant m06 lets `"`, CR and LF through the character filter, and it survives. The code itself is safe: I ran these titles through the real `fileName`: `a"b`, `x\r\nSet-Cookie: y=1`, `a;filename*=UTF-8''evil.exe`, `ﬁne`, `Ｆｕｌｌ`, `Straße`, `İstanbul`, an emoji, an empty title, `-`, and 200 characters. Every result matched `^[A-Za-z0-9-]+\.pdf$` and was accepted by `Headers`. | No failure today. A later edit to the filter that let a quote or CR/LF back in would pass every test. Follow-up card. |
  | 2 | Medium | `src/app/composition.ts:27` (`DEFAULT_BLOB_DIR`) vs 17a `src/worker/index.ts:16` | The web and the worker each hold their own `'.tmp/blobs'` literal, and no test pins the two together. Mutant m11 changes the web's default and survives. | No failure today; the two match. A later change to one default would make the web read a different folder than the worker writes to, and every download would answer `file-missing`. Follow-up card. |
  | 3 | Low | `src/app/library/versions/[versionId]/screen.pdf/route.ts`; master `src/instrumentation.ts` | The author's gap. On master, start-up does not run `library.setup()`, so in local mode the route answers 500 (`relation library_versions does not exist`) until 17a merges. 17a's `SETUP_MODULES` includes `library/index.ts`, and the web's `register()` and the worker both run it, so the gap closes when 17a merges. A trial merge of 17a into this branch is clean (no overlapping files). | Until then: local mode only, and nothing links to the route yet. `p6-f02-17` depends on `f03-17`, which depends on `17a`. |
  | 4 | Low | route.ts (`.slice(0, 80)`, `cache-control`); composition.ts:34 (`libraryStore` mode guard); library.ts (`f.format = 'screen'`) | Mutants m07, m09, m13 and m16 survive. None of these is in an AC. m13 is a backup guard, because the route checks the mode first. m16 changes nothing while `screen` is the only format. | No user-visible failure today. Fold into the card for #1. |

  Notes: Diff c61c7b8..415a6d5, 6 files, all declared; tests first. Safety: outside local mode the route answers 404 before any read; the owner check is in SQL; foreign, unknown and traversal ids all get the same 404; versionId is only a SQL parameter; blob keys cannot traverse. LOCAL_BLOB_DIR has the same name, default and resolve as 17a. Mutants: 11 killed, 6 survived (m06, m07, m09, m11, m13, m16). Trial merge up to date with c61c7b8: 584 tests, 583 pass, 0 fail, 1 skip; tsc 0; build 0, with the route listed.
  ````

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): seeded for milestone A (owner
  decision 2026-12-30: the book is saved in the library and its PDF downloaded). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3 (implementer): built, app `415a6d5`. `library.screenPdf(userId, versionId) →
  {pdf, title} | {refused: 'not-found'} | {refused: 'file-missing'}`: one query joins version, book (owner) and screen file
  row, then `blob-store.get('library', key, {fresh: true})`; nothing is remade. Route
  `src/app/library/versions/[versionId]/screen.pdf/route.ts`: `APP_MODE` not `local` → `404 {error:'not-found'}` before any
  read; no session → `401 {error:'sign-in'}`; another's, unknown or non-id → the same `404`; file gone → `404
  {error:'file-missing', file:'screen.pdf'}`; else the bytes, `application/pdf`, `attachment; filename="<ASCII title>.pdf"`
  (accents dropped, other runs one hyphen, 80 chars, else `book.pdf`), `private, no-store`. `composition.ts` gains
  `libraryStore()` (local mode only: the database once, shared with `composition()`, and `blob-store` on
  `localFolder(resolve(LOCAL_BLOB_DIR || '.tmp/blobs'))`). **Setting:** master had no blob folder setting (the web never
  connected `blob-store`); this reads `LOCAL_BLOB_DIR`, the name and default `p6-f03-17a`'s worker entry uses (its branch,
  `src/worker/index.ts` line 45), not a second setting: **17a's `LOCAL_BLOB_DIR` must stay this one**, or the web reads
  another folder than the worker writes. **For `p6-f03-17`/`p6-f02-17`:** the web's start-up (`src/instrumentation.ts`)
  does not run `library.setup()`; the route relies on the worker (or `f03-17`) having made `library_`'s tables, else it
  answers 500. **For the map card:** the `library` row gains `screenPdf(userId, versionId)` (card §Out of scope); `p6-f08-04`
  removes it with the route.
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). built, app 415a6d5
- Closure: Passed (round 1 `VERDICT: PASS`), 2026-12-30. Merged by `merge-card.sh` as `44db51b` on the app's master (suite 586: 585 pass, 1 skip, 0 fail).
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: closed. Findings 1, 2 (Medium) and 4 (Low) seeded verbatim as `p6-f08-12-download-the-pdf-locally.m1-gathered` (side, depends on `p6-f03-17a-worker-entry-and-dev`). Finding 3 (Low) closes when `p6-f03-17a-worker-entry-and-dev` merges (its `SETUP_MODULES` runs `library.setup()` in the web and the worker); no card.
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 1 VERDICT: PASS
