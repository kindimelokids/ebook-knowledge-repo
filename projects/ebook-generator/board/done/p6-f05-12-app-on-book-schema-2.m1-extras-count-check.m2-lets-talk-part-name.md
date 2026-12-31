---
id: p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name
title: "Give Let's talk and play one name in the free checks' failures: the counts and the schema check alike"
phase: 6
agent: implementer
reviewer: reviewer-code
status: done
modules: [ebook-app/src/modules/validator, ebook-app/test/validator.test.ts]
depends_on: [p6-f05-12-app-on-book-schema-2.m1-extras-count-check]
milestone: C
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-31T08:42:08+0530
branch: card/p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name
created: 2026-12-31
review_round: 1
review_lines: 1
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

- [x] Checked against `factory/agents/reviewer-code.md`'s checklist on 2026-12-31, 0 items fixed.

<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->
- pre-review p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name at `5bd20d2` (base `612e258`), 2026-12-31: OK, all checks passed. Review tier: light (effort medium): 14 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module.
  The card's tests (`pre-review.sh --tests`): 16 file(s), 16 pass, 0 fail: `test/generation-one-attempt.test.ts` pass, `test/generation-rewrite.test.ts` pass, `test/generation.test.ts` pass, `test/instrumentation.test.ts` pass, `test/library-download-local.test.ts` pass, `test/orders-draft.test.ts` pass, `test/orders-form-complete.test.ts` pass, `test/orders-local-make.test.ts` pass, `test/orders-not-offered-yet.test.ts` pass, `test/orders-topic-refusal.test.ts` pass, `test/start-up-database.test.ts` pass, `test/tsx-modules.test.ts` pass, `test/validator.test.ts` pass, `test/worker-concurrency.test.ts` pass, `test/worker-entry.test.ts` pass, `test/worker-render.test.ts` pass.

  | AC | Evidence (file:line or command) | Met? |
  |---|---|---|
  | AC1 | `test/validator.test.ts` "a counts failure and a schema failure inside Let's talk and play name it the same, and a string" (red first at 98ddc12, green at 6008ed0); `src/modules/validator/index.ts` `LETS_TALK_AND_PLAY` used by `partOf` and `countsFailures`. The name is the string `'lets-talk-and-play'` (`StoryRef`'s kind): `generation/run.ts:26` `isPart` is `typeof ref === 'object'`, so a string is not sent to `writer.writePart` as a `PartRef`; an object would be. | yes |
  | AC2 | `test/validator.test.ts` "a schema failure in a story part of a picture book is not named as Let's talk and play" (`body.parts[0]` failures keep `'body'`; a guard, it passes before and after) | yes |
  | AC3 | `test/validator.test.ts` 86 pass, 0 fail; the two pinned tests changed only from `'letsTalkAndPlay'` to `'lets-talk-and-play'`; CI run 239 Success at 5bd20d2, https://github.com/kindimelokids/ebook-app/actions/runs/52892501058 | yes |

  ```
  pre-review p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name: origin/master...HEAD in /Users/prashantkumar/projects/ebook/ebook-app-wt/knowledge-repo-p4-40/p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name
  PASS (a) every changed file is under a declared module
  PASS (b) no relative new URL with import.meta.url under src/
  PASS (c) a test-only commit (98ddc12) precedes the first commit that touches src/ (6008ed0)
  PASS (d) no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/
  PASS (e) the working tree is clean
  TESTS (t) 16 test file(s) are this card's: test/generation-one-attempt.test.ts test/generation-rewrite.test.ts test/generation.test.ts test/instrumentation.test.ts test/library-download-local.test.ts test/orders-draft.test.ts test/orders-form-complete.test.ts test/orders-local-make.test.ts test/orders-not-offered-yet.test.ts test/orders-topic-refusal.test.ts test/start-up-database.test.ts test/tsx-modules.test.ts test/validator.test.ts test/worker-concurrency.test.ts test/worker-entry.test.ts test/worker-render.test.ts
  TESTS (t) skipped, under a directory tests/PENDING lists: tests/f03-generation/attempts.test.ts tests/f03-generation/deadlines.test.ts tests/f03-generation/events.test.ts tests/f03-generation/save.test.ts tests/f03-generation/startup.test.ts tests/f08-download/address.test.ts tests/f08-download/invariants.test.ts tests/f08-download/link.test.ts tests/f08-download/who.test.ts
  PASS (t) test/generation-one-attempt.test.ts
  PASS (t) test/generation-rewrite.test.ts
  PASS (t) test/generation.test.ts
  PASS (t) test/instrumentation.test.ts
  PASS (t) test/library-download-local.test.ts
  PASS (t) test/orders-draft.test.ts
  PASS (t) test/orders-form-complete.test.ts
  PASS (t) test/orders-local-make.test.ts
  PASS (t) test/orders-not-offered-yet.test.ts
  PASS (t) test/orders-topic-refusal.test.ts
  PASS (t) test/start-up-database.test.ts
  PASS (t) test/tsx-modules.test.ts
  PASS (t) test/validator.test.ts
  PASS (t) test/worker-concurrency.test.ts
  PASS (t) test/worker-entry.test.ts
  PASS (t) test/worker-render.test.ts
  REVIEW light (effort medium): 14 changed source lines (at most 200), no money, deletion, auth, admin, secret or migration word or module
  OK pre-review p6-f05-12-app-on-book-schema-2.m1-extras-count-check.m2-lets-talk-part-name: all checks passed
  ```
<!-- pre-review.sh: end -->

## Review

- Reviewer agent: `reviewer-code`
- Round 1: PASS, 2 Lows, folded (coordinator exception to rule 6, 2026-12-31)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | src/modules/validator/index.ts:49 | The `partOf` boundary regex `[.[]` is not pinned by a test (mutant M3 below survived). | None today. A schema path such as `body.letsTalkAndPlayX` does not exist, so the loosened regex gives the same result. |
| 2 | Low | card handoff log, last-but-one entry (for p6-f05-09) | The note says `writer.writePart` accepts `StoryRef`. That is true on the card branch (writer/index.ts:62 and :334 take `PartRef \| StoryRef`). It is not true on `generation`'s side. `isPart` is typed `ref is PartRef`, `nameOf` and `partName` take `PartRef`, and `Rewrite.partRef` is `PartRef`. | p6-f05-09 needs to widen those `generation` types as well as map the string to an object. The note says only "change `isPart`/`freeVerdict`", so it is incomplete but not wrong. |

Notes:
- A string is the right shape: isPart treats it as a final failure; an object would be cast to PartRef and sent to the writer.
- Other consumers: order-words partWords returns null for any string; render builds its own PartRef; attempt.ts reads only Rewrite objects.
- validator.test.ts 86 pass; pre-review 16 files pass; tests first at 98ddc12.
- Mutants: 6 of 7 killed; M3 (boundary regex loosened) survived (finding 1).
````

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: filed at the close of `p6-f05-12-app-on-book-schema-2.m1-extras-count-check` (round 1, finding 2, Medium), on the
  coordinator's brief. `p6-f05-09-attempt-makes-every-type`'s handoff log points here.
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: pre-review at `5bd20d2`: OK, all checks passed; the card's tests 16 pass, 0 fail; review tier light (effort medium).
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: for `p6-f05-09`: Let's talk and play is named by the string `'lets-talk-and-play'` in both `counts` and `schema` failures (not an object, so `isPart` sends it nowhere). When `p6-f05-09` makes `generation` rewrite it, change `isPart`/`freeVerdict` to map that string to `{kind: 'lets-talk-and-play'}` for `writer.writePart` (it accepts `StoryRef`); the validator did not need to change. CORRECTED in round 1 (Low 2): `generation`'s own types take `PartRef` only, so `isPart` (typed `ref is PartRef`), `nameOf`, `partName` and `Rewrite.partRef` must also widen to `PartRef | StoryRef`. A `body.parts[n]` schema failure still names `'body'`; naming story parts is `p6-f05-09`'s.
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 1). 
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: round 1 Lows folded. L2: the note above is corrected. L1: a test at `30e3e48` pins that `body.letsTalkAndPlayX` is not named Let's talk and play. It passed at once and cannot kill mutant M3: `book-model` reports an unexpected property at its parent (`body`), so no path of the form `body.letsTalkAndPlayX...` reaches `partOf` today. The boundary regex stays unpinned by any reachable path.
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: round 1 PASS; merged as `ab667fd` (merge commit CI https://github.com/kindimelokids/ebook-app/actions/runs/52900305300 Success; the branch head `30e3e48` CI https://github.com/kindimelokids/ebook-app/actions/runs/52895462637 Success). coordinator 2026-12-31: narrow merge suite; full suite green on GitHub run https://github.com/kindimelokids/ebook-app/actions/runs/52900305300
- 2026-12-31 s-Prashants-MacBook-Pro-0e0fb9a0: released to done/. round 1 PASS; Lows folded
