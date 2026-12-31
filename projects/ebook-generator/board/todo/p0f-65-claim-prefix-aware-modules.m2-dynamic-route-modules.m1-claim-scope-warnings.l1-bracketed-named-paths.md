---
id: p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules.m1-claim-scope-warnings.l1-bracketed-named-paths
title: "card_named_app_paths keeps bracketed Next.js route segments such as [orderId]"
phase: 0
agent: implementer
reviewer: reviewer-code
status: todo
modules: [factory/scripts/lib.sh, factory/scripts/tests/board-scripts.sh]
depends_on: [p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules.m1-claim-scope-warnings]
milestone: side
repo: knowledge-repo
source: review of p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules.m1-claim-scope-warnings round 1, 2026-12-31 (finding 1, Low)
claimed_by:
claimed_at:
branch:
created: 2026-12-31
---

# p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules.m1-claim-scope-warnings.l1-bracketed-named-paths — card_named_app_paths keeps bracketed Next.js route segments such as [orderId]

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Let `card_named_app_paths` keep bracketed Next.js route segments such as `[orderId]`, so claim.sh's scope check
sees a bracketed path a card names. Finding, verbatim:

> | 1 | Low | factory/scripts/lib.sh `card_named_app_paths` (the filter `tok ~ /[][ <>*?{}()|,;:]/`) | A card's AC or Files-to-load can still not name a bracketed path such as `src/app/orders/[orderId]/page.test.tsx`. The path is dropped before the held check. The card says this is by design and out of scope. | The scope warning never fires for a bracketed path a card names outside its modules. This only loses a warning, never causes a false one. The claim and hold decisions do not change. |

## Acceptance criteria

- [ ] AC1 — `card_named_app_paths` prints a backticked path with paired brackets (`src/app/orders/[orderId]/page.test.tsx`,
  `[[...slug]]`); a pattern with `*`, `<id>`, a space, `{}`, `()`, `|`, `,`, `;`, `:` is still no path. A self-test
  covers both and fails before the fix.
- [ ] AC2 — A claim of a card naming a bracketed test path that its modules do not hold warns "outside its modules" naming
  it, also from a folder holding `src/app/orders/o`; one that its modules hold gives no WARN.
- [ ] AC3 — Every `factory/scripts/tests/*.sh` passes under /bin/bash 3.2.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `factory/scripts/lib.sh` | `card_named_app_paths`, `fm_list` (paired brackets) |
| `factory/scripts/claim.sh` | `scope_warnings`, its reader |

## Out of scope

- Claim and hold decisions: unchanged.

## Pre-flight

- [ ] Checked against the acceptance criteria.

## Review

- Round 1: pending

## Handoff log

- 2026-12-31 coordinator: filed from round 1 of `p0f-65-claim-prefix-aware-modules.m2-dynamic-route-modules.m1-claim-scope-warnings` (Low 1).
