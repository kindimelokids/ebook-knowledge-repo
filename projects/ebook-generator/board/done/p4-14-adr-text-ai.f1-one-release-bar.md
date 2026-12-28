---
id: p4-14-adr-text-ai.f1-one-release-bar
title: "ADR 0004 states one release bar: the title and the attribution line still name p4-08's rubric"
phase: 4
agent: architect
status: done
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
review_round: 1
review_lines: 1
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

- [x] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing no line, and the title, H1 and attribution line naming
      the bar of §The release bar (F4's checks, N6, N7), with the attribution saying who chose it.
- [x] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [x] AC3 — A regression check fails without the fix.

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

- [x] Checked against `factory/agents/reviewer-architecture.md`'s checklist (ADR card) on 2026-12-29, 1 item fixed (the attribution's "every other choice" now reads "it and every other choice not attributed above"). No number changed; `adr/INDEX.md` line count re-run: 199.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | The reproduction grep now prints nothing (exit 1). `adr/0004-text-ai.md:3` and `:11` end "until it clears this ADR's release bar (the validator's F4 checks, N6, N7)"; `:26-28` say the bar is the author's, thresholds from `p4-08` (E3), checks from F4 with N6 and N7 (E16), not `p4-08`'s rubric, with a link to §The release bar | Yes |
| AC2 | Class: every statement of the bar in the ADR, its INDEX row and the repo. In the ADR, E3 (:178) also called the rubric "the bar": now "a first proxy, not this ADR's bar". Decision 5 (:49), §The release bar, :142, :152, :196 already point to §The release bar. `grep -rn "p4-08\` bar\|p4-08 bar\|p4-08's bar\|bar is \`p4-08\`" --include=*.md projects/ebook-generator` finds only the review records quoting the finding | Yes |
| AC3 | The reproduction grep is the regression check: on `d975078` (before) it prints lines 3, 11, 26; after, none | Yes |

## Review

- Reviewer agent: `reviewer-architecture`
- Round 1: 2026-12-29, a fresh `reviewer-architecture` (effort high), on `d9cdf47` — PASS; its one Medium is in `adr/known-issues-adr.md` §4 (p0f-55)

```
VERDICT: PASS

| # | Severity | File:line | Finding |
|---|----------|-----------|---------|
| 1 | Medium | adr/0004-text-ai.md:3, :11, :27-28 (against :93-96) | The bar's short form (title, H1, attribution) leaves out the judge-different-from-writer check (Decision 6, from KICKOFF, E7) and the text cost inside the tier's p4-11 budget; the attribution also files judge independence under the author's choices. |

Reproduction grep: prints :3, :11, :26 at d975078; prints nothing (exit 1) now. AC1-AC3 hold.
Thresholds checked against app d562c15 QUESTION.md:46-47; checks against SPEC N6 :236, N7 :237, F4 :102-107.
Line counts right (0004: 199; INDEX row 199). No API call.
```

- Round 2: not needed

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: created by split.sh from p4-14-adr-text-ai round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: claimed and fixed (title, H1, attribution line, E3); no other file states the old bar.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: round 1 PASS; Medium to known-issues-adr.md.
- 2026-12-29 s-Prashants-MacBook-Pro-dedd060d: released to done/. VERDICT: PASS
