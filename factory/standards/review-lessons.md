# Standard: Review lessons

> The findings reviewers raise again and again, each with the check that would have caught it first.
> Read it before you release any card to `review/`. Keep it at or under 300 lines.

## INDEX
1. [The classes](#the-classes) — **before release**: walk each self-check against your output
2. [Self-run mutants](#self-run-mutants) — a code card: how to break your own code and list it in the Pre-flight
3. [Keeping it current](#keeping-it-current) — a reviewer who finds a Critical or High, and the card's closer
4. [How the counts were made](#how-the-counts-were-made) — re-running the search, the hand check, or checking a count

## The classes

`pre-review.sh <id> <app-worktree> --write` copies this table into the card's Pre-flight as a Self-review block,
one unticked line per row (`# Class: self-check`). Tick a line only when you have done its check, or when it cannot
apply (say why on the line). A row's cells hold no `|`.

Counts: Critical and High findings on the cards in `done/` on 2027-01-02 whose verdict row matches the class's
pattern ([How the counts were made](#how-the-counts-were-made)), plus one for each a closer adds. **Code** counts
findings on code cards, **Doc** those on document cards. A card's kind is the one its gate row gives in
`definition-of-done.md` §Which gate applies (Reviewer `code`: a code card; any other: a document card). Only when the
row is unclear, use its `reviewer:` (`reviewer-code`: code) or, with none, its `agent:` (`implementer`, `test-writer`:
code). A finding can match two classes. Counts are sizes, not exact tallies (see the hand check).

| # | Class | Self-check | Example | Code | Doc |
|---|---|---|---|---|---|
| 1 | A change to the code leaves its tests green (a mutant survives) | For each behaviour you added, flip a condition, drop a guard, swap two arguments or return early in src, run your tests, restore; any mutant that survives gets a test ([Self-run mutants](#self-run-mutants)) | `p0f-66-pre-review-check` | 51 | 8 |
| 2 | A test does not assert what its name says | Read each test beside its name: "X comes before Y" checks the order, not only that both appear; a test named for an AC asserts that AC's outcome | `p6-f03-17-one-attempt-in-the-worker.m1-gathered` | 24 | 8 |
| 3 | A shape, name or URL clashes with the module map, surface map or a later card | Read the module-map and surface-map rows of every interface and route you touch, and the ACs of every todo card that depends on yours; match field names and URLs exactly (returnTo=, endedAt) and do not pin with strict equality a shape a later card must extend | `p0f-67-faster-card-cycle.m10-post-review-merge-wait` | 6 | 7 |
| 4 | Figures measured on a stale base, not on today's master | Re-measure every figure your card states on today's master and the merged theme, not the numbers written in the card | `p6-f03-10-attempt-makes-book` | 1 | 0 |
| 5 | Layout checked by the text present, not by the page under real Typst | Render under real Typst and check positions, order and overflow marks; anything too big for its box is reported, never clipped silently | `p6-f05-04-lay-out-case-book` | 8 | 2 |
| 6 | Hindi or other non-Latin text set wrong | No letter-spacing on Devanagari, natural grammar, upright text; look at the rendered Hindi and Urdu, not only the Latin sample | `p3-12-indian-language-samples` | 0 | 6 |
| 7 | Count everything the card names | List every item, word, field and case the card names, read the schema for each field before deciding what to measure, and check your output covers each one | `p0f-67-faster-card-cycle` | 9 | 27 |
| 8 | Two texts disagree after the change | Search every file that states the rule or value you changed (grep its key words) and bring each one in line, or name it out of scope | `p0f-26-merge-policy-for-split-code-cards` | 16 | 68 |
| 9 | A fix covers one path and the class stays (half-fixed, or a fix that breaks something) | After a fix, name the class of the defect and check every path that has it; re-run the tests the fix could break | `p0f-33-claim-release-split-leftovers` | 23 | 15 |
| 10 | An AC is ticked but not met | For each ticked AC, read its exact words against the evidence row; tick only what the evidence proves | `p6-f02-01-order-form.m1-gathered` | 9 | 11 |
| 11 | A claim the cited source does not support | Open each cited page and find the sentence that says it; otherwise tag the claim `UNVERIFIED` | `p1-06-research-payments-india` | 0 | 17 |
| 12 | A file outside the card's declared modules is changed | Before each commit, check the diff's paths against the card's `modules:` (`pre-review.sh` check a) | `p0f-65-claim-prefix-aware-modules` | 3 | 3 |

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
  commit, add 1 to the Code or Doc count (the card's kind, above) of each class the Notes named, once per finding, and add each
  proposed class as a new row (1 in that column, 0 in the other). A class rewritten or merged keeps its sums.
- The table stays the one `pre-review.sh` reads: section `## The classes`, rows `| <n> | <class> | <self-check> |
  <example> | <code> | <doc> |`, no `|` inside a cell.

## How the counts were made

Search run on 2027-01-02 (this card), from `projects/ebook-generator/board/`, once per card kind ([The classes](#the-classes)):
```
awk '/^## /{r=/^## Review/} r && /^[[:space:]]*\| *[0-9]+ *\| *(Critical|High)[ ,|]/' <the done/*.md of one kind> > rows.txt
grep -ciE '<pattern>' rows.txt          # one class's count, for that kind
```

The first line keeps the verdict-table rows of each card's `## Review` whose severity cell starts with Critical or
High: of 711 cards in `done/`, 206 have such rows (73 code cards, 156 rows; 133 document cards, 310 rows). A finding
written as prose is not counted, nor is the card id. The patterns (ERE, case-insensitive) are keyword proxies:

| # | Pattern |
|---|---|
| 1 | `mutant\|(mutant\|test\|check)[^\|]*still pass\|AC[0-9]+[a-z]?`? still pass\|would (still )?pass\|stays green\|never fails\|no (check\|test) (covers\|fails\|catches)\|(is\|are\|left\|leaves\|ships?) untested\|without (a\|the) test` |
| 2 | `asserts nothing\|named for\|does not (check\|assert)\|only (checks\|asserts)\|checks only\|never (checks\|asserts)` |
| 3 | `(module\|surface)-map[^\|]{0,60}(says\|row\|rule\|forbids\|lists\|names\|shape)\|later cards?('s)? (AC\|tests?\|criteri\|build\|expect\|require\|need)\|public interface` |
| 4 | `stale (figure\|number\|theme\|measure\|copy\|count)\|out of date\|re-?measur\|figures? (from\|measured on)\|no longer (true\|matches\|holds)\|(on\|against) (current\|today's\|the merged) (master\|theme)\|(real\|current\|merged) theme` |
| 5 | `real typst\|clip: true\|clipp\|off the page\|cut off\|runs into\|overflow mark\|lines collide` |
| 6 | `letter-spacing\|nastaliq\|matra\|conjunct\|urdu (digit\|screen\|view)\|/l2r\|right-to-left` |
| 7 | `miscount\|only [0-9]+ of\|incomplete\|leaves out\|omits\|is missing\|counts? only\|not all (of )?the` |
| 8 | `contradict\|disagree\|conflict\|inconsistent\|clash\|still says` |
| 9 | `half fixed\|not fully fixed\|fixed only\|round[- ]1 (fix\|finding)\|new from the round\|regression` |
| 10 | `ac[0-9]+[a-z]? (is )?(not met\|does not hold)\|ticked,? but\|not met` |
| 11 | `cited page\|page it cites\|not on the (only )?cited\|unverified\|no source\|without examining the\|(source\|page\|adr [0-9]+) does not say` |
| 12 | `not in the card's .?modules\|undeclared\|outside (the card's\|its) modules` |

(`\|` is the table's escape: type `|` in the pattern.) 54 code rows and 174 document rows match no pattern (mostly
one-off product defects).

### The hand check

On 2027-01-02, 110 matched rows were read in full and judged in or out of class. **Round A**, the first patterns, 55
rows, 21 out; rows checked/out by class: 1: 5/1, 2: 5/1, 3: 5/2, 4: 2/1, 5: 5/4, 6: 5/5, 7: 5/3, 8: 5/1, 9: 5/1, 10: 5/0,
11: 5/2, 12: 3/0. Classes 3-7 and 11 were out on over a third, so their patterns were narrowed (the table above): they
had matched a bare `board/todo/` or `module-map` in a path, `stale value` on an id, `overlap` and `typst` in a regex or
a path, `hindi` or `italic` on a language check or Markdown, `count` in "counted form", `does not say` on a spec gap.
**Round B**, the narrowed patterns, 55 rows, 4 out, none over a third: 3: 11/0, 4: 1/0, 5: 10/1, 6: 6/0, 7: 18/3, 11: 9/0.

**Round C** (2027-01-02, `p0f-69-review-lessons-loop.m1-count-by-card-kind.m1-narrow-class-1-and-3`), on 711 cards.
Class 3 lost `board/todo/p[0-9]` (a plan card citing a todo file in its File column: 45 of 54 Doc rows, no Code row),
`signature` and a bare `later card` (3 Code rows on a flaky test). Class 1 lost `cannot fail` (`p2-01-spec`), a bare
`untested` ("an untested model") and `without a check`. Rows read in full, and out of class: old class 3 Code 10/4
(an undeclared module, a flaky test twice, an import form); narrowed 1 Code 16/2, 1 Doc 9/1 (`close it untested`, then
dropped), 3 Code 6/0, 3 Doc 7/0. Class 1 `still pass` then needed a mutant, test, check or AC id in its cell (it had matched "running
text still passes" twice: the two out). Narrowing drops 2 Doc rows that were in class 3, so that count is a floor; 7 is
the count with the kind split and the `## Review` filter applied (a run without them finds 8).
