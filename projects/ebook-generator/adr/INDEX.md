# adr/ — INDEX

> Architecture decisions, one per file (`factory/templates/adr.md`, `factory/skills/write-adr/SKILL.md`). Numbers are
> never reused. An accepted ADR is never edited: a new one supersedes it, and the old one stays with its pointer.
> `proposed` becomes `accepted` at the Phase 4 gate, with the owner: ADRs 0001-0008 were accepted on 2026-12-29 (owner: "Accept all", `architecture/phase-4-gate.md` G1).

| # | File | Read it when | Status | Lines |
|---|---|---|---|---|
| 0001 | [0001-payment-provider.md](0001-payment-provider.md) | You build or plan payments, the plan, refunds or prices in either currency, or you send the owner's questions to Razorpay, PayPal, an accountant or a lawyer | accepted 2026-12-29 (proposed 2026-12-23) | 300 |
| 0002 | [0002-hosting-and-jobs.md](0002-hosting-and-jobs.md) | You build or plan the job runner, any queue, sweep or schedule, where a long job or a render runs, or the local setup; or you run `p4-07` (hosting) | accepted 2026-12-29 (proposed 2026-12-29) | 283 |
| 0003 | [0003-render-engine.md](0003-render-engine.md) | You build or plan `render` or `layout`, a PDF (screen, print interior, wrap cover), a theme's Typst port, the overflow check, or a Typst upgrade; or you check a print file against the printers' rules | accepted 2026-12-29 (proposed 2026-12-29) | 169 |
| 0004 | [0004-text-ai.md](0004-text-ai.md) | You build or plan anything that calls a text model (writer, judge, topic check), run the app locally, switch the text provider or a tier's model, or set what must pass before a paying tier opens | accepted 2026-12-29 (proposed 2026-12-29) | 199 |
| 0005 | [0005-image-ai.md](0005-image-ai.md) | You build or plan anything that makes, restyles or checks an image, run the app locally without an image AI key, or run `p4-09` and choose the image provider | accepted 2026-12-29 (proposed 2026-12-29); settings amended by 0012 | 228 |
| 0006 | [0006-data-and-storage.md](0006-data-and-storage.md) | You build or plan anything that stores data or files, downloads, backups or deletion, or you send the lawyer or owner questions on retention and residency | accepted 2026-12-29 (proposed 2026-12-24) | 300 |
| 0007 | [0007-sign-in.md](0007-sign-in.md) | You build or plan sign-in, sessions, codes or links, or you send the owner the DLT, SMS-cap or Google brand questions | accepted 2026-12-29 (proposed 2026-12-24) | 300 |
| 0008 | [0008-email-and-sms.md](0008-email-and-sms.md) | You build or plan any email or text message, the sending domain, or India DLT registration, or you send the owner, MSG91, AWS or DLT questions | accepted 2026-12-29 (proposed 2026-12-24) | 297 |
| 0008 (part) | [0008-findings-and-evidence.md](0008-findings-and-evidence.md) | You weigh ADR 0008's findings for the owner (F1–F4), or check a price, limit or rule it cites (E1–E32) | accepted 2026-12-29 (proposed 2026-12-24), part of 0008 | 62 |
| 0009 | [0009-text-ai-schema-mode-and-rupee-rate.md](0009-text-ai-schema-mode-and-rupee-rate.md) | You set or read `AI_SCHEMA_MODE` or `AI_USD_INR`, or turn a text call's dollar cost into rupees; amends ADR 0004 §Settings and Decision 4's default | proposed 2026-12-29; trigger amended by 0012 | 98 |
| 0010 | [0010-test-tooling.md](0010-test-tooling.md) | You write, run or spawn from a test, add a test helper or a test package, change the `test` script or `tests/PENDING`, or set up a host that runs `npm test` (Chrome, Postgres) | proposed 2026-12-29 | 178 |
| 0011 | [0011-app-route-split.md](0011-app-route-split.md) | You plan or re-module a card that adds words (which `languages` catalogue folder it names), or edit `catalogue/`; `src/app` and `ui-kit` stay whole; amends map choice A22 | accepted 2026-12-30 (owner) | 140 |
| 0012 | [0012-image-rate-and-sharp.md](0012-image-rate-and-sharp.md) | You set or read `IMAGE_USD_INR` or `AI_USD_INR`, reset the rupee rate, turn an image's dollar price into paise, or add, upgrade or import `sharp` (or any image-encoding package); amends ADR 0005 §Settings and ADR 0009's rate trigger | proposed 2026-12-30 | 133 |
| — | [known-issues-adr.md](known-issues-adr.md) | You plan or build a module an ADR constrains: the Medium and Low review findings on ADRs, by ADR | open list | 160 |
