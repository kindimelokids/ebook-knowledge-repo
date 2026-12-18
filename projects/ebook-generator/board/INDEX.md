# board/ — INDEX

> The board is the lock table. A card's **column is its state**, and a pushed
> commit moving it is the only valid way to change that state.

| # | Read it when | Path |
|---|---|---|
| 1 | Starting or resuming a session | [HANDOFF.md](HANDOFF.md) |
| 2 | Looking for work | `todo/` |
| 3 | Checking what is in flight | `in-progress/` |
| 4 | Reviewing, or waiting on a review | `review/` |
| 5 | Something needs Amit | `blocked/` |
| 6 | History / what is finished | `done/` |
| 7 | Phase 0 dry-run evidence | [dry-run-report.md](dry-run-report.md) |
| 8 | Phase 0 factory review (both rounds) | [factory-review.md](factory-review.md) |

## Columns

| Column | Means | Entered by |
|---|---|---|
| `todo/` | Available. Dependencies may still be unmet — `claim.sh` checks. | planner, orchestrator, `release.sh ... todo` |
| `in-progress/` | Claimed by exactly one session; `claimed_by` says who. | `claim.sh`, or `release.sh ... in-progress` after a round-1 FAIL |
| `review/` | Author work complete, awaiting an independent reviewer. | `release.sh ... review` |
| `blocked/` | Round-2 Critical/High survived, or an external blocker. Needs Amit. | `release.sh ... blocked -m "reason"` |
| `done/` | Review PASS, definition of done met, cleanup complete. | `release.sh ... done`, from `review/` only |

Legal transitions:

```
todo -> in-progress -> review -> done
  ^             ^         |
  |             +---------+     round-1 FAIL: fix Critical/High, re-review
  |
  +-- blocked                   Amit resolved it: release.sh <id> todo -m "<resolution>"

  in-progress | review -> blocked   needs Amit; reason required
  in-progress | review -> todo      abandoned cleanly; claim dropped
```

`blocked/` is an escalation, not a grave — a resolved card returns to `todo/`
keeping its id and its handoff log. No other column is reachable from `blocked/`.

## Rules

- **Never move a card by hand.** Use `factory/scripts/claim.sh` / `release.sh`.
  They enforce the order of operations that makes the claim safe.
- `claim.sh` refuses a card whose `depends_on` ids are not all in `done/`.
- `release.sh ... done` refuses any card that is not in `review/` with a recorded
  `VERDICT: PASS` on it. There is no path from `in-progress/` straight to `done/`.
- `release.sh ... blocked` requires a reason.
- A claim older than 24h is stale; `cleanup.sh` lists it. Breaking a stale claim
  is deliberate and recorded (`--force-stale`), never automatic.
- Card ids are never reused, in any column, ever.

## Naming

`<phase>-<nn>-<slug>.md` — e.g. `p1-03-research-pdf-rendering.md`.
Bugs: `bug-<nnn>-<slug>.md`. Feature build cards: `f<NN>-<nn>-<slug>.md`.
