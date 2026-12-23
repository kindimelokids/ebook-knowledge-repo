# design/ — INDEX

> What Phase 3 produces for the AI ebook generator: the screen list, the three app directions, and the book themes.
> Last updated: 2026-12-23 by `p3-01-screen-inventory.m3-failed-order-record-and-a15-notice` (this file and the four screens files only).

## INDEX
1. [What is here](#what-is-here) — every file and folder beside this one, with line counts
2. [Screens and state coverage](#screens-and-state-coverage) — the numbers a reviewer checks
3. [How the direction cards use the list](#how-the-direction-cards-use-the-list) — Part A, Part B, three directions
4. [Folders](#folders) — `app/` and `book-themes/`, what goes in them
5. [Reading order](#reading-order)

## What is here

| Path | Kind | Lines | What it holds |
|---|---|---|---|
| [INDEX.md](INDEX.md) | file | 62 | this index |
| [screens.md](screens.md) | file | 89 | cross-cutting rules (six states, Urdu, phone-only, roles), the register of 38 screens, and what is not a screen |
| [screens-actions.md](screens-actions.md) | file | 235 | the checklist of 184 user actions, each with its source and its one screen |
| [screens-part-a.md](screens-part-a.md) | file | 205 | Part A, screens A01 to A18 (F1 to F8 and F12): six states each, plus what changes in Urdu and for a phone-only account |
| [screens-part-b.md](screens-part-b.md) | file | 220 | Part B, screens B01 to B20 (F9 to F11): the same |
| [app/](app/) | folder | n/a | the static HTML mockups of the app screens, one sub-folder per direction (`direction-1`, `direction-2`, `direction-3`) |
| [book-themes/](book-themes/) | folder | n/a | one sub-folder per book theme: a rendered sample artifact and the style spec for that theme |

`tokens.md` (the named colour, type, spacing, radius and elevation values every mockup uses) is written by the first
direction card, `p3-02`, and is added to this table when it exists.

## Screens and state coverage

- 38 screens: 18 in Part A (A01 to A18), 20 in Part B (B01 to B20).
- 184 user actions in `screens-actions.md`, F1.01 to F12.08; each has a source (flow and criterion id) and exactly one
  screen. Five of them are absences, controls the spec says must not exist (the screen shows none).
- 228 states (38 screens by six): 160 specified from the spec, 68 marked "not applicable" with the reason on the same line.
- Every screen also has an Urdu and phone-only line (mirrored, right to left; SMS in place of email).
- A screen that the spec gives no behaviour for is not in the list; spec items that are not user actions are in
  `screens.md` §Not screens.

## How the direction cards use the list

| Cards | Draw | From |
|---|---|---|
| `p3-02`, `p3-03`, `p3-04` | direction 1, 2, 3, Part A: A01 to A18 | [screens-part-a.md](screens-part-a.md) |
| `p3-05`, `p3-06`, `p3-07` | direction 1, 2, 3, Part B: B01 to B20 | [screens-part-b.md](screens-part-b.md) |

Each direction card ticks every action in `screens-actions.md` whose screen is in its part, and draws every state of
every screen it owns. An action whose flow is in one part but whose screen is in the other (for example F2.11 on A18,
F11.20 on A08, F8.13 on B18) is ticked by the card of the part that holds its screen, not of its flow. The three directions are different ideas, not three spacings of one; they all cover the same list.

## Folders

- `app/direction-<n>/<screen>.html`: self-contained static HTML (inline CSS, no external fonts, scripts or CDNs). One file
  per screen id; the states of a screen may be shown as sections on one page or as separate files, named in each
  direction's own notes.
- `book-themes/<theme>/`: one theme per book type (course / workbook, reference / case book, how-to / guide,
  children's picture book): a rendered sample, and the theme's style spec. Written by `p3-08` to `p3-12`; not
  covered by the screen list.

## Reading order

1. [screens.md](screens.md) §Cross-cutting rules and §Screen register.
2. The part file for the screens you draw or review.
3. [screens-actions.md](screens-actions.md), to tick each action against its screen.
