# Standard: Review Loop (bounded rounds, never parked)

## INDEX
1. [The loop](#the-loop) — the only sequence
2. [Why failure splits instead of blocking](#why-failure-splits-instead-of-blocking) — read before changing anything here
3. [Pre-flight](#pre-flight) — what the author does before asking for a review
4. [Reviewer constraints](#reviewer-constraints) — independence rules, scoped follow-up reviews
5. [Review depth](#review-depth) — light or full, by a rule `pre-review.sh` checks; the full suite in CI before review
6. [The verdict](#the-verdict) — required output shape
7. [What the author may fix](#what-the-author-may-fix) — and the evidence required
8. [The split](#the-split) — what happens when round 2 fails
9. [Depth guard](#depth-guard) — what happens when decomposition runs out
10. [Disagreeing with a finding](#disagreeing-with-a-finding)
11. [Follow-up cards](#follow-up-cards) — where a Medium/Low goes: a known-issues list on a product document card, a card on any other; [Finding every list](#finding-every-list), the one rule a planner follows

Supersedes the "escalate to `blocked/`" rule in KICKOFF.md §5, by the owner's decision of 2026-12-19, and §5 step
4's "new follow-up cards in `todo/`" for product document cards, by the owner's decision of 2026-12-27 ([Follow-up
cards](#follow-up-cards)). Rounds are still capped at two **per card**; what changed is where a failure goes.

## The loop

1. **Pre-flight.** The author runs the reviewer's own checklist against the output
   and records the result on the card. `release.sh <id> review` refuses without it.
2. **Round 1.** An independent reviewer grades the output. Every finding is tagged
   Critical / High / Medium / Low per [severity-rubric.md](severity-rubric.md).
   - No Critical or High → **PASS**, and the loop ends here. One passing review is
     enough to close a card (owner's decision, 2026-12-19).
   - Otherwise → steps 3 and 4.
3. **Fix.** The author fixes **only Critical and High**, and records per finding:
   the reproduction before, the change, and the verification after.
4. **Round 2.** A **fresh** reviewer — not round 1's — grades the output again, and
   checks each claimed fix **against the file**, not against the record of it.
   - No Critical or High → **PASS**. The card goes to `done/`.
   - Any Critical or High remains → the card **splits**. It does not block.
5. Medium and Low findings from either round are never fixed inside the loop. On a product
   document card they go into a known-issues list and no card is filed; on any other card they
   become new cards in `todo/` ([Follow-up cards](#follow-up-cards)).

There is no round 3 on a card. A third attempt happens on a *new, narrower card* with its own fresh pair of rounds.

`release.sh` counts the rounds in the card's `review_round` field and refuses a third. On the way in it gives the
card a `- Round <n>:` line for the round, if there is no empty one.

A card leaves `review/` with a verdict under that line, whatever column it goes to. PASS and FAIL spend the round.
BLOCKED gives it back, and the next round has the same number and a new line. If nobody graded the card, `release.sh
<id> <column> --ungraded -m '<why>'` writes the BLOCKED for you. Never use it because a verdict is missing: ask the
reviewer for it. If that verdict comes after all, it is no round: paste it below the BLOCKED, and treat its findings
as input for the next round. Not under the new line of that next round, where it would count.

## Why failure splits instead of blocking

The two-round cap exists to stop a review becoming an unbounded negotiation. The cap needs somewhere for a
persistent failure to go. Parking the card in `blocked/` was that place, and it was wrong in practice: it stopped
the 90% of the card that had passed, it made a review failure look like an external dependency, and it required a
human for something the factory can decompose by itself.

So a surviving Critical/High now becomes **its own card**: narrower, with the finding verbatim, a reproduction, and
a fresh loop. The parent closes with the scope that passed. Work keeps moving, the cap holds, and the finding is not
lost — it is now the whole subject of a card instead of a footnote on one.

**A review outcome never puts a card in `blocked/`.** If you are reaching for `blocked/` because a review failed,
you want [the split](#the-split).

## Pre-flight

Before releasing to `review/`, the author:

- [ ] opens the reviewer agent file named on the card and walks **its** checklist against the output; if the card
      delivers two kinds of thing, the other kind's too ([which gate applies](definition-of-done.md#which-gate-applies));
- [ ] fixes anything those checklists catch;
- [ ] ticks the card's Pre-flight line, with every agent file whose checklist was walked, the date, and the fixes;
- [ ] writes, beside that line, a short AC-to-evidence table (`| AC | Evidence (file:line or command) | Met? |`),
      one row per acceptance criterion, so the reviewer checks evidence instead of hunting for it. On an app
      code card `pre-review.sh <id> <app-worktree> --write` writes it from the card's test run; fill each `?`. Every card
      skeleton has it; `release.sh` refuses a card with no table or a missing `ACn` row (the reviewer's first checklist item judges the evidence);
- [ ] re-runs every number the output states (a README figure, a count, a test total), correcting any that changed.

This is not a self-review and does not substitute for one. It exists so a review round is never spent on something
the author could have caught by reading the grading criteria — a round is expensive and there are only two.

## Reviewer constraints

A reviewer:

- is **independent**: a fresh session or agent, of any tool, started for this review with only
  the output, its card or spec, its `factory/agents/reviewer-<kind>.md`, and what that file's
  load table lists (module map, ADRs, rubric, cited files): reference, never the author's
  working. The author's own session asking itself is not a reviewer. In another tool: a new
  session. In Claude Code, one way: a subagent through the `Agent` tool;
- sees **the output, the card/spec it was written against, and that reference**, nothing else:
  never the author's reasoning, drafts, chat, or intermediate notes;
- never edits any file. No review agent has `Write` or `Edit` in its `tools:` (only Claude Code
  enforces that; in any tool the role's `Never` section keeps it read-only). Four have `Bash`, to run tests;
- does not propose an implementation, only names the defect and its consequence;
- grades round 1 or round 2 of a given card, never both.

**A follow-up card's review is scoped** (owner, 2026-12-27, lever 3). A follow-up card's id adds to its parent's a
`.f<n>-<slug>` (`split.sh`), `.m<n>-<slug>` or `.l<n>-<slug>` (one Medium or Low), or `.m<n>-gathered` (a batch, lever
1), at any depth (`<id>.f1-a.m2-b`). The reviewer reads the card, the findings it answers, the diff, and the sections
the diff touches, not the whole documents; the INDEX and 300-line checks still run on every touched file. A first-pass
or `risk-` card keeps the full review. Every `reviewer-*.md` and the review skill's "What you load" say so.

If a reviewer cannot evaluate the output because a required input is missing (no card, no acceptance criteria), the
verdict is **BLOCKED**, not FAIL — that is a verdict value, and it means "I cannot grade this", not "park the card".

## Review depth

Owner's decision of 2026-12-30 (`p0f-67-faster-card-cycle`): the depth is set by risk, by a rule a script checks,
never by the author's say-so. On an app code card `pre-review.sh <id> <app-worktree>` prints it as `REVIEW`:

| Tier | When | The review | Effort |
|---|---|---|---|
| light | at most 200 changed source lines (test files not counted); no changed path, module or card title holds a word for money, deletion, access or secrets (pay, paying, unpaid, price, quote, buy, credits, charge, amount, rupee, ₹, refund, erasure, admin, sign in, token, role...: the list is `pre-review.sh`'s); and no module that is always full: at `xhigh`, as holding money or deletion, `src/modules/` `orders`, `catalog`, `ledger`, `edits`, `fixes`, `account-closure`, `library`, `blob-store`, and `src/app/new`, `src/app/orders`, and billing and payments, whose path words are money words; at `high`, admin, accounts, auth, `src/app/api` | the diff, the card's tests (`pre-review.sh --tests`) and its criteria; beyond them only, when the diff calls for it, the module map's §Allowed calls, one §Modules row per changed interface, the changed module's `index.ts`, and the ADR lines an added dependency's search finds (`reviewer-code.md` §Review depth) | `medium` |
| full | any other card, a factory script card included | all that `reviewer-<kind>.md` loads | `high`; `xhigh` for money or deletion |

Whoever starts the reviewer gives it that effort or more, never less. Both tiers keep the independent reviewer, two rounds,
a run of the card's own test files, `tsc` and the reviewer's mutants (the full `npm test` never runs on the Mac unless GitHub
is down, said on the card), and the full-suite evidence the reviewer reads: the branch's full-suite CI run, the GitHub run URL of the
pushed head, green, or red only on failures the card shows are not its own; CI runs neither the schema-copy nor the real-Typst tests. A card that changes `src/modules/layout` or `src/modules/render` also gets the real-Typst tests of `test/render.test.ts`, which CI skips, run by its reviewer with the Mac's scratch Typst and fonts (`RENDER_TYPST_PATH`, `RENDER_FONT_DIR`; owner-delegated 2026-12-31: recommended option); the review's Notes give the result. The merge commit gets its own CI run ([Merging](definition-of-done.md#merging-in-your-own-worktree)), the full suite except the schema-copy and real-Typst tests; if it fails after a PASS, the fix goes back to review as a new round.

## The verdict

Exactly one of **PASS** / **FAIL** / **BLOCKED**, then the findings table:

```
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Critical | specs/SPEC.md:88 | Page-count guarantee has no tolerance band | Renderer cannot satisfy "exactly N pages"; every book fails validation |

Notes: <= 10 lines. Scope reviewed, what you verified yourself, and anything you could not check.
```

- **PASS** = zero Critical and zero High. Mediums and Lows may still be listed.
- **FAIL** = one or more Critical/High.
- **BLOCKED** = cannot grade; say exactly what is missing.

**Recording it on the card.** Paste the block whole into the card's `## Review` section, under the **last** `- Round
<n>:` line of its round, with `VERDICT: PASS` (or FAIL, or BLOCKED) alone on its line. `release.sh` has put that
line there: fill it in, and do not add another. Only the first such line there counts. What follows it is the
reviewer's text, and what stands above the first round line is evidence; both may quote another card. A verdict
anywhere else, in bold, or with more on its line means nothing to the scripts, and they refuse the card instead of
guessing. So paste the review in a fence: without one, a round line that it quotes looks like a line of this card,
and the scripts refuse that too. If the review itself contains a code fence, paste it inside a longer one (four
backticks); a fence left open hides everything below it.

`release.sh` allows `done/` when the current round has a PASS, or after one of the two markers that `split.sh`
writes. All three are listed in [definition-of-done.md](definition-of-done.md#the-three-closures). Keep the round
line as it is and write after its colon: if it is missing, every move and the split are refused.

## What the author may fix

Only findings tagged Critical or High, and only what the finding names.

For each one, record on the card, before round 2:

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 | the command/input that showed it | what was changed | the command/output showing it gone |

**Reproduce before fixing and verify after.** A fix recorded but never applied has already happened once in this
factory and survived a review round by being believed. Round 2 checks the file, not this table — but the table is
what lets a round-2 reviewer find the fix quickly.

Using the fix step to refactor, rename, or extend scope invalidates the review: round 2 would be grading something
round 1 never saw.

## The split

When round 2 still shows Critical/High, run:

```sh
factory/scripts/split.sh <card-id> <slug-for-finding-1> [<slug-for-finding-2> ...]
```

It:

1. refuses unless the card is in `review/` and its last recorded verdict is a FAIL;
2. creates one fix card per surviving finding, `<card-id>.f<n>-<slug>`, in `todo/`, in the
   shape of `factory/templates/fix-card.md`, stamped with the parent id and the depth;
3. writes the split outcome onto the parent and lists the children;
4. prints what is left for you, in order: fill in the new cards, record the Medium and Low
   findings (the known-issues list on a product document card, cards on any other: [Follow-up cards](#follow-up-cards)),
   then release the parent to `done/`.

The script copies the parent's reviewer (its `reviewer:` field, else its `Reviewer agent:` line, else reviewer-code).
Name the one for what the finding is about ([which gate applies](definition-of-done.md#which-gate-applies)), in all
three places of the new card: the `reviewer:` field, the Pre-flight line and `Reviewer agent:`.

The parent closes with the scope that passed; the surviving findings are no longer in it. On a code card the
parent's branch is **not merged**. Every fix card starts from the chain's tip, the branch `chain.sh --tip <card-id>`
prints, and the chain merges as one when its last card passes (`chain.sh --may-merge` exits 0); the reviewer runs
the base check. All of it: [split-code-cards.md](split-code-cards.md).

Each fix card gets its own **fresh** two rounds, with reviewers who graded neither round of the parent. The author
fills in the finding verbatim, its reproduction, and acceptance criteria that are satisfied only when the finding is
gone.

A split is a normal outcome, not a failure of the session. It is the factory narrowing a problem it did not solve in
one pass.

## Depth guard

A fix card carries `depth`. Decomposition stops at **depth 2**: three bounded loops on progressively narrower
statements of one problem means further splitting will not help.

At that point the work still does **not** park. `split.sh --accept <card-id> <slug>` files a `risk-<nnn>-<slug>`
card in `todo/` (its reviewer in the same three places), writes the `ACCEPTED LIMITATION` record onto the parent, and
prints the steps that are yours, in order:

1. fill in the `risk-` card: the finding word for word, its severity, its reproduction, and
   what it costs to live with. Anyone may claim it later;
2. add it to `board/HANDOFF.md` under Known gaps, so every future session reads it. That
   is also how the owner hears of it, as information and not as a gate. **No card waits on the
   board**; on a code card the scope that passed stays off main until the `risk-` card passes.
3. record the Medium and Low findings ([Follow-up cards](#follow-up-cards)), then release the
   parent to `done/`.

On a code card the branch still does not merge. The `risk-` card starts from the chain's tip (`chain.sh --tip
<card-id>`), which here is the accepted card itself. When it passes it merges the chain only if `chain.sh
--may-merge` exits 0, else it closes unmerged ([split-code-cards.md](split-code-cards.md#closing-a-chain-card),
rules 1, 3-5); the `risk-` card `split.sh` writes says so itself: it gates the chain.

An accepted limitation is a deliberate, recorded decision to proceed with a known defect. It is not the finding
being dismissed: it keeps its severity, it keeps its reproduction, and it is listed where nobody can miss it. The
next session may pick up the `risk-` card at any time.

**No review outcome, at any depth, puts a card in `blocked/`.** That column is
only for a dependency outside the factory's reach — credentials that do not exist yet, a vendor decision, an owner
choice that genuinely has no default. Even then, prefer proceeding under a stated assumption and recording it.

## Disagreeing with a finding

An author who believes a finding is wrong does not silently ignore it. They record the disagreement on the card with
evidence, and round 2 judges the artifact as it stands.

If round 2 upholds a disputed finding, it still splits. The fix card's **first** acceptance criterion is then
"determine whether the finding is real, with evidence" — a legitimate outcome of which is "it was not; here is why",
closing the card without a code change. Disagreement is resolved by investigation on its own card, never by a
standoff that parks the work.

## Follow-up cards

Where a Medium or Low finding goes depends on the kind of card it was found on (owner's decision of 2026-12-27,
`p0f-55-lean-review`):

- **A product document card** files **no card**: a Phase 1-5 card whose gate ([which gate applies](definition-of-done.md#which-gate-applies))
  is Research, Spec / feature file, Design, Architecture, Plan or Prototype (a Phase 6-8 prototype or
  investigation card for a bug is any other card; a Phase 1-5 one run late, after code is planned, is still this kind). The finding goes, word for word with its
  severity and `Source: review of <card-id> round <n>`, into `known-issues-<name>.md` in the reviewed document's
  directory (a prototype's: `prototypes/<slug>/`, beside its README); `<name>` is the feature (`f01` to `f12`), the
  module, the prototype's slug, or `spec`, `research`, `design` or `architecture` when it spans several. INDEX first, ≤300 lines; a full one goes on in `known-issues-<name>-part2.md`.
- **The list is read, not worked.** Phase 5 planning cards, and each Phase 6 build card's planner when it
  writes `Files to load`, find their lists by [Finding every list](#finding-every-list), never by a fixed
  path; the plan's reviewer checks it. **An entry ends up** (every list says the same) as a code card's criterion,
  as an edit the planning card makes to the document the list is about (a spec or feature file: its second kind
  of output, so pre-flight and review also walk `reviewer-spec`'s checklist, and a choice only the owner can make
  is asked, not edited in; the gate packet, for the plans list: a plan, like the card), or dropped with a line why.
- **Any other card** keeps the rule: code in `../ebook-app`, any card from Phase 6 on, end-to-end and operations
  cards, a factory script or test, and a **factory document card** (gate "Factory — a document card": a standard, agent file,
  skill, template, guide, router, index or board record). One card per Medium/Low finding or per coherent
  cluster (`.m<n>-gathered`), citing `Source: review of <card-id> round <n>`, so the trail survives. A bare
  "document card" in [split-code-cards.md](split-code-cards.md) and `chain.sh` means one with no app branch.

Why: on paper follow-up chains did not converge (`risk-001`: parent, `.f1`, `.m1`, `.m2`; 163 of 181 `todo/` cards
were follow-ups, retrospective of 2026-12-27), and a paper finding costs little to carry until its code is planned.

### Finding every list

The one rule for finding the known-issues lists (`p0f-55-lean-review.f1-load-every-list`). Every other factory file
points here instead of naming list paths, so they cannot drift apart:

1. **Find.** At the start of the planning session, take every file under `projects/<project>/`
   named `known-issues-*.md`, `-part2` files included, in any directory:
   `find projects/<project> -name 'known-issues-*.md' -not -path '*/board/*'`. The result is the
   whole set, wherever review put a list (`specs/`, `specs/features/`, `adr/`, `architecture/`,
   `prototypes/*/`, ...); a list seeded on the card is a copy and may be stale, so run it again.
2. **Read each INDEX.** Run `factory/scripts/tests/known-issues-rule.sh`, then of every list found
   read the header and the INDEX only. A section is about the modules its own `Module:` or
   `Modules:` paragraph names (the section's tag; `module-map.md` names); its INDEX line repeats
   them, and the script fails when the two differ, so the INDEX is enough while it passes. If it
   fails, select by the tags instead: `grep -n -A2 -E 'Modules?:' <list>`.
3. **Load in full** what concerns the plan: the whole list of the feature planned
   (`known-issues-fNN.md`); the whole of any list whose name or header names that feature or a
   module the plan schedules, or says it is read at every planning card; and, of every other list,
   each section whose tag (step 2) names that feature or such a module, and each section with no
   tag whose INDEX line names no feature or module at all, since it cannot be ruled out. A tag names the
   `module-map.md` modules it mentions ("Module: none (… read by `metering` …)" names `metering`); one naming
   none is no tag. Another feature's `known-issues-fNN.md` is that feature's: its untagged sections are skipped.
4. **Record.** The plan's known-issues accounting names every list step 1 found, each as `whole`,
   `§<n>, §<m>` (the sections loaded) or `skipped: names only features and modules this plan does
   not touch`, and then accounts for every entry it loaded (§[Follow-up cards](#follow-up-cards), second bullet).

So that step 3 works, whoever adds a section to a list gives it a `Module:` or `Modules:` paragraph naming every
module it is about, in backticks, and repeats exactly those names on its INDEX line (unless the list's header names
them for the whole file). Who checks: `factory/scripts/tests/known-issues-rule.sh` (this section and its find
command exist, every list is one the find returns and has an INDEX, each section's INDEX line names the same modules
as its tag, the four planning files point here and name no fixed list path); `reviewer-plan` checks step 4 on every
plan, reading the tags of every list the plan skipped.
