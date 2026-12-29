---
id: p0f-26-merge-policy-for-split-code-cards.m1-gathered
title: "Split code cards: ticking rule, empty modules, reviewer-code item, upstream wording, and round 2 Mediums 4-6"
phase: 0
agent: spec-writer
status: done
modules: [factory/standards/split-code-cards.md, factory/standards/definition-of-done.md, factory/agents/reviewer-code.md, factory/standards/claim-protocol.md, factory/INDEX.md, AGENTS.md, factory/agents/implementer.md]
depends_on: [p0f-26-merge-policy-for-split-code-cards]
repo: knowledge-repo
severity: Medium
source: review of p0f-26-merge-policy-for-split-code-cards round 1, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T12:02:01+0530
branch: 
review_round: 1
review_lines: 1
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

- [x] AC1 — Finding 5 (Medium): the gate item "merged … (or only pushed)" and
      `split-code-cards.md` §Closing rule 1 ("leave it unticked") agree on whether it is ticked, and
      a chain card that closes with PASS while its chain is open is allowed its unticked item in
      definition-of-done.md (today only split and accepted closures are).
- [x] AC2 — Finding 6 (Medium): a chain whose cards have `modules: []` still runs one card at a
      time (stated rule, or a refusal), so no two chain cards start from the same tip.
- [x] AC3 — Finding 7 (Medium): `factory/agents/reviewer-code.md`'s checklist has an item for
      `split-code-cards.md` §The base check.
- [x] AC4 — Finding 9 (Low): no text says `cleanup.sh` keeps an unmerged chain branch without
      saying it holds only when the local branch has no upstream (`git branch -d` deletes a branch
      merged into its upstream); or the text no longer claims it.

- [x] AC5 — Round 2 finding 4 (Medium): listing a chain leaves out the root's `.mN` follow-up cards.
- [x] AC6 — Round 2 finding 5 (Medium): a chain card closed with no new commit does not make the tip
      ambiguous or halt a correct chain.
- [x] AC7 — Round 2 finding 6 (Medium): "open chain" in the split-code-cards sense and the Phase 5
      plans' "open chain on `<module>`" are told apart (a glossary entry, or one of them renamed).

AC5 and AC6 may be met by the `chain.sh` script of the factory code card `claim-respects-open-chains`;
if so, name its test.

Round 2 findings 4-6, verbatim (review of p0f-26-merge-policy-for-split-code-cards round 2):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 4 | Medium | factory/standards/split-code-cards.md:37, :53-54; review-loop.md:102 | `ls done \| sed '<root>\.'` also lists the root's `.mN` follow-up cards (code Medium cards use that naming), which are not chain cards. | `c1.m1-x`, a Medium card on a module the chain does not hold, merges to main and its origin branch is deleted. Every chain base check then prints `missing c1.m1-x`, a false High on a correct branch, and the tip loop prints no id, so the text says "stop". The procedure fails safe but halts the chain. |
| 5 | Medium | factory/standards/split-code-cards.md:53-54; review-loop.md:234-237 | "It prints exactly one id" is false when a chain card closes with no new commit. review-loop allows that: a disputed finding "was not real", closed without a code change. | `c1.f1-a` passes with no commits while `c1.f2-b` is open, so `origin/card/c1.f1-a` is the same commit as `origin/card/c1`. The tip loop prints both ids, and the text says "the chain was started wrongly: stop, and file a card", which parks a correct chain. |
| 6 | Medium | factory/standards/split-code-cards.md:116; plans/feature-08-library.md:41, :69-78; board/todo/p6-f08-04-download-a-version.md:35 | Phase 5 plans already use "open chain on `<module>`" for a dependency sequence. The new skip rule ("holds a module of an open chain") reuses the term with another meaning, and no glossary entry separates them. | A session applying the skip rule reads p6-f08-04's "the open chain on `languages`" and skips every valid `languages` card. Or, the other way round, it treats the HANDOFF chain line as plan wording and claims through it. |

