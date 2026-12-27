---
id: p0h-02-scope-research-dod-gate
title: Scope the Research definition-of-done gate so Phase 1 cannot deadlock
phase: 0
agent: spec-writer
status: done
modules: []
depends_on: []
repo: knowledge-repo
severity: High
source: factory review rounds 1 and 2, 2026-12-19 (round 1 finding 6, round 2 High finding 2)
unblocks: p0-00-factory-build
created: 2026-12-19
claimed_by: sess-p0h02
claimed_at: 2026-12-19T07:00:16+0530
branch: card/p0h-02-scope-research-dod-gate
---

# p0h-02 — Scope the Research definition-of-done gate so Phase 1 cannot deadlock

## INDEX
1. [Acceptance criteria](#acceptance-criteria) — the contract; read first
2. [Goal](#goal) — the circular dependency
3. [AC4 — the gate-by-gate sweep](#ac4--the-gate-by-gate-sweep) — what the sweep found
4. [AC5 — Phase 1 dependency chain, walked](#ac5--phase-1-dependency-chain-walked)
5. [Round 1 findings and fixes](#round-1-findings-and-fixes) — evidence per finding
6. [The finding, verbatim](#the-finding-verbatim)
7. [Reproduction](#reproduction)
8. [Why this survived once already](#why-this-survived-once-already)
9. [Files to load](#files-to-load)
10. [Out of scope](#out-of-scope)
11. [Pre-flight](#pre-flight)
12. [Review](#review)
13. [Handoff log](#handoff-log)

## Goal

> The Goal, the finding and the reproduction describe the gate **before** this card fixed it on
> 2026-12-19. The deadlock is gone. (Note added 2026-12-20, `p0f-29`.)

`definition-of-done.md`'s Research gate requires, for **every** research card,
that "an independent verification pass has run and its result is in
`verification-log.md`". That log is produced by `p1-07-verification-pass`, which
`depends_on` all six domain cards being in `done/` — and reaching `done/`
requires this gate to be met. Phase 1 therefore cannot complete its first card.

The gate must distinguish a **domain research card** (one sourced, clustered
domain file) from the **verification card** (the independent second pass), so
each is gated on what it actually produces.

## The finding, verbatim

> **High — `factory/standards/definition-of-done.md:28`: Round-1 finding 6
> survives here. The Research artifact gate still requires `verification-log.md`
> for *every* research card, unscoped — only `reviewer-research.md` was scoped.
> `factory-review.md` claims this file was fixed.**
>
> `p1-01` (`depends_on: []`) is the first claimable Phase 1 card. Its reviewer
> follows `skills/review/SKILL.md` ("Check the artifact's gate in
> definition-of-done.md"); item 4 is unmet because `research/verification-log.md`
> is `p1-07`'s output and `claim.sh` refuses `p1-07` until `p1-01`…`p1-06` are in
> `done/`. The author reading the DoD at the `done` gate sees only the unscoped
> item, so either the card cannot reach `done/` or the gate is knowingly
> violated. **A reviewer agent file does not override a standard.**

## Reproduction

```sh
cd ~/projects/ebook/knowledge-repo
sed -n '/^\*\*Research\*\*/,/^$/p' factory/standards/definition-of-done.md
grep -n 'depends_on' projects/ebook-generator/board/todo/p1-07-verification-pass.md
```

The gate's item 4 names an artifact that `p1-07` produces; `p1-07` depends on the
six cards that the gate blocks.

## Acceptance criteria

- [x] **AC1** — Given `p1-01` is complete to its own card's criteria, when a
      reviewer checks it against `definition-of-done.md`, then every item in the
      applicable gate is satisfiable without `verification-log.md` existing.
- [x] **AC2** — Given `p1-07` is complete, when a reviewer checks it against
      `definition-of-done.md`, then the gate does require the log, one row per
      claim id, cluster isolation, and that no claim was self-verified.
- [x] **AC3** — `definition-of-done.md` and `reviewer-research.md` state the same
      thing about when the log is required. Neither relies on the other to be
      correct.
- [x] **AC4** — **Every other per-artifact gate in `definition-of-done.md` is
      checked for the same class of defect**: no gate may require an artifact
      that is produced by a card depending on the gated card. Record the check
      and its result in the handoff log, gate by gate.
- [x] **AC5** — Phase 1's dependency chain is walked end to end on paper —
      `p1-01`…`p1-06` → `p1-07` → `p1-08` — and each step is shown to be
      claimable and completable in order.
- [x] **AC6** — `factory-review.md`'s record stays accurate: its correction note
      about this finding is updated to say the fix has now landed, under this card.

## Why this survived once already

Round 1 raised this finding and it was marked fixed. Only `reviewer-research.md`
was actually changed: the patch meant to re-scope `definition-of-done.md` aborted
partway on an unrelated assertion, and its remaining edits never ran. The review
record then asserted a fix that did not exist.

So AC3 matters more than it looks: the two files must not be in a relationship
where one being right lets the other stay wrong. And **verify by reading the
file, not by trusting a record of the change.**

## Files to load

| Path | Why |
|---|---|
| `factory/standards/definition-of-done.md` | the unscoped gate, §Per-artifact gates |
| `factory/agents/reviewer-research.md` | the already-scoped half |
| `factory/skills/research-with-verification/SKILL.md` | what each pass actually produces |
| `projects/ebook-generator/board/todo/p1-07-verification-pass.md` | the dependency chain |
| `projects/ebook-generator/board/factory-review.md` | the record to keep accurate |

## Out of scope

- Changing Phase 1's card set or the verification method itself.
- The `Files to load` smells in `p1-07`/`p1-08` → `p0f-10`.
- Anything in `p0f-01`…`p0f-17`.

## Round 1 findings and fixes

Round 1 verdict: **FAIL** — 4 High, 5 Medium, 1 Low. Only Critical/High are fixed
here; Mediums and Lows are carded.

The root cause of all four High findings was the same: the first attempt
**enumerated card kinds** instead of stating the rule, so every card shape not
enumerated stayed broken. The fix is three governing rules in
`definition-of-done.md`, after which the gate list no longer has to anticipate
every card shape that will ever exist.

| # | Sev | Finding | Reproduced | Change | Verified by |
|---|---|---|---|---|---|
| 1 | High | AC4 sweep missed the Design gate: unsatisfiable for a themed-document card (KICKOFF §7 `design/book-themes/`, sample PDFs). A PDF has no screens and no per-screen states | Read §Design: items 1–2 demand screens; item 4 proved themed documents are governed by the same gate | Design split into **app screen card** / **themed document card**, each gated on what it produces | `grep '^\*\*' definition-of-done.md` shows both; the document gate asks for render-and-inspect, required sections, whole-artifact consistency, disclaimer-by-content |
| 2 | High | The Architecture "fix" re-created the class inside the fix: one gate headed "module map, **schema, or cost model**" whose first three items are map-specific. A cost model produces no modules | Read §Architecture: `cost-model.md` (KICKOFF §7, `architect.md`) cannot produce "one responsibility sentence and one public interface" | Split into **ADR** / **module map** / **schema** / **cost model** cards, four gates, each asking only for what that card makes | Four `**Architecture — …**` headings; the cost-model gate asks for arithmetic, measured inputs, currency source |
| 3 | High | `reviewer-research.md` load table scoped **two** ways while its checklist was split **three** ways: an index card must check reported verdict counts against `verification-log.md`, but was forbidden to open it, followed by "Nothing else" | Read `:39` against `:81`/DoD index gate — the reviewer cannot grade `p1-08` AC2's cluster-map counts | The load row now admits the log for the **verification card and the index/synthesis card**, and still excludes it for a domain card, with the reason | The row names all three cases explicitly |
| 4 | High | The standard and `reviewer-architecture.md` stated **different, disjoint** conditions for the same module-map item ("already exists and is a dependency" vs "produces or updates the map"), so one would raise a finding the other forbids | Read DoD `:83-85` against reviewer `:50-52`; `architect.md` step 6 makes map-updating part of writing an ADR, which is the live case | Both now say the same thing, derived from **rule 3**: an ADR card is *never* gated on the map; if it also updated the map, that part is graded by the module-map gate. The dangling note (finding 5) is gone with it | The phrase "never gated on the module map" appears in both files, with the same rule-3 consequence |

Medium findings 5, 7 and 8 are resolved as direct consequences of fixes 2, 4 and
the new rules 2–3 — not fixed as Mediums, but no longer present. Finding 6 (this
card's own stale INDEX) is a **universal gate** item, not a Medium preference, so
it was corrected. Finding 9 (no gate covers a factory/process document) is carded.
Finding 10 is already `p0f-16`; no duplicate filed.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-spec.md`'s checklist on 2026-12-19
      before round 1; and against round 1's own findings before re-submitting.

## Review

- Reviewer agent: `reviewer-spec`
- **Round 1: FAIL** — 2026-12-19. 4 High, 5 Medium, 1 Low. High findings fixed, table above.
- **Round 2: FAIL** — 2026-12-19, fresh reviewer.

```
VERDICT: FAIL
```

(As found on 2026-12-19. §AC4 and the log were corrected on 2026-12-20 under the fix card.)

1 High, 2 Medium, 2 Low. The High is that **this card's own AC4 record still
describes the pre-round-1 state** and now contradicts both the files and the
card's own round-1 fix table: §AC4 still reports "Design | clean", still describes
a two-way Architecture split with a *conditional* ADR→module-map requirement, and
the handoff log still says "Architecture ×2". The files say Design ×2,
Architecture ×4, and that an ADR card is *never* gated on the map.

All four round-1 High fixes were verified present in the files, and the reviewer
independently redid the AC5 walk and confirmed the deadlock is broken. The defect
is the record, not the fix — which is precisely the failure mode this card exists
to prevent, so it is correctly High.

Per `standards/review-loop.md`, this does not park the card: the surviving finding
splits onto its own card and this one closes with the scope that passed.

## AC4 — the gate-by-gate sweep

Every per-artifact gate checked against the gate rule: *a gate may never require
an artifact produced by a card which depends on the gated card*, and more broadly,
*a gate must be satisfiable by every legitimate card of its kind*.

> Corrected 2026-12-20 under `p0h-02….f1-stale-ac4-record`. As first written, this table
> called Design clean and described Architecture as a two-way split with a conditional
> module-map item. Round 1 proved both wrong, and the fix changed the files but not this table.

| Gate | Result | Detail |
|---|---|---|
| **Research** | **DEFECT — the reported one** | Required `verification-log.md`, produced by `p1-07`, which `depends_on` the six domain cards. Circular. **Fixed:** split into domain / verification / index-synthesis card kinds |
| **Research, applied to `p1-08`** | **DEFECT — found by this sweep** | `p1-08` produces `research/INDEX.md`, not claims, yet the gate demanded "every claim carries a source URL". Unsatisfiable for an index card, which introduces no claims. **Fixed:** third card kind added, stating the sourcing checklist does not apply |
| **Architecture** | **DEFECT — found by this sweep** | "Module map names each module's responsibility and its public interface" gated an **ADR-only** card on an artifact a different card produces — and since boundaries follow from decisions, the map card normally depends on the ADR cards, making it circular. **Fixed, in round 1, as four gates:** ADR card / module map card / schema card / cost model card. An ADR card is **never** gated on the module map; if it also updates the map, the module-map gate grades that part (rule 3). The sweep's own first attempt, a two-way split, was itself defective (round 1 finding 2) |
| **Code** | **DEFECT — found by this sweep** | "Full test suite passes locally" is **unsatisfiable for a test-first card**, whose entire deliverable is a failing suite — `test-writer.md` requires "Run the tests. Confirm they fail". **Fixed:** split into test-first card / implementation card |
| **Spec / feature file** | clean | Cites verified research, produced in an earlier phase the spec card depends on. Forward dependency, not circular |
| **Design** | **DEFECT — missed by this sweep, found by round 1** | Demanded screens and per-screen states from a themed-document card, whose output is a PDF. Unsatisfiable. **Fixed:** split into app screen card / themed document card |
| **Plan** | clean | Cites the module map (earlier phase) and the feature file; the phase table is self-produced |

Five rows are defective, in four gates (Research counts twice). Four of the five were not in
the original finding: the sweep found three, and round 1 found Design. The instance had been
reported twice; the class had never been swept.

## AC5 — Phase 1 dependency chain, walked

| Step | Card(s) | `depends_on` | Claimable when | Gate applied | Completable? |
|---|---|---|---|---|---|
| 1 | `p1-01`…`p1-06` | none | immediately | Research — **domain card** | Yes. No item references `verification-log.md`; each card's own output satisfies all five items |
| 2 | `p1-07` | all six of step 1, in `done/` | once step 1 is done — reachable, because step 1 no longer needs step 2's output | Research — **verification card** | Yes. Its own output *is* `verification-log.md`, so requiring it is not circular |
| 3 | `p1-08` | `p1-07` | once step 2 is done | Research — **index or synthesis card** | Yes. Gated on index completeness and verdict fidelity, not on producing sourced claims |

The cycle is broken at step 1→2: the domain cards' gate no longer reaches forward
into step 2's output. Verified mechanically that the chain's shape is as assumed:
`p1-01`…`p1-06` carry 0 dependencies, `p1-07` carries 6, `p1-08` carries 1, and
all eight sat in `todo/` on 2026-12-19, when this was walked.

## Handoff log

- 2026-12-19 phase-0-setup: filed under option A, after round 2 of the factory
  review found this round-1 finding still live. Fixed and reviewed as its own
  card so the two-round limit stays intact.
- 2026-12-19 sess-p0h02: claimed.
- 2026-12-19 sess-p0h02: done — `definition-of-done.md` §Per-artifact gates
  rewritten around an explicit **gate rule** and split by card kind (Research ×3,
  Design ×2, Architecture ×4, Code ×2; counts corrected 2026-12-20, they first left out
  Design and gave Architecture two). The AC4 sweep found the same class of defect in
  three further places beyond the reported one, and round 1 a fifth, Design; all fixed, table above.
  `reviewer-research.md` gained the three-way card-kind split so it and the
  standard state the same thing independently (AC3) — neither now relies on the
  other being right, which is how the original fix went missing.
  `reviewer-code.md` and `reviewer-architecture.md` were updated to match the
  gates I split, so the fix does not create a fresh contradiction between a
  standard and the agents that cite it. `factory-review.md` records that the fix
  landed (AC6).
  **Next:** independent round-1 review by `reviewer-spec`. Note for the reviewer:
  the agent-file edits are consequences of the gate split, not scope creep —
  leaving them would have made the standard and its reviewers disagree.
- 2026-12-19 sess-p0h02: claimed.
- 2026-12-19 sess-p0h02: released to review/. gates split by card kind; AC4 sweep found 3 further instances, all fixed

## Review — round 2 outcome: SPLIT

VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own
cards with fresh review loops. This card's remaining scope passed and is
closed — it is **not** parked.

| Surviving finding | Fix card |
|---|---|
| stale-ac4-record | `p0h-02-scope-research-dod-gate.f1-stale-ac4-record` |

See standards/review-loop.md#the-split.
- 2026-12-19 sess-p0h02: round 2 FAIL; split into 1 fix card(s). Remaining scope closed, not parked.
- 2026-12-19 sess-p0h02: released to done/. round 2 split into 1 fix card; the gate fix itself was verified present
- 2026-12-20 s-Prashants-MacBook-Pro-312bee73: §AC4, §AC5 and the entry above corrected to match the files, under `p0h-02….f1-stale-ac4-record`. AC4 was re-verified against `definition-of-done.md` before it was left ticked.
