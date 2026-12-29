---
id: p5-03-plan-f04-validator.f2-never-shown-not-pictographic
title: Fix surviving finding — never-shown-not-pictographic
phase: 5
agent: planner
reviewer: reviewer-plan
status: done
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
review_round: 2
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

- [x] AC1 — Given the plan's `badChars` and `characters` rows and card 11, when read after the fix, then no class of characters is refused on its own: one rule judges every code point — a Unicode `Default_Ignorable_Code_Point` never fails and needs no glyph, any other fails only when no font of the book's `RenderInput` maps it, and the failure names that code point (rewritten on round 1, coordinator-directed design; the first wording kept an `Emoji_Presentation` class, which round 1 failed).
- [x] AC2 — Given card 11's criteria (still 5), then one tests © ® ™ ↔ ✔ ▶ ♥ ☎ (with ₹ % × ° ± ♈ ⭐ ➕ ☕) in an English and a Hindi Course book: each passes when a theme font maps it, and with `covers` lacking it the failure names exactly that code point; U+1F600 and a ZWJ emoji sequence fail on the real fonts, naming only their pictographs; ♥ U+FE0F, ✔ U+FE0F and क् U+200D pass.
- [x] AC3 — Given the node check of the rule (`onerule.js`, in §Pre-flight) run on every symbol and sequence the round 1 verdict lists, then each named there as showing passes and U+1F600 and keycap U+20E3 fail, naming their own code points; the old classes (`Extended_Pictographic`, `Emoji_Presentation`) are shown to refuse symbols the new rule passes.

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