- [x] AC8 — f3 round 1 finding 2 (Medium): the dependency half of the skip rule can be followed from
      HANDOFF alone (the line names the chain's closed cards, `risk-` cards included), or the rule
      says where to look.
- [x] AC9 — f3 round 1 finding 3 (Medium): some card owns removing the hand skip rule from
      `claim-protocol.md` and AGENTS.md when `p0f-61-claim-respects-open-chains` lands. **For the coordinator.**
- [x] AC10 — f3 round 1 finding 4 (Low): `claim.sh`'s usage text and `factory/INDEX.md`'s claiming
      entries mention the skip, or it is shown they need not (claim.sh belongs to `p0f-61`).
- [x] AC11 — f3 round 1 finding 5 (Low): in AGENTS.md's "Taking work" row the skip comes before the
      `claim.sh` step.

f3 round 1 findings 2-5, verbatim (review of p0f-26-merge-policy-for-split-code-cards.f3-claim-path-reads-skip-rule round 1):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 2 | Medium | factory/standards/claim-protocol.md:26; factory/standards/split-code-cards.md:110-111 | You cannot follow the dependency half of the rule from HANDOFF alone. claim-protocol says to skip a card that "depends on a closed card of it, as listed in `board/HANDOFF.md` Known gaps". The HANDOFF line lists the root, the open cards and the modules, but no closed cards. A reader can guess `<root>` and `<root>.*` from the id convention, which only split-code-cards states. A closed `risk-` card has no id prefix, so a reader cannot recognise it as part of the chain. The modules half is followable. | Chain `c1`: `risk-001-z` splits again, so `risk-001-z` is closed and `risk-001-z.f1-a` is open. After the step-2 re-point, a bug card goes straight to todo with `depends_on: [risk-001-z]`. HANDOFF names `c1`, `risk-001-z.f1-a` and the modules, and nothing tells S2 that `risk-001-z` is a closed card of `c1`. `claim.sh` accepts it because the dependency is in done/, and the card builds from main without the chain's scope. Step 2 limits this to cards created between closes. |
| 3 | Medium | factory/standards/split-code-cards.md:127-128; board/todo/p0f-61-claim-respects-open-chains.md:67-68, :87-89 | The plan to retire the rule has no owner. "Later" says that when `p0f-61` lands, "claim-protocol and AGENTS.md lose their line". But `p0f-61` has no AC for that, and its Out of scope forbids editing `claim-protocol.md`, which goes to the f1/f2/f3 cards. f3 will be closed by then. | `p0f-61` passes and closes, and `claim.sh` now refuses chain claims and allows the chain's open card. claim-protocol.md:26 and AGENTS.md:12 still say "By hand until p0f-61 …" and tell sessions to skip. If row 1 is unfixed, they keep telling sessions to skip the open card that the script now allows. Nothing on the board removes the lines. |
| 4 | Low | factory/scripts/claim.sh:2-5; factory/INDEX.md:10, :81 | The usage text of `claim.sh` and the `factory/INDEX.md` entries for claiming (row 3's entry point and the Scripts row) do not mention the skip. `claim.sh` is outside this card's modules and belongs to `p0f-61`. Every session gets AGENTS.md in context (Claude Code through the import, Codex by itself), so the router row reaches each of them. | A session that goes straight from a HANDOFF line like "next: claim <id>", or from factory/INDEX.md row 3, to `claim.sh <id>` never sees the rule. That only happens if it ignores the router it already has loaded. |
| 5 | Low | AGENTS.md:12 | The column header is "Load, in this order", and the skip sentence comes after the `claim.sh` step. claim-protocol's "First, skip" fixes the order once the file is read. | A reader skimming the row could run `claim.sh` and only then read "Skip a card that …". |

- [x] AC12 — f3 round 2 finding 1 (Medium): the exception does not hang on the HANDOFF line being
      complete (membership by `parent:`, as `p0f-61` AC6), or the line's completeness is checked.
- [x] AC13 — f3 round 2 finding 2 (Low): "that line" and the person of the every-session paragraph in
      `split-code-cards.md` §The held scope read unambiguously.
- [x] AC14 — f3 round 2 finding 3 (Low): the hand rule and `p0f-61` AC6 exempt chain cards from the
      same halves (modules, `depends_on`).

f3 round 2 findings 1-3, verbatim (review of p0f-26-merge-policy-for-split-code-cards.f3-claim-path-reads-skip-rule round 2):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/claim-protocol.md:26; AGENTS.md:12; factory/standards/split-code-cards.md:110-112, :118-120 | The exception covers a chain card only if it is "named on that line", so the HANDOFF line now has to be complete. `p0f-61` AC6 exempts chain cards by membership (`parent:`), which does not depend on the line. Nothing checks that the line lists every open card: this card's AC3 leaves that to `.f2-merge-only-when-none-open` AC3. The standard's own statement at :30-31 ("every fix card of the chain starts with `<root>.`", false and owned by `.f1`) leads a closer to leave out a `risk-` card's fix cards. Before the fix every chain card was skipped; now only a card missing from the line is, so the fix is a strict improvement. What is left is how this wording interacts with the gaps owned by `.f1` and `.f2`. | Chain `c1` on module A. `risk-001-z` splits into `risk-001-z.f1-a` and `risk-001-z.f2-b`. `c1.f2-q` then passes while both are open. Its closer rewrites the line, listing open cards with the `c1.` prefix as :31 says, and writes `open cards (none besides …)`, leaving out `risk-001-z.f2-b`. That card holds module A and is not named, so every session following the rule skips it. The chain never merges, and every todo card on A is skipped until someone notices. |
| 2 | Low | factory/standards/split-code-cards.md:112, :118-120 | The wording differs slightly between places. Inside the line format the line calls itself "that line" rather than "this line". The every-session paragraph shifts from third person ("it picks another card") to an imperative ("claim those first"). The wording in claim-protocol and AGENTS.md is the same as each other and reads correctly there. | A reader of :118-120 has to work out which line "that line" means; the nearest one is in step 1. |
| 3 | Low | factory/standards/claim-protocol.md:26; projects/ebook-generator/board/in-progress/p0f-61-claim-respects-open-chains.md:59-62 | The hand rule exempts chain cards from both halves (modules and `depends_on`). AC6 exempts them only from the modules half. This has no effect today: `split.sh` writes `depends_on: []` into every fix and `risk-` card (split.sh:100, :201), and step 2 re-points only dependents. | A hand-added `depends_on` on a closed chain card would be allowed by the hand rule and refused by `claim.sh` once `p0f-61` lands. That cannot happen through the scripts today, so I found no failure scenario on the current board. |

- [x] AC15 — f1 round 1 finding 1 (Medium): `split-code-cards.md` says `--check-base` runs from the app worktree, not the knowledge-repo checkout.
- [x] AC16 — f1 round 1 finding 2 (Medium): the `--tip` snippet stops by itself when `--tip` fails, before `worktree.sh create`.
- [x] AC17 — f1 round 1 finding 3 (Medium): the standard says what a failed-fetch warning from `--tip`/`--check-base` means and that it is not a safe answer.
- [x] AC18 — f1 round 1 finding 4 (Medium): §The base check says exit 1 leaves the check owed: no PASS without a 0.
- [x] AC19 — f1 round 1 finding 5 (Low): the membership prose also leaves out a `.m<n>` card's own fix cards, as `chain.sh` does.
- [ ] AC20 (→ new card: `review-loop.md` is not in this card's modules) — f1 round 1 finding 6 (Low): `review-loop.md` §Depth guard no longer says `split.sh` writes "It gates nothing".
- [x] AC21 — f1 round 1 finding 7 (Low): `implementer.md` has the author run `chain.sh --check-base` before asking for review.

f1 round 1 findings 1-7, verbatim (review of p0f-26-merge-policy-for-split-code-cards.f1-chain-includes-risk-fixes round 1):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/split-code-cards.md:38 vs :84-88; factory/scripts/chain.sh:109 | Line 38 says to run `chain.sh` "from the knowledge-repo checkout", and that sentence introduces the table that includes `--check-base`. But `--check-base` sets `CHAIN_REPO="$PWD"`, so it has to be run from the app worktree, as §The base check says. | A reviewer follows the table and runs `chain.sh --check-base c1.f2-b` from the knowledge-repo root. No `origin/card/*` refs exist there, so every closed card prints `missing origin/card/<id>` and the script exits 2. That is a false High on a correct branch. It fails closed, and §The base check gives the right location. |
| 2 | Medium | factory/standards/split-code-cards.md:71-77 | The three-line snippet does not stop when `--tip` fails. The "stop" instruction is prose after the block. | A session pastes the block and `--tip` exits 1 (for example, a closed card has no branch on origin). `$tip` is empty, so `git branch … ""` fails. `worktree.sh create <child>` still runs and, as :68-69 says, branches from the app checkout's current branch (main). That is the wrong base this section exists to prevent. The base check at review catches it, so the cost is a wasted round. |
| 3 | Medium | factory/standards/split-code-cards.md:46-48, :77; factory/scripts/lib.sh:728-733 | When a fetch fails, `--tip` and `--check-base` warn on stderr and go on with the refs already in the clone, then exit 0. The standard does not mention this warning. :77 tells the session to stop only on a non-zero exit, so an exit 0 with the warning reads as safe. | Session B is on another machine. Its app clone holds an earlier push of `origin/card/c1.f1-a`, made before the final fix commit, and the fetch fails. `--tip c1.f2-b` prints `origin/card/c1.f1-a` at the old commit and exits 0. f2-b branches without a's fix. If the reviewer's `--check-base` runs on the same offline clone, it passes too. That needs several coincidences, so Medium. |
| 4 | Medium | factory/standards/split-code-cards.md:91-93; factory/scripts/chain.sh:118-119; factory/scripts/lib.sh:721-724 | §The base check says only what exit 2 and exit 0 mean. `--check-base` also exits 1: outside a git checkout, or when main cannot be found ("Set FACTORY_APP_MAIN"). The general note at :46 says "not answerable" and does not say whether the reviewer may still PASS. | A reviewer gets exit 1 with "cannot tell which branch is main". Nothing in the base check says the check is still owed, so the reviewer can PASS without the base check ever having run. |
| 5 | Low | factory/standards/split-code-cards.md:29-33; factory/scripts/lib.sh:620-623, :640 | By the prose, a card is a member if its `parent:` "leads back" to the root, and only the `.m<n>` card itself is excluded. The script also leaves out that card's own fix cards: `c1.m1-x` is the root of its own chain, and `chain.sh c1.m1-x.f1-y` prints `root c1.m1-x`. | Someone reading the prose would count `c1.m1-x.f1-y` as a card of chain `c1`, for example when writing the HANDOFF chain line. Low, because :37 says never to work it out by hand. |
| 6 | Low | factory/standards/review-loop.md:216 | This card edited the paragraph, but it still says "`split.sh`'s "It gates nothing" is wrong for it". `split.sh` no longer writes that text (p0f-61; factory/scripts/tests/chain.sh:279-282). | A reader looks for "It gates nothing" in a new `risk-` card and does not find it. |
| 7 | Low | factory/agents/implementer.md:38-40 vs factory/standards/split-code-cards.md:84-85 | The standard requires "the author before asking for review" to run the base check. `implementer.md` only points the author at `--tip`. | An implementer releases a chain card without running `--check-base`. The reviewer catches it, at the cost of a round. |

- [x] AC22 — f2 round 1 finding 3 (Medium): `reviewer-code.md`'s `--may-merge` line says any exit but 0 forbids the merge, and what the reviewer records in the verdict.
- [x] AC23 — f2 round 1 finding 4 (Medium): the `--may-merge` line also reaches reviewers of test-first chain cards.
- [x] AC24 — f2 round 1 finding 5 (Low): `split-code-cards.md`'s exit-code summary lists the causes that arise for `--may-merge` (and exit 3's document-card root).

f2 round 1 findings 3-5, verbatim (review of p0f-26-merge-policy-for-split-code-cards.f2-merge-only-when-none-open round 1):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 3 | Medium | factory/agents/reviewer-code.md:86 | The named checker's line covers exit 2 only. It does not say exit 1 (unreadable board, broken `parent:` link, wrong id) also forbids a merge, as rule 3 does ("only when exits 0"). It does not say what the reviewer does with the result: "its PASS must not merge it" means nothing to a reviewer, who never merges, and nothing says to record the output in the verdict. | A reviewer mistypes the id and gets exit 1. By the line's wording that is not exit 2, so it records no warning. Only the author's own re-check is left. |
| 4 | Medium | factory/agents/reviewer-code.md:75-86 | The `--may-merge` line sits under "Implementation card" only. A test-first code card also has a `card/<id>` branch, and its chain's fix cards are test-first too. Their reviewers walk the test-first section, so rule 3's "its code reviewer, before the PASS" is never prompted for them. | A test-first chain card passes while a sibling is open. Its reviewer's checklist never runs `--may-merge`, which leaves one of AC2's two named checkers silent. |
| 5 | Low | factory/standards/split-code-cards.md:47-49 | The exit-code summary's causes for exit 1 (no branch on origin, branches that diverge) never arise for `--may-merge`. The causes that do arise for it (unreadable board, broken `parent:` links) are left out, as is exit 3's "root is a document card". | Someone who gets exit 1 from `--may-merge` finds no cause listed that matches. |

- [x] AC25 — f2 round 2 finding 1 (Medium): rule 4 does not promise a merge when two racing chain cards diverged, and says what reconciles them.
- [x] AC26 — f2 round 2 finding 2 (Medium): rule 5 is reachable from claim.sh's refusal, claim-protocol's HELD row and the AGENTS skip rule, not only from the HANDOFF line.
- [x] AC27 — f2 round 2 finding 3 (Medium): the DoD §Closing order gap is owned by a criterion (see AC30).
- [x] AC28 — f2 round 2 finding 4 (Low): rule 4's "root not yet in main" test fetches the app repo first and does not misread pruned refs.
- [x] AC29 — f2 round 2 finding 5 (Low): the after-merge cleanup says whether the merger's own card is included.
- [x] AC30 — (coordinator, 2026-12-29) definition-of-done.md §Closing order points chain cards to split-code-cards.md §Closing a chain card rules 4-5 (merge after release), and its 'only place that states the order' sentence and implementer.md:46-47 are made consistent with them.

f2 round 2 findings 1-5, verbatim (review of p0f-26-merge-policy-for-split-code-cards.f2-merge-only-when-none-open round 2):

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/split-code-cards.md:67-74 | Rule 4 says "Some closer always merges" and "Two closers racing here is harmless". Two chain cards can only close at the same time if both were open together. Then neither started from a tip that held the other's commits, so their branches diverge, and `chain.sh --tip` (chain.sh:95-98) exits 1, "the closed cards ... diverge". The race rule 4 exists for therefore ends in no merge. It fails closed and loudly, but the text promises the opposite and gives no way to reconcile the branches. This is rare because split.sh copies the parent's modules (split.sh:43-44), so `module_holder` keeps sibling fix cards from running at the same time unless modules are empty or narrowed. | `c1` (modules narrowed or `[]`) splits into `c1.f1-a` and `c1.f2-b`. Both start from `origin/card/c1` and are in `review/` together. Both base checks pass, since only `c1` is closed. Both pass and both close under rule 1. B's rule-4 re-check exits 0, and `chain.sh --tip` exits 1 "diverge, file a card". The chain stays off main and the standard says nothing about the reconciling card. |
| 2 | Medium | factory/standards/split-code-cards.md:75-78 (with factory/scripts/lib.sh:813, factory/standards/claim-protocol.md:56) | Rule 5 can only be reached through the HANDOFF line's own clause. Every other path points away from it. claim.sh's refusal for a dependent says "Wait for the chain to merge, or pick a different card". claim-protocol's HELD row says "Wait ... or pick a different one". AGENTS' "claim those first" sends the session to the card the line names, which is already in `done/`, so claim.sh exits 2 and the session picks another card. Also, once every chain card is closed, claim.sh no longer holds the chain's modules at all (lib.sh:794-795). | Closer B releases second, then its session dies before rule 4. A's earlier re-check saw B open. The board shows every card in `done/`, unmerged. The HANDOFF line still says "open cards c1.f2-b". The next sessions get HELD "wait" on dependents and LOST on `c1.f2-b`, and pick other cards. The chain merges only when some session reads the rule-5 clause and runs `chain.sh <root>`. |
| 3 | Medium | projects/ebook-generator/board/review/p0f-26-merge-policy-for-split-code-cards.f2-merge-only-when-none-open.md:83-85 (with board/HANDOFF.md:50, board/todo/p0f-26-merge-policy-for-split-code-cards.m1-gathered.md:122-124) | The declared gap, "definition-of-done.md §Closing order still merges before release", is handed off to "the coordinator or `.m1-gathered`". HANDOFF says `.m1-gathered` includes "a DoD §Closing order pointer to split-code-cards rules 4-5". `.m1-gathered` has no such criterion: its f2 items are AC22-AC24 only. definition-of-done.md:34 still says it is "the only place that states the order". implementer.md:46-47 still says such a card "never merges it". | `.m1-gathered` closes with every AC met, and DoD still disagrees with rules 4-5. A rule-1 closer who works from DoD §Closing order releases, runs cleanup (step 5) and stops without the rule-4 re-check. The race then falls to rule 5 (finding 2). |
| 4 | Low | factory/standards/split-code-cards.md:69-72 | The "root not yet in main" test (`merge-base --is-ancestor origin/card/<root> origin/<main>`) comes before any app-repo fetch. The `git pull` in rule 4 is the knowledge repo's. If fetch.prune is set and the first merger has deleted the chain branches, the test "fails" on a missing ref. | A stale `origin/<main>` reads as unmerged, so the second racer attempts a merge that is redundant. With pruned refs, `--tip` exits 1 "never deleted before the chain merges", a false alarm. |
| 5 | Low | factory/standards/split-code-cards.md:80-81 | "run `cleanup.sh --card <id> --apply` for every earlier chain card" does not say whether a rule-4 or rule-5 merger includes its own card. Its step-5 cleanup ran before the merge and kept the local branch, which was still unmerged. | The merger's own merged local branch is left behind until a cleanup sweep reports it. |

## Files to load

| Path | Why |
|---|---|
| `board/done/p0f-26-merge-policy-for-split-code-cards.md` | §Review: the findings verbatim |
| `factory/standards/split-code-cards.md` | the rule |
| `factory/standards/definition-of-done.md` | §Universal gate, §The three closures |
| `factory/agents/reviewer-code.md` | §Checklist |
| `factory/scripts/lib.sh` `module_holder`, `factory/scripts/worktree.sh` remove | what AC2 and AC4 must fit |

## Out of scope

- The `claim.sh` guard for open chains: done by `p0f-61-claim-respects-open-chains`.
- **Script changes found, for new cards (no script edited here):**
  1. `claim.sh`/`lib.sh`: keep holding a chain's modules while every card is closed but the chain is
     unmerged (today they free at the last close: f2 round 2 finding 2), and make the "has not merged"
     refusal name rule 5 ("merge it first") instead of only "wait" (AC26).
  2. `claim.sh`: refuse a chain card while another card of its chain is in `in-progress/` or `review/`,
     for chains whose cards hold `modules: []` (AC2; the standard checks it by hand meanwhile).
  3. Optional: a `chain.sh --merged <id>` answer for rule 4's "root not yet in main" test (AC28 is met
     in prose with `fetch --prune`).
- **Document outside this card's modules:** AC20, `review-loop.md`:217 still says `split.sh`'s "It
  gates nothing" is wrong for a `risk-` card; `split.sh` no longer writes it. One-line removal.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (Factory document card, and the
      definition-of-done "Factory — a document card" gate) on 2026-12-29, 2 items fixed: the
      `standards/INDEX.md` count for `split-code-cards.md` drifted past 10% (~155 → ~175; that INDEX
      is outside the modules, a count-only edit as in earlier rounds), and `reviewer-code.md`'s INDEX
      did not name the new chain-card section.

