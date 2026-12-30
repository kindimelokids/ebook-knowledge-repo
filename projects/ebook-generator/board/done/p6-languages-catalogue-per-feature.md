---
id: p6-languages-catalogue-per-feature
title: "Words live in one catalogue folder per feature, merged in one place, and src/app's root holds only listed files"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/languages, ebook-app/test/languages.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/languages-catalogue.test.ts, ebook-app/test/app-root-files.test.ts]
depends_on: []
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-30T18:54:43+0530
branch: card/p6-languages-catalogue-per-feature
created: 2026-12-30
review_round: 1
review_lines: 1
---

# p6-languages-catalogue-per-feature — one catalogue folder per feature; `src/app`'s root files listed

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

Pure restructuring, named as such (`task-sizing.md` §The shape of a card): no user sees a change. After it, a screen card
adds its words to its own feature's catalogue folder (`src/modules/languages/catalogue/f08/`) and holds only that folder,
so cards of different features no longer wait on each other for words (ADR 0011 Decision 1). Every card that
`p5-a22-remodule-screens` re-moduled onto a catalogue folder waits on this one. A test also keeps `src/app`'s root to
the files ADR 0013 Decision 2 lists, so a new root file cannot land without a card naming it.

## Why these dependencies

None. No open card in `in-progress/` or `review/` holds `ebook-app/src/modules/languages` or the two test files this card
edits (board at `335b7b44`, 2026-12-30). Every todo card that held `languages` whole now names a catalogue folder and
`depends_on` this card, so none of them can run before or beside it.

## Acceptance criteria

- [x] AC1 — Given the catalogue as two files (`catalogue/en.ts`, `catalogue/hi.ts`), when this card lands, then the words
  live in `src/modules/languages/catalogue/<folder>/en.ts` and `hi.ts` for each folder `f01` to `f12` and `core`, and
  `catalogue/index.ts` merges all thirteen from the start (a folder with no words yet exports an empty object), so no
  later card edits it. Each existing key is in exactly one folder: `core` for `app.name`, `nav.*`, `notfound.*` and
  `error.*` (ADR 0011 Decision 1); any other key in the folder of the feature whose card added it (from `git log -S`), and a
  key whose card is unclear in `core`. The key-to-folder table is in this card's handoff log. `catalogue/en.ts` and
  `catalogue/hi.ts` are gone. A comment at the top of `catalogue/index.ts` says that a later card puts a new word in its own
  feature's folder whatever the key's prefix, and reuses an existing key rather than moving it; `core` holds only what
  this card moved there.
