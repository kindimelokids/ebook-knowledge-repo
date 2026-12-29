---
id: p5-03-plan-f04-validator.f2-never-shown-not-pictographic
title: Fix surviving finding — never-shown-not-pictographic
phase: 5
agent: planner
reviewer: reviewer-plan
status: review
modules: [projects/ebook-generator/plans/feature-04-validator.md, projects/ebook-generator/board/todo/p6-f04-11-characters-show.md]
depends_on: [p5-03-plan-f04-validator.f1-suite-walk-upstream-only]
repo: knowledge-repo
severity: High
parent: p5-03-plan-f04-validator
depth: 1
source: review of p5-03-plan-f04-validator round 2, 2026-12-29
created: 2026-12-29
claimed_by: s-Prashants-MacBook-Pro-94498ec3
claimed_at: 2026-12-29T08:32:52+0530
branch: 
review_round: 1
review_lines: 1
---

# p5-03-plan-f04-validator.f2-never-shown-not-pictographic — fix surviving finding: never-shown-not-pictographic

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

Finding 2 of round 2 (2026-12-29, a fresh `reviewer-plan`, Opus 5.5 high, at `52eab11`):

> | # | Severity | File:line | Finding | Concrete failure |
> |---|----------|-----------|---------|------------------|
> | 2 | High | plans/feature-04-validator.md:58 (`badChars`: "emoji (`Extended_Pictographic`)" listed among "what never shows or is refused whatever the fonts draw"); board/todo/p6-f04-11-characters-show.md:31 (Goal), :39 (AC1) | The fix's new never-shown class is broader than emoji. `\p{Extended_Pictographic}` matches ordinary text symbols that text fonts draw. Checked with node: © U+00A9, ® U+00AE, ™ U+2122, ↔ U+2194, ✔ U+2714, ▶ U+25B6, ♥ U+2665 and ☎ U+260E all match (`Emoji_Presentation` matches none of them). So the fix brings back round 1 High 3's defect, refusing characters that show, for a different set of symbols. That breaks AC15 ("every character shows"; fail only what does not). | A user orders an English or Hindi legal Course book (legal is a named kind) on registering a trademark. The writer writes "™" and "®", the subject of the chapter. `characters` fails the part. f03-11 regenerates it with the reason as feedback. Either the writer drops the marks, and a book about trademark symbols is delivered without being able to show them, or it keeps them because they are the topic. In that case the part fails 3 times, the attempt fails, all 4 attempts fail, and the order is refunded with its AI spend lost. A how-to's "✔" checklists and a picture book's "♥" also spend regenerations for no reason. |

## Reproduction

```sh
node -e 'for (const c of ["\u00A9","\u00AE","\u2122","\u2194","\u2714","\u25B6","\u2665","\u260E"]) console.log(c, /\p{Extended_Pictographic}/u.test(c), /\p{Emoji_Presentation}/u.test(c))'
grep -n 'Extended_Pictographic' projects/ebook-generator/plans/feature-04-validator.md projects/ebook-generator/board/todo/p6-f04-11-characters-show.md
```

Observed 2026-12-29: each of © ® ™ ↔ ✔ ▶ ♥ ☎ prints `true false`: `Extended_Pictographic` matches all eight, `Emoji_Presentation` none; the plan's `badChars` row and card 11's Goal list `Extended_Pictographic` as never shown, so a text font's ™ fails `characters`.

## Acceptance criteria

- [x] AC1 — Given the plan's `badChars` row and card 11, when read after the fix, then no Unicode class that holds text symbols decides on its own that a character never shows: `Extended_Pictographic` is gone, and what `badChars` refuses beyond control, format, private-use and unassigned code points and other-of-the-nine-script letters is only emoji that never render as text (characters with `Emoji_Presentation` and no text variation selector U+FE0E after them, and sequences joined by U+200D or ending in U+FE0F); every other symbol passes or fails by the font-glyph test alone.
- [x] AC2 — Given card 11's criteria, then one tests © ® ™ ↔ ✔ ▶ ♥ ☎ in an English and a Hindi Course book: each passes when a font of the book's `RenderInput` has its glyph, and fails `characters` when none has (a fixture font without it), and an emoji such as U+1F600 or a ZWJ sequence fails whatever the fonts hold; card 11 keeps 5 criteria.
- [x] AC3 — Given the node command of §Reproduction run on the class the fix names, then none of the eight symbols matches it, and U+1F600 does; that output is in this card's Pre-flight, a check that would have failed on the old class.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| `projects/ebook-generator/plans/feature-04-validator.md` §Validator interface (rows `languages.badChars`, `characters`), §Risks (row 4) | the defect: the class |
| `projects/ebook-generator/board/todo/p6-f04-11-characters-show.md` | the defect: Goal, AC1, AC2 |
| `projects/ebook-generator/specs/features/feature-04-validator.md` §B. Free checks (AC15) | "every character shows" |
| `projects/ebook-generator/specs/features/known-issues-f12.md` §m5-showable-set | the other-script letter rule kept |
| `projects/ebook-generator/board/done/p5-03-plan-f04-validator.md` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.
- Suite-walk criteria and `depends_on` → `p5-03-plan-f04-validator.f1-suite-walk-upstream-only`, before this card.
- Which fonts the theme ships (Phase 4, ADR 0003 E24) and whether they draw ₹ → plan Risk 4, unchanged.

