---
id: p0f-26-merge-policy-for-split-code-cards.f1-chain-includes-risk-fixes
title: List every chain card by parent:, including a risk- card's own fix cards
phase: 0
agent: spec-writer
status: done
modules: [factory/standards/split-code-cards.md, factory/standards/review-loop.md, factory/agents/implementer.md]
depends_on: [p0f-61-claim-respects-open-chains]
repo: knowledge-repo
severity: High
parent: p0f-26-merge-policy-for-split-code-cards
depth: 1
source: review of p0f-26-merge-policy-for-split-code-cards round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T11:40:37+0530
branch: 
review_round: 1
review_lines: 1
---

# p0f-26-merge-policy-for-split-code-cards.f1-chain-includes-risk-fixes — fix surviving finding: chain-includes-risk-fixes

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

Paste the reviewer's row and its concrete failure from `p0f-26-merge-policy-for-split-code-cards`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

Round 2 verdict, row 1:

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | factory/standards/split-code-cards.md:30-40; factory/scripts/split.sh:36-38, :187-205 | The listing snippet does not match the chain's own definition ("every card whose `parent:` leads back to it", :29-30). It finds fix cards only by the `<root>.` prefix, and `risk-` cards only when `parent:` names a `<root>…` id. A `risk-` card has no `depth:` field, so when it FAILs round 2, `split.sh` takes it to depth 0 and the split path, and files `risk-001-z.f1-a` with `parent: risk-001-z`. Neither branch of the snippet finds that card, so the statement at :31 that every fix card "starts with `<root>.`" is false for these. H2's fix stops one level short. | `risk-001-z` (parent `c1.f1-x.f1-y`) FAILs round 2 with Criticals a and b, and `split.sh` files `risk-001-z.f1-a` and `risk-001-z.f2-b`. `f1-a` passes while `f2-b` is in todo/, so it is pushed and not merged. `f2-b`'s author lists the closed cards (`c1`, `c1.f1-x`, `c1.f1-x.f1-y`, `risk-001-z`), and `f1-a` is not among them. The tip loop prints `risk-001-z`, so `f2-b` branches without a's fix, and the base check prints nothing. `f2-b` passes last and rule 3 merges it alone. Main now holds `risk-001-z`'s change with Critical a, the exact outcome of round-1 H1/H2. The `risk-` card is the card most likely to fail, since three loops already failed on that problem. |

## Reproduction

On `factory/standards/split-code-cards.md` as of HEAD a17fab69, §The chain and its tip:
1. Board `done/`: `c1`, `c1.f1-x`, `c1.f1-x.f1-y`, `risk-001-z` (`parent: c1.f1-x.f1-y`),
   `risk-001-z.f1-a` (`parent: risk-001-z`); `todo/`: `risk-001-z.f2-b`.
2. Run the listing snippet with `<root>` = `c1`.
3. It prints `c1 c1.f1-x c1.f1-x.f1-y risk-001-z`: `risk-001-z.f1-a` is missing, so the tip loop
   prints `risk-001-z` and the base check passes a branch without a's fix.

Observed 2026-12-29 by the round 2 reviewer (hand trace), the steps above.

## Acceptance criteria

- [x] AC1 — `split-code-cards.md` §The chain and its tip lists chain cards with `factory/scripts/chain.sh <card-id>`
      (from `p0f-61`), not a prose snippet; the reproduction's board run through it lists
      `risk-001-z.f1-a` as closed and `risk-001-z.f2-b` as open.
- [x] AC2 — The definition of a chain says membership is by `parent:` alone (no id-prefix claim), and
      `.m<n>` follow-up cards are not members.
- [x] AC3 — §Starting and §The base check use `chain.sh --tip` and `chain.sh --check-base`; no hand
      loop is left in the standard. Every other file that cites them agrees (search named).
- [x] AC4 — The class: every other place in the factory that finds chain cards by id prefix is named
      and changed, or shown to be none.