Source of truth: `chain.sh`, `lib.sh` chain helpers and `claim.sh` as of p0f-61 (`25a0d5c5`);
`factory/scripts/tests/chain.sh` passes (0 failures). SCC = `split-code-cards.md`.

| AC | Met? | How | Where |
|---|---|---|---|
| 1 | Yes, done | Gate item says a chain card closed unmerged leaves it unticked with the open cards; "Items a surviving finding breaks" extends to a PASS chain card; SCC rule 1 says "whatever the closure" | DoD §Universal gate, §The three closures; SCC rule 1 |
| 2 | Yes, done (hand rule) | "One chain card at a time": claim only when `chain.sh` shows no other chain card in flight; script change 2 listed. Owner-delegated 2026-12-29: recommended option (weighed: a hand rule now plus a script later; accepting diverged branches, which rule 6 then has to reconcile) | SCC §Starting |
| 3 | Yes, done | `reviewer-code.md` new "Chain card" section: base-check item | reviewer-code §Checklist |
| 4 | Already met | No text claims `cleanup.sh` keeps an unmerged chain branch (`grep -rn "cleanup.sh. keeps\|keeps an unmerged" factory AGENTS.md`: none); `.f1` removed it | — |
| 5 | Already met | `chain.sh` leaves `.m<n>` cards out (`lib.sh` `chain_followup`; tests/chain.sh AC1 "a follow-up (.m) card is not"); SCC says so | SCC §The chain and its tip |
| 6 | Already met | `--tip` counts heads by commit, so a closed card with no new commit is no second head (tests/chain.sh C2, "same commit") | — |
| 7 | Already met | SCC §The held scope, last paragraph, tells the two senses apart (kept in the rewrite) | SCC §The held scope |
| 8 | Yes, done | The hand rule is retired; `claim.sh` reads dependencies by `parent:` membership, so nobody follows it from HANDOFF | SCC §The held scope |
| 9 | Yes, done | This card owns it (claim-protocol and AGENTS.md are its modules): the hand skip line is gone from both; claim-protocol's first step is now rule 5, its HELD row covers the chain guard | claim-protocol §Claiming a card, §Exit codes; AGENTS.md "Taking work" |
| 10 | Yes; `claim.sh` part already met | `claim.sh` header lines 6-9 already describe the chain guard (p0f-61); `factory/INDEX.md`'s `claim.sh` row now says it | factory/INDEX.md Scripts |
| 11 | Yes, done | The "Taking work" row names claim-protocol's first step (merge a waiting chain) before `claim.sh` | AGENTS.md |
| 12 | Yes, done | No exception hangs on the line any more: `claim.sh` exempts chain cards by membership | SCC §The held scope |
| 13 | Yes, done | The every-session paragraph and "that line" are gone with the hand rule | SCC §The held scope |
| 14 | Yes, done | `claim.sh` exempts a chain's own cards on both counts (`chain_claim_refusal`: "never stopped by that chain"); SCC says so; the hand rule is gone, so no two rules to disagree. Note: p0f-61's AC6 text named modules only; its code covers both | SCC §The held scope |
| 15 | Yes, done | The intro says `--check-base` runs from the app worktree; its table row says so | SCC §The chain and its tip |
| 16 | Yes, done | Snippet chained with `&&`, so a failing `--tip` stops before `worktree.sh` | SCC §Starting |
| 17 | Yes, done | A fetch warning from `--tip`/`--check-base` is "not a safe answer" | SCC §The chain and its tip; §Starting; §The base check |
| 18 | Yes, done | Exit 1 or a fetch warning: the check is owed, no PASS without exit 0; same in reviewer-code | SCC §The base check; reviewer-code |
| 19 | Yes, done | A `.m<n>` card's own fix cards are not members, it roots its own chain (matches `chain_followup`, which stops the link up only at the `.m` card) | SCC §The chain and its tip |
| 20 | No: outside modules | `review-loop.md` not in this card's modules; listed in Out of scope | — |
| 21 | Yes, done | Implementer step 4: chain card runs `--check-base` (exit 0) before review | implementer §Method |
| 22 | Yes, done | Any exit but 0 means close unmerged; record exit and output in Notes; not a finding | reviewer-code "Chain card" |
| 23 | Yes, done | The chain-card section applies to test-first and implementation cards | reviewer-code "Chain card" |
| 24 | Yes, done | Exit codes listed per option, `--may-merge`'s exit-1 causes and exit 3's document-card root included | SCC §The chain and its tip |
| 25 | Yes, done | Rule 4 promises "Already up to date" only on one tip; diverged → rule 6, a reconcile card (fix-card shape, `parent:` a head) that becomes the tip | SCC rules 4, 6 |
| 26 | Yes, doc part done | Reached from claim-protocol's first step and HELD row and from the AGENTS row; `claim.sh`'s own message is script change 1 | claim-protocol; AGENTS.md; SCC rule 5 |
| 27 | Yes | Owned by AC30, done here | — |
| 28 | Yes, done | Rule 4 fetches the app repo with `--prune` first; a gone `origin/card/<root>` means already merged | SCC rule 4 |
| 29 | Yes, done | After-merge cleanup covers every chain card, the merger's own included | SCC §Closing |
| 30 | Yes, done | DoD §Closing order: "only place … for a card on its own"; chain cards follow SCC at step 2, rules 4-5 can merge after step 4; implementer step 6 agrees | DoD §Closing order; implementer §Method |

