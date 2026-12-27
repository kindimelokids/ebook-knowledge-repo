# Benchmark verdict: DeepSeek Flash vs Claude Opus 5.5 on card p4-03-page-fit

## INDEX
1. [Verdict](#verdict)
2. [Measurements](#measurements)
3. [Blind review](#blind-review)
4. [Method](#method)
5. [Limits](#limits)

## Verdict

On this card, **DeepSeek Flash (V4.1-Flash-1214) did not match Claude Opus 5.5.** It was about 60 times
cheaper and nearly 3 times faster, but its submission **FAILED** a blind round-1 review with 2 High findings.
Claude's submission **PASSED** the same review with no Critical or High findings.

The worse failure is A-1: DeepSeek's fit loop never varied text length, so its headline answer, "at most
2 renders", rests on layouts whose page count is fixed arithmetic. A later card that trusted it would size
the real write-render loop on a false premise. Cheap runs need an Opus review to catch that, and here
they would have needed rework too.

Suggested use: DeepSeek Flash for mechanical, well-specified cards (wording fixes, re-runs of an
existing script) with an Opus reviewer. Not for prototype or design cards whose answer later cards rely
on, until more cards are benchmarked. One card is not enough to generalise.

## Measurements

| Measure | DeepSeek Flash | Claude Opus 5.5 |
|---|---|---|
| Elapsed | 15 min (13:50-14:05 UTC, 2026-12-27) | 40 min (20:56-21:36 UTC, 2026-12-23) |
| Model calls | 82 (132 turns) | 133 |
| Input not cached / cache write / cache read / output | 242,162 / 0 / 19,990,016 / 134,828 | 266 / 344,941 / 27,939,496 / 168,790 |
| Cost | about $0.18 billed (off-peak, DeepSeek list prices) | $10.69 at API list prices (Pro plan: no per-call bill) |
| Interruptions / owner interventions | 0 / 0 | 0 / 0 |
| Leak check | clean: Flash only, no reads outside the replay folder, no web or gh | n/a |
| Round-1 review | FAIL, 0 Critical / 2 High / 2 Medium / 1 Low | PASS, 0 / 0 / 1 / 1 |
| Fix time for Critical/High | about 25 min to restate; 2-3 h to re-measure Q2 | 0 |

The DeepSeek cost is the run's token counts times DeepSeek's off-peak prices ($0.15 per million on a
cache miss, $0.003 on a hit, $0.60 output). Claude Code's own summary showed $14.58, which is the same
tokens at Claude prices, not DeepSeek's bill. Check against the DeepSeek wallet balance.

## Blind review

One fresh Claude Opus 5.5 `reviewer-architecture`, given the same brief for both submissions, labelled
A (DeepSeek) and B (Claude), with model and session names removed. It took 6.4 min and made 29 tool calls,
including spot re-runs that reproduced both submissions' counts.

| | A (DeepSeek) | B (Claude) |
|---|---|---|
| AC1 words per page and extras | partly: extras typed in from the style spec, not counted in the PDF | met |
| AC2 fit loop | partly: no writer-length variable (High A-1) | met: 45 books, ±15% writer noise, no misses |
| AC3 long case pages | met | met, deeper: PDF overprint, two readings of D3, whole-book effect |
| AC4 measured here | partly: says arm64; machine is x86_64 (High A-2, confirmed) | met |

Further findings on A: code committed in the knowledge repo as well as the app (Medium; against
AGENTS.md), extras claimed as "measured" (Medium), a malformed app path (Low). On B: stop rule not
committed before results, disclosed (Medium); one stale log line (Low).

## Method

- The replay started from the commits before Claude's claim: knowledge repo `cb91237` and app
  `7947fba`, copied without history. Its remotes were local bare repos. The Chrome, macOS, Python and
  font setup matched the Claude run (same Mac, checked 2026-12-27).
- Every model name was mapped to `deepseek-flash` (DeepSeek's Claude Code settings). A test run
  confirmed Flash for the main session and a subagent before the replay. The replay ran with
  commands allowed without asking, and with web tools and gh switched off.
- Branches: DeepSeek's output is `bench/deepseek-p4-03` in both repos (knowledge repo `97d256e`,
  app `6223a2b`). Claude's is the original commits `ef8fae3` and `a3b1783`. `master` is untouched.

## Limits

- One card, one run per model, one reviewer. Run-to-run variation is not measured.
- Claude ran as an architect subagent briefed by the main session. DeepSeek ran the card from a short
  prompt in its main session with no subagent. The context the two received differs.
- The blind copies have no git history, so neither pre-registration order was checked.
- Effort was left at the default for both. DeepSeek ignores thinking budgets.
