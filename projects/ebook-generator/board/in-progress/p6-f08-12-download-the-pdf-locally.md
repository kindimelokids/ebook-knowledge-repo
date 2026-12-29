---
id: p6-f08-12-download-the-pdf-locally
title: "Download a saved book's PDF from the library, in local mode"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/app, ebook-app/src/modules/library, ebook-app/test/library-download-local.test.ts, ebook-app/test/library.test.ts, ebook-app/test/helpers/conditionals.ts, ebook-app/test/helpers/explore.ts, ebook-app/test/helpers/rendered.ts, ebook-app/test/rendered-words.test.ts]
depends_on: [p6-f02-16-form-refuses-what-a-cannot-make]
milestone: A
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-30T03:28:21+0530
branch: card/p6-f08-12-download-the-pdf-locally
created: 2026-12-30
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): seeded for milestone A (owner
  decision 2026-12-30: the book is saved in the library and its PDF downloaded). Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-94498ec3: claimed.
