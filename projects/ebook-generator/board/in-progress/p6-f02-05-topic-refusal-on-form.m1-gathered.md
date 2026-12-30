---
id: p6-f02-05-topic-refusal-on-form.m1-gathered
title: "Topic refusal on the form: composition that can be retried, wiring placement, a final-looking refusal"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/src/app/new/actions.ts, ebook-app/src/app/composition.ts, ebook-app/src/app/ai.ts, ebook-app/src/app/local-ai.ts, ebook-app/src/modules/ui-kit, ebook-app/src/modules/orders/order-form.tsx, ebook-app/test/orders-topic-refusal.test.ts, ebook-app/test/ui-kit.test.ts]
depends_on: [p6-f02-05-topic-refusal-on-form, p6-f02-08-form-complete-and-pages, p6-f02-17-local-order-makes-the-book]
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-ab3cb2d4
claimed_at: 2026-12-30T22:06:33+0530
branch: card/p6-f02-05-topic-refusal-on-form.m1-gathered
created: 2026-12-29
milestone: side
---

# p6-f02-05-topic-refusal-on-form.m1-gathered — Topic refusal on the form: composition that can be retried, wiring placement, a final-looking refusal

Implementer effort: Sonnet high. Reviewer: reviewer-code, Opus medium.

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Source: `p6-f02-05-topic-refusal-on-form` round 1 (FAIL on Highs 1-2, fixed on that card), Mediums 3, 5 and 6, verbatim
on its card. Mediums 4 (fixed there), 7 and Low 8 are not here: 7 and 8 are map and surface syncs, in
`architecture/known-issues-architecture-part2.md` §p6-f02-05-topic-refusal-on-form round 1, findings 7 and 8.

## Acceptance criteria

- [ ] AC1 — Finding 3 (Medium) — `src/app/composition.ts:19-28` — `connect(url)` runs before `makeAi`. If anything after `connect` throws, `composed` is reset but the pool stays open. Every later request then throws "already connected", which contradicts the docstring's "the next request tries again" and hides the real cause. `/refused-topics` needs no AI, yet it awaits the whole composition. Concrete failure: Scratch script, `DATABASE_URL` set and no AI key, `composition()` called 3 times: `1 No API key for deepseek: set DEEPSEEK_API_KEY or AI_API_KEY.`, `2 The database is already connected.`, `3 The database is already connected.`. A deploy missing an AI setting therefore starts (ADR 0004 says start-up should stop), serves `/refused-topics` as an error on every request, and its logs no longer name the setting. Fix by connecting `db` only once everything that can fail has been built or by closing the pool on a failed build, and by letting `/refused-topics` wait for the database alone; a test calls `composition()` three times with no AI key and sees the same error naming the setting each time.
- [ ] AC2 — Finding 5 (Medium) — `src/app/composition.ts, src/app/ai.ts, src/app/local-ai.ts` — Not a breach today: A22 holds `src/app` whole, and the map's `app` row "wires everything". But ADR 0011 (proposed) puts composition in `_wiring/orders.ts` and `_wiring/content-policy.ts`, and names this card as their first holder. Its Decision 2 lists every glue file allowed directly in `src/app`, and these three are not in it. This file also does `db.connect`, which under that ADR is per-process start-up work (the worker connects too). Concrete failure: Once ADR 0011 is accepted, `p6-f02-11` creates `_wiring/orders.ts`. Either a second `orders` instance is built beside `composition.ts` (against "two routes never both build an instance"), or that card has to move these files. A `_wiring` file that calls `connect` would also throw "already connected" in the worker. Do this only if ADR 0011 is accepted by the time this card is claimed; otherwise leave the files and say so in the handoff log.
- [ ] AC3 — Finding 6 (Medium) — `src/modules/orders/order-form.tsx:203-215` — Design A07 `#s-recov` draws the refusal as `notice err` with `btn soft sm`. The build uses `Notice tone="warn"` with `btn ghost`, because `ui-kit` (not in `modules:`) has no `err` tone. Concrete failure: The final refusal looks the same (orange warning) as the retryable "could not run". Nothing on screen tells the user that one outcome is final and the other is "try again". A `ui-kit` card is needed. Add an `err` tone (and a soft link button) to `ui-kit`'s `Notice`, and draw the refusal with it, leaving "could not run" as `warn`.
- [ ] AC4 — Round 2 Finding 1 (Medium) — `src/app/new/actions.ts:21-22; test/orders-topic-refusal.test.ts` — No test covers the new "missing category" branch: when the category is not in `refusedTopicsIn(lang)`, the action throws and the form shows "try again". A mutant that replaces the `throw` with `return answer` (which brings back draft's book-language reason) passes the whole card file. The throw also comes after `draft` stored the row, so the client never gets `orderId`, and a retry stores a second draft. Today no failure is realistic: `checkTopic` and `refusedTopics` read the same `policy_refused_topics` table. Concrete failure: A policy row removed between `draft` and the lookup gives an orphan draft row. With the mutant, it also puts a book-language reason on the page, and no test catches it. By hand on the tip (lookup forced to miss): a hi page with an en book shows the Hindi "हम आपके विषय की जाँच नहीं कर सके… कृपया फिर से कोशिश करें।", an en page with a hi book shows the English "We could not check your topic… Please try again.", and the topic and book language are kept.

## Files to load

| Path | Why |
|---|---|
| `ebook-app/src/app/composition.ts`, `ai.ts`, `local-ai.ts` | AC1, AC2 |
| `ebook-app/src/modules/ui-kit` | AC3 |
| `ebook-app/src/modules/orders/order-form.tsx` | AC3 |
| `ebook-app/test/orders-topic-refusal.test.ts`, `ebook-app/test/ui-kit.test.ts` | the tests |
| `board/done/p6-f02-05-topic-refusal-on-form.md` (or `review/`) | §Review round 1, findings 3, 5, 6 |
| `adr/0011-app-route-split.md` Decision 2 | AC2 |

## Out of scope

- The map and surface syncs (findings 7, 8): `known-issues-architecture-part2.md`.
- `test/helpers/conditionals.ts` `KNOWN`: if AC3 adds or changes a conditional that draws words, this card is stopped and re-cut to name it.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-29 implementer: filed from `p6-f02-05-topic-refusal-on-form` round 1 Mediums 3, 5, 6 (coordinator decision). `modules:` adds `local-ai.ts` (finding 5 names it) and the two test files the ACs need.
- 2026-12-29 implementer: AC4 added from `p6-f02-05-topic-refusal-on-form` round 2 (PASS), finding 1 (Medium), verbatim; `ebook-app/src/app/new/actions.ts` added to `modules:` (the finding's file).
- 2026-12-30 coordinator: now depends on `p6-f02-08-form-complete-and-pages`. Both edit `orders-topic-refusal.test.ts`, `ui-kit` and `src/app/new/actions.ts`, so they run one after the other. Rebase over f02-08's changes to `askToGoOn`.
- 2026-12-30 s-Prashants-MacBook-Pro-a20c58c3 (planner, `p5-replan-milestones-a-f`): `milestone: side`. `depends_on` adds `p6-f02-17-local-order-makes-the-book`, the last A card on `src/app` and `orders`, so this hardening runs after A on them (collision check, `plans/milestones.md` §A); its findings do not change A's behaviour. No criterion changed.
- 2026-12-30 s-Prashants-MacBook-Pro-ab3cb2d4: claimed.
