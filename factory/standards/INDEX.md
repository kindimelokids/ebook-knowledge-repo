# Standards — INDEX

> Non-negotiable rules for every session in this factory. Product-agnostic.
> Load only the file you need. Each is self-contained.

| # | Standard | Read it when | Lines |
|---|---|---|---|
| 1 | [claim-protocol.md](claim-protocol.md) | **Every session, first thing.** Taking or finishing work. | ~270 |
| 2 | [definition-of-done.md](definition-of-done.md) | Before moving a card out of `in-progress/`. | ~300 |
| 3 | [review-loop.md](review-loop.md) | You are reviewing, or your output is being reviewed. | ~300 |
| 4 | [severity-rubric.md](severity-rubric.md) | Tagging or triaging a review finding. | ~65 |
| 5 | [task-sizing.md](task-sizing.md) | Writing or splitting cards (planner). | ~70 |
| 6 | [index-first.md](index-first.md) | Writing any document. | ~55 |
| 7 | [design-principles.md](design-principles.md) | Writing or reviewing code and module boundaries. | ~85 |
| 8 | [split-code-cards.md](split-code-cards.md) | A code card closes by split or accepted limitation; you start, review or merge a card of its chain; or HANDOFF lists an open split-code chain when you claim. | ~290 |
| 9 | [review-lessons.md](review-lessons.md) | Before releasing any card to review (its self-checks and mutants); recording a verdict with a Critical or High (its counts). | ~106 |

`~` means within 10%. `cleanup.sh` reports a count that has drifted further.

## Precedence

When two rules collide, the lower number wins. `claim-protocol` beats everything:
an uncommitted claim is worse than an imperfect document.

## The five rules behind all of them

1. **State lives in files, never in a session.** Any session can die; the next one resumes from disk.
2. **No claim without a source.** Unsourced research is tagged `UNVERIFIED` or deleted.
3. **Reviewers are independent.** They see the output and the spec. Never the author's reasoning.
4. **Max 2 review rounds.** A Critical/High that survives moves to its own card. No round 3, ever.
5. **Clean up before you stop.** Branch, worktree, claim, temp files.
