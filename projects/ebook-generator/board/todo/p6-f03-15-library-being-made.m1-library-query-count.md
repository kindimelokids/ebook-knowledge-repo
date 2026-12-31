---
id: p6-f03-15-library-being-made.m1-library-query-count
title: "My Library reads a fixed number of queries per view, and only each book's newest title"
phase: 6
agent: implementer
reviewer: reviewer-code
status: todo
modules: [ebook-app/src/modules/orders, ebook-app/src/modules/library, ebook-app/src/app/library]
depends_on: [p6-f03-15-library-being-made.f1-iso-times-and-loose-asserts]
milestone: C
repo: ebook-app
claimed_by:
claimed_at:
branch:
created: 2026-12-31
---

# p6-f03-15-library-being-made.m1-library-query-count — My Library reads a fixed number of queries per view, and only each book's newest title

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Follow-up of `p6-f03-15-library-being-made` round 1, Medium 4 and Low 9, verbatim:

> | 4 | Medium | src/modules/orders/orders.ts:316-330; src/app/library/page.tsx:22-28 | N+1 queries with no limit. `listFor` calls `generation.status` (2 queries) for every accepted order the user has ever placed, all at once (`Promise.all`), with no paging. The page then calls `orders.order` (3 more queries) for each book being made, and never uses `listFor`'s `state`. | A user with K orders costs 2K+1 queries, plus 3 per book being made, on every view of My Library. f01 sends every sign-in to that page. No failure at milestone B's numbers. Follow-up card. |

> | 9 | Low | src/modules/library/library.ts:250-255 | `list` reads `content -> 'cover' ->> 'title'` from every version of every book, although only each book's newest title is used. | Every view loads each version's whole content JSON, and this grows with the number of versions. No failure at B's sizes. |

## Acceptance criteria

- [ ] AC1 — Given a user with K accepted orders and B books being made, when My Library is viewed, then the queries it makes do
  not grow with K or B beyond a bound stated in the test (status read in one query for all the user's jobs, or the page reads
  each book being made's stage once, not twice), and `listFor` keeps the map's row-6 shape (Medium 4).
- [ ] AC2 — Given a book with many versions, then `library.list` reads each book's newest cover title alone, not every version's
  content, and answers as before (Low 9).
- [ ] AC3 — The tests of `p6-f03-15-library-being-made` pass unchanged.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `projects/ebook-generator/architecture/module-map.md` §Modules (rows `library`, `orders`, `generation`) | interfaces; `generation.status` is `generation`'s, not this card's |
| `projects/ebook-generator/board/done/p6-f03-15-library-being-made.md` §Review | the findings and the page as built |

## Out of scope

- A batch `generation.status` call: `generation` is not in this card's modules; if AC1 needs one, release to `todo/` for a re-cut.
- Paging My Library.

## Pre-flight

- [ ] Checked against the acceptance criteria.

## Review

- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-f3ccb5d7: filed from `p6-f03-15-library-being-made` round 1, Medium 4 and Low 9 (coordinator instruction).