Conflicts between ACs: AC12-AC14 and AC8 asked to repair the hand skip rule; AC9 retires it now that
`claim.sh` guards. Retiring resolves all four, so they were not edited separately.

Line counts: SCC 174, DoD 295, claim-protocol 222, reviewer-code 127, implementer 76, factory/INDEX
108, AGENTS.md 59; each keeps its INDEX. Tests 2026-12-29: `any-tool.sh`, `known-issues-rule.sh`,
`gate-records.sh`, `chain.sh` all exit 0.

`release.sh <id> review` refuses without this — see
`factory/standards/review-loop.md#pre-flight`.

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: PASS — fresh `reviewer-spec`, Opus 5.5 high, 2026-12-29. Verdict word for word:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/claim-protocol.md:26; factory/standards/split-code-cards.md:88-92, :157-159 | The old skip rule used to cover one case: every chain card closed, chain not merged. In that case `claim.sh` frees the chain's modules (lib.sh:794-795 needs an open card). The new first step, "merge it before claiming", now covers it. It says nothing about a session that cannot finish the merge: no push rights to main, or a merge into a main that has moved and that it should not resolve without review. The old text would have had that session skip. Script change 1 closes this, and it has no card yet. With the step followed, the coverage matches the old rule, because both depend on the HANDOFF line, so I did not grade it High. | Chain `c1` on `languages` is all closed and unmerged after a closer died during rule 4. Session S reads the first step and tries rule 5, but the merge into main conflicts or is refused. The text does not say what to do next, so S goes on and claims a `languages` card. `claim.sh` allows it, and the card builds from main without c1's scope. |
| 2 | Medium | factory/standards/split-code-cards.md:124-128; factory/standards/claim-protocol.md:24-43; card :170-171 | AC2's "one chain card at a time" rule has two problems. (a) Nothing reaches it before a claim. It sits in §Starting a chain card, which implementer.md step 1 opens only after `claim.sh` has run. claim-protocol and AGENTS never mention it. The text also does not say what a session should do when it finds the rule already broken. (b) It says module exclusivity "already stops this when the cards hold modules". That is false for narrowed, disjoint modules (f2 round 2 finding 1 says "empty or narrowed"). Script change 2 covers only `modules: []`. | `c1` has modules [a,b]. `c1.f1-a` is narrowed to [a] and `c1.f2-b` to [b]. Two sessions claim one each: `module_holder` finds no overlap, and the chain exempts its own cards. Both branch from `origin/card/c1` and diverge. The second closer's `--tip` exits 1, and rule 6 costs a reconcile card and its loop. Script change 2, built as listed, would not prevent this. |
| 3 | Medium | card :109, :166-175; factory/standards/review-loop.md:257-260 | AC20 and script changes 1-3 are written up only as Out of scope prose. No card exists in `todo/` (I searched todo/ for "gates nothing", "keep holding", "--merged": none). Their findings are on factory standards and scripts, so review-loop §Follow-up cards needs one card per finding. Today nothing in the card makes the closer file them before `done/`. | The card closes as it stands. Line 216 of review-loop.md keeps the stale "It gates nothing" text. The hand checks for findings 1 and 2 stay in force for good, because no card owns the scripts that would retire them. |
| 4 | Medium | split-code-cards.md:124 (owner-delegated 2026-12-29); board/HANDOFF.md:213-215 | The new owner-delegated choice ("one chain card at a time") is recorded only in the standard and on the card. Its three sibling chain decisions of the same date sit in HANDOFF §Decisions, with the options weighed. So does row 215's "every session skips a card touching an open chain". The card's retirement of that skip, and the merge-first step that replaces it, are not recorded there. The DoD document gate says a superseded decision is named, with its date and source. | The owner's bulk review at the next gate reads HANDOFF §Decisions and phase-5-gate items 29-31. It never sees the new rule or the change to row 215, so a delegated choice goes unreviewed. |
| 5 | Low | split-code-cards.md:115-122 | The `&&` chain stops on a non-zero `--tip`. A fetch warning, though, comes with exit 0, and the snippet carries on. "A fetch warning is a failure too" is prose after the block, which is the pattern f1 finding 2 objected to. | This is f1 finding 3's stale-ref case. The snippet creates the worktree from an old tip. The base check catches it only if the reviewer's fetch works. |
| 6 | Low | factory/agents/reviewer-code.md:94-96 vs split-code-cards.md:68-73 | reviewer-code says any non-zero `--may-merge` sends the card to rule 1. Rule 1 is defined only for exit 2, and so are its steps: the HANDOFF line and re-pointing dependents. Exit 1, for example a broken `parent:` link, has no stated closing procedure. | An author gets exit 1, reads rule 1, finds that it applies to exit 2 only, and has no instruction to follow. |
| 7 | Low | card :179-183, :224-226 | The pre-flight names no search for the files that cite the changed text (DoD document gate, item 2). It also edited `factory/standards/INDEX.md`, which is outside the card's modules, while it left AC20 undone for that same reason. My own search found every citing file in agreement: review-loop:216, cleanup SKILL:23, severity-rubric:22, factory/INDEX:81,84, phase-5-gate:118-119, p0f-61…m1:94. All anchors resolve. | No failure scenario identified. The gate record is incomplete, and module discipline was applied two different ways. |

