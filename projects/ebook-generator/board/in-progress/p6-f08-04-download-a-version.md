---
id: p6-f08-04-download-a-version
title: "Download a version's screen PDF through a 15-minute link; an expired link, another user and a visitor are refused"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/app/api/library, ebook-app/src/app/d, ebook-app/src/app/blob, ebook-app/src/app/link-refused, ebook-app/src/app/composition.ts, ebook-app/src/modules/library, ebook-app/src/modules/blob-store, ebook-app/src/modules/languages/catalogue/f08, ebook-app/src/modules/ui-kit]
depends_on: [p6-f08-01-download-link-tests, p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts, p6-languages-catalogue-per-feature]
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2027-01-02T00:38:10+0530
branch: card/p6-f08-04-download-a-version
created: 2026-12-29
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `high` (plan Risk 10: who may download is a security rule).
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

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
