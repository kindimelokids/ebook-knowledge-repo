# Standard: Index-First Documents

## INDEX
1. [The rule](#the-rule)
2. [What priority-sorted means](#what-priority-sorted-means)
3. [Shape](#shape)
4. [Size limits and splitting](#size-limits-and-splitting)
5. [Why](#why)

## The rule

**Every document in this repo opens with a priority-sorted INDEX.**

No exceptions for research, specs, ADRs, standards, agent files, skills, plans,
or handoffs. Short documents get a short index; they still get one.

## What priority-sorted means

Sorted by **how likely a session is to need that section**, not by narrative
order and not alphabetically. The thing most readers need goes first. A section
that only matters in a rare branch goes last, even if it is logically "step 2".

Each entry says *when* to load it, not just what it contains:

```
2. [claim-protocol.md](claim-protocol.md) — read before taking any work
```

## Shape

```markdown
# <Title>

## INDEX
1. [Section](#anchor) — one clause on when you need it
2. [Section](#anchor) — one clause on when you need it
```

For a document that is itself an index of other files (a directory `INDEX.md`),
use a table with a `Read it when` column and a line count, so a session can
budget context before opening anything. Write the count exactly, or as `~N` if within 10%
is enough, or `—` for none. Give the document a cell of its own with only its link, or the
count is checked against the first link in the row. `cleanup.sh` reports a wrong count, one it
cannot read, a document or directory the index does not
name, and a project directory that holds documents but has no `INDEX.md`.

## Size limits and splitting

- Target **≤ 300 lines** per document. Over that, split.
- Split along *reasons to read*, not along word count. Two halves of one idea is
  worse than one long document.
- When you split, the parent becomes an INDEX pointing at the children; it does
  not keep a copy of the content.

## Why

Sessions have a finite context budget and pay for every line they load. An index
with "read it when" clauses lets a session load three sections instead of six
files. It is also the resumability mechanism: a new session orients from indexes
alone, without reading any body text.
