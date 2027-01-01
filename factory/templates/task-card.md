# Template: Task Card

## INDEX
1. [The template](#the-template) — copy this
2. [Field rules](#field-rules) — what the scripts read, what reviewers check
3. [Worked example](#worked-example)

See [`standards/task-sizing.md`](../standards/task-sizing.md) for what belongs in one card.

## The template

```markdown
---
id: <phase>-<nn>-<slug>
title: <one user-visible behaviour, imperative>
phase: <0-8>
agent: <agent name from factory/agents/>
status: todo            # todo | in-progress | review | blocked | done
modules: []             # exclusivity key; [] only for docs/research cards
depends_on: []          # card ids that must be in done/ first
repo: knowledge-repo    # knowledge-repo | ebook-app | both
claimed_by:
claimed_at:
branch:
created: <YYYY-MM-DD>
---

# <id> — <title>

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

<2-4 sentences. What a user (or the next session) can do after this card that
they could not before. Not how.>

## Acceptance criteria

- [ ] AC1 — <observable: given <input>, when <action>, then <output>>
- [ ] AC2 —
- [ ] AC3 —

## Files to load

| Path | Why |
|---|---|
| factory/agents/<agent>.md | role |
| factory/standards/<...>.md | rule this card is graded against |
| <artifact path> | the thing being produced or changed |

Name a section (`file.md §Heading`, or a line range) wherever the whole file is not needed: this
table is the context budget. Keep command output short too: `head`, `grep -n` or `sed -n` ranges,
never a whole-file dump of a file over 100 lines.

## Out of scope

- <explicitly deferred thing> → follow-up card <id or "none yet">

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-<kind>.md`'s checklist (two kinds: name both) on <date>, <n> items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | <file:line, or the command and its result> | <yes/no> |

`release.sh <id> review` refuses without the ticked line, and also refuses a missing table or a
missing `ACn` row (`| AC1 |`, `| AC1, AC2 |` and `` | `AC1` | `` each count); the reviewer checks the table, one row
per AC. A review round is expensive and there are only two — see
`standards/review-loop.md#pre-flight`. A code card: run
`factory/scripts/pre-review.sh <id> <app-worktree> --write`. It runs the card's tests and writes
the AC table, the review tier and its output here, and a handoff line; fill every `?` it leaves and
delete the skeleton table above.
Then name the branch's full-suite CI run that shows Success on the head you send: `CI: <run URL>, <sha>`.

## Review

- Reviewer agent: `reviewer-<kind>`
- Round 1: <PASS | FAIL | BLOCKED>, <YYYY-MM-DD>

<the reviewer's verdict block, pasted whole: standards/review-loop.md#the-verdict>

- Fix: <one row per Critical/High: reproduced / changed / verified>
- Round 2: <only after a round-1 FAIL: the same again, from a fresh reviewer>

If Critical/High survive round 2 the card **splits** rather than blocking:
`factory/scripts/split.sh <id> <slug-per-finding>`. A code card that passed closes with
`release.sh <id> done --merge`, which adds its `- Closure:` line here, naming the merge commit
and the suite that ran on it.

## Handoff log

- <YYYY-MM-DD> <session-id>: claimed.
- <YYYY-MM-DD> <session-id>: done <X>. Next: <Y>.
```

## Field rules

| Field | Rule |
|---|---|
| `id` | `<phase>-<nn>-<slug>`, e.g. `p1-03-research-pdf-rendering`. Unique forever; ids are never reused. |
| `modules` | Every module the card may edit, as `[a, b]` or with one `- a` per line. The planner schedules on this, and `claim.sh` refuses a card whose module is in use. Under-declaring it is a process violation, not an oversight. |
| `depends_on` | `claim.sh` refuses to claim until each listed id is in `done/`. |
| `repo` | Which working tree the session touches. `both` means the card changes docs *and* code. |
| `claimed_by/at/branch` | Written by `claim.sh`. Never hand-edit. `branch` stays empty on a `knowledge-repo` card. |
| `review_round` | Written by `release.sh`: the round this card is in, or last had. Absent before the first review. Never hand-edit. A round that nobody graded is given back, so a number can come twice, each time with a `- Round <n>:` line of its own. |
| `review_lines` | Written by `release.sh`: how many `- Round <n>:` lines of this round the card had on entering `review/`. If one goes missing, or there is one more, nothing moves. Never hand-edit. |
| Review | How a verdict is recorded is defined once, in [`review-loop.md`](../standards/review-loop.md#the-verdict). |
| Acceptance criteria | Each must be checkable by someone who did not write the card. "Fast", "clean", "nice" are rejected at plan review. |
| `Files to load` | The whole context budget. If the real answer is "a directory", the card is too big. |
| Handoff log | Append-only. Never rewrite history here; a wrong earlier line gets a correcting line below it. |

## Worked example

```markdown
---
id: p1-03-research-pdf-rendering
title: Research PDF rendering options for serverless, with sources
phase: 1
agent: researcher
status: todo
modules: []
depends_on: []
repo: knowledge-repo
created: 2026-12-19
---
```
with AC1 = "research/pdf-rendering.md exists, opens with a priority-sorted INDEX,
and every claim has a source URL + retrieval date or an `UNVERIFIED` tag".
