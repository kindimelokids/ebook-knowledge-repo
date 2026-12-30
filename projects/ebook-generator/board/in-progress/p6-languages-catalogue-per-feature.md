---
id: p6-languages-catalogue-per-feature
title: "Words live in one catalogue folder per feature, merged in one place, and src/app's root holds only listed files"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/languages, ebook-app/test/languages.test.ts, ebook-app/test/orders-form.test.ts, ebook-app/test/languages-catalogue.test.ts, ebook-app/test/app-root-files.test.ts]
depends_on: []
milestone: B
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-f3ccb5d7
claimed_at: 2026-12-30T18:54:43+0530
branch: card/p6-languages-catalogue-per-feature
created: 2026-12-30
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

- [ ] AC1 — Given the catalogue as two files (`catalogue/en.ts`, `catalogue/hi.ts`), when this card lands, then the words
  live in `src/modules/languages/catalogue/<folder>/en.ts` and `hi.ts` for each folder `f01` to `f12` and `core`, and
  `catalogue/index.ts` merges all thirteen from the start (a folder with no words yet exports an empty object), so no
  later card edits it. Each existing key is in exactly one folder: `core` for `app.name`, `nav.*`, `notfound.*` and
  `error.*` (ADR 0011 Decision 1); any other key in the folder of the feature whose card added it (from `git log -S`), and a
  key whose card is unclear in `core`. The key-to-folder table is in this card's handoff log. `catalogue/en.ts` and
  `catalogue/hi.ts` are gone. A comment at the top of `catalogue/index.ts` says that a later card puts a new word in its own
  feature's folder whatever the key's prefix, and reuses an existing key rather than moving it; `core` holds only what
  this card moved there.
- [ ] AC2 — Given the restructure, then `t`, `Key`, `LANGS`, `OFFERED` and every other export of `languages/index.ts` behave
  as before: `npm test` passes with no test changed except the catalogue import paths in `test/languages.test.ts` and
  `test/orders-form.test.ts`, and the TypeScript check still rejects `t('no.such.key', 'en')` (`Key` is the union of every
  folder's English keys), and a Hindi file still fails the type check when it lacks a key of its folder's English file.
- [ ] AC3 — Given the new `test/languages-catalogue.test.ts`, then it fails when one key is defined in two folders, in
  either language, naming the key and both folders. Shown failing once with a key copied into a second folder (the output
  in the handoff log), then passing.
- [ ] AC4 — Given the new `test/app-root-files.test.ts`, then it lists the files directly under `src/app` and fails, naming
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

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`, Opus 5.5 at `high`. Author: `implementer`, Sonnet 5.5 at `medium`.
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` AC6): seeded before the re-moduled
  cards (ADR 0011 Follow-ups; ADR 0013 Follow-ups, accepted 2026-12-30). Milestone B: B's first re-moduled cards
  (`p6-f05-04`, `p6-f03-15`, `p6-f08-04`) wait on it; it waits on nothing, so it adds no depth to B's chain. Not claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-cf9b085a (planner, `p5-a22-remodule-screens` round 1 Medium 3; coordinator exception to rule 6, owner-delegated 2026-12-30: recommended option): `p6-f02-01-order-form.m2-gathered` AC5 now puts its `src/app` `KNOWN` list in route folders (`src/app/<route>/conditionals.known.ts`), not at `src/app`'s root, so AC4's root-files list needs no entry for it and the two cards need no order. No criterion of this card changed.
- 2026-12-30 s-Prashants-MacBook-Pro-f3ccb5d7: claimed.
