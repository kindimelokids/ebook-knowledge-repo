---
id: p4-14-adr-text-ai.f1-one-release-bar
title: "ADR 0004 states one release bar: the title and the attribution line still name p4-08's rubric"
phase: 4
agent: architect
status: in-progress
modules: [projects/ebook-generator/adr/0004-text-ai.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p4-14-adr-text-ai
depth: 1
source: review of p4-14-adr-text-ai round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-dedd060d
claimed_at: 2026-12-29T03:09:11+0530
branch: 
---

# p4-14-adr-text-ai.f1-one-release-bar — fix surviving finding: one-release-bar

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from `p4-14-adr-text-ai`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> | 1 | High | projects/ebook-generator/adr/0004-text-ai.md:3, :11, :26 (against :94-95) | Round-1 High 1 is only partly fixed. The body now follows N6, F4 and N7: §The release bar :87-95, Decision 5 :47-49, Quality :66-71, the alternatives at :131 and :134, B9 :106 and Revisit :194. But the title (frontmatter :3 and H1 :11) still says no paying tier runs "until it clears the `p4-08` bar". The "Who chose what" line :26 still says "The release bar is `p4-08`'s rubric, committed before its run (E3)", which is the defect High 1 named, word for word. :94-95 now says that rubric "is **not** the bar". The fix's verification grep (:49, :68-71, …) never covered these lines. | The ADR gives two different release bars. A Phase 6 `catalog` card enforcing "may not open a paying tier whose routing row has not cleared the bar" (:150), or the B1 rerun card, takes the title or :26 and applies "each ≥ 3, mean ≥ 3.5". A model whose chapters score 3 for simplicity clears it, and a paying tier opens below N6. The owner's bulk review at `p4-12` reads :26, sees the bar as pre-committed rather than chosen by the author, and does not check it. |

## Reproduction

```sh
cd projects/ebook-generator
grep -n "p4-08\` bar\|p4-08 bar\|release bar is \`p4-08\`" adr/0004-text-ai.md adr/INDEX.md
```

Observed 2026-12-29 (at `d975078`): lines 3, 11 and 26 of `adr/0004-text-ai.md` name `p4-08`'s rubric as the bar, while :94-95 says it is not.

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing no line, and the title, H1 and attribution line naming
      the bar of §The release bar (F4's checks, N6, N7), with the attribution saying who chose it.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/adr/0004-text-ai.md` | the defect |
| `projects/ebook-generator/adr/INDEX.md` | its row and line count |
| `projects/ebook-generator/board/done/p4-14-adr-text-ai.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card) on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: pending — **not** a reviewer who graded either round of `p4-14-adr-text-ai`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: created by split.sh from p4-14-adr-text-ai round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: claimed.
