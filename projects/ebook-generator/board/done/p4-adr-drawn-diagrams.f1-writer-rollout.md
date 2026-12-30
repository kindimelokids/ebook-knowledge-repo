---
id: p4-adr-drawn-diagrams.f1-writer-rollout
title: "ADR 0014: the writer strips `diagram` until its own card, and the rollout order names the schema card's place"
phase: 4
agent: architect
status: done
modules: [projects/ebook-generator/adr/0014-drawn-diagrams.md, projects/ebook-generator/prototypes/drawn-diagrams]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-adr-drawn-diagrams
depth: 1
source: review of p4-adr-drawn-diagrams round 2, 2026-12-30
created: 2026-12-30
claimed_by: s-Prashants-MacBook-Pro-0e0fb9a0
claimed_at: 2026-12-30T23:30:05+0530
branch: 
review_round: 2
review_lines: 1
---

# p4-adr-drawn-diagrams.f1-writer-rollout — fix surviving finding: writer-rollout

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

Paste the reviewer's row and its concrete failure from `p4-adr-drawn-diagrams`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 1 | High | projects/ebook-generator/adr/0014-drawn-diagrams.md:67-68, :90, :92 (against ebook-app origin/master `src/modules/writer/schemas.ts:44-53`, `src/modules/book-model/schema-check.ts:345-372`, `src/modules/ai-text/adapters/openai.ts:38-40`) | The H1 fix puts `diagram` on the course `sections` items. But the writer builds its chapter schema by cloning those same items from `bookSchema` and deletes only `figure` (`delete section.properties.figure`). So when the schema card ships 1.2, the writer offers `diagram` at once, whatever upgrade order is followed. The readers table describes `writer/schemas.ts` only as "removes `figure`". The rollout rule ("those readers first, the writer last, so no stored 1.2 document meets a reader that ignores it") does not say where the schema card sits, and does not say the writer must strip `diagram` until its own card. That rule is false as written. | Schema 1.2 merges before the `diagrams` and writer cards. **JSON mode (the default):** the full chapter schema is pasted into the prompt, with `diagram` optional and `params` any object. A mirror chapter's section comes back holding a `diagram`. `generation/attempt.ts:55` then sets `figure` to a picture. Either the figure-must-be-null rule makes `book-model.validate` refuse the version, or, if that rule is not enforced, an unvalidated diagram is stored that `layout` silently ignores. That is the exact case the rollout rule says cannot happen. **Strict mode:** `strictSchema` marks every property required (`out.required = Object.keys(out.properties)`). Every section of every Course book must then carry a `diagram` with free-form params. |

## Reproduction

```sh
# read-only, in ../ebook-app (origin/master c6cbc2b; the reviewer also saw f8c2f1e)
git show origin/master:src/modules/writer/schemas.ts | sed -n 44,53p      # clones CourseBody chapter items, deletes only `figure`
git show origin/master:src/modules/book-model/schema-check.ts | sed -n 365,372p  # strictSchema: out.required = Object.keys(out.properties)
git show origin/master:src/modules/book-model/schema-check.ts | sed -n 19,21p    # ENFORCED: if/then/else listed; dependentSchemas absent
grep -n "writer/schemas.ts\|Rollout order" projects/ebook-generator/adr/0014-drawn-diagrams.md   # in this repo
```

Observed 2026-12-30: `chapterSchema` takes `defs.CourseBody.properties.chapters.items` with `structuredClone`, then
`section.required = section.required.filter((k) => k !== 'figure')` and `delete section.properties.figure`; nothing
else is removed. So any optional property schema 1.2 adds to a section (ADR 0014's `diagram`) reaches the writer's
schema the moment `book-model`'s schema ships, before the readers, `diagrams` or the writer's own card. ADR 0014's
readers table describes `writer/schemas.ts` only as "removes `figure`" and its rollout rule does not place the schema
card. In strict mode `strictSchema` makes every remaining property required.

## Acceptance criteria

Direction, owner-delegated 2026-12-30: recommended option. The card edits ADR 0014 in place (it is still `proposed`).

- [x] AC1 — ADR 0014's readers table marks `writer/schemas.ts:51-52` as **also stripping `diagram`** (its property,
      and any `if`/`then` that names it) until the writer's own diagram card, the same way it strips `figure` today;
      and states that this strip ships **in the schema card itself**, so the reproduction's first command, re-read
      against the ADR, shows no window where the writer offers `diagram`.
- [x] AC2 — The rollout order names the schema card's place: schema 1.2 with the writer strip first, then the readers
      (`layout`, `render`, `validator`, `generation`), then `diagrams`, then the writer last (which removes the strip).
      The class: every other `structuredClone` of a book-schema part into an AI-facing schema in the app (grep
      `writer/`, `validator/judge.ts`, `ai-text/`) is listed with whether a new optional field would leak into it.