Notes: Retiring the skip rule: claim.sh and lib.sh:619-822 read; the dependency half is now strictly better (parent: membership, origin check); no-module chain cards were never covered by the old rule; the all-closed-unmerged case now relies on rule 5 as first step instead of a hand skip, both triggered by the HANDOFF line; no High, finding 1 the caveat. Pre-flight: AC4-7 hold; AC8 and AC12-14 settled by AC9. Rule 5 agrees across claim-protocol, split-code-cards and AGENTS. AGENTS.md has ## INDEX; CLAUDE.md is @AGENTS.md alone; Claude-only names only on "Claude Code" lines. AC20 left undone acceptable if a card is filed (3). Line counts SCC 174, DoD 295, claim-protocol 222, reviewer-code 128, implementer 77, AGENTS 60. No shell: any-tool.sh passes by inspection; known-issues-rule.sh checks none of these files; neither run.
````

Closure: Passed. Findings to `p0f-62` and `p0f-26…m2-gathered`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: filed from `p0f-26` round 1.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 2 Mediums 4-6 appended (AC5-AC7).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: f3 round 1 Mediums 2-3 and Lows 4-5 appended (AC8-AC11). **For the coordinator: AC9 (f3 Medium 3)** — nobody owns removing the hand skip rule from `claim-protocol.md` and AGENTS.md when `p0f-61` lands; p0f-61's Out of scope forbids editing `claim-protocol.md`.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: f3 round 2 findings 1-3 appended (AC12-AC14).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `factory/standards/split-code-cards.md`, `factory/standards/definition-of-done.md`, `factory/agents/reviewer-code.md`, `factory/standards/claim-protocol.md`, `factory/INDEX.md`, `AGENTS.md`, because its ACs edit split-code-cards.md (AC1, AC2, AC4-AC8), definition-of-done.md (AC1), reviewer-code.md (AC3), claim-protocol.md and AGENTS.md (AC9, AC11), factory/INDEX.md (AC10). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: f1 round 1 findings 1-7 appended (AC15-AC21).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: f2 round 1 findings 3-5 appended (AC22-AC24).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: f2 round 2 findings 1-5 appended (AC25-AC29) and the coordinator's AC30; modules now include `factory/standards/definition-of-done.md` and `factory/agents/implementer.md`.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed and worked AC1-AC30 (AC20 outside modules; script changes listed in Out of scope). Released to review (fresh `reviewer-spec`).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 1 PASS recorded. Findings 1-2 (script part) and script changes 1-3 → `p0f-62-chain-guard-script-gaps`; AC20, findings 3-7 and the text part of 1-2 → `p0f-26-merge-policy-for-split-code-cards.m2-gathered`; finding 4 fixed in HANDOFF §Decisions now. Closing.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 1 VERDICT: PASS
