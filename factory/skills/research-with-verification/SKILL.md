---
name: research-with-verification
description: Produce cited research for one domain, then have independent agents verify the claim clusters. Use whenever a card asks for research, competitor analysis, feasibility, or cost investigation that later phases will build on. Enforces source-or-UNVERIFIED and a second-pass verification log.
---

# Skill: Research With Verification

## INDEX
1. [When to use](#when-to-use)
2. [Pass 1 — gather](#pass-1--gather) — the researcher's loop
3. [Claim clusters](#claim-clusters) — the unit of verification
4. [Pass 2 — verify](#pass-2--verify) — independent agents
5. [Output files](#output-files)
6. [The verification log](#the-verification-log) — its files and what each holds
7. [Hard rules](#hard-rules)

## When to use

Any card whose output is knowledge rather than code: competitors, technical
feasibility, cost, legal constraints, design conventions. Also use it before any
ADR whose decision rests on external facts.

## Pass 1 — gather

1. Read the card's scope. Write down the **questions** the research must answer,
   as a list, before searching. Research without questions becomes a blog post.
2. For each question, search. Prefer primary sources: vendor docs, pricing pages,
   official changelogs, the product itself. Treat blog posts and forum answers as
   leads to a primary source, not as sources.
3. For each claim, record **claim + source URL + retrieval date**. If no source
   exists, you may keep the claim only tagged `UNVERIFIED` with a one-line note
   on how it could be verified later.
4. Where the question is "does X work", a **measurement beats a citation**. Note
   what a prototype would need to prove, and raise it as a Phase-4 prototype card.
5. Write the domain file, index-first, ≤300 lines. Split by question if longer.

## Claim clusters

Group claims into **clusters of 3–7 related claims**, each with a cluster id
(`C1`, `C2`, …). A cluster is the unit a verifier checks in one pass. Cluster by
*question answered*, not by source, so a single bad source cannot silently
poison a whole cluster's verdict.

Each claim gets a stable id: `C2.3` = cluster 2, claim 3.

## Pass 2 — verify

Verification is done by **fresh, independent agents** (`research-verifier`), one
per cluster: a fresh session or agent of any tool, as
[review-loop §Reviewer constraints](../../standards/review-loop.md#reviewer-constraints)
defines independent. Each sees:

- the cluster's claims, their cited URLs and the date each was retrieved,
- for a claim without a page of its own, what the table below allows,
- nothing else from the researcher — no notes, no reasoning, no other clusters.

Each verifier independently re-checks every claim against its source and returns
one of:

| Verdict | Means |
|---|---|
| `CONFIRMED` | Source says this, as stated |
| `PARTIAL` | Source supports a weaker version; the weaker version is quoted |
| `CONTRADICTED` | Source says something else; quote it |
| `UNSOURCED` | Link dead, paywalled, or does not mention the claim |

**What becomes a finding**, filed against the domain card:

| Verdict | Claim not tagged | Claim tagged `UNVERIFIED` |
|---|---|---|
| `CONTRADICTED` | Critical if a spec would rely on it, else High | Medium, so that the wrong figure gets corrected |
| `UNSOURCED` | Critical if a spec would rely on it, else High | none: the claim says itself that it has no support |
| `PARTIAL` | High if a spec would rely on the part that does not hold and the claim does not say so itself, else none | none |

The tag covers the whole claim if it opens it, and only its own sentence if it stands further
in. It also counts if the text above the table names the claim, or the input it rests on. After
the pass the log decides what a spec may cite, not the tag: `CONFIRMED`, or `PARTIAL` in the
form that holds.

### Claims without a page

| The claim | The verifier also gets | Verdict | In place of the quote |
|---|---|---|---|
| rests on a decision in `KICKOFF.md`, also if it is marked `Calc` | the text of that section | as for a page | a quote from it |
| is any other claim marked `Calc`, with or without a URL | the claims and the setup it is worked out from, the formula if the file gives one, and the claim's own URL if it has one | the verifier returns `RIGHT` or `WRONG`; the session sets the verdict, see below | the calculation, and what it rests on |
| is a test or count of our own | nothing | `UNSOURCED`: only a repeat can confirm it | "own test" |
| has no source, or says that nothing was found | the near matches the claim names | `UNSOURCED`, unless a near match contradicts it | "no source" |
| cites a page that refuses fetches or shows more in a browser | the passage, copied by the session from the page opened in a real browser | as usual | a quote from the passage |
| describes a picture | the direct URL of the picture, so that the verifier sees it, never a description | as usual | what the picture shows, ≤25 words |

**A calculation is never safer than what it rests on.** `WRONG` becomes `CONTRADICTED`. If it is
`RIGHT`, judge its **results**, that is what comes out of the sum. What only goes in, such as a
unit price, is no result, even if it is true. Each result counts as the weakest number it rests on:

| The number comes from | It counts as |
|---|---|
| another claim | the verdict of that claim, also if it is in another file; if its row is `PARTIAL` and the part used here holds, no weakness |
| the claim's own URL, such as a price or a tax rate | what the verifier found there: `CONFIRMED` with a quote, `PARTIAL` if it has changed, `UNSOURCED` if it is not there |
| an example that the claim or its setup states, such as "ten chapters" | no weakness; an example needs no support |
| a unit or a standard that anybody can look up, such as the size of A5 | no weakness; if it is wrong, the sum is `WRONG` |
| a measurement, estimate or inference of ours | `UNSOURCED`, never an example. If it only repeats a number from a claim it names, it counts as that claim |

- A number that cancels out, so that the result is the same whatever it is, does not count.
- A statement in words that is neither a result nor an input, such as "no fixed fee", is looked
  up like any other claim, on the pages cited here or by the claims named. It counts as one more
  result.
- All results count the same: that is the verdict. With no weak number at all it is `CONFIRMED`.
- Some results hold and others do not: `PARTIAL`.
- Marked with a second kind, such as `Vendor / Calc`: what the claim takes from the page counts
  as one more result.

The row names the weak number and, for `PARTIAL`, which results hold: "right, but rests on
C3.3", "all but the batch price". So whoever reads only the log, such as a spec session, never
takes an estimate of ours for a confirmed number.

If a page or picture cannot be handed over, the session that runs the pass judges the claim
itself, if it did not write it, and the log names it as the verifier. If it cannot open it
either: `UNSOURCED`, with what came back.

Never get around a login, a CAPTCHA or a block to read a page.

## Output files

```
research/
├── INDEX.md              # priority-sorted index of domain files + cluster map
├── <domain>.md           # claims with ids, sources, retrieval dates
├── verification-log.md        # how the pass was run, the counts, links to the rows
└── verification-<domain>.md   # one row per claim id: verdict, verifier, date, quote
```

## The verification log

Several files, because one row per claim passes the 300-line limit. Verifiers only return
text; the session that runs the pass writes the files, and adds each to `research/INDEX.md`.

**`verification-log.md`** says how the pass was run, because nobody can see it afterwards:

- the session that ran the pass, by the id it claimed the card with, and the date;
- the prompt the verifiers got, word for word, with a placeholder for the cluster;
- one line per verifier: its name, the domain and cluster, what it was given beyond the claims,
  URLs and dates (normally "nothing"), the cited pages it did **not** open, and every other page
  it did open.
  A verifier that opened a file of this repo is replaced by a fresh one;
- the counts per verdict and domain, and a link to each file with rows.

**`verification-<domain>.md`** has one row per claim of that domain file:

| Claim | Verdict | Verifier | Date | Evidence quote (≤25 words) |
|---|---|---|---|---|
| C2.3 | PARTIAL | ai-cost-C2 | 2026-12-20 | "...limit applies per invocation, not per request" |

## Hard rules

- **No claim without a source URL or an `UNVERIFIED` tag.** Not "generally",
  not "it is known that".
- **Retrieval date on every source.** Pricing and limits rot.
- **The researcher never verifies its own claims.** Different session, different agent.
- **Specs may cite only `CONFIRMED` or `PARTIAL` claims** (PARTIAL in its weakened form).
- Vendor marketing pages are sources for *what the vendor promises*, never for
  *what is true in practice*. Say which you are citing.
