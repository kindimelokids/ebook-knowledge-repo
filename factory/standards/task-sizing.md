# Standard: Task Sizing

## INDEX
1. [The shape of a card](#the-shape-of-a-card) — vertical slice, one behaviour
2. [Hard limits](#hard-limits)
3. [Splitting](#splitting) — how to cut, and how not to
4. [Required fields](#required-fields)
5. [Smells](#smells) — reject these at planning review

## The shape of a card

One card = **one user-visible behaviour, end to end**.

A card that only adds a database table is not a slice. A card that lets a user
save a draft and see it again after reload is a slice, even though it touches
schema, API, and UI. Vertical slices are what make a card reviewable: there is a
behaviour to accept, not a layer to admire.

Exceptions, which must be named as such in the card: pure research, pure
documentation, pure cleanup, and prototypes for risky assumptions.

## Hard limits

- **≤ ~1 day** of one session's work. If you cannot describe how it finishes in
  one sitting, it is too big.
- **One feature file = one planning session.** Do not plan two features at once.
- **≤ ~5 acceptance criteria.** More than that is usually two cards.
- **Modules touched: as few as possible**, and always enumerated.

## Splitting

Cut by **behaviour**, then by **data path**, then by **surface**:

1. Behaviour — "create a book" and "edit a book" are two cards.
2. Data path — "happy path" and "handles provider timeout" can be two cards.
3. Surface — "API accepts it" and "UI exposes it" can be two cards, if the first
   is independently verifiable (a test is a verification; an unused endpoint is not).

Do **not** cut by layer ("schema card", "API card", "UI card"). That produces
cards that cannot be reviewed or merged independently and that all touch the
same modules.

When a card splits mid-flight, it becomes `feature-N.1` / `feature-N.2`, both
carrying the original card's handoff log.

## Required fields

Every card (see `factory/templates/task-card.md`) must carry:

- `Card id`, `Agent`, `Phase`
- `Modules touched` — the exclusivity key the planner schedules on
- `Files to load` — the exact context budget for the session
- `Depends on` — card ids that must be in `done/` first
- `Acceptance criteria` — observable, each independently checkable
- `Handoff log` — appended to on every release

A card missing any of these is a **High** finding at plan review.

## Smells

Reject at plan review:

| Smell | Why it fails |
|---|---|
| "Implement the backend" | Not a behaviour; unbounded |
| "Refactor X" with no behaviour change and no card citing the pain | Unverifiable, unbounded |
| Two cards in the same parallel phase listing the same module | Breaks module exclusivity |
| Acceptance criteria like "works well", "is fast", "looks good" | Not observable |
| `Files to load` listing a whole directory | Context budget is not a budget |
| No `Depends on` on a card that obviously needs a schema that does not exist | Will block mid-flight |
