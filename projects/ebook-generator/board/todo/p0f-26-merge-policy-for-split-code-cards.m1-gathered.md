---
id: p0f-26-merge-policy-for-split-code-cards.m1-gathered
title: "Split code cards: ticking rule, empty modules, reviewer-code item, upstream wording, and round 2 Mediums 4-6"
phase: 0
agent: spec-writer
status: todo
modules: [factory/standards/split-code-cards.md, factory/standards/definition-of-done.md, factory/agents/reviewer-code.md, factory/standards/claim-protocol.md, factory/INDEX.md, AGENTS.md]
depends_on: [p0f-26-merge-policy-for-split-code-cards]
repo: knowledge-repo
severity: Medium
source: review of p0f-26-merge-policy-for-split-code-cards round 1, 2026-12-29
created: 2026-12-29
claimed_by:
claimed_at:
branch:
---

# p0f-26-merge-policy-for-split-code-cards.m1-gathered — Split code cards: ticking rule, empty modules, reviewer-code item, upstream wording

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered: the Mediums and Lows of `p0f-26` round 1 that the card did not fix in its loop.
Source: review of `p0f-26-merge-policy-for-split-code-cards` round 1, findings 5, 6, 7 and 9, and
round 2, findings 4, 5 and 6, verbatim on that card's §Review (round 2's also below); and
`.f3-claim-path-reads-skip-rule` round 1, findings 2-5 (below). Line numbers there refer to HEAD 9b543ee1; the rule has since
moved to `factory/standards/split-code-cards.md`, so re-find each one there first.

## Acceptance criteria

- [ ] AC1 — Finding 5 (Medium): the gate item "merged … (or only pushed)" and
      `split-code-cards.md` §Closing rule 1 ("leave it unticked") agree on whether it is ticked, and
      a chain card that closes with PASS while its chain is open is allowed its unticked item in
      definition-of-done.md (today only split and accepted closures are).
- [ ] AC2 — Finding 6 (Medium): a chain whose cards have `modules: []` still runs one card at a
      time (stated rule, or a refusal), so no two chain cards start from the same tip.
- [ ] AC3 — Finding 7 (Medium): `factory/agents/reviewer-code.md`'s checklist has an item for
      `split-code-cards.md` §The base check.
- [ ] AC4 — Finding 9 (Low): no text says `cleanup.sh` keeps an unmerged chain branch without
      saying it holds only when the local branch has no upstream (`git branch -d` deletes a branch
      merged into its upstream); or the text no longer claims it.

- [ ] AC5 — Round 2 finding 4 (Medium): listing a chain leaves out the root's `.mN` follow-up cards.
- [ ] AC6 — Round 2 finding 5 (Medium): a chain card closed with no new commit does not make the tip
      ambiguous or halt a correct chain.
- [ ] AC7 — Round 2 finding 6 (Medium): "open chain" in the split-code-cards sense and the Phase 5
      plans' "open chain on `<module>`" are told apart (a glossary entry, or one of them renamed).

AC5 and AC6 may be met by the `chain.sh` script of the factory code card `claim-respects-open-chains`;
if so, name its test.

Round 2 findings 4-6, verbatim (review of p0f-26-merge-policy-for-split-code-cards round 2):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | factory/standards/split-code-cards.md:37, :53-54; review-loop.md:102 | `ls done \| sed '<root>\.'` also lists the root's `.mN` follow-up cards (code Medium cards use that naming), which are not chain cards. | `c1.m1-x`, a Medium card on a module the chain does not hold, merges to main and its origin branch is deleted. Every chain base check then prints `missing c1.m1-x`, a false High on a correct branch, and the tip loop prints no id, so the text says "stop". The procedure fails safe but halts the chain. |
| 5 | Medium | factory/standards/split-code-cards.md:53-54; review-loop.md:234-237 | "It prints exactly one id" is false when a chain card closes with no new commit. review-loop allows that: a disputed finding "was not real", closed without a code change. | `c1.f1-a` passes with no commits while `c1.f2-b` is open, so `origin/card/c1.f1-a` is the same commit as `origin/card/c1`. The tip loop prints both ids, and the text says "the chain was started wrongly: stop, and file a card", which parks a correct chain. |
| 6 | Medium | factory/standards/split-code-cards.md:116; plans/feature-08-library.md:41, :69-78; board/todo/p6-f08-04-download-a-version.md:35 | Phase 5 plans already use "open chain on `<module>`" for a dependency sequence. The new skip rule ("holds a module of an open chain") reuses the term with another meaning, and no glossary entry separates them. | A session applying the skip rule reads p6-f08-04's "the open chain on `languages`" and skips every valid `languages` card. Or, the other way round, it treats the HANDOFF chain line as plan wording and claims through it. |

