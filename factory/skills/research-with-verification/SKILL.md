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
per cluster, that see:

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

Any `CONTRADICTED` is a **Critical** finding. Any `UNSOURCED` claim that a spec
would rely on is **Critical**; otherwise High. A claim that is already tagged `UNVERIFIED`
says itself that it has no support, so `UNSOURCED` is no finding there. No spec may cite it.

### Claims without a page

| The claim | The verifier also gets | Verdict |
|---|---|---|
| is calculated from other claims | the text of those claims, and the formula if the file gives one | by redoing the calculation. It says nothing about the inputs: those have their own rows, and the result is no safer than the weakest of them |
| is a test of our own | nothing | `UNSOURCED`, "own test": only a repeat can confirm it |
| has no source, or says that nothing was found | the near matches the claim names | `UNSOURCED`, "no source", unless a near match contradicts it |
| cites a page that refuses fetches or shows more in a browser | the passage, copied by the session that runs the pass from the page opened in a real browser | as usual. If nobody can open the page: `UNSOURCED`, with what came back |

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
  URLs and dates (normally "nothing"), and every page it opened that the cluster does not cite.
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
