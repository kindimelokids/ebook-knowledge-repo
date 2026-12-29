---
id: p5-03-plan-f04-validator.f1-suite-walk-upstream-only
title: Fix surviving finding — suite-walk-upstream-only
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
modules: [projects/ebook-generator/plans/feature-04-validator.md, projects/ebook-generator/board/todo/p6-f04-09-template-check.md, projects/ebook-generator/board/todo/p6-f04-11-characters-show.md]
depends_on: []
repo: knowledge-repo
severity: High
parent: p5-03-plan-f04-validator
depth: 1
source: review of p5-03-plan-f04-validator round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T08:25:36+0530
branch: 
review_round: 1
review_lines: 1
---

# p5-03-plan-f04-validator.f1-suite-walk-upstream-only — fix surviving finding: suite-walk-upstream-only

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

Paste the reviewer's row and its concrete failure from `p5-03-plan-f04-validator`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

Finding 1 of round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high, at `52eab11`):

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 1 | High | board/todo/p6-f04-09-template-check.md:43 (AC5), :35 (Why: "`p6-f04-03` (through `p6-f04-05`)" called upstream); p6-f04-11-characters-show.md:41 (AC3: "G1 and G2 and the tests of `p6-f04-04` to `-10`"); card p5-03 Pre-flight suite walk (each group "needs only code at or before its card") | The fix added suite-walk criteria that require tests from cards that are not upstream to pass. 09's transitive `depends_on` is 08 → 06 → 04 → 03/01/f03-07, plus f03-05 and f01-02. It does not include `p6-f04-05` (G2's code, on `generation`), `p6-f04-07` (which now depends on 09) or `p6-f04-02`. 11's closure is missing 05, 07 and 02 too (I checked with a script over all 109 open cards). `claim.sh` only checks `depends_on`, so 09 can be claimed while 05 is still open. 09's claim that 03 through 05 are upstream is false. | 05 is the `high`-effort page-fit card and also waits on 02. It is still in progress or in review when 08 lands. 09 is claimed and its author runs G2 as AC5 says. G2's cases ("a ticked order's book is delivered with its page", "unticked + judged kind gets the page") fail because no card has built them yet. 07's tests cannot exist at 09's end, because 07 depends on 09. AC5 "each passes unchanged" cannot be met, so 09 cannot close without waiting or editing another card's suite, which its Out of scope forbids. 11 AC3 has the same problem whenever 05 or 07 is not yet done. This is the same kind of defect as round 1's High 2: a criterion that tests work no upstream card has built. |

## Reproduction

```sh
d=$(mktemp -d); git archive 52eab11 projects/ebook-generator/board | tar -x -C "$d"   # the board the reviewer read
python3 walkcheck.py "$d/projects/ebook-generator/board"   # the closure check, in full in §Pre-flight once filled
# for each p6-f04 card: every card a suite-walk criterion names (AC text with 'unchanged', 'suite', G1, G2;
# `p6-f0x-NN` ids, `… to `-NN`` ranges expanded; G1/G2 = p6-f04-03) must be in its transitive depends_on
```

Observed 2026-12-29: the check prints `p6-f04-09 AC5 … not upstream: [p6-f04-05, p6-f04-07]` and `p6-f04-11 AC3 … not upstream: [p6-f04-05, p6-f04-07]`, `violations 4`, exit 1.

## Acceptance criteria

