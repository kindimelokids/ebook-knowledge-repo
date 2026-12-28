# architecture/ — INDEX

> How the app is cut into modules, and later its data shapes and measured costs (Phase 4). Decisions with
> rejected alternatives are in `adr/`; the evidence behind them in `prototypes/`.

| # | File | Read it when | Lines |
|---|---|---|---|
| 1 | [module-map.md](module-map.md) | You plan or write app code, or need which module owns a behaviour, a table or a queue | 282 |
| 2 | [account-deletion.md](account-deletion.md) | You build F1's deletion, add a table, prefix or queue, or write the restore runbook | 280 |
| 3 | [deletion-payments.md](deletion-payments.md) | You build `billing`'s provider events, `orders`' payment handler, the restore of payments, or mandate cancels around a deletion | 226 |
| 4 | [provider-calls.md](provider-calls.md) | You build any call to the payment provider: refunds and their queue, a refused refund's retry, debits, mandate cancels | 278 |
| 5 | [book-schema.md](book-schema.md) | You read or write a book's content: its fields, limits, versions, languages, and how to validate (the validation run is in the notes file) | 228 |
| 6 | [book-schema.json](book-schema.json) | You validate a book (JSON Schema 2020-12; six sample books in `examples`) | 1404 |
| 7 | [book-schema-notes.md](book-schema-notes.md) | You repeat the check of the six samples, the broken books and the legal edge cases against `book-schema.json` | 83 |
| 8 | [known-issues-architecture.md](known-issues-architecture.md) | You plan or build a module named in it: Medium/Low review findings on these documents, kept instead of cards | 22 |
