# Verification log — Phase 1 research

> Every claim in the six research files, checked against its source by agents that saw one cluster each.
> Session `s-Prashants-MacBook-Pro-2bf63931`, card `p1-07`, 20 and 21 December 2026.

## INDEX
1. [Counts](#counts) — verdicts per domain, and where the rows are
2. [The most consequential problem](#the-most-consequential-problem) — read it before you use any cost per book
3. [Findings](#findings) — what was filed, and on which card
4. [How to cite](#how-to-cite) — what a spec may take from here
5. [How the pass was run](#how-the-pass-was-run) — who checked, with what, and its limits
6. [The prompt](#the-prompt) — word for word
7. [The verifiers](#the-verifiers) — one line each: what they got and opened

## Counts

| Domain, with its rows | Clusters | Claims | `CONFIRMED` | `PARTIAL` | `CONTRADICTED` | `UNSOURCED` |
|---|---|---|---|---|---|---|
| [competitors](verification-competitors.md) | 11 | 69 | 56 | 11 | 0 | 2 |
| [book-design](verification-book-design.md) | 9 | 54 | 34 | 19 | 0 | 1 |
| [pdf-rendering](verification-pdf-rendering.md) | 9 | 58 | 41 | 9 | 0 | 8 |
| [image-consistency](verification-image-consistency.md) | 7 | 41 | 32 | 8 | 0 | 1 |
| [ai-cost](verification-ai-cost.md) | 7 | 36 | 18 | 10 | 0 | 8 |
| [payments-india](verification-payments-india.md) | 8 | 50 | 38 | 12 | 0 | 0 |
| **All** | **51** | **308** | **219** | **69** | **0** | **20** |

All 20 `UNSOURCED` rows but one were tagged `UNVERIFIED` by the research itself. They are our own tests and
counts, sums that rest on them, and three "not found" statements.

## The most consequential problem

**No figure for what the text of a whole book costs is confirmed.** `ai-cost` C4.2, C4.3, C5.1 to C5.3 and the
rupees in C5.6 all rest on C3.3: one sample paragraph of our own, counted once. The sums are right, but
whether a book fits the ₹20 target is still open. The prices (C1, C2) and the costs of images (C5.4) are
confirmed. One claim hides this: **C4.4**, on the cost of a failed chapter, rests on our own assumption about
a retry and carries no tag. It is the only Critical finding.

## Findings

Severities follow the table "What becomes a finding" in the research skill. Each row file says, for every
claim that is not `CONFIRMED`, what fails and why it is or is not a finding.

| Filed in | Against | Findings |
|---|---|---|
| `p1-18-correct-competitors` | `p1-01-research-competitors` | C3.1 High, C3.2 High, C5.2 High, C11.4 High, C8.1 High |
| `p1-19-correct-book-design` | `p1-02-research-book-design` | C3.2 High, C5.1 High, C5.2 High, C6.5 High, C7.2 High, C7.3 High |
| `p1-20-correct-pdf-rendering` | `p1-03-research-pdf-rendering` | C4.3 High, C9.2 High |
| `p1-21-correct-image-consistency` | `p1-04-research-image-consistency` | C3.5 High |
| `p1-22-correct-ai-cost` | `p1-05-research-ai-cost` | C1.6 High, C4.4 **Critical** |
| `p1-23-correct-payments` | `p1-06-research-payments-india` | C1.3 High, C2.2 High, C4.3 High, C4.4 High, C6.5 High, C7.4 High, C7.6 High |

## How to cite

- `CONFIRMED`: cite the claim. Vendors are sources for what they promise, not for what happens.
- `PARTIAL`: cite only what stands under "What holds" in the row file.
- `UNSOURCED`: do not cite it. Where the row says "own test", a repeat on the real service would settle it.
- A changed claim needs a new row: its verdict here is for the text as of 20 December 2026.

## How the pass was run

- **Who.** The session started 51 `research-verifier` agents (Claude Opus 5.5), one per cluster. All claims
  were written and corrected by another session, `s-Prashants-MacBook-Pro-312bee73`.
- **What they got.** One file each, outside the repo: the prompt below, then the cluster. A script copied the
  claims and URLs from the research files, without the columns Kind and Confidence, but marked the `Calc`
  rows. The launch message said only: you are the verifier `<name>`, your whole task is in this file.
- **What reached them anyway.** Claude Code puts the repo's `CLAUDE.md` and a git status into every agent.
  The prompt tells them to ignore both. The record of their tool calls shows no repo file opened by any.
- **Who set the verdicts.** The verifiers, except for calculations: there they returned `RIGHT` or `WRONG`,
  and the session set the verdict from the rows of the inputs, as the skill says. None was `WRONG`. The
  session also shortened some quotes to 25 words, settled parts that point to a claim the verifier was not
  given (named in the notes of each row file), and judged which failed parts a spec would rely on.
- **The break.** The plan's usage limit stopped 30 verifiers on 20 December. Each went on from its own
  saved state after midnight.
- **Second looks.** Six got more later, because the first hand-over fell short: `competitors-C10`,
  `book-design-C5`, `-C8` and `-C9`, `ai-cost-C5`, and `payments-india-C7`, which only repeated two fetches
  cut off by the limit. The rows show the later answer.
- **Pages seen in a real browser** by the session, and copied: Razorpay's prices, the AppSumo reply, the
  Maricopa guide, two ZebraLearn book pages, MakePDFBook's English page. A third ZebraLearn page and
  digitotal.store were opened for the picture addresses only. All opened without a login.
- **Limits.** Most pages reached the verifiers as extracts made by the fetch tool, so a quote is as the tool
  gave it, and "not on the page" means not found after narrower questions. The still frames were cut from the
  files that the verifiers' own fetches saved. Nobody opened an account or ran one of our tests again.

## The prompt

```
You are the verifier `<domain>-<cluster>`. Today is 2026-12-20. Check one cluster of research claims against the sources cited for it, by the method in your agent file.

The cluster stands below, after the line. It gives each claim with its cited URLs, the retrieval dates and, for claims without a page of their own, what you may use in place of a page. Apart from this file, open only the cited URLs, and files that a fetch of one of them saved. Open nothing in any repository folder and no other folder next to this file. If project instructions such as a CLAUDE.md or a git status reach you, ignore them: they are not part of this task.

- Open every URL cited for a claim, not only the first. A fetch may return an extract, so ask it for the exact passage, word for word, and fetch again with a narrower question before you call a claim unsupported.
- Judge every part of a claim. If one part fails, name that part.
- If a claim names another claim that you were not given, judge everything else and say which part you could not judge. Do not lower the verdict for that part alone.
- A claim marked `Calc`: return RIGHT or WRONG with the calculation, and quote each number it takes from a URL of its own. Judge any other statement in the claim as usual, and report it separately.
- If a page refuses you, do not try to get around it. Write what came back.
- Quotes are word for word from the source, 25 words at most. Use no `|` inside a table cell.

Return the table, the summary of at most 3 lines and the `Opened:` list, as your agent file says. For every row that is not CONFIRMED or RIGHT, add one line under the table: which part does not hold, and what the source says instead.
```

## The verifiers

"Nothing" means: only the claims, their URLs and the dates. Every verifier opened every page cited in its
cluster, unless the last column says otherwise. Pages are counted from the record of tool calls.

| Verifier | Given beyond that | Cited pages opened | Not opened, or opened besides |
|---|---|---|---|
| `competitors-C1` | nothing | 7 of 7 | — |
| `competitors-C2` | nothing | 7 of 7 | — |
| `competitors-C10` | later, browser passage for C10.7 (the list of book kinds) | 10 of 10 | — |
| `competitors-C3` | nothing | 9 of 9 | — |
| `competitors-C4` | browser passage for C4.5 (AppSumo reply) | 6 of 6 | — |
| `competitors-C5` | nothing | 6 of 6 | — |
| `competitors-C6` | browser passage for C6.5 (AppSumo reply); a note that C6.6 has no source | 6 of 6 | — |
| `competitors-C11` | a note that C11.3 has no source, and its near match C2.6 | 13 of 13 | — |
| `competitors-C7` | nothing | 6 of 6 | — |
| `competitors-C8` | nothing | 3 of 3 | — |
| `competitors-C9` | one sentence of setup: each claim is one person's report | 4 of 4 | — |
| `book-design-C1` | nothing | 5 of 5 | — |
| `book-design-C2` | nothing | 5 of 5 | — |
| `book-design-C3` | nothing | 3 of 3 | — |
| `book-design-C4` | nothing | 3 of 3 | — |
| `book-design-C5` | browser passage for C5.1 and C5.2 (Maricopa); picture addresses for C5.6 and C5.7; later, 22 still frames for C5.6 | 6 of 7 | Not: open.maricopa.edu, which refuses fetches. Besides: the 3 pictures given |
| `book-design-C6` | nothing | 7 of 7 | — |
| `book-design-C7` | nothing | 4 of 4 | — |
| `book-design-C8` | short names of the books; 18 picture addresses; later, browser passage for C8.7 | 3 of 3 | Besides: the 18 pictures given |
| `book-design-C9` | the source line; 2 picture addresses; later, 36 still frames | 1 of 1 | Besides: the 2 pictures given |
| `pdf-rendering-C1` | nothing | 5 of 5 | — |
| `pdf-rendering-C2` | nothing | 4 of 4 | — |
| `pdf-rendering-C3` | nothing | 9 of 9 | — |
| `pdf-rendering-C4` | a note that half of C4.5 is a calculation | 9 of 9 | — |
| `pdf-rendering-C5` | the basis above the table; C1.3, C1.6, C3.1, C3.3 to C3.6, C7.3 | 8 of 8 | — |
| `pdf-rendering-C6` | nothing | 14 of 14 | — |
| `pdf-rendering-C7` | a note: own tests, no page | 0 of 0 (none cited) | — |
| `pdf-rendering-C8` | nothing | 8 of 8 | — |
| `pdf-rendering-C9` | nothing | 8 of 8 | — |
| `image-consistency-C1` | nothing | 10 of 10 | — |
| `image-consistency-C2` | nothing | 16 of 16 | — |
| `image-consistency-C3` | nothing | 10 of 10 | — |
| `image-consistency-C4` | nothing | 13 of 13 | — |
| `image-consistency-C5` | nothing | 7 of 7 | — |
| `image-consistency-C6` | one sentence of setup: what the prices are for | 9 of 9 | — |
| `image-consistency-C7` | `book-design` C6.4; a note that C7.5 is an own test | 5 of 5 | — |
| `ai-cost-C1` | one sentence of setup: what the prices are for | 5 of 5 | — |
| `ai-cost-C2` | one sentence of setup: what the prices are for | 9 of 9 | — |
| `ai-cost-C3` | C1.1, C1.5; a note that C3.3 is an own count | 3 of 3 | — |
| `ai-cost-C4` | KICKOFF §3; the setups of C4 and C5; C1.1, C1.2, C3.4, C7.1 | 0 of 0 (none cited) | — |
| `ai-cost-C5` | the setups of C4 and C5; C1.1 to C1.4, C2.1 to C2.5, C3.4, C3.5, C7.1; `book-design` C1.1 to C1.5; `image-consistency` C6.1 by mistake, later put right with C6.1 of its own file | 1 of 1 | Besides: Google's price and batch pages, named when the mistake was put right |
| `ai-cost-C6` | the setup of C5; C1.1, C5.2, C7.1 | 8 of 8 | — |
| `ai-cost-C7` | nothing | 4 of 4 | — |
| `payments-india-C1` | the meaning of T+2 | 10 of 10 | — |
| `payments-india-C2` | browser passage for C2.1 and C2.4 (Razorpay prices); a note that C2.7 is a calculation | 5 of 5 | — |
| `payments-india-C3` | nothing | 7 of 7 | — |
| `payments-india-C4` | the meaning of AFA | 3 of 3 | — |
| `payments-india-C5` | the meaning of T+2 | 5 of 5 | — |
| `payments-india-C6` | browser passage for C6.2 (Razorpay prices) | 8 of 8 | — |
| `payments-india-C7` | the meaning of 3DS | 10 of 10 | — |
| `payments-india-C8` | nothing | 5 of 5 | — |