- [x] AC2 — Given the restructure, then `t`, `Key`, `LANGS`, `OFFERED` and every other export of `languages/index.ts` behave
  as before: `npm test` passes with no test changed except the catalogue import paths in `test/languages.test.ts` and
  `test/orders-form.test.ts`, and the TypeScript check still rejects `t('no.such.key', 'en')` (`Key` is the union of every
  folder's English keys), and a Hindi file still fails the type check when it lacks a key of its folder's English file.
- [x] AC3 — Given the new `test/languages-catalogue.test.ts`, then it fails when one key is defined in two folders, in
  either language, naming the key and both folders. Shown failing once with a key copied into a second folder (the output
  in the handoff log), then passing.
- [x] AC4 — Given the new `test/app-root-files.test.ts`, then it lists the files directly under `src/app` and fails, naming
  the file, on any file not in a list held in the test: `layout.tsx`, `page.tsx`, `not-found.tsx`, `error.tsx`,
  `global-error.tsx`, `page-context.ts`, `client-lang.ts`, `error-screen.tsx`, `composition.ts`, `ai.ts`, `local-ai.ts`
  (ADR 0013 Decision 2). Folders are not checked. Its failure message says that a card adding a root file names it in
  `modules:` and adds it to this list. Shown failing once with a temporary `src/app/extra.ts` (the output in the handoff log),
  then passing.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/standards/definition-of-done.md` §Code — an implementation card | the gate |
| `projects/ebook-generator/adr/0011-app-route-split.md` §Decision (items 1, 4), §Consequences (Constraints, Follow-ups) | the folders, `core`, the merge listed from the start |
| `projects/ebook-generator/adr/0013-app-route-split-per-route.md` §Decision (item 2) | the root files the test lists |
| `projects/ebook-generator/architecture/module-map.md` §Files no module owns | test files named by path |
| `ebook-app/src/modules/languages/index.ts`, `catalogue/en.ts`, `catalogue/hi.ts` | the code moved |
| `ebook-app/test/languages.test.ts` lines 70-100, `ebook-app/test/orders-form.test.ts` lines 1-30 | the two imports of the catalogue files |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0013 round 1, findings 1-7 | by the rule (`src/app`, `languages`); none is this card's criterion, each is accounted by `p5-a22-remodule-screens` |

## Out of scope

- Moving any key between features later, or a word's wording → the card of the feature that needs it reuses the key (ADR
  0011 Decision 1).
- Splitting `ui-kit` or the shared screen test files (ADR 0013 §Alternatives rejected) → none.
- `modules:` of any other card → done by `p5-a22-remodule-screens`.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist (implementation card; one kind only) on 2026-12-30, 0 items fixed.
  Branch `card/p6-languages-catalogue-per-feature`, head `e0d78c2` (tests `1f5bf33`, move `4adebbf`, merge of origin/master `17a0a77`).
  No `tests/PENDING` line names this card.

| AC | Evidence | Met |
|---|---|---|
| AC1 | 13 folders `core`, `f01`-`f12`, each `en.ts` + `hi.ts`; `catalogue/index.ts` merges all 13 and opens with the comment; `catalogue/en.ts`, `hi.ts` gone; lines moved byte-identical (sorted diff empty); key-to-folder table in the handoff log. Tests: `test/languages-catalogue.test.ts` (folders, merge, `core`'s words) | yes |
| AC2 | Full suite green on GitHub: https://github.com/kindimelokids/ebook-app/actions/runs/52762779936 (`e0d78c2`: tsc, `npm test` 983 tests, 876 pass, 0 fail, 107 skipped, build). Test changes: only the catalogue imports of `test/languages.test.ts` and `test/orders-form.test.ts` (open choice in the handoff log). `tsc` output for an unknown key and a missing Hindi key in the handoff log; `@ts-expect-error` on `t('no.such.key', 'en')` in the new test | yes |
| AC3 | `no key is defined in two folders, in either language`; failing output with `form.back` copied into `f05` in the handoff log, then passing | yes |
| AC4 | `test/app-root-files.test.ts`, the 11 files of ADR 0013 Decision 2; failing output with `src/app/extra.ts` in the handoff log, then passing | yes |

`pre-review.sh p6-languages-catalogue-per-feature <worktree>` at `e0d78c2`:
```
PASS (a) every changed file is under a declared module
PASS (b) no relative new URL with import.meta.url under src/
PASS (c) a test-only commit precedes the first commit that touches src/
PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
PASS (e) the working tree is clean
OK pre-review p6-languages-catalogue-per-feature: all checks passed
```
Residual risks: (1) the first CI run, at `4adebbf` on the older workflow (Node 26), failed in its Test step:
https://github.com/kindimelokids/ebook-app/actions/runs/52759988536. Its log needs a login and that workflow named no failing test.
The same commit merged with origin/master (Node 24, test annotations) is green. So it was either a flake that master's
start-up race fixes since `ed5970b` removed, or something that fails on Node 26 only (`UNVERIFIED`). Every catalogue,
`languages`, `layout` and `rendered-words` test passes locally on Node 24. (2) `test/app-root-files.test.ts` counts every
file on disk, so a Finder `.DS_Store` in `src/app` (git-ignored) fails it locally, never on CI.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: PASS, 2026-12-30

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | ebook-app/test/app-root-files.test.ts:22-25; ebook-app/test/languages-catalogue.test.ts:34-37 | Both tests compare every name on disk. The git-ignored `.DS_Store` is not filtered out. The card's residual risk (2) names only the app-root-files test. The catalogue folder-shape test does the same thing: the files in `catalogue/` must be exactly `['index.ts']`, and each folder must be exactly `['en.ts','hi.ts']`. | Opening `src/app/` or `src/modules/languages/catalogue/` in Finder on the owner's Mac creates `.DS_Store`. Local `npm test` then fails these tests. The app-root failure names the file, so the cause is easy to see. CI never sees the file, so CI is not affected. |
| 2 | Low | knowledge-repo board/todo/p6-f03-05b-match-the-approved-course-layout.m1-gathered.md:71 | This card deletes `catalogue/en.ts` and `hi.ts`. An open todo card still lists them in its Files to load ("the `book.*` keys only"). Those keys now live in `catalogue/f03/`. | The session that takes that card loads two paths that no longer exist. It has to find `f03/` on its own. |

Notes:
- Diff 17a0a77..e0d78c2, 32 files, all inside `modules:`. Not a chain card. Tests (1f5bf33) before move (4adebbf).
- Byte-identical move: sorted line diff of old en.ts/hi.ts against the 13 folders shows nothing missing or changed; all 151 keys present, each in its first commit's feature folder.
- `Key` union has 151 members; TS2578 and TS2741 break tests work. Duplicate-key and app-root break tests fail as they should.
- `.default` change acceptable.
- At e0d78c2: `tsc` exit 0; affected files 45/45. CI run 52762779936 green on Node 24: 983 tests, 876 pass, 0 fail, 107 skipped.
- Earlier red run 52759988536 (Node 26, at 4adebbf): UNVERIFIED cause; flake or Node-26-only. Not a finding.
````

  Lows 1 and 2 folded (coordinator exception to rule 6, 2026-12-30): L1 at ebook-app `6d0387d` (both shape tests leave out
  names starting with `.`; a `.DS_Store` test each, shown failing with the filter removed, then passing); L2 in
  `todo/p6-f03-05b-match-the-approved-course-layout.m1-gathered.md` Files to load (`catalogue/f03/en.ts`, `hi.ts`).
- Closure: Passed (round 1 `VERDICT: PASS`, two Lows), 2026-12-30. Lows 1-2 folded (coordinator exception to rule 6). Merged by `merge-card.sh` (`FACTORY_MERGE_INSTALL='npm ci --offline'`) as `cc5eb3c` on the app's master, branch head `3708118`. coordinator 2026-12-30: narrow merge suite (`npx tsc --noEmit` and `test/languages.test.ts`, `test/languages-catalogue.test.ts`, `test/orders-form.test.ts`, `test/app-root-files.test.ts`, 47 of 47); full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52770186889 (`3708118`: 999 tests, 888 pass, 0 fail, 111 skipped).

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC6): seeded before the re-moduled
  cards (ADR 0011 Follow-ups; ADR 0013 Follow-ups, accepted 2026-12-30). Milestone B: B's first re-moduled cards
  (`p6-f05-04`, `p6-f03-15`, `p6-f08-04`) wait on it; it waits on nothing, so it adds no depth to B's chain. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` round 1 Medium 3; coordinator exception to rule 6, owner-delegated 2026-12-30: recommended option): `p6-f02-01-order-form.m2-gathered` AC5 now puts its `src/app` `KNOWN` list in route folders (`src/app/<route>/conditionals.known.ts`), not at `src/app`'s root, so AC4's root-files list needs no entry for it and the two cards need no order. No criterion of this card changed.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7 (implementer): branch `card/p6-languages-catalogue-per-feature`, base ebook-app
  `ed5970b` (origin/master). Tests first `1f5bf33` (5 of 6 catalogue tests, the 3 catalogue tests of `test/languages.test.ts`
  and `test/orders-form.test.ts` failed: no folders, no `catalogue/index.ts`); the move `4adebbf`. Every entry line and
  comment line of the old `en.ts`/`hi.ts` is in exactly one folder, byte-identical (sorted line diff of the old bodies against
  the thirteen folders' bodies: empty, both languages). 151 keys: `core` 8, `f02` 122, `f03` 21, the other ten folders empty.
  - **Open choice, owner-delegated 2026-12-30: recommended option.** `catalogue/index.ts` exports the merged words as named
    `en` and `hi`. In `test/languages.test.ts` the import lines now read `index.ts`; in its first catalogue test that drops
    `.default` from the two lines that read the import (`Object.keys(hi)`, `Object.entries(hi)`), nothing else. Rejected:
    keeping `en.ts`/`hi.ts` at the root as re-exports (AC1 says they are gone).
  - **AC2, type check** (`npx tsc --noEmit`, a temporary edit each, then reverted): `book.answerKey` removed from `f03/hi.ts`
    gives `f03/hi.ts(3,7): error TS2741: Property '"book.answerKey"' is missing in type …`; a probe
    `t('no.such.key', 'en')` gives `error TS2345: Argument of type '"no.such.key"' is not assignable to parameter of type
    '"book.contents" | … 141 more … | "error.retry"'` (151 keys). The new test also holds `// @ts-expect-error` on
    `t('no.such.key', 'en')`, so CI's `tsc` fails if `Key` ever widens.
  - **AC3, failing once**: `form.back` copied into `f05/en.ts` and `f05/hi.ts`, then reverted:
    ```
    ✖ no key is defined in two folders, in either language
      AssertionError [ERR_ASSERTION]: a key is defined in two folders:
      en: form.back in f02 and f05
      hi: form.back in f02 and f05
    ```
  - **AC4, failing once**: a temporary `src/app/extra.ts` (`export {};`), then removed:
    ```
    ✖ src/app's root holds only the files ADR 0013 Decision 2 lists (folders are not checked)
      AssertionError [ERR_ASSERTION]: src/app/extra.ts: not a listed root file of src/app. A card that adds a root file
      names it in its modules: (ebook-app/src/app/<file>) and adds it to ROOT_FILES in test/app-root-files.test.ts (ADR 0013 Decision 2).
    ```
  - **Key-to-folder table (AC1)**, each key's first commit by `git log --reverse -S"'<key>'" -- src` (the same commit with
    `-- src/modules/languages`, every key). No key was unclear, so none went to `core` by that rule.