## Pre-flight

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist on 2026-12-29, 0 items fixed. Choice for the ZWJ rule: "U+200D next to an `Extended_Pictographic` character" (keeps the class the finding removes) or "U+200D anywhere but between two letters or marks" (taken: no symbol class, and a Devanagari conjunct keeps its joiner).

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 2 (High) | Yes: the node command of §Reproduction prints `true false` for each of © ® ™ ↔ ✔ ▶ ♥ ☎ (`Extended_Pictographic` yes, `Emoji_Presentation` no) and `true true` for U+1F600; `grep -n Extended_Pictographic` found it as the emoji class in the plan's `badChars` row (line 58) and card 11's Goal named "emoji" | Plan §Validator interface `languages.badChars`: the emoji class is a character with `Emoji_Presentation` not followed by U+FE0E, a character followed by U+FE0F, and U+200D anywhere but between two letters or marks; no class that holds text symbols. Risk 4 records round 2 High 2. Card 11: Goal states the same class and that ©, ™, ✔, ♥ go by the fonts alone; AC1 adds U+1F600, a ZWJ sequence and ♥ U+FE0F as failing; AC2 tests © ® ™ ↔ ✔ ▶ ♥ ☎ alone in English and Hindi, passing with the glyph and failing on a fixture font set without it, and says `badChars` has no `Extended_Pictographic` test. Card 11 keeps 5 criteria; its `depends_on` is unchanged | `emojicheck.js` (below), the rule as written: the eight symbols `[]`, "₹10,000 25% 3 × 4 37°C ±2" `[]`, U+1F600 `[0]`, ♥ U+FE0F `[0]`, U+1F469 U+200D U+1F4BB `[0,1,2]`, क् U+200D ष `[]`, U+1F600 U+FE0E `[]`. `grep -c Extended_Pictographic` → card 11: 2 and plan: 2, each a "not this class" mention |

AC evidence:

| AC | Evidence | Met? |
|---|---|---|
| AC1 | plan:58 `languages.badChars` row and card 11 Goal: the class above, no `Extended_Pictographic`, "those pass or fail by the fonts alone" | Yes |
| AC2 | card 11 AC2 (© ® ™ ↔ ✔ ▶ ♥ ☎, English and Hindi, glyph present passes, fixture font set without it fails) and AC1 (U+1F600, a ZWJ sequence, ♥ U+FE0F fail whatever the fonts hold); `grep -c "AC[0-9] —"` → 5 | Yes |
| AC3 | node over the new class: none of the eight symbols matches it, U+1F600 does (`emojicheck.js` output above); the old class, `Extended_Pictographic`, matched all eight (§Reproduction) | Yes |

