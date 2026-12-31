---
id: p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name
title: "Give Let's talk and play one name in the free checks' failures: the counts and the schema check alike"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/modules/validator, ebook-app/test/validator.test.ts]
depends_on: [p6-f05-12-app-on-book-schema-2.m1-extras-count-check]
milestone: C
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-31T08:42:08+0530
branch: card/p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name
created: 2026-12-31
---

# p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name — One name for Let's talk and play

Implementer effort: Opus medium. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

`freeChecks` names a picture book's Let's talk and play `'letsTalkAndPlay'` in a `counts` failure and `'body'` in a `schema`
failure, while `book-model` and `writer` name it `StoryRef {kind: 'lets-talk-and-play'}`. Once `p6-f05-09` routes picture
books through `generation`'s `freeVerdict`, a failure there must name the part the way `generation` rewrites it. This card
gives both checks one name, the one `p6-f05-09` picks for the part `generation` rewrites.

Source: review of `p6-f05-12-app-on-book-schema-2.m1-extras-count-check` round 1, finding 2 (Medium), verbatim:

````
| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | src/modules/validator/index.ts:90 | The new failure names Let's talk and play as the string `'letsTalkAndPlay'`. That is a third name for the same part. `book-model` and `writer` use `StoryRef {kind: 'lets-talk-and-play'}` (types.ts:67, writer/index.ts:338). The `schema` check's `partOf` names a problem in the same place `'body'` (index.ts:38-43). AC2, which only asks for "naming Let's talk and play", is met. A string is also the safe choice for now: `generation/run.ts` `isPart` would send any object to `writer.writePart` as a `PartRef`. | No failure today, because `generation` does not make picture books yet. Once `p6-f05-09` routes picture books through `freeVerdict`, a `counts` failure on `'letsTalkAndPlay'` is not treated as a part. It becomes the attempt's final failure instead of rewriting Let's talk and play, and the `schema` check names the same place `'body'`. Whoever picks a single name for it in the picture-book card should change both checks. |
````

## Acceptance criteria

- [ ] AC1 — Given a picture book whose Let's talk and play fails the `counts` check, or a `schema` rule inside
      `body.letsTalkAndPlay`, when `freeChecks` runs, then both failures name Let's talk and play by the same `partRef`, the
      one `generation` reads as that part (agreed with `p6-f05-09`'s `isPart`), never `'body'`.
- [ ] AC2 — A `schema` failure elsewhere in `body` of a picture book (a story part) is not named as Let's talk and play.
- [ ] AC3 — The existing validator suite passes; the tests that pin `'letsTalkAndPlay'` change only to the agreed name.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `ebook-app/src/modules/validator/index.ts` | `partOf`, `countsFailures`, `FailurePart` |
| `ebook-app/src/modules/book-model/types.ts` (`PartRef`, `StoryRef`, lines 50-70) | the part names |
| `ebook-app/src/modules/generation/run.ts` (`isPart`, `freeVerdict`) | how a failure's part is read |
| `ebook-app/test/validator.test.ts` (the counts section) | where the tests go |

## Out of scope

- `generation`'s handling of picture books (`p6-f05-09`).

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: filed at the close of `p6-f05-12-app-on-book-schema-2.m1-extras-count-check` (round 1, finding 2, Medium), on the
  coordinator's brief. `p6-f05-09-attempt-makes-every-type`'s handoff log points here.
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
