---
id: p6-f02-01-order-form.m5-reads-key-strictly
title: "An unreached reason's test reads a key only by the key itself, a read of draws is bounded, and the tests are lean"
phase: 6
agent: implementer
reviewer: reviewer-code
status: in-progress
modules: [ebook-app/test/helpers/conditionals.ts, ebook-app/test/conditionals.test.ts, ebook-app/src/modules/orders/conditionals.known.ts]
depends_on: [p6-f02-01-order-form.m3-unreached-proof]
milestone: side
repo: ebook-app
claimed_by: s-Prashants-MacBook-Pro-999d211c
claimed_at: 2026-12-31T04:26:49+0530
branch: card/p6-f02-01-order-form.m5-reads-key-strictly
created: 2026-12-31
---

# p6-f02-01-order-form.m5-reads-key-strictly — A test reads a key only by writing it, and `draws` stays cheap

## INDEX
1. [Goal](#goal)
2. [Acceptance criteria](#acceptance-criteria)
3. [Files to load](#files-to-load)
4. [Out of scope](#out-of-scope)
5. [Pre-flight](#pre-flight)
6. [Review](#review)
7. [Handoff log](#handoff-log)

## Goal

Gathered from `p6-f02-01-order-form.m3-unreached-proof` (PASS, round 1, 2026-12-31): its five findings, copied word for word below.

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Medium | test/helpers/conditionals.ts:395-407 (`readsKey`, the by-words branch) | `readsKey` matches a key's words as plain text anywhere in the cited file. For a key whose words are short or common, any test file that happens to contain them "reads" the key. For those keys, finding 1's hole comes back: a sentence naming any existing test is enough, and nothing has to be written. | I ran the m2 probe with a short-word key: `{quoteError && <Notice title={t('form.back', lang)}>…}` in order-form.tsx, listed as `reaches: ['form.back'], unreached: '…; test/billing.test.ts reads its words'`. `conditionals.test.ts` passed 15/15 and `listProblems` returned []. billing.test.ts never reads `form.back`: "Back" only matches inside `retryBackoff` (:186). Across the catalogue, test files that "read" a key without ever writing it: `order.count` ("{done} of {total}", so just "of") 53 of 58, `order.mark.done` 13, `step.topic`/`order.topic` 10, `rail.label` 7, `form.back` 4. |
| 2 | Low | test/helpers/conditionals.ts:389, 396; test/conditionals.test.ts:195 | "By key" is also a plain text match anywhere in the file. A comment counts, so does a fixture, a longer key that contains it, or a test file the suite never runs. This meets AC1's own wording ("by key, or by its words"). Every case needs the key written into a test file, which shows in that card's diff, so it does not reopen finding 1, where one sentence on the list was enough. | (a) test/x.test.ts holding only `// form.error.tier.notForSale`: 15/15, so the author is right. (b) Mutant M7b, which deletes the three lines of :212-219 that read notForSale: still 15/15. The entry's only proof is then the fixture `const key = 'form.error.tier.notForSale'` at :195, which reads nothing. (c) `form.error.tier` counts as read by any test that writes `form.error.tier.notForSale`. (d) `test/sub/x.test.ts` with `assert.fail('form.error.tier.notForSale')`: 15/15, though `npm test` never runs test/ subfolders. |
| 3 | Low | test/helpers/conditionals.ts:259 (`backToReading ||= outer`) | No test covers this line of the `draws` fix. AC3's M5 removed the whole fix at once, and in the AC2 fixture B makes no plain call after calling back into A. | Mutant M10 (this line removed): 15/15. Yet for `A(){ B(); render(<i>x</i>) }`, `B(){ A(); D() }`, `D(){ return 1 }`, with `{a && A()}` before `{b && B()}`, `{b && B()}` is not found. That is finding 2's wrong answer again. Head finds both. |
| 4 | Low | test/helpers/conditionals.ts:258 | Once anything inside a read calls back into a function still being read, a `false` is kept only by the outermost read. A non-drawing recursive helper reached through several paths of helpers is therefore re-read once per path, so the cost grows exponentially. | Test: 18 layers of two helpers, each calling both helpers of the next layer, ending in `R(n) = n > 0 ? R(n-1) : 0`. `findConditionals`: 41 s at head vs 3.2 s at base. With 20 layers it ran over 140 s before I stopped it (4.1 s at base). On the real app, `draws` runs 138 times at both head and base, so nothing changes today. |
| 5 | Low | test/conditionals.test.ts:206-210 | The new test scans the whole app a second time (`findConditionals()`) to check a subset of what AC15 (d) at :11 already checks. | Every run of the file, CI included, pays for that second scan: 4-6 s of a roughly 20 s file. |

## Acceptance criteria

- [ ] AC1 — Finding 1 (Medium): `readsKey` counts a key as read only by the literal key: the whole key as a quoted token (`'form.back'`,
  `"form.back"` or a backtick one), never its words. Why this one and not "a whole phrase of at least N significant words": any N is a
  guess that a short or common key (`order.count`, `form.back`, `order.mark.done`) either passes by accident or fails for no reason, and
  a test that checks a page's words writes the key it checks (`t('<key>', lang)`, `problemText`), as the m3 test does. The reviewer's
  probe (`form.back` with `test/billing.test.ts`) fails `test/conditionals.test.ts`; the two orders entries still pass. The words branch
  of `readsKey` and its Hindi/English test go.
- [ ] AC2 — Finding 2 (Low): a key inside a comment, one that is only a prefix of a longer key written in the file, and one in a file
  under a subfolder of `test/` (which `npm test` does not run) do not count. A test file named in a reason sits directly in `test/`.
- [ ] AC3 — Finding 3 (Low): a test kills mutant M10 (`backToReading ||= outer` removed): `A(){ B(); render(<i>x</i>) }`,
  `B(){ A(); D() }`, `D(){ return 1 }`, with `{a && A()}` before `{b && B()}`, finds `{b && B()}`.
- [ ] AC4 — Finding 4 (Low): the cost of `draws` is bounded where a non-drawing recursive helper is reached through many paths (for
  example by memoising per outermost read): the reviewer's 18 layers of two helpers read in about the time of the base (3.2 s, not
  41 s), and 20 layers do not run away. A test with a time bound, or a count of the calls of `draws`, shows it.
- [ ] AC5 — Finding 5 (Low): the m3 test "the unreached entries of the app each name a test that reads their words" no longer scans the
  whole app a second time: it reads the one scan AC15 (d) already makes, or is folded into it.
- [ ] AC6 — Test first, with mutants: each check is reverted alone in a scratch copy and the test that covers it fails; the runs are
  recorded on the card.

## Files to load

| Path | Why |
|---|---|
| `factory/agents/implementer.md` | role |
| `board/done/p6-f02-01-order-form.m3-unreached-proof.md` §Review round 1, §Pre-flight | the findings and the mutants |
| `ebook-app/test/helpers/conditionals.ts` | `readsKey`, `draws` |
| `ebook-app/test/conditionals.test.ts` | the fixtures |
| `ebook-app/src/modules/orders/conditionals.known.ts` | the two `unreached` entries |

## Out of scope

- A complete state explorer; the drive (`explore.ts`) is unchanged.

## Pre-flight

- [ ] Checked against `factory/agents/reviewer-code.md`'s checklist on <date>, <n> items fixed.

## Review

- Reviewer agent: `reviewer-code`
- Round 1: pending

## Handoff log

- 2026-12-31 s-Prashants-MacBook-Pro-999d211c (implementer of `p6-f02-01-order-form.m3-unreached-proof`, at the coordinator's request): seeded at that card's closure from its round 1 findings 1 to 5. Not claimed.
- 2026-12-31 s-Prashants-MacBook-Pro-999d211c: claimed.
