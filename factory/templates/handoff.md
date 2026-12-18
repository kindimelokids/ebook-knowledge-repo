# Template: Handoff

## INDEX
1. [The template](#the-template) — copy this into `board/HANDOFF.md`
2. [Rules](#rules) — who writes it and when
3. [What a resuming session does with it](#what-a-resuming-session-does-with-it)

## The template

```markdown
# HANDOFF — <project>

> Written for a session that knows nothing. Read this top-down, then the board.
> Last updated: <YYYY-MM-DD> by <session-id>

## INDEX
1. [State right now](#state-right-now) — one paragraph, read first
2. [Next action](#next-action) — the single thing to do next
3. [Board snapshot](#board-snapshot) — counts per column
4. [Done so far](#done-so-far) — by phase
5. [Decisions made since KICKOFF](#decisions-made-since-kickoff)
6. [Open risks / blocked](#open-risks--blocked)
7. [Known gaps and deferred work](#known-gaps-and-deferred-work)

## State right now

<One paragraph. What phase, what just finished, what is in flight, what is blocked.>

## Next action

1. <Exact first command or card id for the next session.>
2. <Second, if the first is trivially short.>

## Board snapshot

| Column | Count | Cards |
|---|---|---|
| todo | n | id, id |
| in-progress | n | id (session, since date) |
| review | n | id |
| blocked | n | id — one-line reason |
| done | n | — |

## Done so far

| Phase | Output | Where | Gate status |
|---|---|---|---|
| 0 | ... | ... | passed <date> |

## Decisions made since KICKOFF

| Date | Decision | Why | Recorded in |
|---|---|---|---|

## Open risks / blocked

| # | Risk or blocker | Affects | Who decides |
|---|---|---|---|

## Known gaps and deferred work

- <thing deliberately not done> → card <id> / not yet carded
```

## Rules

- **Every session that stops updates `board/HANDOFF.md`** — finished, blocked, or
  out of context. A session that stops without updating it has lost its state.
- Written for a reader with **zero context**: no "as discussed", no pronouns
  pointing at the chat.
- `Next action` is **one** thing. If you cannot name one, the honest next action
  is "Amit decides X".
- Absolute dates only.
- It is a **snapshot, not a log**. Rewrite sections; do not append forever. The
  append-only history lives in card handoff logs and git.
