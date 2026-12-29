# projects/ebook-generator — INDEX

> Everything specific to the AI ebook generator. The reusable machinery is in
> `factory/`; nothing product-specific belongs there.

| # | Path | Read it when | Phase | Status |
|---|---|---|---|---|
| 1 | [board/HANDOFF.md](board/HANDOFF.md) | **Every session, first.** Current state and next action. | — | live |
| 2 | [board/](board/INDEX.md) | Taking, moving, or counting work. | — | live |
| 3 | [research/](research/INDEX.md) | You need a fact about the domain. `research/INDEX.md` first. | 1 | verified; Phase 1 gate passed 2026-12-21 |
| 4 | [specs/](specs/INDEX.md) | You need to know what v1 does. `specs/SPEC.md`, then `specs/features/`. | 2 | signed off; Phase 2 gate passed 2026-12-23 |
| 5 | design/ | You need the UI (`design/app/`) or a book theme (`design/book-themes/`). | 3 | empty |
| 6 | adr/ | You need to know why something is built this way. | 4 | 0001 proposed |
| 7 | architecture/ | Module boundaries, schemas, measured cost model. | 4 | module map |
| 8 | prototypes/ | You need the evidence behind an ADR, or want to re-run it. | 4 | page-fit |
| 9 | [plans/](plans/INDEX.md) | You need a feature's phase table, or which cards may run side by side. | 5 | core planned: nine plans (f01-f05, f08, f09, f11, f12), coordinator edits by `p5-10` |
| 10 | e2e/ | You need which flows were walked in the real app, and the evidence. | 7 | not created yet |

Each directory gets its own `INDEX.md` with its first document; `cleanup.sh` reports one
without it.

## Product in one paragraph

A Next.js app on Vercel that generates sellable ebooks from a form (topic, page
count, book type, tier, optional QnA / MCQs / tips / worksheets / image uploads).
The AI produces **content JSON only**; deterministic per-book-type templates do
all layout, so consistency is a property of construction rather than of
prompting. Books are stored as structured JSON plus a rendered PDF, versioned per
user, downloadable from "My Library". Both Amit (admin, sells books) and public
SaaS users (logins, tiers, payments) use it. Full requirements: `KICKOFF.md` §6.

## Locked decisions

`KICKOFF.md` §3 is the Decisions log. It is **never re-asked**. Decisions made
after kickoff are recorded in `board/HANDOFF.md` and, when they constrain the
build, as an ADR in `adr/`.

## Open risks (hypotheses, not facts — KICKOFF §9)

| # | Risk | Resolved in |
|---|---|---|
| 1 | Long generation vs Vercel function time limits | Phase 1 research → Phase 4 prototype |
| 2 | Headless-Chrome PDF rendering on Vercel | Phase 1 research → Phase 4 prototype |
| 3 | Whether ≈₹20/book is achievable at the Basic tier | Phase 4 measured cost model |
| 4 | Image style consistency across a whole book | Phase 1 research → Phase 4 prototype |
| 5 | Payment provider fit for India + international | Phase 1 research → Phase 4 ADR |
| 6 | Legal/disclaimer requirements for AI medical/legal/financial content | Phase 1 research |

Every one of these is `UNVERIFIED` until a committed source or measurement says
otherwise. Do not design as if any of them is settled.
