# Known issues — design, direction 2 (Friendly workshop)

> Medium and Low review findings on the direction 2 mockups in `design/app/direction-2/`, kept here instead of as
> cards (`factory/standards/review-loop.md` §Follow-up cards, rule of `p0f-55`). Read when direction 2 is chosen at
> the Phase 3 gate and its screens are planned or built (Phase 4 onward). Each entry keeps its source and is copied
> unchanged from the verdict.

## INDEX
1. [p3-06-direction-2-money-admin-screens.m5-gathered round 1, findings 1-2](#p3-06-direction-2-money-admin-screensm5-gathered-round-1-findings-1-2) — A10 phone-only frame not marked an alternative; spec ids in the B04 caption

## p3-06-direction-2-money-admin-screens.m5-gathered round 1, findings 1-2

Source: `board/done/p3-06-direction-2-money-admin-screens.m5-gathered.md` §Review, round 1 (2026-12-30, `reviewer-design`, PASS, 0 Critical, 0 High, 0 Medium, 2 Low).
Module: `design/app/direction-2` (the HTML mockups, `sample-sheet.md` and `checks/`).

| # | Severity | File:line | Finding | Concrete failure |
|---|----------|-----------|---------|------------------|
| 1 | Low | design/app/direction-2/a10-order-progress.html #s-sms (frame data-at 2026-12-23T11:00, no data-alt); sample-sheet.md:130 | The A10 phone-only frame is listed in section 6 as "now" and is not flagged as an alternative. It shows a "ready" SMS and a "delayed" SMS together for the +91 account's one order, which the sheet has as Delivered (book 5). | A reader who builds the SMS from this frame sees a delay notice for an order the ledger says is delivered. A18 and B06 phone-only frames carry the same kind of content and are labelled "alternative" (sheet:135), so the labelling is uneven. The check passes because the frame's account and balance (20) are correct. |
| 2 | Low | design/app/direction-2/b04-monthly-plan.html #s-paused caption | The caption text includes spec ids ("Actions shown here: F9.14, F9.22"). These sit in the caption outside the frame, so the card's "no spec ids in UI text" rule and check_sample's frame-only check are both satisfied. | None in the UI. This is only an inconsistency with other captions that cite "(f09 AC12 ...)". |
