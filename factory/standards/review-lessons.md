# Standard: Review lessons

> The findings reviewers raise again and again, each with the check that would have caught it first.
> Read it before you release any card to `review/`. Keep it at or under 300 lines.

## INDEX
1. [The classes](#the-classes) — **before release**: walk each self-check against your output
2. [Self-run mutants](#self-run-mutants) — a code card: how to break your own code and list it in the Pre-flight
3. [Keeping it current](#keeping-it-current) — a reviewer who finds a Critical or High, and the card's closer
4. [How the counts were made](#how-the-counts-were-made) — re-running the search, or checking a count

## The classes

`pre-review.sh <id> <app-worktree> --write` copies this table into the card's Pre-flight as a Self-review block,
one unticked line per row (`# Class: self-check`). Tick a line only when you have done its check, or when it cannot
apply (say why on the line). A row's cells hold no `|`.

Count: the Critical and High findings, on the cards in `done/` on 2026-12-31, whose verdict row matches the class's
pattern ([How the counts were made](#how-the-counts-were-made)), then one more for each one a closer adds. A
finding can match two classes. Example: a done card (or, for the newest classes, an open one) with such a finding.

| # | Class | Self-check | Example | Count |
|---|---|---|---|---|
| 1 | A change to the code leaves its tests green (a mutant survives) | For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants)) | `p0f-66-pre-review-check` | 57 |
| 2 | A test does not assert what its name says | Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome | `p6-f03-17-one-attempt-in-the-worker.m1-gathered` | 31 |
| 3 | A shape, name or URL clashes with the module map, surface map or a later card | Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend | `p0f-67-faster-card-cycle.m10-post-review-merge-wait` | 85 |
| 4 | Figures measured on a stale base, not on today's master | Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card | `p6-f03-10-attempt-makes-book` | 2 |
| 5 | Layout checked by the text present, not by the page under real Typst | Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently | `p6-f05-04-lay-out-case-book` | 29 |
| 6 | Hindi or other non-Latin text set wrong | No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample | `p3-12-indian-language-samples` | 54 |
| 7 | Count everything the card names | List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one | `p0f-67-faster-card-cycle` | 102 |
| 8 | Two texts disagree after the change | Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope | `p0f-26-merge-policy-for-split-code-cards` | 84 |
| 9 | A fix covers one path and the class stays (half-fixed, or a fix that breaks something) | After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break | `p0f-33-claim-release-split-leftovers` | 38 |
| 10 | An AC is ticked but not met | For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves | `p6-f02-01-order-form.m1-gathered` | 20 |
| 11 | A claim the cited source does not support | Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED` | `p1-06-research-payments-india` | 30 |
| 12 | A file outside the card's declared modules is changed | Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a) | `p0f-65-claim-prefix-aware-modules` | 6 |

## Self-run mutants

On a card that changes code (an app card that touches `src/`, or a factory script), before release:

1. For each behaviour the card adds, change one line of the code: flip a condition, drop a guard, swap two
   arguments, return early. Run the card's tests (`pre-review.sh <id> <app-worktree> --tests`, or the script's
   self-test). Restore the line.
2. A mutant no test kills shows a missing test: add it (test first, it fails on the mutant), then restore.
3. List each mutant in the card's Pre-flight, one line each, in this form:

   ```
   - Mutant: `src/modules/x/y.ts:42` `>` to `>=`, killed by `test/x/y.test.ts:17`
   ```

`pre-review.sh` warns, and does not fail, when a card whose diff touches `src/` or `factory/scripts/` has no such
line in its Pre-flight.
The reviewer may run mutants of their own (`reviewer-code.md`, Implementation card); yours do not replace theirs.

## Keeping it current

- **Reviewer:** the verdict ends with one line for its Critical and High findings, each mapped to its class or to a
  proposed one (a name, a one-line self-check, this card as its example): `Lessons: <finding #> → class <n>; ...`,
  for example `Lessons: 1 → class 3; 2 → new: "<name>": <self-check>` (`reviewer-code.md`, Lessons line).
- **Closer** (whoever records the verdict and moves the card, `definition-of-done.md` §Closing order): in the same
  commit, add 1 to the count of each class the Notes named, once per finding, and add each proposed class as a new
  row, count 1. A class rewritten or merged keeps the sum of its counts.
- The table stays the one `pre-review.sh` reads: section `## The classes`, rows `| <n> | <class> | <self-check> |
  <example> | <count> |`, no `|` inside a cell.

## How the counts were made

Search run on 2026-12-31 (card `p0f-69-review-lessons-loop`), from `projects/ebook-generator/board/`:

```
awk '/^## /{r=/^## Review/} r && /^[[:space:]]*\| *[0-9]+ *\| *(Critical|High)[ ,|]/' done/*.md > rows.txt
grep -ciE '<pattern>' rows.txt          # one class's count
```

The first line keeps the verdict-table rows of each card's `## Review` whose severity cell starts with Critical or
High: 457 rows on 202 cards. A finding written as prose, not as a table row, is not counted. The patterns (ERE,
case-insensitive) are keyword proxies, so a count is a size, not an exact tally:

| # | Pattern |
|---|---|
| 1 | `mutant\|still pass\|would (still )?pass\|stays green\|cannot fail\|never fails\|no (check\|test) (covers\|fails\|catches)\|untested\|without (a\|the) (test\|check)` |
| 2 | `asserts nothing\|named for\|does not (check\|assert)\|only (checks\|asserts)\|checks only\|never (checks\|asserts)` |
| 3 | `module-map\|surface-map\|board/todo/\|later card\|public interface\|signature` |
| 4 | `stale (figure\|number\|theme\|value\|measure\|copy\|count)\|out of date\|re-?measur\|figures? (from\|measured on)\|no longer (true\|matches\|holds)\|(on\|against) (current\|today's\|the merged) (master\|theme)\|(real\|current\|merged) theme` |
| 5 | `overflow\|clipp\|off the page\|collid\|overlap\|cut off\|truncat\|runs into\|too (wide\|tall\|long)\|typst` |
| 6 | `devanagari\|hindi\|letter-spacing\|nastaliq\|urdu\|tamil\|bengali\|matra\|conjunct\|italic\|non-latin` |
| 7 | `(^\|[^a-z])(count\|counts\|counted\|miscount)([^a-z]\|$)\|only [0-9]+ of\|incomplete\|leaves out\|omits\|is missing` |
| 8 | `contradict\|disagree\|conflict\|inconsistent\|clash\|still says` |
| 9 | `half fixed\|not fully fixed\|fixed only\|round[- ]1 (fix\|finding)\|new from the round\|regression` |
| 10 | `ac[0-9]+[a-z]? (is )?(not met\|does not hold)\|ticked,? but\|not met` |
| 11 | `cited page\|page it cites\|not on the (only )?cited\|unverified\|no source\|does not say` |
| 12 | `not in the card's .?modules\|undeclared\|outside (the card's\|its) modules` |

(`\|` is the table's escape: type `|` in the pattern.) 143 of the 457 rows match no pattern; they are mostly
one-off product defects (a wrong rule in a spec, a race in a script).

The round-1 verdicts on the same cards, for scale: of the `- Round 1:` entries with a PASS or FAIL (the word after
`VERDICT:` when there is one, else the first PASS or FAIL in the entry), 202 FAIL and 333 PASS. Classes 4 and 6's
Devanagari case come mostly from reviews of 2026-12-31 still open on that day (`p6-f05-06-lay-out-how-to-book`),
so their counts grow as those cards close.