- [ ] AC8 — f3 round 1 finding 2 (Medium): the dependency half of the skip rule can be followed from
      HANDOFF alone (the line names the chain's closed cards, `risk-` cards included), or the rule
      says where to look.
- [ ] AC9 — f3 round 1 finding 3 (Medium): some card owns removing the hand skip rule from
      `claim-protocol.md` and AGENTS.md when `p0f-61-claim-respects-open-chains` lands. **For the coordinator.**
- [ ] AC10 — f3 round 1 finding 4 (Low): `claim.sh`'s usage text and `factory/INDEX.md`'s claiming
      entries mention the skip, or it is shown they need not (claim.sh belongs to `p0f-61`).
- [ ] AC11 — f3 round 1 finding 5 (Low): in AGENTS.md's "Taking work" row the skip comes before the
      `claim.sh` step.

f3 round 1 findings 2-5, verbatim (review of p0f-26-merge-policy-for-split-code-cards.f3-claim-path-reads-skip-rule round 1):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | factory/standards/claim-protocol.md:26; factory/standards/split-code-cards.md:110-111 | You cannot follow the dependency half of the rule from HANDOFF alone. claim-protocol says to skip a card that "depends on a closed card of it, as listed in `board/HANDOFF.md` Known gaps". The HANDOFF line lists the root, the open cards and the modules, but no closed cards. A reader can guess `<root>` and `<root>.*` from the id convention, which only split-code-cards states. A closed `risk-` card has no id prefix, so a reader cannot recognise it as part of the chain. The modules half is followable. | Chain `c1`: `risk-001-z` splits again, so `risk-001-z` is closed and `risk-001-z.f1-a` is open. After the step-2 re-point, a bug card goes straight to todo with `depends_on: [risk-001-z]`. HANDOFF names `c1`, `risk-001-z.f1-a` and the modules, and nothing tells S2 that `risk-001-z` is a closed card of `c1`. `claim.sh` accepts it because the dependency is in done/, and the card builds from main without the chain's scope. Step 2 limits this to cards created between closes. |
| 3 | Medium | factory/standards/split-code-cards.md:127-128; board/todo/p0f-61-claim-respects-open-chains.md:67-68, :87-89 | The plan to retire the rule has no owner. "Later" says that when `p0f-61` lands, "claim-protocol and AGENTS.md lose their line". But `p0f-61` has no AC for that, and its Out of scope forbids editing `claim-protocol.md`, which goes to the f1/f2/f3 cards. f3 will be closed by then. | `p0f-61` passes and closes, and `claim.sh` now refuses chain claims and allows the chain's open card. claim-protocol.md:26 and AGENTS.md:12 still say "By hand until p0f-61 …" and tell sessions to skip. If row 1 is unfixed, they keep telling sessions to skip the open card that the script now allows. Nothing on the board removes the lines. |
| 4 | Low | factory/scripts/claim.sh:2-5; factory/INDEX.md:10, :81 | The usage text of `claim.sh` and the `factory/INDEX.md` entries for claiming (row 3's entry point and the Scripts row) do not mention the skip. `claim.sh` is outside this card's modules and belongs to `p0f-61`. Every session gets AGENTS.md in context (Claude Code through the import, Codex by itself), so the router row reaches each of them. | A session that goes straight from a HANDOFF line like "next: claim <id>", or from factory/INDEX.md row 3, to `claim.sh <id>` never sees the rule. That only happens if it ignores the router it already has loaded. |
| 5 | Low | AGENTS.md:12 | The column header is "Load, in this order", and the skip sentence comes after the `claim.sh` step. claim-protocol's "First, skip" fixes the order once the file is read. | A reader skimming the row could run `claim.sh` and only then read "Skip a card that …". |

- [ ] AC12 — f3 round 2 finding 1 (Medium): the exception does not hang on the HANDOFF line being
      complete (membership by `parent:`, as `p0f-61` AC6), or the line's completeness is checked.
- [ ] AC13 — f3 round 2 finding 2 (Low): "that line" and the person of the every-session paragraph in
      `split-code-cards.md` §The held scope read unambiguously.
- [ ] AC14 — f3 round 2 finding 3 (Low): the hand rule and `p0f-61` AC6 exempt chain cards from the
      same halves (modules, `depends_on`).

f3 round 2 findings 1-3, verbatim (review of p0f-26-merge-policy-for-split-code-cards.f3-claim-path-reads-skip-rule round 2):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/claim-protocol.md:26; AGENTS.md:12; factory/standards/split-code-cards.md:110-112, :118-120 | The exception covers a chain card only if it is "named on that line", so the HANDOFF line now has to be complete. `p0f-61` AC6 exempts chain cards by membership (`parent:`), which does not depend on the line. Nothing checks that the line lists every open card: this card's AC3 leaves that to `.f2-merge-only-when-none-open` AC3. The standard's own statement at :30-31 ("every fix card of the chain starts with `<root>.`", false and owned by `.f1`) leads a closer to leave out a `risk-` card's fix cards. Before the fix every chain card was skipped; now only a card missing from the line is, so the fix is a strict improvement. What is left is how this wording interacts with the gaps owned by `.f1` and `.f2`. | Chain `c1` on module A. `risk-001-z` splits into `risk-001-z.f1-a` and `risk-001-z.f2-b`. `c1.f2-q` then passes while both are open. Its closer rewrites the line, listing open cards with the `c1.` prefix as :31 says, and writes `open cards (none besides …)`, leaving out `risk-001-z.f2-b`. That card holds module A and is not named, so every session following the rule skips it. The chain never merges, and every todo card on A is skipped until someone notices. |
| 2 | Low | factory/standards/split-code-cards.md:112, :118-120 | The wording differs slightly between places. Inside the line format the line calls itself "that line" rather than "this line". The every-session paragraph shifts from third person ("it picks another card") to an imperative ("claim those first"). The wording in claim-protocol and AGENTS.md is the same as each other and reads correctly there. | A reader of :118-120 has to work out which line "that line" means; the nearest one is in step 1. |
| 3 | Low | factory/standards/claim-protocol.md:26; projects/ebook-generator/board/in-progress/p0f-61-claim-respects-open-chains.md:59-62 | The hand rule exempts chain cards from both halves (modules and `depends_on`). AC6 exempts them only from the modules half. This has no effect today: `split.sh` writes `depends_on: []` into every fix and `risk-` card (split.sh:100, :201), and step 2 re-points only dependents. | A hand-added `depends_on` on a closed chain card would be allowed by the hand rule and refused by `claim.sh` once `p0f-61` lands. That cannot happen through the scripts today, so I found no failure scenario on the current board. |

## Files to load

| Path | Why |
|---|---|
| `board/done/p0f-26-merge-policy-for-split-code-cards.md` | §Review: the findings verbatim |
| `factory/standards/split-code-cards.md` | the rule |
| `factory/standards/definition-of-done.md` | §Universal gate, §The three closures |
| `factory/agents/reviewer-code.md` | §Checklist |
| `factory/scripts/lib.sh` `module_holder`, `factory/scripts/worktree.sh` remove | what AC2 and AC4 must fit |

## Out of scope

- The `claim.sh` guard for open chains: the factory code card named in `p0f-26` §Out of scope.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-spec.md`'s checklist on <date>, <n> items fixed.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: pending

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: filed from `p0f-26` round 1.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 2 Mediums 4-6 appended (AC5-AC7).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: f3 round 1 Mediums 2-3 and Lows 4-5 appended (AC8-AC11). **For the coordinator: AC9 (f3 Medium 3)** — nobody owns removing the hand skip rule from `claim-protocol.md` and AGENTS.md when `p0f-61` lands; p0f-61's Out of scope forbids editing `claim-protocol.md`.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: f3 round 2 findings 1-3 appended (AC12-AC14).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `factory/standards/split-code-cards.md`, `factory/standards/definition-of-done.md`, `factory/agents/reviewer-code.md`, `factory/standards/claim-protocol.md`, `factory/INDEX.md`, `AGENTS.md`, because its ACs edit split-code-cards.md (AC1, AC2, AC4-AC8), definition-of-done.md (AC1), reviewer-code.md (AC3), claim-protocol.md and AGENTS.md (AC9, AC11), factory/INDEX.md (AC10). No criterion changed.