Suite walk, both directions: this card changes criteria only on card 11, not its `depends_on`. Backward: `walkcheck.py` (the parent fix's) gives `violations 0`; the broader `walkcheck2.py` below (every AC of every open p6 card; `p6-fNN-NN` and bare `fNN-NN` ids, f10 and up, "to `-NN`" ranges, ", `-NN`" continuation lists, G1/G2) finds one f04 criterion naming a card outside its closure, 05 AC4 naming 07 as the later reader of `generation_attempts`, not a test of 07's work (as before). Its parsing was checked on "`p6-f04-05`, `-07`" (05, 07), "`p6-f11-10`" (f11-10) and "`p6-f04-04` to `-08`" (04-08). Forward: the class is narrower than before, so nothing an earlier suite passed now fails; f03-01's fixtures and 13 AC4's Tamil letter are judged as before (other-script letters unchanged). Exclusivity script: 108 open cards, 7 pairs, all among `p0f-53`…`-57`, none with a `p6-` card or this card; no missing dependency. `factory/scripts/tests/any-tool.sh` exit 0; `known-issues-rule.sh` passes. Card 11 85 lines, plan 194.

`emojicheck.js` (node; the rule as the plan states it):

```js
// The f2 never-shown emoji rule, as the plan's badChars row states it; prints refused indexes.
function refusedEmoji(t) {
  const cps = [...t], out = [];
  const isLM = c => c !== undefined && /[\p{L}\p{M}]/u.test(c);
  cps.forEach((c, i) => {
    if (/\p{Emoji_Presentation}/u.test(c) && cps[i + 1] !== '\uFE0E') out.push(i);
    else if (cps[i + 1] === '\uFE0F') out.push(i);
    else if (c === '\u200D' && !(isLM(cps[i - 1]) && isLM(cps[i + 1]))) out.push(i);
  });
  return out;
}
const cases = {
  'eight symbols': '© ® ™ ↔ ✔ ▶ ♥ ☎', 'rupee etc': '₹10,000 25% 3 × 4 37°C ±2',
  'U+1F600': '\u{1F600}', 'heart+FE0F': '\u2665\uFE0F', 'ZWJ seq': '\u{1F469}\u200D\u{1F4BB}',
  'Devanagari ZWJ conjunct': 'क्\u200Dष', 'U+1F600+FE0E': '\u{1F600}\uFE0E',
};
for (const [k, v] of Object.entries(cases)) console.log(k.padEnd(24), JSON.stringify(refusedEmoji(v)));
```

`walkcheck2.py` (Python 3, reads the board only; `python3 walkcheck2.py projects/ebook-generator/board p6-f04-`):

```python
# Broader closure check: every card id an AC of an open p6 card names (p6-fNN-NN, bare fNN-NN,
# "to `-NN`" ranges, ", `-NN`" continuation lists, G1/G2 = p6-f04-03) that is not upstream is printed.
# Usage: python3 walkcheck2.py <board-dir> [card-prefix]
import glob, re, sys
B = sys.argv[1]; PFX = sys.argv[2] if len(sys.argv) > 2 else 'p6-'
cards = {}
for f in glob.glob(B + '/*/*.md'):
    if '/done/' in f: continue
    t = open(f).read(); m = re.search(r'^id: (\S+)', t, re.M)
    if not m: continue
    d = re.search(r'^depends_on: \[(.*)\]', t, re.M)
    cards[m.group(1)] = (t, [x.strip() for x in d.group(1).split(',')] if d and d.group(1).strip() else [])
done = {re.search(r'^id: (\S+)', open(f).read(), re.M).group(1) for f in glob.glob(B + '/done/*.md') if re.search(r'^id: (\S+)', open(f).read(), re.M)}
def full(feat, n):
    sh = f'p6-f{feat}-{n}'
    for k in list(cards) + list(done):
        if k.startswith(sh + '-'): return k
    return sh
def closure(c, seen=None):
    seen = set() if seen is None else seen
    for d in cards.get(c, ('', []))[1]:
        if d not in seen: seen.add(d); closure(d, seen)
    return seen
hits = 0
for cid in sorted(k for k in cards if k.startswith(PFX)):
    t = cards[cid][0]; up = closure(cid)
    for ac, txt in re.findall(r'^- \[[ x]\] (AC\d+) — (.*)$', t, re.M):
        named = set()
        for m in re.finditer(r'(?:p6-)?f(\d\d)-(\d\d)', txt):
            feat, n = m.group(1), int(m.group(2)); named.add(full(feat, f'{n:02d}'))
            rest = txt[m.end():]
            r = re.match(r'`?(?: to `-(\d\d)`)', rest)
            if r:
                for k in range(n + 1, int(r.group(1)) + 1): named.add(full(feat, f'{k:02d}'))
            pos = 0
            while True:
                c = re.compile(r'`?,? (?:and |or )?`-(\d\d)`?').match(rest, pos)
                if not c: break
                named.add(full(feat, c.group(1))); pos = c.end()
        if re.search(r'\bG[12]\b', txt) and not cid.startswith('p6-f04-03'): named.add(full('04', '03'))
        named.discard(cid)
        miss = sorted(n for n in named if n not in up and n not in done)
        if miss: hits += 1; print(f'{cid} {ac}: not upstream {miss} :: {txt[:110]}')
print('ACs naming a card outside their closure:', hits)
```

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper, as the parent; HANDOFF §Decisions 2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: pending — **not** a reviewer who graded either round of `p5-03-plan-f04-validator`
- Round 2: pending — fresh

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p5-03-plan-f04-validator round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: filled in; reproduction run (node: © ® ™ ↔ ✔ ▶ ♥ ☎ `Extended_Pictographic` true, `Emoji_Presentation` false; U+1F600 both true). Claimable once `.f1-suite-walk-upstream-only` is in done/ (`depends_on`; both edit card 11 and the plan). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed and fixed: the emoji class is `Emoji_Presentation` (unless U+FE0E), U+FE0F and ZWJ sequences; © ® ™ ↔ ✔ ▶ ♥ ☎ tested in English and Hindi on card 11. Next: a fresh `reviewer-plan`, round 1.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). f2 fixed; next: fresh reviewer-plan, round 1
