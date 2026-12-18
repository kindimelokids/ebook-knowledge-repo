---
id: p0-00-factory-build
title: Build the Phase 0 software factory
phase: 0
agent: orchestrator
status: blocked
modules: []
depends_on: []
repo: both
created: 2026-12-19
claimed_by: phase-0-setup
claimed_at: 2026-12-19T02:41:24+0530
branch: card/p0-00-factory-build
---

# p0-00-factory-build — Build the Phase 0 software factory

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Review](#review) — **round 2 FAILED; escalated**
4. [What Amit must decide](#what-amit-must-decide)
5. [Files to load](#files-to-load)
6. [Handoff log](#handoff-log)

## Goal

Deliver KICKOFF.md section 8 in full: the router, standards, templates, agents,
skills, scripts, the app-repo wiring, the board, the dry run, the independent
review, and the Phase 1 cards.

Filed retroactively so the Phase 0 work carries a card and an audit trail, as
every other piece of work in this factory must.

## Acceptance criteria

- [x] AC1 — File tree proposed and approved before writing.
- [x] AC2 — `CLAUDE.md` is a router under 60 lines (51).
- [x] AC3 — All 7 standards, 7 templates, 6 skills, 18 agents, 5 scripts exist.
- [x] AC4 — `ebook-app` wired: `CLAUDE.md` + `permissions.additionalDirectories` + agents symlink.
- [x] AC5 — Dry run with 2 parallel sessions passed; evidence in `dry-run-report.md`.
- [x] AC6 — 8 Phase 1 cards in `todo/`.
- [ ] AC7 — **Independent review passed.** Round 1 FAIL (1 Critical, 5 High) → fixed.
      Round 2 **FAIL**: 2 High survived. This criterion is not met.

## Review

- Reviewer agent: independent subagent, read-only, one per round
- **Round 1: FAIL** — 2026-12-19. 1 Critical, 5 High, 11 Medium, 3 Low.
  Critical and all 5 High fixed and verified by test. 14 Medium/Low carded as `p0f-*`.
- **Round 2: FAIL** — 2026-12-19, fresh reviewer. **2 High survived.** Per
  `factory/standards/review-loop.md` there is no round 3: this card is blocked
  and escalated to Amit.

### Surviving High findings, verbatim

**H1 — `factory/scripts/lib.sh:18-21` (with `release.sh:49-51`): the default
session identity changes on every invocation, so a claim holder can never release
its own card.**

> Following CLAUDE.md "Taking work" and README §The loop with no env set:
> `factory/scripts/claim.sh p1-01` stamps `claimed_by: Ashishs-MacBook-Air-81332`;
> the next command `factory/scripts/release.sh p1-01 review` runs as a new PID and
> dies `card 'p1-01' is claimed by '…81332', not you (…81341)`. `--force-stale`
> also refuses (`not stale (>24h)`) and hand-moving is forbidden, so the card
> cannot leave `in-progress/` at all.

Independently reproduced while triaging: three consecutive `session_id()` calls
returned `…-82137`, `…-82146`, `…-82155`. The default is `hostname-$$`, and `$$`
is the PID of each script run. **Every dry-run and fix test set `FACTORY_SESSION`
explicitly, which is exactly why neither the dry run nor round 1 caught this.**
A first-time user who follows the documented commands gets a card wedged in
`in-progress/` on their first claim.

**H2 — `factory/standards/definition-of-done.md:24-28`: round-1 finding 6
survives here. The Research gate still requires `verification-log.md` for every
research card.**

> `p1-01` is the first claimable Phase 1 card. Its reviewer follows
> `skills/review/SKILL.md` ("Check the artifact's gate in definition-of-done.md");
> item 4 is unmet because `research/verification-log.md` is `p1-07`'s output and
> `claim.sh` refuses `p1-07` until `p1-01`…`p1-06` are in `done/`. A reviewer
> agent file does not override a standard.

Confirmed: only `reviewer-research.md` was re-scoped. The patch that was meant to
re-scope `definition-of-done.md` aborted partway on an earlier assertion and the
remaining edits in it never ran, so **`factory-review.md` recorded a fix that was
never applied**. Phase 1 still deadlocks on its first card.

## What Amit must decide

Both findings are small, understood, and have a verified reproduction. The loop
forbids fixing them in a third round. The decision is **how** they get fixed:

| Option | Meaning |
|---|---|
| **A (recommended)** | Authorise two new cards, each fixed and reviewed on its own. Keeps the rule intact and gives each fix a real review. |
| **B** | Waive the two-round limit for Phase 0 only, as a one-off, and fix in place. Faster, but the first thing the factory does is break its own core rule. |
| **C** | Accept Phase 0 as-is and require every session to export `FACTORY_SESSION` and ignore DoD item 4. Not recommended: both are silent traps. |

Phase 1 should not start until this is resolved — H2 deadlocks its first card.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/factory-review.md` | both rounds, and the fixes |
| `projects/ebook-generator/board/dry-run-report.md` | the dry-run gate evidence |
| `KICKOFF.md` §5, §8 | the rule and the checklist |

## Handoff log

- 2026-12-19 phase-0-setup: filed retroactively for the Phase 0 build.
- 2026-12-19 phase-0-setup: claimed.
- 2026-12-19 phase-0-setup: released to review/. Phase 0 build complete; sent for independent review
- 2026-12-19 phase-0-setup: released to blocked/. round 2 FAIL: 2 High survived (session identity per-invocation; DoD research gate still unscoped). No round 3 per review-loop.md. Amit to choose how the fixes are authorised.
