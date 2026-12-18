# Kickoff Brief — Software Factory + AI Ebook Generator

> Hand-off document for a fresh Claude Code session. Everything decided so far is here.
> Owner: Amit. Created 2026-12-19. Status: **Phase 0 not started.**

## INDEX (read top-down; load sections only as needed)
1. [How to start](#1-how-to-start) — what to do in the terminal
2. [Kickoff prompt](#2-kickoff-prompt) — paste into Claude Code
3. [Decisions log](#3-decisions-log) — locked answers, do not re-ask
4. [Factory requirements](#4-factory-requirements) — the reusable knowledge repo
5. [Review rule (max 2 rounds)](#5-review-rule-max-2-rounds)
6. [Product requirements](#6-product-requirements) — the ebook generator
7. [Phases and outputs](#7-phases-and-outputs)
8. [Phase 0 checklist](#8-phase-0-checklist)
9. [Open risks to verify (not facts yet)](#9-open-risks-to-verify)
10. [References](#10-references)

---

## 1. How to start

```sh
mkdir -p ~/projects/ebook && cd ~/projects/ebook
mkdir knowledge-repo ebook-app
cd knowledge-repo && git init && cd ../ebook-app && git init && cd ..
cp ~/Downloads/ebook-factory-kickoff.md knowledge-repo/KICKOFF.md
cd knowledge-repo
claude --add-dir ../ebook-app
```
Then paste the prompt in section 2.

## 2. Kickoff prompt

```
Read KICKOFF.md fully. It is the source of truth; do not re-ask anything in its Decisions log.
Execute Phase 0 (section 8) only. Do not start Phase 1.
Rules: follow section 4 and 5 exactly; every doc you create starts with a priority-sorted INDEX;
keep CLAUDE.md under 60 lines (router only).
Before writing files, show me the planned file tree and wait for my approval.
When done, run the Phase 0 dry run, have an independent subagent review the factory
(max 2 rounds per section 5), and write board/HANDOFF.md with what's done and what's next.
```

## 3. Decisions log

| Topic | Decision |
|---|---|
| Repos | Two separate git repos: `knowledge-repo` (specs, agents, standards, board) and `ebook-app` (code) |
| Reusability | `knowledge-repo/factory/` is product-agnostic; product material lives in `knowledge-repo/projects/ebook-generator/` |
| Stack | Next.js full-stack, deployed on Vercel |
| Users | Both: Amit (admin, makes ebooks to sell) **and** public SaaS with logins + payments |
| Pricing | Tiers (e.g. Basic ≈ ₹20/book, higher tiers cost more). Final prices set from **measured** costs in Phase 4 |
| Images | AI-generated + optional user uploads. Consistency via per-book style guide (same model, same style prompt, same reference image for every image; uploads normalised to the theme). Batch/parallel generation + caching + compression for cost |
| Book storage | Book = structured JSON (source of truth) + rendered PDF. Stored per user, versioned, downloadable any time via signed links. "My Library" page |
| Editable by users | Title, subtitle, author, chapter text, tips, worksheet text, image swap. Cover layout and page layout are **fixed** (consistency). Text edits re-render the PDF with no AI cost; "rewrite with AI" is a separate paid action |
| Sensitive topics | Medical, legal, financial **allowed**, with mandatory disclaimer pages and validator checks that the disclaimer exists |
| Book types | Multiple types, each with its own fixed section template (e.g. course/workbook like ZebraLearn; reference/case book like the OPD medical ebook: complaint → diagnosis → investigations → treatment → advice → follow-up → complications) |
| Layout principle | AI produces **content JSON only**; deterministic templates do all layout → consistency by construction |
| Page count | Guaranteed by: words-per-page from template → render → count PDF pages → adjust |
| Content validator | Two layers: programmatic checks (counts, required sections, MCQ answers, readability, disclaimers) + independent LLM judge (accuracy, simplicity, repetition, topic fit) |
| Cleanup | After each task: delete merged branches, remove worktrees, temp files, release stale claims. Weekly janitor: dead code, stale docs |
| Coding environment | All code written in Claude Code inside `ebook-app`, never pasted from chat |

## 4. Factory requirements

**Structure**
```
knowledge-repo/
├── CLAUDE.md                 # router only: read board → claim → follow agent file
├── KICKOFF.md                # this file
├── factory/                  # GENERIC, reusable for any software
│   ├── agents/               # one .md per role (see table)
│   ├── skills/               # playbooks: research-with-verification, spec-interview,
│   │                         #   write-adr, plan-feature, review, cleanup
│   ├── standards/            # design-principles, definition-of-done, severity-rubric,
│   │                         #   review-loop, index-first, task-sizing, claim-protocol
│   ├── templates/            # spec, feature, adr, task-card, bug-card, plan-table, handoff
│   └── scripts/              # claim.sh, release.sh, worktree.sh, cleanup.sh
└── projects/ebook-generator/
    ├── research/  specs/  design/  adr/  architecture/
    └── board/  todo/ in-progress/ review/ blocked/ done/  HANDOFF.md
```

**Rules**
- **Context budget:** CLAUDE.md is a router. Every agent loads only its role file + its task card + the files the card lists. Docs ≤ ~300 lines; split otherwise.
- **Index-first:** every research/spec/ADR doc opens with a priority-sorted index so sessions lazy-load sections.
- **No hallucination:** every research claim has a source URL or is tagged `UNVERIFIED`. Research gets a second pass where fresh independent agents verify claim clusters. Specs use verified research only.
- **Resumability:** all state lives in files. Task cards carry a handoff log ("done X, next Y"). `board/HANDOFF.md` summarises project state. A new session reads the board and resumes; never restarts.
- **Parallel sessions:** claim a card by moving it to `in-progress/` with session id, commit, push; a rejected push means someone else won — pick another card. Each session works in its own git worktree + branch in `ebook-app`. Cards declare the modules they touch; planner never schedules two cards on the same module concurrently.
- **Task sizing:** vertical slices, one user-visible behaviour, ≤ ~1 day, with acceptance criteria and dependencies. One feature file = one planning session.
- **Planning shape (mandatory):** table of sequential phases → parallel-safe tasks → assigned agent → files to load. Prose plans are rejected.
- **Manager pattern:** the planning/orchestrating session delegates; it never writes code. If it drifts, stop, save state, split the feature (feature-N.1 / N.2), restart fresh.
- **Cheap change:** clear module boundaries, ADRs, per-component verify specs (fixtures + invariants + DOM contract, per cwc-workshops `how-we-claude-code/phase-3-verify`), every bug fix adds a regression test.
- **Design principles:** SOLID, separation of concerns, small modules with explicit interfaces, no premature abstraction, tests first.

**Agents** (model tiers; confirm exact models in Phase 4)

| Agent | Produces | Tier |
|---|---|---|
| orchestrator | Assigns next card, runs gates | strong |
| researcher | Cited research per domain | cheap/mid |
| research-verifier | Independent claim checks | strong |
| spec-writer | SPEC.md + feature files (AskUserQuestion-only interview) | strong |
| ui-designer | HTML mockups + book themes | mid |
| architect | ADRs, module map, schemas, cost model | strong |
| planner | Plan table + task cards | strong |
| test-writer | Tests + probe cases before code | mid |
| implementer | Code for one card | mid |
| e2e-tester | Drives real app + inspects PDFs | mid |
| monitor | Watches logs/errors, files bug cards | cheap |
| janitor | Cleanup after tasks + weekly sweep | cheap |
| reviewers (research, spec, design, architecture, plan, code) | PASS / FAIL / BLOCKED + severity-tagged findings; read-only; see only output + spec | strong, high effort |

## 5. Review rule (max 2 rounds)

1. **Round 1:** independent reviewer grades output; each finding tagged Critical / High / Medium / Low per `standards/severity-rubric.md`.
2. **Fix:** in the same session, the author fixes **only Critical and High**.
3. **Round 2:** a fresh reviewer grades again.
   - Pass → done.
   - Critical/High remain → card moves to `blocked/`, escalated to Amit. **No round 3.**
4. Medium/Low findings → new follow-up cards in `todo/`. Never fixed inside the loop.
5. Reviewers never edit, never see the author's reasoning.

## 6. Product requirements

**Form inputs:** topic, number of pages, book type, tier, optional: QnA / MCQs with answers / "how much did you learn", tips after each chapter, worksheets/activities after each chapter, custom image uploads.

**Book contains:** front cover, back cover, index/TOC, chapters per book-type template, images where needed, disclaimer page for sensitive topics.

**App features (v1):** auth, credits/tiers + payments (India + international; provider decided in Phase 4), generation with progress, content validator, editor for editable parts, My Library with versioned downloads, admin view for Amit.

**NFRs:** consistency across all pages (fonts, colours, spacing, format), visually appealing ("visual & practical" style), simple human-readable content, low cost per book, generation reliable under serverless limits.

## 7. Phases and outputs

| Phase | Outputs | Gate |
|---|---|---|
| 0 Factory setup | factory/ (agents, skills, standards, templates, scripts), board/, CLAUDE.md, 1-page guide | Dry run: 2 parallel sessions claim, finish, clean up without conflict + review |
| 1 Research | research/INDEX.md + domain files (competitors, book design, PDF rendering, image consistency, AI cost, payments India), verification-log.md | All claims sourced + independently verified |
| 2 Spec | specs/SPEC.md + features/feature-NN-*.md with acceptance criteria | Review + Amit sign-off |
| 3 Design | design/app/ (3–4 UI directions), design/book-themes/ (sample PDFs per book type) | Review + Amit picks |
| 4 Architecture | adr/, architecture/module-map.md, book-schema.json, cost-model.md (measured ₹/book per tier), prototypes of risky parts | Review + prototypes pass |
| 5 Planning | Plan table per feature, cards in board/todo/ | No overlapping/vague tasks |
| 6 Build | ebook-app filled slice by slice: tests → code → review → merge → cleanup; Vercel previews | All v1 cards done or escalated |
| 7 E2E + launch | e2e/ tests, 10 sample books across types/tiers, validator reports, launch checklist | E2E + validator pass + Amit approval |
| 8 Operate | Bug cards from monitor, regression tests, weekly janitor report | Ongoing |

## 8. Phase 0 checklist

- [ ] Propose file tree → Amit approves
- [ ] CLAUDE.md router (< 60 lines)
- [ ] standards/: design-principles, definition-of-done, severity-rubric, review-loop (section 5), index-first, task-sizing, claim-protocol
- [ ] templates/: spec, feature, adr, task-card (incl. modules-touched, files-to-load, acceptance criteria, handoff log), bug-card, plan-table, handoff
- [ ] agents/: all roles from section 4 as Claude Code subagent files (name, description, tools, model); reviewers read-only
- [ ] skills/: research-with-verification, spec-interview (AskUserQuestion only), write-adr, plan-feature, review, cleanup
- [ ] scripts/: claim, release, worktree create/remove, cleanup
- [ ] Wire `ebook-app/.claude/settings.json` → `additionalDirectories: ["../knowledge-repo"]`, and an `ebook-app/CLAUDE.md` pointing to specs/ADRs
- [ ] Dry run with 2 dummy cards in 2 terminals; confirm claim conflict handling + cleanup
- [ ] Independent review of factory (section 5)
- [ ] Write board/HANDOFF.md; create Phase 1 cards in todo/

## 9. Open risks to verify

Treat these as hypotheses for Phase 1/4, not facts:
- Long generation vs Vercel function time limits → likely needs a background job system
- Headless-Chrome PDF rendering on Vercel → may need a separate render service
- Whether ≈ ₹20/book is achievable for the Basic tier
- Image style consistency across a whole book with the chosen image model
- Payment provider fit for India + international (Razorpay / Stripe)
- Legal/disclaimer requirements for AI-generated medical, legal, financial content

## 10. References

- Book design: https://zebralearn.com/ (brand orange #FF5612; inspect preview pages visually in Phase 1)
- AI ebook generator competitor: https://www.scrivibe.com/ (rich input form, EPUB/PDF/DOCX/TXT export; interior formatting only via text instructions — our differentiator)
- Medical reference ebook: https://www.digitotal.store (fixed per-case layout → book-type templates)
- Also consider: Designrr (repurposing content into ebooks)
- Workflow: https://github.com/anthropics/cwc-workshops — esp. `how-we-claude-code/` (interview → spec → designs → verifiable React), `eval-driven-agent-development/` (two-layer grader)
- Reddit "starting big projects in Claude Code": separate R&D → spec → per-feature Plan Mode sessions; parallel research agents + independent verification pass; priority-sorted indexes for lazy loading; manager delegates, never codes
