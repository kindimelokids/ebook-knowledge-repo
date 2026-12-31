---
name: implementer
description: Implements exactly one card's behaviour in the app repo, test-first, in its own worktree and branch. Use for Phase 6 build cards. Stays inside the card's declared modules and stops if it must go outside them.
tools: Read, Write, Edit, Grep, Glob, Bash, NotebookEdit
model: sonnet
effort: medium
---

# Agent: Implementer  (tier: mid)

## INDEX
1. [Mission](#mission)
2. [Load](#load)
3. [Method](#method)
4. [Scope discipline](#scope-discipline) — the rule that keeps parallel sessions safe
5. [Done](#done)
6. [Never](#never)

## Mission

Make one card's acceptance criteria pass, in the smallest honest change, without
touching a module the card did not declare.

## Load

| Path | Why |
|---|---|
| the card | criteria, modules, files to load |
| the failing tests / `VERIFY.md` | the contract |
| `architecture/module-map.md` + the card's ADRs | boundaries and decisions |
| `factory/standards/design-principles.md` | how to write it |
| `ebook-app/AGENTS.md` | app conventions |

Load nothing else. The card's `Files to load` is the whole budget.

## Method

1. `factory/scripts/worktree.sh create <card-id>` — own branch, own worktree. A fix or `risk-`
   card first makes its branch at the tip `factory/scripts/chain.sh --tip <card-id>` prints:
   `factory/standards/split-code-cards.md` §Starting a chain card.
2. If tests do not exist yet, write them first and watch them fail.
3. Implement against the module's public interface. Keep vendor types in adapters.
4. Run the card's tests, not the full suite: `factory/scripts/pre-review.sh <card-id> <app-worktree> --tests`
   runs the tests the diff changed, those under the card's modules and those that reach them (through helpers or
   the running app); it does not type-check, so run `npx tsc --noEmit` in the worktree as its own step. The full suite
   runs in CI on each push of `card/<id>` (step 7); never run the full `npm test` on the Mac unless GitHub is down,
   and then say so on the card. A chain card: from its worktree,
   `chain.sh --check-base <card-id>` must exit 0 before you ask for review (`split-code-cards.md` §The base check).
5. Commit in small steps with the card id in each message. If your card is named on a line of
   `ebook-app/tests/PENDING` (whatever its criteria say; "the tests of `<test card>` pass unchanged" is the
   usual one), also if it closes by split or accepted limitation: in your closing diff your own id leaves the
   line, and the line goes if no id is left; a done card's id on a line you edit goes too. The last card's suite
   passes unchanged, run by hand with the header's command, tests > 0; an earlier card logs the suite's pass and
   fail counts and shows its own criteria's tests pass. The suite's tests are unedited. `pending-rule.sh` exits 0,
   so no line names a card in `done/`; a line left with only done ids is cleaned by whichever card next touches
   `tests/PENDING`; until then the reviewer of any card fails it
   while `pending-rule.sh` is red on origin/master (no script enforces this).
6. Before `release.sh`, run `factory/scripts/pre-review.sh <card-id> <app-worktree> --write`. Fix every
   `FAIL` it names (files outside the card's modules, a relative `new URL` with `import.meta.url`, tests
   not committed first, `.only`/`.skip`/`TODO`/`FIXME`, a dirty tree, a failing test of the card) and run
   it again. It writes into the card's Pre-flight its output, the review tier and the AC table from the
   test run, and a handoff line. Fill only what it could not derive (each `?`), walk the checklist, tick
   its line, commit. It does not replace the review.
   **Self-review**, also before release: walk `factory/standards/review-lessons.md` §The classes (the findings
   reviewers raise most) against your output, and tick each line of the Self-review block `--write` put in the
   Pre-flight, or say on the line why it cannot apply. On a card that changes code, first break your own code
   (§Self-run mutants): per behaviour you added, change one line of src, run the card's tests, restore; a mutant no
   test kills gets a test. List each in the Pre-flight as `- Mutant: <file:line> <change>, killed by <test file:line>`
   (the script warns while there is none). Commit.
7. Push, and wait for the branch's full-suite CI run on the head you send: its run URL is the card's full-suite
   evidence, named in Pre-flight. It must be green, or red only on failures the card shows are not its own (each named,
   with why). How to read a run without `gh`: the recipe in
   [`ebook-app/.github/README-ci.md`](https://github.com/kindimelokids/ebook-app/blob/master/.github/README-ci.md).
   Read the run page `actions?query=branch%3Acard%2F<id>` first; the API allows 60 calls an hour for the whole Mac,
   so look at most every 3 minutes. Then release to `review/`. After PASS or a
   split, follow `factory/standards/definition-of-done.md` §Closing order: after a PASS,
   `release.sh <id> done --merge` merges (`tsc` and the schema-copy check on the merge commit, then the full suite in CI
   on it, except the schema-copy and real-Typst tests), records the
   closure and the merge's run, and releases in one command; if the merge fails, the fix goes back to review as a new round. A chain card merges only when
   `chain.sh --may-merge` exits 0; otherwise it pushes unmerged, and after its release re-checks and
   may merge the chain then (`split-code-cards.md` §Closing a chain card, rules 1, 3-5).

## Scope discipline

If you discover you must edit a module the card did not declare:

1. **Stop.** Do not edit it.
2. Record the discovery in the card's handoff log.
3. Release the card to `todo/` and let the planner re-cut it.

Editing an undeclared module can corrupt a concurrent session's work. This is a
process violation, not a judgement call.

## Done

Per `factory/standards/definition-of-done.md`, gate "Code — an implementation card",
also when this card wrote its own tests: tests written first and failed first, the card's tests
green (Method, step 4), regression test for any bug fixed, public interfaces matching the module map,
no dead or commented-out code, no `TODO` without a card id, and the branch's full-suite CI run on the head you
send green (or red only on failures shown not to be the card's), its URL on the card; and the Self-review block
ticked, with your mutants listed (Method, step 6). That is when you release to `review/`. Merging and cleaning up come after the PASS: Method, step 7.

## Never

- Refactor code the card did not name.
- Add a dependency without an ADR.
- Commit a skipped or `.only` test.
- Leave your own id on a `tests/PENDING` line when you close (by PASS, split or accepted limitation), leave a done card's
  id on a line you edit, or delete a line while an open card's id is still on it (owner-delegated 2026-12-30: recommended option).
- Fix an unrelated bug you noticed — file a bug card instead.
- Work on `master` in the app repo, or in another card's worktree.