- [x] AC1 — Given the closure check of §Reproduction over every open card, when it is run after the fix, then it prints `violations 0` and exits 0: every suite 09 AC5 and 11 AC3 name is in that card's transitive `depends_on`.
- [x] AC2 — Given every other criterion of `p6-f04-01` to `-13` that asks earlier tests to pass (04 AC1, 05 AC1, and any other), then the same check covers it, and the result for each is in this card's Pre-flight; the plan's suite walk (Risk 12) and card 09's Why name only upstream suites.
- [x] AC3 — Given the check run on the board at `52eab11`, then it fails (`violations 4`), so it is a regression check that fails without the fix; the exclusivity check still finds no `p6-` pair and no cycle after any `depends_on` added.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/board/todo/p6-f04-09-template-check.md` | the defect: AC5, Why |
| `projects/ebook-generator/board/todo/p6-f04-11-characters-show.md` | the defect: AC3 |
| `projects/ebook-generator/plans/feature-04-validator.md` §Phase table, §Module exclusivity map, §Risks (rows 10, 12, 13) | the order and the walk |
| `projects/ebook-generator/board/todo/p6-f04-05-disclaimer-page-added.md` §Acceptance criteria, frontmatter | what 05 depends on (no cycle) |
| `projects/ebook-generator/board/todo/p6-f04-07-version-validation-record.md` frontmatter | 07 → 09: the cycle to avoid |
| `projects/ebook-generator/board/done/p5-03-plan-f04-validator.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- The characters rule (`badChars`, never-shown classes) → `p5-03-plan-f04-validator.f2-never-shown-not-pictographic`, after this card (both edit card 11).
- Findings 3-6 of round 2 → `known-issues-f04.md` §p5-03-plan-f04-validator round 2.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 0 items fixed. Choice for 11: narrow AC3 to drop 07's tests, or depend on 07; depending on 07 was taken, so a `characters` regression in 07's record tests is still caught (11 waits for 07, which runs beside 10).

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 (High) | Yes: `walkcheck.py` (below) on the board at `52eab11` (`git archive` into a temp folder): `p6-f04-09 AC5` and `p6-f04-11 AC3` each "not upstream: [p6-f04-05, p6-f04-07]", `violations 4` | `p6-f04-09` `depends_on` adds `p6-f04-05` (no cycle: 05 → 04, 02, 03, f03-12; 07 → 05, 09 stays), its Why says which suites are upstream and why 07's are not, AC5 names 02, 04, 05, 06, 08 instead of "04 to 08" (07 was in that range). `p6-f04-11` `depends_on` adds `p6-f04-07` (07 → 05, 09; nothing under 11 is above 07), its Why says so, AC3 names 02 and 04-10. Plan: phase table `Depends on` for 09 and 11, Risk 10 (the rule: a card that runs earlier cards' tests depends on each), Risk 12's walk. Ids unchanged | `python3 walkcheck.py projects/ebook-generator/board` → `violations 0`, exit 0 (10 suite-walk criteria checked: 04 AC1, 05 AC1, 09 AC5, 11 AC3, and six with none named) |

AC evidence:

| AC | Evidence | Met? |
|---|---|---|
| AC1 | `walkcheck.py` on the pushed board: `violations 0`, exit 0 | Yes |
| AC2 | The class: every criterion of `p6-f04-01` to `-13` matching `unchanged`, `suite`, G1 or G2 is checked (04 AC1 → 03 upstream; 05 AC1 → 03 upstream; 09 AC5 → 10 cards upstream; 11 AC3 → 11 cards upstream). A wider scan of every criterion naming any `p6-f0x` card not upstream finds one, 05 AC4 naming 07 as the later reader of `generation_attempts`: not a test of 07's work. Plan Risk 12's walk and 09's Why name only upstream suites | Yes |
| AC3 | `walkcheck.py` on the `52eab11` board: `violations 4`, exit 1. Exclusivity script after the fix: 110 open cards, 8 pairs, all among `p0f-53`…`-57`, none with a `p6-` card or with this card; no cycle (separate check over 110 cards); no missing dependency | Yes |

Suite walk, both directions, after the fix: backward, every suite each card names is in its closure (script). Forward, 09 now lands after 05, so G2 meets `template` at 09: the render fake's bytes give `not-checked` (09 AC4), delivery unchanged; 11 lands after 07, so 07's record tests meet `characters`: f03-01's fixtures pass it (11 AC3). No earlier card's criteria change. `factory/scripts/tests/any-tool.sh` exit 0; `known-issues-rule.sh` passes.

The closure check (`walkcheck.py`, for the reviewer to re-run; Python 3, reads the board only):