- [x] AC3 — Strict mode is shown safe: a stripped property is absent from `properties`, so `strictSchema`'s
      `out.required = Object.keys(out.properties)` cannot make it required. Shown by a committed check in
      `prototypes/drawn-diagrams/` that applies the same clone, strip and required-all rule to the proposed 1.2 section
      shape and fails without the strip.
- [x] AC4 — `known-issues-adr.md` §ADR 0014 round 2, finding 2 is folded: the ADR's shape uses `if`/`then` (in
      `schema-check.ts`'s ENFORCED list), not `dependentSchemas`.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/adr/0014-drawn-diagrams.md` §The diagram data | the defect (readers table, rollout order, the shape) |
| `projects/ebook-generator/adr/known-issues-adr.md` §ADR 0014 round 2, finding 2 | the Medium folded here |
| `../ebook-app` `origin/master`: `src/modules/writer/schemas.ts`, `src/modules/book-model/schema-check.ts` (read-only) | the clone and the strict rule |
| `factory/agents/architect.md` | role |
| `projects/ebook-generator/board/done/p4-adr-drawn-diagrams.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Code in `ebook-app`: the strip itself is built by the schema card the planner seeds after acceptance.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card, prototype) on 2026-12-30, 2 items fixed:
  the rollout order's steps 2 and 3 stated as interleavable (`layout` and `validator` call `diagrams`, so a strict
  "readers, then `diagrams`" could not be built); the writer's line range re-checked at `c6cbc2b` (44-53).

- [x] Round 1 High fixed on 2026-12-30 (owner-delegated 2026-12-30: recommended option): the schema card's strip covers
  every writer schema that clones a book-schema place at its base (`chapterSchema`, `howToSchema` named, plus the grep
  rule); how-to row added to the readers table; the strip is no longer handed to the how-to card; prototype extended to
  how-to steps, tests first (`490e27b8`), 8 pass; the general rule "no writer schema, in JSON or strict mode, contains
  `diagram`" stated as the schema card's test.

| AC | Evidence | Met |
|---|---|---|
| AC1 | ADR 0014 §The diagram data, readers table, rows `writer/schemas.ts:44-53` (`chapterSchema`) and `:146-152` (`howToSchema`, how-to branch `95d10b1`): strip `diagram` and its `if`/`then` in the schema card itself, until the writer's own card; the strip covers every writer schema that clones a place, with a grep rule | yes |
| AC2 | Same section, **Rollout order** (schema with strip, readers, `diagrams`, writer last; guarantee: 1 first, 4 last) and **The same leak elsewhere** (`caseSchema`, `extrasSchema` by reference: would leak, 1.2 adds nothing there; outline, case outline, back cover: no leak; `howToSchema` now stripped by the schema card; picture book: caught by the grep rule; `judge.ts:41` is data) | yes |
| AC3 | **Strict mode is safe** paragraph and E14; `prototypes/drawn-diagrams/writer-strip.test.mjs`, committed before `writer-strip.mjs` (tests first; how-to tests first in `490e27b8`), 8 pass; with a figure-only strip `assertNoDiagramAnywhere` throws for both writer schemas in JSON and strict mode | yes |
| AC4 | ADR shape uses `if`/`then`, with the reason and a pointer to `known-issues-adr.md` §ADR 0014 round 2, finding 2; the prototype's first test asserts no `dependentSchemas` | yes |

## Review

- Reviewer agent: `reviewer-architecture`, Opus 5.5 at `high`. Author: `architect`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-30 (`reviewer-architecture`, Opus 5.5 high)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | projects/ebook-generator/adr/0014-drawn-diagrams.md:111-112, :92, :94-97 (against ebook-app `origin/card/p6-f05-03-write-how-to-book` at 95d10b1, `src/modules/writer/schemas.ts:146-152`) | The ADR says no how-to writer schema exists yet, and hands the job of stripping a step's `diagram` to "the how-to writer card". That card (`p6-f05-03-write-how-to-book`) is in `board/in-progress/` now, with its code pushed. `howToSchema` there clones `HowToBody` chapter items with `structuredClone` and strips only `figure`, which is the same leak this card fixes for courses. That card is built against schema 1.1, where `diagram` does not exist, and ADR 0014 is not in its Files to load, so it cannot strip `diagram` and will not. It will merge long before schema 1.2, which is not even carded yet. The schema card's strip, as the readers table row and rollout step (1) specify it, covers only `chapterSchema`'s course section. So "(1) ... no writer ever offers `diagram`" and "No stored document holds a `diagram` before (4)" are false for how-to books. The AC2 list of leaks was right at `c6cbc2b`, but it assigns the fix to a card that has already been written without it. | Order: p6-f05-03 merges, then schema 1.2 adds `diagram` and its `if`/`then` to `steps` items. I reproduced this in a scratch copy: the prototype's `schema12` plus the same `diagram`/`if`/`then` on `HowToBody` steps, then the branch's clone and strip. **JSON mode:** the how-to step schema offers `diagram`, and the `if`/`then` survives. A step can come back holding a `diagram`, and nothing validates it: readers that are not yet upgraded ignore it, or the figure-must-be-null rule refuses the version. **Strict mode:** `strictSchema` gives step `required` as `['title','text','diagram','figureDescription']`, so every step of every how-to book must carry a free-form `diagram`. This is the original High, moved to the how-to writer. |

Notes:
- AC1-AC4 met for the course writer; the 2/3 interleave accepted (schema first, writer last holds for `chapterSchema`). `schema-check.ts` supports `if`/`then` and refuses `dependentSchemas`.
- Prototype copies match the app at c6cbc2b; book-schema.json byte-identical. 4/4 pass; the strip test fails with a figure-only strip. Tests came first.
````

- Round 2: PASS, 2026-12-30 (`reviewer-architecture`, Opus 5.5 high)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | projects/ebook-generator/adr/0014-drawn-diagrams.md:93 (against ebook-app `origin/card/p6-f05-03-write-how-to-book`, now at 7e7cfba, `src/modules/writer/schemas.ts:146-159`) | The how-to row describes the branch at 95d10b1. That was right when the fix was committed, but the branch moved 22 seconds later. At 7e7cfba, `howToSchema` keeps a list of allowed step properties (`title`, `text`, then `figureDescription`); it no longer deletes only `figure`. Its code comment says schema 1.2's `diagram` is handled. It still does not delete the step's `if`/`then`. So the row's "removes only a step's `figure`", its line range, and "Not handed to the how-to card" are out of date. The row's instruction is still correct: strip a step's `diagram` and its `if`/`then`. | I modelled 7e7cfba's step code on the prototype's `schema12`. In JSON mode the how-to step still carries `if: {required: ['diagram']}` and `then`, so `assertNoDiagramAnywhere` throws. Strict mode is clean. A schema-card author who trusts the code comment could skip the strip. The ADR's test over every exported writer schema (line 99) would then fail in CI, and that is what saves it. Nothing wrong ships: the leftover `if`/`then` does nothing, because `additionalProperties` is false and `figure` is gone. This belongs in known-issues. |
| 2 | Low | projects/ebook-generator/prototypes/drawn-diagrams/writer-strip.mjs:79, writer-strip.test.mjs:73-74 | `writerSchemas` names its two schemas by hand. The test then asserts that the keys equal `['chapterSchema','howToSchema']`, which is always true, so the prototype cannot catch a new writer schema. ADR line 99 correctly asks the schema card's test to cover every exported writer schema. The prototype only models that rule. | A reader of E14 may think the prototype shows that a new writer schema would be caught. It does not; only the schema card's app test can. |

Notes:
- The strip covers `chapterSchema` and `howToSchema`; the grep rule, rollout step 1, the strict-mode text and the general test over every exported writer schema are in place. origin/master c6cbc2b `chapterSchema` matches the row.
- 8/8 prototype tests pass; book-schema.json byte-identical on master and the how-to branch. A figure-only strip fails 3 tests, covering both schemas. Tests came first (490e27b8, then 69728cf6).
- ADR 285 lines with INDEX; adr/INDEX.md updated.
````

- Closure: Passed (round 2 `VERDICT: PASS`), 2026-12-30. Medium 1 folded (coordinator exception to rule 6, 2026-12-30):
  ADR 0014's how-to row now points at the branch at `7e7cfba` (allow-list of step properties, `if`/`then` still left), keeps
  the strip of `diagram` and its `if`/`then`, and says the branch's code comment is not enough. Low 2 filed verbatim in
  `adr/known-issues-adr.md` §ADR 0014 fix card .f1-writer-rollout, round 2, finding 2.

## Handoff log

- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: created by split.sh from p4-adr-drawn-diagrams round 2 (depth 1).
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: claimed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: ADR 0014 edited in place (proposed; 277 lines); `writer-strip.test.mjs` then
  `writer-strip.mjs` in the prototype; app read at `origin/master` `c6cbc2b`, read-only; no Typst run. One deviation from the
  owner-delegated direction, stated in the ADR: steps 2 and 3 of the rollout may interleave, since `layout` and `validator`
  call `diagrams`; steps 1 and 4 stay first and last. Released to review.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 1). AC1-AC4 met; ADR 0014 edited in place
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to in-progress/. round 1 FAIL: how-to writer strip
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: round 1 FAIL (1 High: the how-to writer) recorded; fixed as above; ADR 285
  lines; how-to writer read read-only at `origin/card/p6-f05-03-write-how-to-book` `95d10b1`. Released to review for round 2.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to review/ (round 2). round 1 High fixed; ready for round 2
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: round 2 PASS recorded; Medium 1 folded, Low 2 to known-issues-adr; closed.
- 2026-12-30 s-Prashants-MacBook-Pro-0e0fb9a0: released to done/. round 2 PASS
