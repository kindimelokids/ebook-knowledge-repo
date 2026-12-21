# board/ — INDEX

> The board is the lock table. A card's **column is its state**, and a pushed
> commit moving it is the only valid way to change that state.

| # | Read it when | Path |
|---|---|---|
| 1 | Starting or resuming a session | [HANDOFF.md](HANDOFF.md) |
| 2 | Looking for work | `todo/` |
| 3 | Checking what is in flight | `in-progress/` |
| 4 | Reviewing, or waiting on a review | `review/` |
| 5 | Waiting on something outside the factory | `blocked/` — **external dependencies only** |
| 6 | History / what is finished | `done/` |
| 7 | Phase 0 dry-run evidence | [dry-run-report.md](dry-run-report.md) |
| 8 | Phase 0 factory review (both rounds) | [factory-review.md](factory-review.md) |
| 9 | Whether a tool other than Claude Code can run the factory (`p0f-47`) | [any-tool-dry-run-report.md](any-tool-dry-run-report.md) |

## Columns

| Column | Means | Entered by |
|---|---|---|
| `todo/` | Available. Dependencies may still be unmet — `claim.sh` checks. | planner, orchestrator, `release.sh ... todo` |
| `in-progress/` | Claimed by exactly one session; `claimed_by` says who. | `claim.sh`, or `release.sh ... in-progress` after a round-1 FAIL or a BLOCKED |
| `review/` | Author work complete, awaiting an independent reviewer. | `release.sh ... review` |
| `blocked/` | **An external dependency only** — never a review outcome. | `release.sh ... blocked --external -m "reason"` |
| `done/` | Review PASS, **or** a recorded split / accepted limitation. Definition of done met; cleanup follows at once ([closing order](../../../factory/standards/definition-of-done.md#closing-order)). | `release.sh ... done`, from `review/` only |

Legal transitions:

```
todo -> in-progress -> review -> done
  ^             ^         |  \
  |             +---------+   \  round-2 FAIL: split.sh -> fix cards in todo/,
  |      round-1 FAIL: fix     \                this card closes to done/
  |      Critical/High          +-> todo/  <new fix card, fresh 2 rounds>
  |
  +-- blocked        EXTERNAL dependency only; resolved: release.sh <id> todo -m "..."

  in-progress | review -> todo      abandoned cleanly; claim dropped
  review -> in-progress             also after BLOCKED: the round is given back
```

**No review outcome reaches `blocked/`.** A Critical/High surviving round 2 becomes
its own card via `split.sh` and the parent closes with the scope that passed; at
depth 2 the finding is accepted, recorded as a `risk-` card, and work proceeds.
`blocked/` is only a dependency outside the factory's reach, and `release.sh`
demands `--external` to enter it.

## Rules

- **Never move a card by hand.** Use `factory/scripts/claim.sh` / `release.sh`.
  They enforce the order of operations that makes the claim safe.
- `claim.sh` refuses a card whose `depends_on` ids are not all in `done/`, and one whose
  `modules` are held by a card in `in-progress/` or `review/`.
- `release.sh` counts review rounds on the card (`review_round`) and refuses a third. A card
  leaves `review/`, for any column, only with a verdict for its round or with
  `--ungraded -m "why"` if nobody graded it ([review-loop.md](../../../factory/standards/review-loop.md#the-loop)).
- `release.sh ... done` refuses any card that is not in `review/` carrying either a
  recorded `VERDICT: PASS`, a `round 2 outcome: SPLIT`, or a
  `round 2 outcome: ACCEPTED LIMITATION`. There is no path from `in-progress/`
  straight to `done/`. What each closure must leave behind is in
  `factory/standards/definition-of-done.md#the-three-closures`.
- `release.sh ... review` refuses a card with no completed **pre-flight**.
- `release.sh ... blocked` requires `--external` **and** a reason, and rejects a
  reason that reads like a review outcome. A failed review splits; it never parks.
- A claim older than 24h is stale; `cleanup.sh` lists it. Breaking a stale claim
  is deliberate and recorded (`--force-stale`), never automatic.
- Card ids are never reused, in any column, ever.

## Naming

`<phase>-<nn>-<slug>.md` — e.g. `p1-03-research-pdf-rendering.md`.
Bugs: `bug-<nnn>-<slug>.md`. Feature build cards: `f<NN>-<nn>-<slug>.md`.
Fix cards from a split: `<parent-id>.f<n>-<slug>.md`, carrying `parent` and `depth`.
Accepted limitations: `risk-<nnn>-<slug>.md`.
