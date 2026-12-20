# Templates — INDEX

> Copy the fenced block out of a template file; the prose around it is instructions,
> not part of the artifact. Every template's output is itself index-first.

| # | Template | Used by | Produces |
|---|---|---|---|
| 1 | [task-card.md](task-card.md) | planner, orchestrator | One card in `board/todo/` |
| 2 | [plan-table.md](plan-table.md) | planner | The phase table for one feature |
| 3 | [handoff.md](handoff.md) | every session that stops | `board/HANDOFF.md` |
| 4 | [feature.md](feature.md) | spec-writer | `specs/features/feature-NN-*.md` |
| 5 | [spec.md](spec.md) | spec-writer | `specs/SPEC.md` |
| 6 | [adr.md](adr.md) | architect | `adr/NNNN-*.md` |
| 7 | [bug-card.md](bug-card.md) | monitor, e2e-tester | One bug card in `board/todo/` |
| 8 | [fix-card.md](fix-card.md) | `split.sh` (not written by hand) | One card per Critical/High that survived round 2 |

## Conventions shared by all templates

- **Frontmatter is machine-read.** `factory/scripts/*` parse `id`, `status`,
  `claimed_by`, `claimed_at`, `branch`, `depends_on`, `modules`, `repo`, `phase`, `agent`,
  `depth`, `review_round`, `review_lines`. Keep the keys exact.
- **Dates are absolute** (`2026-12-19`), never "today" or "last week".
- **Every claim that came from research cites it**: `[^src]` → source URL + retrieval date.
- **Unverified things are tagged** `UNVERIFIED`, visibly, in the body.