| Folder | Card (commit) | Keys | Keys moved |
|---|---|---|---|
| `core` | `p6-f02-01-order-form` (`d6d72df`) | 3 | `app.name`, `nav.main`, `nav.newBook` |
| `core` | `p6-f02-01-order-form.m1-gathered` (`20c7a34`) | 5 | `notfound.title`, `notfound.body`, `error.title`, `error.body`, `error.retry` |
| `f02` | `p6-f02-01-order-form` (`d6d72df`) | 49 | `meta.newBook`, `meta.signIn`, `rail.*` (5), `step.*` (3), `form.topic.*` (4), `form.sensitive.*` (2), `form.next.shape`, `form.next.extras`, `form.back`, `form.type.heading`, `type.*` (4), `form.language.*` (3), `form.tier.heading`, `tier.*` (3), `form.pages.*` (2), `form.level.heading`, `level.*` (4), `form.extras.heading`, `extra.*` (6), `form.picture.notice.*` (2), `signin.*` (2) |
| `f02` | `p6-f02-18-author-name-on-the-form` (`b3223ad`) | 3 | `form.author.label`, `form.author.hint`, `form.error.author` |
| `f02` | `p6-f02-05-topic-refusal-on-form` (`4567ed0`) | 10 | `meta.refusedTopics`, `refused.page.*` (3), `form.next.price`, `form.refused.*` (3), `form.unavailable.*` (2) |
| `f02` | `p6-f02-08-form-complete-and-pages` (`2885322`) | 12 | `form.error.*` except `form.error.author`: `title`, `note`, `topic`, `type`, `language`, `language.notOffered`, `tier`, `tier.notForSale`, `pages`, `pages.whole`, `pages.range`, `pages.min` |
| `f02` | `p6-f02-16-form-refuses-what-a-cannot-make` (`d781312`) | 6 | `form.notYet.*` (6) |
| `f02` | `p6-f02-17-local-order-makes-the-book` (`af9a60b`) | 42 | `form.make.*` (5), `meta.order`, `order.*` (36) |
| `f03` | `p6-f03-04-compose-course-book` (`4265332`) | 21 | `book.*` (21) |
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: released to review/ (round 1), claimed as 's-Prashants-MacBook-Pro-f3ccb5d7'. implementation done; CI green at e0d78c2
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: released to done/, claimed as 's-Prashants-MacBook-Pro-f3ccb5d7'. round 1 PASS; L1 L2 folded