```python
# Suite-walk closure check: every card named in a suite-walk criterion of an f04 card
# must be in that card's transitive depends_on. Usage: python3 walkcheck.py <board-dir>
import glob, re, sys
B = sys.argv[1]
cards = {}
for f in glob.glob(B + '/*/*.md'):
    t = open(f).read()
    m = re.search(r'^id: (\S+)', t, re.M)
    if not m: continue
    d = re.search(r'^depends_on: \[(.*)\]', t, re.M)
    cards[m.group(1)] = (t, [x.strip() for x in d.group(1).split(',')] if d and d.group(1).strip() else [])
def full(short):
    for k in cards:
        if k.startswith(short + '-') or k == short: return k
    return short
def closure(c, seen=None):
    seen = set() if seen is None else seen
    for d in cards.get(c, ('', []))[1]:
        if d not in seen: seen.add(d); closure(d, seen)
    return seen
bad = 0
for cid in sorted(k for k in cards if k.startswith('p6-f04-')):
    t = cards[cid][0]
    acs = re.findall(r'^- \[[ x]\] (AC\d) — (.*)$', t, re.M)
    up = closure(cid)
    for ac, txt in acs:
        if not re.search(r'unchanged|suite|\bG1\b|\bG2\b', txt): continue
        named = set()
        for a, b, c in re.findall(r'`(p6-f0\d)-(\d\d)`(?: to `-(\d\d)`)?', txt):
            for n in range(int(b), int(c or b) + 1): named.add(full(f'{a}-{n:02d}'))
        if re.search(r'\bG1\b|\bG2\b', txt): named.add(full('p6-f04-03'))
        named.discard(cid)
        miss = sorted(n for n in named if n not in up)
        print(f"{cid} {ac}: names {len(named)}, not upstream: {miss or 'none'}")
        bad += len(miss)
print('violations', bad)
sys.exit(1 if bad else 0)
```

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper, as the parent; HANDOFF §Decisions 2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: PASS, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`, who graded neither round of `p5-03-plan-f04-validator`)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | board/review/p5-03-plan-f04-validator.f1-suite-walk-upstream-only.md §Pre-flight (`walkcheck.py`: regex `` `(p6-f0\d)-(\d\d)`(?: to `-(\d\d)`)? ``, loop over `p6-f04-` cards only) | The closure script misses three kinds of reference. It does not match ids from f10 up (`p6-f11-…`). It does not expand a continuation list like "`p6-f02-03`, `-04`, `-13`" (it sees only the first id). It skips any criterion without the words `unchanged`, `suite`, G1 or G2 (for example "`p6-f03-08`'s still pass"). For today's f04 cards this changes nothing: my own check, written separately and covering every AC of all open p6 cards, finds no f04 walk that names a card outside its upstream. But as the regression check the plan's Risk 10 now points to, it is narrower than it says. | Suppose a later f04 edit writes "the tests of `p6-f04-05`, `-07`" or names `p6-f11-10`. Then `walkcheck.py` prints `violations 0`, and the same defect as round 2's High 1 gets through. |
| 2 | Low | board/todo/p6-f04-11-characters-show.md:41 (AC3) vs p6-f04-09-template-check.md:43 (AC5) | 09 AC5 runs the tests of `p6-f03-06`, `-11` and `-12`. 11 AC3 does not, although 11 also adds a free check that runs on every `freeChecks` call. This was already true at `52eab11`, so the fix did not cause it. The f1 author's own reason for adding 11 → 07 ("so a `characters` regression in 07's record tests is still caught") applies to f03-06's tests just as much. | One of f03-06's free-check fixtures holds a character no theme font draws. `characters` then fails it, and 11's criteria never run that suite. The failure only shows in the DoD's full-suite run, not under any AC. Mitigated by the DoD, so Low (goes in `known-issues-f04.md`). |

Notes: At c712f94 the author's walkcheck.py gives violations 0 (exit 0) on HEAD and violations 4 (exit 1) on 52eab11, matching the card. Reviewer's own check over every AC of every open p6 card (ranges, continuation lists, bare fNN-NN ids) finds no f04 or f05-02/-04/-09 walk naming a non-upstream card; f04-05 AC4 only names 07 as a later reader. No cycle, no missing dep. New order: 09 → 05 → 04/02/03/f03-12; 07 → 05, 09; 11 → 07, 10, f11-09; f05-09 → f04-07. p6-f05-11 AC5's non-upstream "earlier groups" is already known-issues-f05 finding 4, not re-raised. New edges only add waits; phases hold (05 in 4 before 09 in 6; 07 in 7 before 11 in 8); phase table and Risks 10/12 match frontmatter; ≤5 ACs. Exclusivity over 110 open cards (parent/child shared): 8 p0f/p5 pairs, none with p6- or this card; f2 depends on f1. known-issues-rule.sh and any-tool.sh exit 0.
````

Closure: Passed. Findings 1-2 to `specs/features/known-issues-f04.md`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p5-03-plan-f04-validator round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: fixed: 09 → 05, 11 → 07, suite-walk criteria name only upstream cards; plan rows updated. Next: a fresh `reviewer-plan`, round 1.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). f1 fixed; next: fresh reviewer-plan, round 1
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 1 PASS recorded; Lows 1-2 filed in known-issues-f04 §p5-03-plan-f04-validator.f1-suite-walk-upstream-only round 1, added to `p6-f04-12`'s Files to load (03, 04, 06, 08-11 load the list whole).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 1 VERDICT: PASS
