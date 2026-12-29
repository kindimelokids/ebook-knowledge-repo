---
id: 0012
title: ADR 0005's settings table gains IMAGE_USD_INR (₹93.50 = $1 by default, reset together with AI_USD_INR), and images takes sharp 0.35.6, pinned exactly, as a direct dependency
status: proposed
date: 2026-12-30
deciders: s-Prashants-MacBook-Pro-a20c58c3 (architect, `p4-a23-images-settings-adr`, author), amit (accepts or rejects at the next gate)
modules: [images]   # also constrains metering (the paise it records), app (reads the setting) and ai-text (ADR 0009's rate trigger)
supersedes:         # none: amends ADR 0005 §Choosing the adapter by setting and ADR 0009 §Revisit when; both stay as they are
---

# ADR-0012 — ADR 0005's settings gain `IMAGE_USD_INR`; `images` takes `sharp` 0.35.6

## INDEX
1. [Decision](#decision) — the setting, the dependency, the shared trigger, and what each amends
2. [Alternatives rejected](#alternatives-rejected) — for the rate and for `sharp`, with what would change our mind
3. [Evidence](#evidence) — every figure, with its source and date
4. [Consequences](#consequences) — costs, constraints, follow-ups
5. [Context](#context) — why both were built before an ADR named them
6. [Revisit when](#revisit-when) — the triggers that reopen this

`E<n>`: [Evidence](#evidence). Both were built by `p6-f03-03-placeholder-pictures` (E1, E2) before any ADR named them;
its round-1 review, findings 2 and 3 (E3), asked for this record, the way ADR 0009 recorded `ai-text`'s settings. Every
choice here is the author's, owner-delegated 2026-12-30: recommended option, for the owner's bulk review at the next gate.
This ADR holds two linked records (one setting, one dependency of the same module, both from one review); superseding
either means a new ADR that restates the other.

## Decision

**1. The setting.** This ADR **amends ADR 0005 §Choosing the adapter by setting** by adding one row. ADR 0005 stays
accepted and unedited; read its table with this row added:

| Setting | Meaning | Default |
|---|---|---|
| `IMAGE_USD_INR` | rupees per US dollar, used only to turn `IMAGE_PRICE_PER_IMAGE` (USD a picture) into the paise `metering.record` stores. A number above zero; anything else (0, negative, not a number) stops start-up, naming the setting | `93.5` (₹93.50 = $1, ECB via Frankfurter, dated 2026-12-28: ADR 0009 E5, E4 here) |

- It is a **metering figure, never a price**: no amount a user pays is worked out with it (map rule 5, as ADR 0009
  Decision 3). A picture's cost is rounded **up** to whole paise, as `ai-text` does, so a total is never understated (E1).
- It is read only inside `images` (by `settingsFromEnv`, wired by `app`), as `AI_USD_INR` is read only inside `ai-text`.

**2. The two rates move together.** `IMAGE_USD_INR` and `AI_USD_INR` are one figure kept in two settings. This ADR
**amends ADR 0009 §Revisit when**, the trigger "the ECB rate moves more than 5% from 93.5 (below 88.8 or above 98.2),
or before the launch check of N1, at the latest at Phase 7": when it fires, **both** settings are reset to the same
rate, in one change, with its source and date written in `architecture/cost-model.md` (I16), in ADR 0009's record and in
this one's (each through a new ADR, since both will be accepted). A deploy never sets one without the other, so one
book's `metering.totalFor` never sums text costs at one rate and image costs at another. ADR 0009 is not edited;
`adr/INDEX.md` row 0009 says "trigger amended by 0012".

**3. The dependency.** `images` takes `sharp` **0.35.6** as a direct dependency of `ebook-app`, pinned exactly (no
`^`), E2. What it does here: the placeholder adapter renders its drawing (an SVG) to pixels and encodes the JPEG
(ADR 0005 §What a placeholder picture is, rows File, Weight); later, the same module's normalising step (format, colour
space, size check) and the placeholder's `restyle` tint (ADR 0005 E11). Only `images` imports it (E2); any other module
that needs image pixels asks `images`.

## Alternatives rejected

**The rate**

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| `images` reads `AI_USD_INR` | ADR 0009 says `AI_USD_INR` "is never read outside `ai-text`" (E5); and `images` may not call `ai-text` (module map §Allowed calls: `images` calls `content-policy`, `blob-store`, `metering`, `book-model`, `db`, E6), so it cannot ask `ai-text` for it either. Reading another module's setting makes `ai-text`'s settings table a hidden part of `images`' interface | A new ADR moves the rate out of `ai-text` into one shared setting (the third row below) |
| Set the image price in paise (`IMAGE_PRICE_PER_IMAGE` in ₹, no rate) | ADR 0005's table says the price is "USD per picture, for metering", "the adapter's list price, with its source URL" (E7): image providers publish dollar prices (ADR 0005 E15), so a rupee setting would be hand-converted, drift from its source each time the price changes, and carry no record of the rate used, the reason ADR 0009 rejected rupee token prices | An image provider publishes its prices in rupees, or bills in rupees |
| One shared rate owned by `metering` (`record` takes dollars, or `metering` exports a `usdToPaise`) | `metering`'s interface takes `costMinor` in paise and `totalFor` answers `{minor, currency: 'INR'}` (module map row 1, E6); adding a currency and a rate to `metering` changes a rank-1 module's interface, ADR 0009's accepted-to-be record and every caller, to save one setting row. The single-figure goal is met more cheaply by Decision 2's rule | A third module needs a dollar-to-paise rate (`render`'s hosting costs, payments' fees): then one owner is cheaper than three settings, by a new ADR superseding this row and ADR 0009's |
| Keep the setting but leave ADR 0009's trigger naming only `AI_USD_INR` | The failure E3 names: the trigger resets text costs while image costs stay at 93.5, and one book's total mixes two rates. Inert at the placeholder's price of 0, wrong from the first priced picture | none: the rates must move together while both exist |

**`sharp`**

| Alternative | Why rejected | What would change our mind |
|---|---|---|
| Leave `sharp` as `next`'s optional dependency, undeclared | `next` 16.5.3 lists `sharp` `^0.35.6` as **optional** (E8): an install may skip it, a `next` upgrade may move or drop it, and the import in `images` would then fail at run time, not at install. A module's import must be a declared dependency | none |
| A caret range (`^0.35.6`) | A native package: a minor release can change libvips (E9) and so the bytes the placeholder's "same input, same bytes" rule (ADR 0005, row Repeatable) promises; tests pin bytes. The exact pin matches `next`'s range, so one copy installs (E8) | `sharp` reaches a 1.x with a stated output-stability promise |
| Pure JavaScript (an SVG rasteriser such as `@resvg/resvg-js` or a WebAssembly build, plus a JPEG encoder such as `jpeg-js`) | Two packages for what one does, and still no colour-space conversion or tint for the normalising step and `restyle`. Their speed at 2067 × 1240 is unmeasured here, `UNVERIFIED`; `sharp` was measured at 0.78-1.0 s and 502 KB a picture (E10), within ADR 0005's ~1 s | Vercel's build cannot install `sharp`'s linux binaries (E11 fails), or a pure-JS pair is measured as fast on the frames' sizes |
| `@napi-rs/canvas` (Skia) | Also native with per-platform binaries, so no gain on the build risk; a second image library beside the `sharp` that `next` already installs (E8), and research checked `sharp`'s tint, not canvas's (ADR 0005 E11) | Drawing needs text layout `sharp`'s SVG cannot do (e.g. a script librsvg shapes wrongly) |
| A hosted image service (Vercel image optimisation, Cloudinary) for encoding | A network call and an account for a local placeholder that must run with none (ADR 0005 Decision 1); the bytes would depend on a vendor | `p4-09`'s provider returns finished files that need no normalising step |

## Evidence

| # | Claim | Source / measurement | Date |
|---|---|---|---|
| E1 | Built: `IMAGE_USD_INR` default 93.5 with its source comment (`settings.ts:9-11`); 0, negative or non-numeric stops start-up naming the setting (`settings.ts:28-34, 54`); cost `Math.ceil(price × rate × 100)` paise, 0 at price 0 (`settings.ts:57`) | `ebook-app` master `097e54f`, `src/modules/images/settings.ts` | 2026-12-30 |
| E2 | `"sharp": "0.35.6"`, no caret (`package.json:21`); lockfile: `sharp` 0.35.6, `license` `Apache-2.0`; imported only by `src/modules/images/adapters/placeholder/draw.ts:2` (`git grep "from 'sharp'"` on `097e54f -- src`) | `ebook-app` `097e54f`, `package.json`, `package-lock.json:1488-1495` | 2026-12-30 |
| E3 | Findings 2 and 3 (Medium), with the concrete failure of finding 2 quoted in Alternatives | `board/done/p6-f03-03-placeholder-pictures.md` §Review, round 1 | 2026-12-30 |
| E4 | ₹93.50 = $1, ECB via Frankfurter, dated 2026-12-28; the cost model's I16 | ADR 0009 E5; `architecture/cost-model.md` I16; https://api.frankfurter.dev/v1/latest?base=USD&symbols=INR | 2026-12-28 |
| E5 | "`AI_USD_INR` is never read outside `ai-text`, and never for a price"; its trigger "the ECB rate moves more than 5% from 93.5 (below 88.8 or above 98.2)" | `adr/0009-text-ai-schema-mode-and-rupee-rate.md` §Consequences, §Revisit when | 2026-12-29 |
| E6 | `images` (rank 4) calls `content-policy`, `blob-store`, `metering`, `book-model`, `db`; not `ai-text`. `metering.record(..., costMinor)` in paise; `totalFor → {minor, currency: 'INR'}` | `architecture/module-map.md` §Allowed calls row `images`; row 1 `metering` | 2026-12-30 |
| E7 | ADR 0005's table: `IMAGE_PRICE_PER_IMAGE` "USD per picture, for metering", default "the adapter's list price, with its source URL; 0 for `placeholder`"; no rate row | `adr/0005-image-ai.md` §Choosing the adapter by setting | 2026-12-29 |
| E8 | `next` 16.5.3 lists `sharp` `^0.35.6` among its optional dependencies; the merge changed the lockfile only by dropping `"optional"` on `sharp` and its three deps: nothing new downloaded | `ebook-app` `097e54f`, `package-lock.json` (`node_modules/next`, line 1200); E3 Notes | 2026-12-30 |
| E9 | `sharp` ships "ready-compiled sharp and libvips binaries … for the most common platforms" (incl. linux x64/arm64, macOS); needs Node-API v9, Node ≥ 20.9.0; optional dependencies must be installed; an npm lockfile shared across platforms can hit npm bug #4828; keep it external to bundlers. The lockfile pins `@img/sharp-libvips-*` 1.3.5, `license` `LGPL-3.0-or-later`, and lists `@img/sharp-linux-x64` 0.35.6 (`os: linux`, `cpu: x64`, optional) | https://sharp.pixelplumbing.com/install/; `package-lock.json:367-373, 524-535` | 2026-12-30 |
| E10 | 0.78-1.0 s and 502 KB a placeholder picture; `next build` 0 and offline `--ignore-scripts` install work, on this Mac (darwin-x64) | E3 Notes (reviewer's trial merge on `5fb0163`) | 2026-12-30 |
| E11 | A Vercel (linux-x64) build installs and loads `sharp`'s linux binaries from this lockfile: `UNVERIFIED`. No deploy has run; verified by the first Vercel build (`p4-07-vercel-pdf`, ADR 0002) | none yet | — |
| E12 | Serving pictures from a server does not distribute libvips, so LGPL-3.0's distribution terms are not triggered: the author's reading, `UNVERIFIED`, not put to a lawyer | none | — |

## Consequences

**Accepted costs**
- Two settings hold one figure; Decision 2's rule, not code, keeps them equal. A deploy that sets one alone mixes rates
  in a book's total, by the difference between them. Rows already written keep their day's rate; nothing restates them.
- Rounding up overstates a picture's cost by under 1 paisa (a 46-picture Premium book: under ₹0.46).
- A native dependency: every host that runs `images` needs `sharp`'s binary for its platform (E9). On this Mac it
  installs offline (E10); on Vercel it is `UNVERIFIED` (E11). The placeholder is refused in production (ADR 0005
  Decision 6), so the first production use of `sharp` is a real adapter's normalising step.
- libvips is LGPL-3.0-or-later (E9); this ADR relies on E12, unverified.

**Constraints this imposes**
- `IMAGE_USD_INR` is read only inside `images`, never for a price; `AI_USD_INR` stays as ADR 0009 says.
- Whoever resets one rate resets both, with the cost model's I16, in one change.
- `sharp` is imported only inside `images`; its types never appear in `images`' public interface (`make` answers bytes).
- `sharp` stays pinned exactly; an upgrade is its own card that re-runs the placeholder's byte tests and `next build`,
  and keeps the version `next`'s range accepts, so one copy installs.
- Do not bundle `sharp` into a worker bundle (E9: keep it external).

**Follow-ups**
- `p6-f03-03-placeholder-pictures.m1-gathered` (finding 5): a test that catches `floor` in place of `ceil` (E3).
- `p4-07-vercel-pdf` (the first Vercel deploy, ADR 0002): its first Vercel build checks E11; if it fails, this ADR's `sharp` row is reopened.
- The module map's `images` row (map-sync): `architecture/known-issues-architecture-part2.md` §p6-f03-03, finding 1;
  not this card.

## Context

ADR 0005 priced a picture in dollars (`IMAGE_PRICE_PER_IMAGE`) and `metering` stores paise (A7), but ADR 0005 named no
rate; ADR 0009 later gave `ai-text` its own and fenced it inside that module (E5). Building `images`, the implementer
needed a rate it could legally read, and added `IMAGE_USD_INR` with ADR 0009's default and source (E1). It is inert today:
the placeholder's price is 0. ADR 0005 cites `sharp` only as research evidence for the tint (its E11); the build made it
a direct dependency (E2), which the review checklist allows only with an ADR (E3, finding 3).

## Revisit when

- **ADR 0009's rate trigger fires** (the ECB rate below 88.8 or above 98.2, or the N1 launch check, at the latest
  Phase 7): reset `IMAGE_USD_INR` and `AI_USD_INR` together (Decision 2) and record the new rate in a new ADR.
- A third module needs a dollar-to-paise rate: move the rate to one owner (Alternatives, third row).
- An image provider bills or prices in rupees.
- The first Vercel build (`p4-07-vercel-pdf`) cannot install or load `sharp` (E11), or a `next` upgrade needs a `sharp` outside
  0.35.x: weigh the pure-JS row again.
- A lawyer reads E12 differently, or the app ever ships `sharp` to a user's device.