**Round 1 fixes (Highs 1-3, and Mediums 4-5 on the coordinator's word: the same design point; design owner-delegated 2026-12-28: recommended option, options in plan Risk 4).**

- [x] Checked against `factory/agents/reviewer-plan.md`'s checklist again on 2026-12-29, after the fixes, 0 items fixed. This card's AC1-AC3 were rewritten to the coordinator-directed design (handoff log); card 11 keeps 5 criteria and its `depends_on` and modules.

| Finding | Reproduced? | Change | Verified by |
|---|---|---|---|
| 1 (High) | Yes: node 24: ♈ ♓ ⭐ ⬛ ⬜ ➕ ➖ ➗ ❓ ❗ ⚡ ☕ ⌛ each match `Emoji_Presentation` (and `Extended_Pictographic`), which plan:58 refused | No class is refused. Plan `badChars(text, covers)`: (a) `Default_Ignorable_Code_Point` never named, (b) any other code point named only when `covers` is false; `characters` row: `covers` = the theme fonts' character maps. Card 11 Goal states the rule; AC2 tests ♈ ⭐ ➕ ☕ with the others | `onerule.js` (below): the reviewer's whole list → `[]` on a font set that maps them |
| 2 (High) | Yes: `emojicheck.js` of the first fix gave ♥ U+FE0F → `[0]` (♥ named) | U+FE0F is default-ignorable: never named, needs no glyph; the base passes by its glyph. Keycap names U+20E3. 11 AC1 asserts U+20E3 and not the digit, AC5 asserts ♥ U+FE0F and ✔ U+FE0F pass, and checks on one real Typst render (`--format png`, the binary `p6-f03-05` runs) that U+FE0F changes nothing on the page (`UNVERIFIED` until then) | `onerule.js`: ♥ ✔ ⚠ © ❤ ➡ each + U+FE0F → `[]`; "1" U+FE0F U+20E3 → `[{index 2, U+20E3}]` |
| 3 (High) | Yes: the first fix's rule named U+200D in "क्‍ " and "ന്‍," | U+200D and U+200C are default-ignorable: never named, wherever they stand. 11 AC5 lists क् U+200D before a space and before ष | `onerule.js`: "क्‍ क्‍ष क्‍," → `[]`; "ന്‍ ന്‍," → `[]`; "র‍্য क्‌ष" → `[]`; "a‍b" → `[]` |
| 4 (Medium) | Yes: plan:59 sent every character to the cmap test; 11 AC5 had no expected result | Rule (a) exempts every default-ignorable from the glyph test; 11 AC5 states "none fails, whether or not a font maps U+200C, U+200D, U+FE0E or U+FE0F" | `onerule.js` DI lines: U+200D, U+200C, U+FE0E, U+FE0F, U+00AD, U+2060 true; U+20E3, U+0007 false |
| 5 (Medium) | Yes: 11 AC2 "a fixture font set without that glyph", no font or tool named; fontTools not installed | No fixture font file: the fail half sets `covers` to the theme fonts' character maps less that one code point (the rule takes `covers`), and asserts the failure names exactly that code point and index, nothing else | `onerule.js` "fail half": "a ♥ b" with ♥ removed from `covers` → `[{index 2, U+2665}]` only |

`onerule.js` output (node 24.14.0; `themeLike` stands in for the theme fonts' maps: everything but U+1F000-1FAFF, U+20E3 and controls): reviewer symbols `[]`; "₹10,000 25% 3 × 4 37°C ±2" `[]`; ♥ ✔ ⚠ © ❤ ➡ + U+FE0F `[]`; U+2648 U+FE0E `[]`; क्‍ at word end, before ष, before a comma `[]`; Malayalam chillus `[]`; Bengali ya-phala, ZWNJ `[]`; U+200D in English `[]`; keycap 1 `[{index 2, U+20E3}]`; U+1F600 `[{index 0, U+1F600}]`; U+1F469 U+200D U+1F4BB `[{0, U+1F469}, {2, U+1F4BB}]` (not U+200D); U+0007 `[{1, U+0007}]`. The old classes on the reviewer's symbols: © ® ™ ↔ ✔ ▶ ♥ ☎ `Extended_Pictographic` only; ♈ ♓ ⭐ ⬛ ⬜ ➕ ➖ ➗ ❓ ❗ ⚡ ☕ ⌛ both classes: each would have been refused, each passes now.

Suite walk, both directions: `walkcheck.py` → `violations 0`; `walkcheck2.py projects/ebook-generator/board p6-f04-` → one f04 criterion naming a card outside its closure, 05 AC4 naming 07 as a later reader (as before); 11 AC5's `p6-f03-05` is upstream (through 09). Forward: the rule refuses less than before (no class), so nothing an earlier suite passed now fails; f03-01's fixtures hold no emoji or joiners (reviewer's note); 13 AC4's Tamil letter in a Hindi chapter still fails (no theme font for Hindi maps Tamil, `UNVERIFIED` until 11 AC1 runs). Exclusivity script: 108 open cards, 7 pairs, all among `p0f-53`…`-57`, none with a `p6-` card or this card; no missing dependency. `any-tool.sh` exit 0; `known-issues-rule.sh` passes. Card 11 87 lines, plan 194. Mediums 4-5 filed in known-issues-f04 §`.f2-never-shown-not-pictographic` round 1 with a fixed status.

`onerule.js` (node; the rule as the plan states it, `covers` stubbed):

```js
// The one rule (f2 round 1 fix), with `covers` standing in for the theme fonts' character maps.
// badChars(text, covers) -> [{index, codePoint}] ; index counts code points.
const DI = /\p{Default_Ignorable_Code_Point}/u;
function badChars(text, covers) {
  return [...text].flatMap((c, index) => DI.test(c) || covers(c.codePointAt(0)) ? [] :
    [{ index, codePoint: 'U+' + c.codePointAt(0).toString(16).toUpperCase().padStart(4, '0') }]);
}
// A stand-in font set: draws everything except emoji-range, U+20E3, controls (as the theme, which has no emoji font).
const themeLike = cp => !(cp >= 0x1F000 && cp <= 0x1FAFF) && cp !== 0x20E3 && cp >= 0x20;
const show = (name, t, covers = themeLike) => console.log(name.padEnd(30), JSON.stringify(badChars(t, covers)));
show('reviewer symbols', '© ® ™ ↔ ✔ ▶ ♥ ☎ ♈♉♊♋♌♍♎♏♐♑♒♓ ⭐ ⬛ ⬜ ➕ ➖ ➗ ❓ ❗ ⚡ ☕ ⌛ ⚠ ☑ ★');
show('rupee etc', '₹10,000 25% 3 × 4 37°C ±2');
show('heart/check/warn + FE0F', '\u2665\uFE0F \u2714\uFE0F \u26A0\uFE0F \u00A9\uFE0F \u2764\uFE0F \u27A1\uFE0F');
show('FE0E after symbol', '\u2648\uFE0E');
show('क्‍ at word end, before ष', 'क्\u200D क्\u200Dष क्\u200D,');
show('Malayalam chillu (legacy)', 'ന്\u200D ന്\u200D,');
show('Bengali ya-phala, ZWNJ', 'র\u200D্য क्\u200Cष');
show('U+200D in English', 'a\u200Db');
show('keycap 1', '1\uFE0F\u20E3');
show('U+1F600', '\u{1F600}');
show('ZWJ emoji sequence', '\u{1F469}\u200D\u{1F4BB}');
show('control U+0007', 'a\u0007b');
show('fail half: covers minus ♥', 'a \u2665 b', cp => themeLike(cp) && cp !== 0x2665);
for (const c of ['\u200D','\u200C','\uFE0E','\uFE0F','\u20E3','\u0007','\u00AD','\u2060'])
  console.log('DI', 'U+' + c.codePointAt(0).toString(16).toUpperCase().padStart(4, '0'), DI.test(c));
```

## Review

- Reviewer agent: `reviewer-plan`, Opus 5.5 at `high` (a plan is paper, as the parent; HANDOFF §Decisions 2026-12-28). Author: `planner`, Opus 5.5 at `high`.
- Round 1: FAIL, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`, who graded neither round of `p5-03-plan-f04-validator`)

````
VERDICT: FAIL

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | High | plans/feature-04-validator.md:58 (`badChars`, clause "a character with `Emoji_Presentation` not followed by U+FE0E"), :185 (Risk 4: the new class "matches none of them"); board/todo/p6-f04-11-characters-show.md:31 (Goal) | `Emoji_Presentation` is itself a class that holds text symbols, so the plan breaks its own rule at :58 ("no class that holds text symbols ... those pass or fail by the fonts alone"). It also brings back the round-2 defect for a different set of symbols. I checked with node 24 (Unicode 17) and the rule as written (`emoji2.js`): it refuses ♈–♓ U+2648–2653 (all 12 zodiac signs), ⭐ U+2B50, ⬛ ⬜, ➕ ➖ ➗, ❓ ❗, ⚡, ☕, ⌛. Text fonts on this Mac draw them (read-only cmap reader `cmap.py`): Menlo, Arial Unicode MS and STIXGeneral map ♈–♓; STIXGeneral maps ⭐ ⬛ ⬜; Apple Symbols maps ⚡ ☕ ⌛. The theme has no colour emoji font (ADR 0003 D3), so this clause only ever refuses characters that some theme font draws. Anything no font draws already fails the glyph test. The only way out the plan offers, a following U+FE0E, also fails: the `characters` row (:59) sends FE0E to the same cmap test, and Menlo, Arial Unicode, Kohinoor and STIX do not map FE0E (only Apple Symbols does). | A user orders a Hindi astrology book. MakePDFBook lists "spirituality and astrology" as one of its 12 book kinds (research/competitors.md C10.7). The writer writes ♈ ♉ … ♓ next to each rashi, and they are the subject of the chapter. The theme font draws them, but `characters` fails the part. f03-11 regenerates it with "♈ cannot be shown" as feedback. The book then either loses its subject, or fails 3 times per part, all 4 attempts fail, and the order is refunded with its AI spend lost. This is the parent finding's trademark scenario with zodiac signs in place of ™ ®. |
| 2 | High | plans/feature-04-validator.md:58 (clause "a character followed by U+FE0F"); board/todo/p6-f04-11-characters-show.md:31, :39 (AC1 "♥ followed by U+FE0F" fails) | Clause (b) refuses the base character, which shows. U+FE0F is a variation selector (category Mn). A text font with no variation mapping for it shows the base glyph. In HarfBuzz-style shaping the selector is default-ignorable and hidden; that Typst's rustybuzz does the same is UNVERIFIED. So the "emoji that never render as text" wording on :58 is false for these sequences. The index reported is the base character's: the author's own `emojicheck.js` gives ♥+FE0F → `[0]`. That character is ♥, which AC2 says passes on its own. FE0F itself also fails the cmap test, because none of the 9 fonts checked maps it, so it is named too, as an invisible character. The feedback names a symbol that is allowed plus a character the writer cannot see, so the writer has no way to act on it. Other cases: keycap "1️⃣" is reported as digit `1` at its index. ©+FE0F, ✔+FE0F and ⚠+FE0F are each reported as the base symbol. No writer prompt or p6 card tells the writer to avoid emoji (grep "emoji" in plans/ and every todo/p6-* finds only card 11). | A how-to or picture book where the writer (DeepSeek) formats checklists as "✔️ …" or "❤️". LLMs often add FE0F after ✔ ⚠ ❤ ➡; how often this writer does is UNVERIFIED. `characters` fails the part and names "✔" and an invisible character. On regeneration the writer either removes every ✔, so the checklist loses its marks (AC15's "every character shows" is broken for a character that showed), or writes "✔️" again. The part then fails 3 times, the attempt fails, and after 4 attempts the order is refunded. |
| 3 | High | plans/feature-04-validator.md:58 ("U+200D anywhere but between two letters or marks ... while a Devanagari conjunct keeps its joiner"); board/todo/p6-f04-11-characters-show.md:31 | The ZWJ clause refuses joiners at the end of a word, and fonts draw those. A virama is a mark (U+094D and U+0D4D are Mn, checked), so क्‍ष passes. But "क्‍" followed by a space is refused at index 2. That is the Unicode way to show an isolated Devanagari half-form. The legacy Malayalam chillu sequence "ന്‍" (NA, VIRAMA, ZWJ) is refused at the end of a word and before a comma or the end of text. Urdu letter+ZWJ before a space is refused too. Bengali ya-phala र‍্য and the Hindi eyelash ra pass. Kohinoor, Devanagari MT and both Malayalam MN fonts map U+200D. The plan row applies to every language, so `p5-08` inherits it for Malayalam and Urdu (Risk 2). The character reported is the invisible U+200D. | A Hindi children's alphabet or grammar book (Hindi is in card 11's scope) shows the half letters "क्‍ ख्‍ ग्‍ …" one by one. Every one fails `characters`, and the feedback names U+200D, which the writer cannot see. The same regenerate, fail and refund chain as finding 2 follows. Later, a Malayalam book whose writer uses ZWJ chillus fails nearly every paragraph. |
| 4 | Medium | plans/feature-04-validator.md:59 (`characters` row: every character goes to the cmap test); board/todo/p6-f04-11-characters-show.md:43 (AC5) | The plan does not say how code points a shaper never draws are judged: U+200C, U+200D, FE0E, FE0F and other default-ignorables. Read literally, U+200D in an English book fails (Menlo maps neither U+200C nor U+200D), and so does every FE0E. This undercuts the exemptions on :58. AC5 tests "a zero-width joiner in a conjunct" but does not state the expected result. | An implementer who follows :59 literally fails a Hindi conjunct with ZWJ whenever the theme's Devanagari font lacks a U+200D cmap entry. Today's fonts have one, so this is only partly realised now. |
| 5 | Medium | board/todo/p6-f04-11-characters-show.md:40 (AC2, "fails it when run on a fixture font set without that glyph"), :45-62 (Files to load) | The fail half of AC2 needs, for each of 13 symbols, a font that lacks that symbol but draws the rest of the test text, including Devanagari for the Hindi case. No font is named and no tool to make one is named; fontTools is not installed here. Nearly every font maps © ® ™, including Kohinoor and Helvetica. | The test asserts that `characters` failed, but the failure could come from another character the fixture font lacks, so it passes without proving anything. AC1 asks for named characters, so a test that checks the named character avoids this. |

Notes: Scoped diff 3983163 to plan:58, :185 and card 11 (Goal, AC1, AC2), plus spec AC15 and feature-12 AC23 ("an emoji" cannot show). walkcheck2.py re-extracted: p6-f04 1 hit (05 AC4 names 07, as stated). Forward: only f04-12 depends on 11; no fixtures hold emoji or joiners. Exclusivity: 108 open cards, 5 pairs, all p0f-53…57 (Pre-flight says 7; board moved); none with this card or any p6 card; no missing dep. known-issues-rule.sh and any-tool.sh exit 0. Card 11 5 ACs; plan 194, card 11 85 lines. Pass badChars, left to fonts: ⚠ alone, ☑, ★, Indic ZWNJ, Bengali and Tamil ZWJ between letters. Keycap 1️⃣ fails anyway (no text font maps U+20E3); only the digit gets named. Not verified: Typst shaping of VS16 and default-ignorables; how often DeepSeek emits FE0F or legacy chillus.
````

- Round 2: PASS, 2026-12-29 (a fresh `reviewer-plan`, Opus 5.5 at `high`, who graded neither round of `p5-03-plan-f04-validator` nor round 1 of this card)

````
VERDICT: PASS

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | plans/feature-04-validator.md:58 (rule (a)); board/todo/p6-f04-11-characters-show.md:31 (Goal, "the shaper hides it") | Rule (a) also passes the bidi controls without checking them. I ran node 24 (Unicode 17): U+202A-202E (LRE, RLE, PDF, LRO, RLO), U+2066-2069 (isolates), U+200E/U+200F and U+061C are all `Default_Ignorable_Code_Point`, so `badChars` never names them. The text before this fix refused every Cf character except ZWJ and ZWNJ, and that refusal is gone. A shaper does not hide these: they set the order UAX #9 lays text out in. It is `UNVERIFIED` that Typst 0.15.1 honours explicit overrides through `unicode-bidi`, because there is no Typst binary on this machine. No realistic source found: writer prose in English or Hindi does not emit RLO, and a user would only scramble their own title. So Medium. | A part or title holding U+202E prints the rest of its paragraph reversed, and `characters` passes it. |
| 2 | Medium | plans/feature-04-validator.md:59 ("A script the book's fonts do not draw fails (Tamil in a Hindi book)"), :166 (f12 m5 accounted as "11 AC1 … Devanagari in an English book"), :186 (Risk 4 rejects (b) because "a Devanagari title in a Tamil book would pass wherever a theme font draws Devanagari", and (e) does the same); board/todo/p6-f04-11-characters-show.md:39 (AC1); board/todo/p6-f04-13-validator-e2e.md:42 (AC4); fix card :71 ("the other-script letter rule kept") | Under the one rule, a letter from another script fails only when the fonts happen not to map it. Fonts come from one folder per theme (ADR 0003 D3). The prototype folder (`prototypes/render-engine/F-fonts.json`) holds Avenir Next, Charter, Kohinoor Devanagari and Noto Nastaliq Urdu, and tokens.md:151 requires the production pair to cover all nine languages. So Devanagari in an English book passes now (if `RenderInput` names the folder's fonts), and Tamil in a Hindi book passes once Phase 4 fonts land. AC1's hedge turns both cases into handoff-log lines. Risk 4 and the m5 row now say opposite things: one gives script-per-language to `p5-08`, the other says 11 AC1 covers it. The fix card's Files to load says the other-script rule was "kept", but the fix removed it. Not High: no spec AC requires generated letters that do show to fail (f04 AC15 asks only that every character shows; f12 AC22 covers English sentences and AC23 covers edits, both `p5-08`'s). | `p5-08` reads :166 and assumes the validator already refuses other-script letters in generated text, so it may never plan that. When fonts cover Tamil, 13 AC4's "Hindi chapter with a Tamil letter" is no longer regenerated and the e2e test fails until its fixture is changed. |
| 3 | Medium | board/todo/p6-f04-11-characters-show.md:43 (AC5); architecture/module-map.md:82 (`validator` may not call `render`) | AC5's real render can be done: `p6-f03-05` is upstream through 09, and `--format png` is a Typst CLI option. But `render` returns only a PDF and is not one of `validator`'s allowed calls. So 11's test has to spawn Typst itself, write Typst markup, and find the pinned binary. That is engine knowledge in `validator`'s tests (ADR 0003 D2: "No Typst string … crosses `render/index.ts`"), or a reach into `render`'s internals for the binary path. Also, a difference found "goes to the handoff log and plan Risk 4": the card can still close with rule (a) unproven. | If Typst draws a `.notdef` box for an unmapped U+FE0F, "♥️" prints as "♥□". 11 still closes with AC5 marked met and `characters` passing the box, which breaks f04 AC15. |
| 4 | Medium | plans/feature-04-validator.md:130 (f11 "skipped … no tag"); board/todo/p6-f04-11-characters-show.md:65 ("the six above") | known-issues-f11.md §p5-09-plan-f11-admin round 1 is tagged `languages`. It was added at db9ccc8 (2026-12-29 08:00), before both rounds of this card. It is neither loaded nor listed as skipped with a tag reason. The fix did not cause this. Its finding 4 (a state label `refunded-by-admin` in `languages`) has no bearing on `characters`. | No failure scenario identified for card 11. A later checker cannot tell a deliberate skip from a missed list. |
| 5 | Low | plans/feature-04-validator.md:58; card 11:31 | "The shaper hides it" is not true of every default-ignorable code point. HarfBuzz deliberately leaves the Hangul fillers U+115F, U+1160, U+3164 and U+FFA0 visible, and rustybuzz copies HarfBuzz. U+00AD shows as a hyphen at a line break, which is correct. The private-use refusal is also gone, so a theme font that maps private-use code points (Apple fonts map U+F8FF) passes a stray one and draws an unrelated glyph. | Unmapped U+3164 prints as a box and passes. There is no realistic source in English or Hindi text. |

Notes: Round 1 Highs 1-3 fixed in the files: plan:58/:59 and card 11 have no class left; re-run onerule.js gives [] for ♈-♓ ⭐ ➕ ☕ ⌛, ♥ ✔ ⚠ © ❤ ➡ + FE0F, क्‍ at word end and before a comma, and the chillus. The fix went beyond the Highs (removed Cf, private-use, unassigned and other-script rules on the coordinator's direction; AC1 rewritten); findings 1, 2, 5 grade that. badChars → (text, covers) breaks no card (no open card or plan calls it; only module-map:34 says (text, lang), routed by Risk 8). walkcheck2 on p6-f04: 1 hit (05 AC4 names 07); 11 AC5's f03-05 is upstream. Exclusivity: 108 open cards, 7 pairs (p0f, or p0f-55.m1 with p5-06/p5-08); none with this card or any p6; no missing dep. known-issues-rule.sh and any-tool.sh exit 0. Card 11 5 ACs, 87 lines; plan 195. Not verified: Typst handling of FE0F, ZWJ, bidi controls, Hangul fillers (no binary); font folder of p6-f03-04/-05.
````

Closure: Passed. Findings 1-5 to `specs/features/known-issues-f04.md`.

## Handoff log

- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: created by split.sh from p5-03-plan-f04-validator round 2 (depth 1).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: filled in; reproduction run (node: © ® ™ ↔ ✔ ▶ ♥ ☎ `Extended_Pictographic` true, `Emoji_Presentation` false; U+1F600 both true). Claimable once `.f1-suite-walk-upstream-only` is in done/ (`depends_on`; both edit card 11 and the plan). Not claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: claimed and fixed: the emoji class is `Emoji_Presentation` (unless U+FE0E), U+FE0F and ZWJ sequences; © ® ™ ↔ ✔ ▶ ♥ ☎ tested in English and Hindi on card 11. Next: a fresh `reviewer-plan`, round 1.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 1). f2 fixed; next: fresh reviewer-plan, round 1
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to in-progress/. round 1 FAIL: fix Highs 1-3
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 1 FAIL fixed (Highs 1-3, Mediums 4-5): one rule for every code point; this card's AC1-AC3 rewritten to that design on the coordinator's word; Mediums 4-5 filed as fixed. Next: a fresh `reviewer-plan`, round 2.
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to review/ (round 2). round 1 Highs 1-3 and Mediums 4-5 fixed; next: fresh reviewer-plan, round 2
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: round 2 PASS recorded; findings 1-5 filed in known-issues-f04 §p5-03-plan-f04-validator.f2-never-shown-not-pictographic round 2, added to `p6-f04-13`'s Files to load (`p6-f04-11` loads the list whole). Medium 2 goes to `p5-08` (coordinator).
- 2026-12-29 s-Prashants-MacBook-Pro-94498ec3: released to done/. Passed: round 2 VERDICT: PASS