- [x] AC5 — The regression check: the reproduction, re-run on the changed text and `chain.sh`, no longer shows the defect, and is recorded in the Pre-flight.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `factory/standards/split-code-cards.md` §The chain and its tip, §Starting a chain card, §The base check | the defect |
| `factory/scripts/chain.sh` (from `p0f-61`) | the script to call |
| `projects/ebook-generator/board/done/p0f-26-merge-policy-for-split-code-cards.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Writing `chain.sh` → `p0f-61-claim-respects-open-chains` (this card depends on it). Until it lands,
  the standard's interim text stands.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist (Factory document card, and the
      definition-of-done "Factory — a document card" gate) on 2026-12-29, 1 item fixed: the first
      draft said a `.m<n>` card is out of the chain because it has no `parent:`; `lib.sh`
      `chain_followup` excludes it by name even with one, so the text now says so.

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| p0f-26 round 2 High 1: the listing snippet finds fix cards by `<root>.` prefix and misses a `risk-` card's own fix cards | Yes, by reading HEAD of `split-code-cards.md` before this card: the snippet's `ls … sed '<root>\.'` and `grep 'parent: <root>'` cannot match `risk-001-z.f1-a` (`parent: risk-001-z`) | §The chain and its tip: membership by `parent:` alone, `.m<n>` excluded; both snippets replaced by a `chain.sh` table (list, `--tip`, `--check-base`) with its exit codes. §Starting uses `chain.sh --tip`; §The base check uses `chain.sh --check-base`. `review-loop.md` §The split and §Depth guard, and `implementer.md` step 1, now cite `chain.sh --tip` instead of `origin/card/<last>` | AC5 run below; `grep -rn "origin/card/<last>\|chain card that closed last" factory AGENTS.md` finds only the example comment in §Starting; `any-tool.sh` 0, `known-issues-rule.sh` 0 |

| AC | Met? | Evidence |
|---|---|---|
| AC1 | Yes | `split-code-cards.md` §The chain and its tip, the `chain.sh` table; reproduction board through `chain.sh` (AC5) |
| AC2 | Yes | same section, first paragraph: "Membership is by `parent:` alone, never by id prefix"; `.m<n>` never a member |
| AC3 | Yes | §Starting (`chain.sh --tip`), §The base check (`chain.sh --check-base`); no `merge-base` or `ls` loop left (`grep -n "merge-base\|ls \$B" split-code-cards.md`: none). Citing files: `grep -rn "base check\|chain and its tip\|Starting a chain card\|origin/card/<last>" factory AGENTS.md` → `review-loop.md` :185-187, :214-216 and `implementer.md` :39-40, all changed to `chain.sh --tip`; `factory/INDEX.md` only names the files |
| AC4 | Yes | `grep -rniE "prefix\|<root>\|<parent-id>\.\|\.f<n>" factory AGENTS.md --include=*.md` outside the standard: only `templates/fix-card.md`:23 and `review-loop.md`:173, which give the fix card's id format and find no chain members. The scripts find members by `parent:` (`lib.sh` `chain_members`, from `p0f-61`). None left |
| AC5 | Yes | Scratch knowledge-repo copy, 2026-12-29: board `done/` c1, c1.f1-x, c1.f1-x.f1-y, risk-001-z (`parent: c1.f1-x.f1-y`), risk-001-z.f1-a (`parent: risk-001-z`); `todo/` risk-001-z.f2-b, c1.m1-later (`parent: c1`). `chain.sh risk-001-z.f2-b` printed `root c1`, `closed` for all five, `open risk-001-z.f2-b todo`, exit 0; `chain.sh c1.m1-later` exit 3 ("never joins a chain"). `factory/scripts/tests/chain.sh` AC1 covers the same in the repo |

Line counts: `split-code-cards.md` 126 (INDEX ~130, within 10%), `review-loop.md` 296,
`implementer.md` 74; each opens with its INDEX. Not touched: `.f2`'s Closing and held-scope text, and
the hand skip-rule lines (`.m1-gathered` AC9).

## Review

- Reviewer agent: `reviewer-spec`
- Round 1: PASS — fresh `reviewer-spec`, Opus 5.5 high, 2026-12-29. Verdict word for word:

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | factory/standards/split-code-cards.md:38 vs :84-88; factory/scripts/chain.sh:109 | Line 38 says to run `chain.sh` "from the knowledge-repo checkout", and that sentence introduces the table that includes `--check-base`. But `--check-base` sets `CHAIN_REPO="$PWD"`, so it has to be run from the app worktree, as §The base check says. | A reviewer follows the table and runs `chain.sh --check-base c1.f2-b` from the knowledge-repo root. No `origin/card/*` refs exist there, so every closed card prints `missing origin/card/<id>` and the script exits 2. That is a false High on a correct branch. It fails closed, and §The base check gives the right location. |
| 2 | Medium | factory/standards/split-code-cards.md:71-77 | The three-line snippet does not stop when `--tip` fails. The "stop" instruction is prose after the block. | A session pastes the block and `--tip` exits 1 (for example, a closed card has no branch on origin). `$tip` is empty, so `git branch … ""` fails. `worktree.sh create <child>` still runs and, as :68-69 says, branches from the app checkout's current branch (main). That is the wrong base this section exists to prevent. The base check at review catches it, so the cost is a wasted round. |
| 3 | Medium | factory/standards/split-code-cards.md:46-48, :77; factory/scripts/lib.sh:728-733 | When a fetch fails, `--tip` and `--check-base` warn on stderr and go on with the refs already in the clone, then exit 0. The standard does not mention this warning. :77 tells the session to stop only on a non-zero exit, so an exit 0 with the warning reads as safe. | Session B is on another machine. Its app clone holds an earlier push of `origin/card/c1.f1-a`, made before the final fix commit, and the fetch fails. `--tip c1.f2-b` prints `origin/card/c1.f1-a` at the old commit and exits 0. f2-b branches without a's fix. If the reviewer's `--check-base` runs on the same offline clone, it passes too. That needs several coincidences, so Medium. |
| 4 | Medium | factory/standards/split-code-cards.md:91-93; factory/scripts/chain.sh:118-119; factory/scripts/lib.sh:721-724 | §The base check says only what exit 2 and exit 0 mean. `--check-base` also exits 1: outside a git checkout, or when main cannot be found ("Set FACTORY_APP_MAIN"). The general note at :46 says "not answerable" and does not say whether the reviewer may still PASS. | A reviewer gets exit 1 with "cannot tell which branch is main". Nothing in the base check says the check is still owed, so the reviewer can PASS without the base check ever having run. |
| 5 | Low | factory/standards/split-code-cards.md:29-33; factory/scripts/lib.sh:620-623, :640 | By the prose, a card is a member if its `parent:` "leads back" to the root, and only the `.m<n>` card itself is excluded. The script also leaves out that card's own fix cards: `c1.m1-x` is the root of its own chain, and `chain.sh c1.m1-x.f1-y` prints `root c1.m1-x`. | Someone reading the prose would count `c1.m1-x.f1-y` as a card of chain `c1`, for example when writing the HANDOFF chain line. Low, because :37 says never to work it out by hand. |
| 6 | Low | factory/standards/review-loop.md:216 | This card edited the paragraph, but it still says "`split.sh`'s "It gates nothing" is wrong for it". `split.sh` no longer writes that text (p0f-61; factory/scripts/tests/chain.sh:279-282). | A reader looks for "It gates nothing" in a new `risk-` card and does not find it. |
| 7 | Low | factory/agents/implementer.md:38-40 vs factory/standards/split-code-cards.md:84-85 | The standard requires "the author before asking for review" to run the base check. `implementer.md` only points the author at `--tip`. | An implementer releases a chain card without running `--check-base`. The reviewer catches it, at the cost of a round. |

Notes: Read all three changed files, chain.sh and the lib.sh chain helpers; grepped factory/, AGENTS.md, README and HANDOFF: no other prefix-based chain description or hand loop left. AC1-AC5 met; the standard matches chain.sh's options, output strings, exit codes and membership rules apart from rows 1, 3 and 5. Line counts: split-code-cards 126, review-loop 296, implementer 74, each with INDEX. Out of scope, not graded: stale "claim.sh cannot see a chain yet" at split-code-cards.md:97 and :121-126 (owned by .m1-gathered/.f2). Not verified (no shell): any-tool.sh, known-issues-rule.sh, chain.sh runs, git show 2158658f; AC5 checked by tracing chain_load, chain_root_of and chain_members on the reproduction board plus tests/chain.sh:22-27, :139-147.
````

Closure: Passed. Findings 1-7 to `.m1-gathered`.
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p0f-26-merge-policy-for-split-code-cards round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-a20c58c3: coordinator edit 2026-12-29 (p5-11 round 1, High 4): modules were `[]`; now `factory/standards/split-code-cards.md`, `factory/standards/review-loop.md`, `factory/agents/implementer.md`, because AC1-AC4 rewrite split-code-cards.md and every file citing its chain sections (grep for "base check", "chain and its tip", "Starting a chain card": review-loop.md, implementer.md; factory/INDEX.md only names the file). No criterion changed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: done; chain membership, tip and base now come from `chain.sh`. Released to review (fresh `reviewer-spec`). Next: `.f2`.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). 
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 1 PASS recorded; findings 1-7 to `.m1-gathered` (AC15-AC21). Closing.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 1 VERDICT: PASS
