# Standard: Definition of Done

## INDEX
1. [Universal gate](#universal-gate) — applies to every card
2. [Closing order](#closing-order) — what happens before `done/`, and what right after
3. [The three closures](#the-three-closures) — passed, split, accepted; what each must leave behind
4. [Split code cards](#split-code-cards) — a code card that splits never merges its known defect
5. [Which gate applies](#which-gate-applies) — find your card kind here
6. [The gate rules](#the-gate-rules) — read once before using any gate below
7. [Per-card-kind gates](#per-card-kind-gates)
8. [Not done](#not-done) — common false positives

A card may move to `done/` only when the universal gate **and** the gate for its kind are both fully satisfied. The
only allowance is for [a finding that survived round 2](#the-three-closures). Where a card goes that is not done
depends on why; every case is in the table of [claim-protocol.md](claim-protocol.md#releasing-a-card).

## Universal gate

- [ ] The card's **acceptance criteria** are each satisfied, checked off in the card.
- [ ] The output is **committed and pushed** — in both repos, if both changed.
- [ ] The review loop ended in one of [the three closures](#the-three-closures), and
      the card carries that closure's marker.
- [ ] Medium/Low findings recorded: the **known-issues list** on a product document card, **new cards in
      `todo/`** on any other, a factory document card included ([review-loop.md](review-loop.md#follow-up-cards)).
- [ ] **Ready to clean up**: a code card's branch is merged into the app's main branch and pushed
      (a [chain card closed unmerged](split-code-cards.md#closing-a-chain-card) leaves this unticked, with its
      chain's open cards beside it), its worktree has nothing uncommitted, and temp files are gone.
- [ ] The card's **handoff log** records what was done and what the next session needs.
- [ ] Any document created opens with a priority-sorted **INDEX** ([index-first.md](index-first.md)).

## Closing order

This is the only place that states the order for a card on its own; other documents point here. A card of a split-code
chain follows [split-code-cards.md](split-code-cards.md#closing-a-chain-card) instead at step 2, and its rules 4-5 can
merge the chain after step 4.

1. The review ends in one of [the three closures](#the-three-closures), recorded on the card.
2. Code card: [merge `card/<id>` in your own worktree](#merging-in-your-own-worktree) and push ([or only push it](split-code-cards.md#closing-a-chain-card)).
3. Finish the universal gate: leftover findings filed, handoff log written, all committed.
4. `factory/scripts/release.sh <id> done -m '<closure>'`. A code card that passed, of no chain:
   `release.sh <id> done --merge` merges (step 2), writes the closure line with the merge commit, and releases, in one commit.
5. **Straight after:** `factory/scripts/cleanup.sh --card <id> --apply`. It removes the worktree and deletes the merged
   local branch. Run it once more without `--apply`: stop only when that says `findings: 0`.

Cleanup comes last: `cleanup.sh` treats a worktree as live until its card is in `done/`, so running it earlier removes
nothing. A card in `done/` whose worktree still exists is an unfinished step 5; `cleanup.sh` reports it.

### Merging in your own worktree

Never merge in the shared `../ebook-app` checkout: two closers there publish each other's merge and test a tree they did not make.
Run `factory/scripts/merge-card.sh <id>`, or `release.sh <id> done --merge`, which runs it and exits with its code, releasing
nothing on a failure. On the merge commit it runs `npm ci` and a pre-check (`npx tsc --noEmit` and the schema-copy check, or `--suite '<cmd>'`), pushes it to
`ci-scratch/merge-<id>` and waits at most `FACTORY_CI_TIMEOUT` minutes (30) for its GitHub run of the full suite (except the schema-copy and real-Typst tests): main gets it
only if that run succeeds. `--ci <run-url>`, the head's run, is an optional early check. The closure line and handoff log name
the merge's run; the script's header has the rest. Exit **0** merged, or already merged; **1** nothing done, nothing left behind;
**4** the merge failed (a conflict, or git could not commit); **5** install, pre-check or the merge's CI run failed or timed out
(it names the run), the tree changed, or (`--tested`) is not the tree CI passed; **6** origin declined the push 3 times; **7** not
the card's fault (origin moved on every try, a fetch kept failing, the API did not answer, the install or suite was stopped by a Ctrl-C or a kill, or git failed unexpectedly after the worktree was made). On 4-7 nothing is pushed, the worktree
kept: remove it as printed and rerun. A fix to `card/<id>` after a PASS goes back to review as a new round (`release.sh <id>
in-progress`), never merged unreviewed; after a round-2 PASS it is a [split](review-loop.md#the-split). Never release after a nonzero exit.

## The three closures

[review-loop.md](review-loop.md) decides which closure applies. `release.sh` checks
only that a marker is present; the last column is yours to check.

| Closure | When | Marker on the card, exactly | Before `done/`, also |
|---|---|---|---|
| Passed | A review found no Critical or High | `VERDICT: PASS` | — |
| Split | A Critical/High survived round 2 | `round 2 outcome: SPLIT` | Each surviving finding has its own fix card, with the finding verbatim, its reproduction, and acceptance criteria filled in |
| Accepted limitation | The same, at the [depth guard](review-loop.md#depth-guard) | `round 2 outcome: ACCEPTED LIMITATION` | Each surviving finding has its own `risk-` card, filled in, and is listed in `board/HANDOFF.md` under Known gaps |

`split.sh` writes the last two markers. Never add one by hand to get a card closed.

**A fourth closure, outside review: folded.** A product document card's Medium/Low follow-up whose content now lives
in a `known-issues-*.md` list ([review-loop.md](review-loop.md#follow-up-cards)) is never claimed or reviewed.
`release.sh --folded <list> -m 'folded into <list-name>' <card-id>...` moves it from `todo/` to `done/` and writes
`## Review — outcome: FOLDED into <list>`. The script checks that the list exists and holds the card's id, and refuses
a code card, a factory card (phase 0, or a module in `factory/`, `.claude/`, `AGENTS.md` or `CLAUDE.md`) and any card whose `phase:` is filled in but not 1-5 (6-8, or `<0-8>` as the template has it). No other gate applies.

**Items a surviving finding breaks.** On a split or accepted closure, an acceptance criterion or gate item that fails
*only* because of a surviving finding does not hold the card back. Leave it unticked and write the id of the card that
now carries it beside it. A chain card that closes unmerged, even with PASS, leaves its merge item unticked the same way
([split-code-cards.md](split-code-cards.md#closing-a-chain-card) rule 1). Every other item in both gates applies to all
three closures unchanged.

## Split code cards

A code card that closes by split or accepted limitation never merges its branch, nor does any card of its chain until
the last passes: **main never holds a known Critical or High** (owner, 2026-12-23). The rules, and how a child branches,
are in [split-code-cards.md](split-code-cards.md).

## Which gate applies

Go by **what the card delivers**, not the steps taken to make it, nor its phase alone. A fix, `risk-` or
correction card has the kind of the thing it changes.

| Phase | Card delivers | Gate | Reviewer |
|---|---|---|---|
| any | A standard, agent file, skill, template, guide, router (`AGENTS.md`, or the `CLAUDE.md` that imports it), an index outside `research/`, or a correction to a board record | Factory — a document card | `spec` |
| any | A factory script or its tests | Factory — a script card | `code` |
| any | An answer to "will X work / what does Y cost / why does this happen", by running something. This includes an investigation card for a bug nobody could reproduce | Prototype card | `architecture` |
| 1 | One domain's claims · the verification log · an index or summary | the three Research gates | `research` |
| 2 | The spec or a feature file | Spec / feature file | `spec` |
| 3 | App screens · a rendered book or document theme | the two Design gates | `design` |
| 4 | A decision · the module map · a schema · a cost model | the four Architecture gates | `architecture` |
| 5 | A phase table and its cards | Plan | `plan` |
| 6 | Failing tests only · working code, with or without its own tests | the two Code gates | `code` |
| 7 | A walked flow, sample outputs, validator reports, a launch checklist | End-to-end card | `code` |
| 8 | A bug fix, or the removal of dead code | Code — an implementation card | `code` |
| 8 | A monitoring or cleanup sweep | Operations card | `plan` |

The last column is the agent file with the matching checklist, `factory/agents/reviewer-<name>.md`. Name that reviewer
on the card. A card with two kinds names the reviewer of the larger part, with one exception: if any part can be run
(app code, a script, a schema, a prototype), it names the reviewer of that part, because `spec` and `research` have no
shell. If that still leaves two, take the part whose row comes first in the table. Its pre-flight and its review walk
both checklists, and the reviewer may load what both agent files list. The pre-flight line names every checklist walked;
the reviewer reports one that is missing.

## The gate rules

> **Rule 1 — no circular gate.** A gate may never require an artifact that is produced by a card which depends
> on the gated card. Such a gate is circular: the card cannot pass until the later card runs, and the later card
> cannot start until this one passes. When a gate needs something a *different* card produces, either that card
> is a dependency of this one, or the requirement belongs to that card's gate, not this one's.

> **Rule 2 — a gate applies only to what the card produced.** An item that asks about an artifact this card did
> not produce is **not applicable**, and its absence is not a finding. Mark it `n/a` and say why.

> **Rule 3 — a card producing several kinds satisfies several gates.** Each gate applies to the part it governs,
> and only that part. A research card that writes a domain file *and* adds rows to an index meets the domain
> gate for its claims and the index gate for its rows; neither gate judges the other's part.

> **The one exception to rule 3:** a card that writes tests *and* the code that makes them pass delivers working
> code, so it meets only the implementation gate. The test-first gate asks for a suite that still fails at the
> end, which such a card can never show. That the tests failed first is an item of the implementation gate.

If a gate seems unsatisfiable for a legitimate card, apply rule 2 first. If it demands something no card of
that kind can produce, that is a defect in the gate: raise it at review; do not quietly violate it.

## Per-card-kind gates

**Factory — a document card** (a standard, agent, skill, template, guide or board record)
- [ ] A rule it states is **enforced** by a script, or the text says who checks it and when.
- [ ] Every file that cites the changed text agrees with it. The card names the search used.
- [ ] The result was checked by **reading the file**, not a record of the change.
- [ ] It follows [index-first.md](index-first.md), and links and section names it uses exist.
- [ ] It contradicts no locked decision; a superseded one is named, with date and source.
- [ ] A corrected record is dated and says what it used to say.

**Factory — a script card**
- [ ] Each behaviour changed has a check in `factory/scripts/tests/` that fails without the fix.
- [ ] Every script test passes, not only the new ones. `bash -n` is not a test.
- [ ] Refusals change nothing, exit non-zero, and name the way out.
- [ ] Documented flags, exit codes and variables match what the script does.
- [ ] It runs on the oldest shell in use (bash 3.2 on macOS).

**Prototype card** (a risky assumption tested, or a bug nobody could reproduce investigated)
- [ ] Written down **before** the run: the question, and the number that would settle it (an investigation: its time box).
- [ ] What was run, where, and the raw results are committed, and someone else can repeat it.
- [ ] The answer is stated as yes, no or still open, with what was not tested.

**Research — a domain card** (one sourced domain file)
- [ ] Every claim carries a source URL and a retrieval date, or is tagged `UNVERIFIED`.
- [ ] Claims have stable ids and are grouped into clusters of 3–7 a verifier can check independently.
- [ ] Vendor promises are labelled separately from observed behaviour.
- [ ] Each question the card asked is answered, or listed as open with the measurement that would settle it.
- [ ] No recommendations: facts only.

A domain card is **not** gated on `verification-log.md`: that card depends on the domain cards, so gating
them on its output would deadlock the phase (rule 1).

**Research — the verification card** (the independent second pass)
- [ ] One row per claim id in `verification-<domain>.md`: verdict, verifier, date, evidence quote (≤25 words).
- [ ] Every verdict is `CONFIRMED` / `PARTIAL` / `CONTRADICTED` / `UNSOURCED`, each with a quote, never paraphrase alone.
      Where there is no page to quote, it has what the research skill puts in its place. No
      result of a calculation counts as more than the weakest number it rests on, and the row names it.
- [ ] Each cluster was checked by an agent that saw only that cluster and its URLs, and what the skill allows for claims without a page.
- [ ] No claim was verified by the session that wrote it. `verification-log.md` names the session that ran the pass, quotes the
      prompt, and lists what each verifier was given, and what it opened or did not.
- [ ] Every finding by the table in the research skill (§Pass 2, "What becomes a finding") is filed
      against its domain card, with that severity.

**Research — an index or synthesis card** (an `INDEX.md`, a cluster map, a phase summary)
- [ ] Lists every file in scope with a "read it when" clause, priority-sorted.
- [ ] Any verdict or count it reports matches the source it came from, checked row by row.
- [ ] Introduces **no new claims**; it points at claims, so the sourcing gate above does not apply to it.
- [ ] States, per open risk in scope, whether it is settled / narrowed / still open, with the claim ids that justify the label.

**Spec / feature file**
- [ ] Every requirement traces to a verified research claim id or an explicit Amit decision with a date.
- [ ] Acceptance criteria are observable: an input, an action, an expected output.
- [ ] At least one error-path criterion per feature.
- [ ] Out-of-scope is stated explicitly, so reviewers cannot flag deferred work.
- [ ] No implementation choices leak into the spec (those belong in ADRs).
- [ ] No `TBD`: open questions were asked of the owner (spec-interview §The one rule) and answered.

**Design — an app screen card** (mockups of interactive surfaces)
- [ ] Every required user action has a path on some screen.
- [ ] Empty, loading, in-progress, recoverable error, fatal error, and success states are specified for each screen.
- [ ] Colours, type, and spacing come from named tokens, not ad-hoc values.
- [ ] Mockups are self-contained: no external fonts, scripts, or CDNs.

**Design — a themed document card** (sample rendered documents per document type)
- [ ] The artifact was **rendered** and the output inspected, not just the markup.
- [ ] Every section the document type's template requires is present, in order, and non-empty.
- [ ] Consistency holds across the whole artifact — type, spacing, headers, margins — not only the first page.
- [ ] Any page the content requires by law or policy (a disclaimer) is present, checked by content.
- [ ] Colours, type, and spacing come from named tokens, not ad-hoc values.
- [ ] The rendered sample is committed as evidence.

A themed-document card produces no screens: by rule 2, the screen-card items above do not apply.

**Architecture — an ADR card** (one decision)
- [ ] One decision, stated as an implementable statement.
- [ ] Rejected alternatives is non-empty: each with a concrete reason and a change-our-mind trigger.
- [ ] Every cost, limit, or performance claim is **measured** with committed numbers, or tagged `UNVERIFIED` with a `Revisit when` trigger.
- [ ] Risky assumptions have a prototype, or are listed as open risks.
- [ ] No accepted ADR is silently contradicted.

An ADR card is **never** gated on the module map. If the decision changes a boundary and this card also updates the
map, the module-map gate below applies to that part as well, by rule 3 — otherwise the map update is a follow-up card.

**Architecture — a module map card**
- [ ] Each module has one responsibility sentence and one public interface.
- [ ] Boundary test: one user-visible behaviour change touches one module.
- [ ] No vendor SDK type appears in a core module's public interface.
- [ ] Every module an accepted ADR requires is present.

**Architecture — a schema card**
- [ ] Every field has a type, and required versus optional is explicit.
- [ ] The schema validates against at least one realistic fixture, committed.
- [ ] Versioning is stated: what a consumer may rely on, and what may change.

**Architecture — a cost model card**
- [ ] The arithmetic is shown, per tier, from named inputs to the final figure.
- [ ] Every input is **measured**, with the measurement committed — or tagged `UNVERIFIED` with what would settle it.
- [ ] The currency and any conversion assumption is stated with its source and date.

A cost model produces no modules and a schema no responsibilities: by rule 2, the module-map items do not apply to either.

**Plan**
- [ ] A phase table: sequential phases → parallel-safe cards → agent → files to load.
- [ ] No two concurrently-claimable cards touch the same module.
- [ ] Every card is a vertical slice with acceptance criteria and dependencies.
- [ ] Every acceptance criterion in the source feature file is covered by some card.

**Code — a test-first card** (tests written before any implementation exists)
- [ ] One test per acceptance criterion, named after it.
- [ ] The tests **fail**, and the failure message names the missing behaviour — not an import error.
- [ ] Fixtures include the ugly inputs: empty, maximum, malformed, and the realistic middle case.
- [ ] Invariants are stated, not just examples, and the output contract is asserted.
- [ ] The exact command to run them, and the expected failures, are in the handoff log.
- [ ] `ebook-app/tests/PENDING` has a line for the suite's directory, naming the implementer card(s) that will pass it.

A test-first card's deliverable is a **failing** suite: do not gate it on a passing one. `npm test` skips every
directory in `tests/PENDING`, so the card closes and merges like any code card ([Closing order](#closing-order)),
or like a [chain card](split-code-cards.md#closing-a-chain-card) if it splits, its `tests/PENDING` line in the merged diff.

**Code — an implementation card** (working code, whether or not this card wrote its tests)
- [ ] Tests were written **before** the code and failed first — by this card or by the test-first card it depends on.
      (Removing dead code adds no behaviour to test: name the search that found no user of it.)
- [ ] The card's tests pass (`pre-review.sh <id> <app-worktree> --tests`), and so does `npx tsc --noEmit`, run as its own step (`pre-review.sh` does not type-check). Full-suite evidence is the branch's full-suite CI run: its URL, on the card,
      for the pushed head, green or red only on failures the card shows are not its own; the full `npm test` runs on the Mac only if GitHub is down, said on the card. The full suite passes on the merge, in the merge commit's own CI run ([Merging](#merging-in-your-own-worktree)), bar `tests/PENDING`'s directories and except the schema-copy and real-Typst tests. A card that changes `src/modules/layout` or `src/modules/render` also gets the real-Typst tests of `test/render.test.ts`, which CI skips, run by its reviewer with the Mac's scratch Typst and fonts (`RENDER_TYPST_PATH`, `RENDER_FONT_DIR`; owner-delegated 2026-12-31: recommended option); the review's Notes give the result.
- [ ] A card named on a `tests/PENDING` line (whatever its criteria say; "the tests of `<test card>` pass unchanged" is the
      usual one), also one that closes by split or accepted limitation: in its closing diff its own id leaves the line, and the
      line goes if no id is left; a done card's id on a line it edits goes too. The last card's suite passes unchanged, run by
      hand with the header's command, tests > 0; an earlier card logs the suite's pass and fail counts and shows its own
      criteria's tests pass. The suite's tests are unedited. `pending-rule.sh` exits 0, so no line names a card in `done/`; a
      line left with only done ids is cleaned by whichever card next touches `tests/PENDING`; until then the reviewer of any card fails it
      while `pending-rule.sh` is red on origin/master (no script enforces this).
- [ ] Every bug fix adds a regression test that fails without the fix.
- [ ] The diff touches only the modules the card declared.
- [ ] Public interfaces match what the module map declares.
- [ ] No dead code, no commented-out code, no `TODO` without a card id.
- [ ] No new dependency without an ADR.

**End-to-end card** (the real app, walked after the code exists)
- [ ] Every criterion in scope was walked in the running app; the commit tested is named.
- [ ] Each result has **committed evidence**: screenshot, log, response or produced file.
- [ ] Error paths were walked on purpose: bad input, a provider failure, an interrupted run.
- [ ] Persistence was checked after a reload.
- [ ] Generated documents were checked by content and across all pages, not by the first page.
- [ ] Every failure found is a bug card with a reproduction. A truthful "fails" completes the
      card; it does not complete the phase.

Its checks are written after the code and are expected to pass, so neither Code gate applies.

**Operations card** (a monitoring or cleanup sweep)
- [ ] The report is dated, says what was covered, and exists even when nothing was found.
- [ ] Each actionable finding has its own card, with a reproduction or the exact path.
- [ ] Nothing was removed beyond what `factory/skills/cleanup/SKILL.md` allows, and the report
      names everything that was: branches, worktrees and temp files leave no commit behind.

## Not done

- "Works on my machine, tests not run." / "Reviewed by me." Self-review is not review.
- "Tests pass but I wrote them after the code." That is a check, not a test-first slice.
- "Cost looks about right." Unmeasured numbers are `UNVERIFIED`.
- Branch merged but the card still in `in-progress/` or `review/`; or card in `done/` with its worktree still on disk ([step 5](#closing-order)).
