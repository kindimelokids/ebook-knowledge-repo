#!/usr/bin/env bash
# A Critical/High survived round 2. Split it out instead of parking the card.
# Files the new cards and records the outcome on the parent. It does not close the
# parent and does not touch HANDOFF.md: the steps it prints at the end do.
#
#   split.sh <card-id> <slug> [<slug> ...]   one fix card per surviving finding
#   split.sh --accept <card-id> <slug>       at the depth limit: accept the finding,
#                                            record it, file a risk- card
#
# No review outcome ever sends a card to blocked/. See
# factory/standards/review-loop.md#the-split and #depth-guard.

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

ACCEPT=0
if [ "${1:-}" = "--accept" ]; then ACCEPT=1; shift; fi
[ $# -ge 2 ] || die "usage: split.sh [--accept] <card-id> <slug> [<slug> ...]"
ID="$1"; shift
SESSION="$(session_id)"
MAX_DEPTH="$(env_int FACTORY_MAX_SPLIT_DEPTH 2 0)"

require_clean_board
kr_sync

loc="$(card_path "$ID" || true)"
[ -n "$loc" ] || die "no card '$ID' on the board"
col="${loc%%:*}"; src="${loc#*:}"
[ "$col" = "review" ] || die "card '$ID' is in $col/; a split happens from review/ after a round-2 FAIL"
require_closed_fences "$src"                # or the marker written below is never read
require_round_line "$src"
require_lists "$src"
case "$(card_closure "$src" || true)" in SPLIT|ACCEPTED) die "card '$ID' was split already; close it with release.sh $ID done" ;; esac
case "$(this_round "$src")" in *" FAIL") true ;; *) false ;; esac || die "the verdict of this round on card '$ID' is not a FAIL; a split needs the failing round-2 verdict
  block pasted into the card's '## Review' section (standards/review-loop.md#the-verdict)"

depth="$(fm_get "$src" depth)"; [ -n "$depth" ] || depth=0
case "$depth" in ''|*[!0-9]*) die "card '$ID' has a non-numeric depth ('$depth')" ;; esac
child_depth=$(( depth + 1 ))

phase="$(fm_get "$src" phase)";  [ -n "$phase" ] || phase=0
repo="$(fm_get "$src" repo)";    [ -n "$repo" ] || repo=knowledge-repo
agent="$(fm_get "$src" agent)";  [ -n "$agent" ] || agent=implementer
# The defect is in what the parent changed, so the new card holds the same modules.
modules="$(fm_list "$src" modules | tr -s ' \n' '  ' | sed -e 's/^ *//' -e 's/ *$//' -e 's/  */, /g')"
# The reviewer is the parent's frontmatter 'reviewer:' field. A card without one
# falls back to the first backticked word of the '- Reviewer agent:' line in its
# '## Review' section, never a line elsewhere that quotes it (the line
# can go on with an effort, "Opus 5.5 at `high`", which is never the agent), and
# then to reviewer-code. A path or '.md' is cut to the agent's name; anything that
# is still not a reviewer-<kind> name is not used.
# "|| true": a card that names no reviewer must reach the default below, not end
# the script without a word.
reviewer_name() { sed -e 's|.*/||' -e 's/\.md$//' | grep -E '^reviewer-[a-z0-9-]+$' || true; }
reviewer="$(fm_get "$src" reviewer | tr -d "\"'" | reviewer_name)"
# Lines in a ``` fence are skipped: an example line in a fence is not the card's reviewer.
review_agent_line() { awk '/^ *```/{f = !f; next} f{next} /^## /{r = ($0 ~ /^## Review([^A-Za-z]|$)/)} r && /^- Reviewer agent:/{print; exit}' "$1"; }
[ -n "$reviewer" ] || reviewer="$(review_agent_line "$src" | sed -n -e 's/^[^`]*`\([^`]*\)`.*/\1/p' | reviewer_name)"
[ -n "$reviewer" ] || reviewer=reviewer-code

# What is left to do by hand, in the order that keeps the parent honest.
next_steps() { # next_steps <note> <extra step or ""> <new card paths...>
  local note="$1" extra="$2" p i=1; shift 2
  say ""
  say "next, in this order:"
  say "  1. fill in every <...> in the new card(s) but the date and count of the Pre-flight line,"
  say "     which are for whoever takes the card. The finding goes in word for word:"
  for p in "$@"; do say "       ${p#$KR_ROOT/}"; done
  say "     Their reviewer was copied from this card's reviewer: field. Name the one for what the"
  say "     finding is about, in all three places, the reviewer: field, the Pre-flight line and"
  say "     'Reviewer agent:':"
  say "     definition-of-done.md, Which gate applies"
  [ -z "$extra" ] || { i=$((i+1)); say "  $i. $extra"; }
  say "  $((i+1)). record any Medium/Low findings: the known-issues list on a product document card"
  say "     (a Phase 1-5 card, gate Research, Spec, Design, Architecture, Plan, or Prototype),"
  say "     cards in todo/ on any other, Phase 6 on and a factory document card included (standards/review-loop.md,"
  say "     Follow-up cards)"
  say "  $((i+2)). finish this card by factory/standards/definition-of-done.md: untick what the"
  say "     finding breaks, with the new card's id beside it. Then commit and push"
  say "  $((i+3)). factory/scripts/release.sh $ID done -m '$note'"
}
new_cards=()
# begin_split: name every card before writing the first, and refuse to write over one.
begin_split() {
  local c
  for c in "${new_cards[@]}"; do
    [ ! -e "$c" ] || die "card '$(basename "$c" .md)' already exists"
  done
  kr_begin_move "$src" "${new_cards[@]}"    # undone if anything below fails
}

# ---------------------------------------------------------------- accept path
if [ "$ACCEPT" -eq 1 ] || [ "$child_depth" -gt "$MAX_DEPTH" ]; then
  if [ "$ACCEPT" -eq 0 ]; then
    warn "depth $depth is at the limit ($MAX_DEPTH): decomposing again will not help."
    warn "accepting the finding and proceeding, as --accept would have done."
  fi
  risks="$( { ls "$BOARD"/*/risk-*.md 2>/dev/null || true; } | wc -l | tr -d ' ')"
  n="$risks"
  for slug in "$@"; do n=$((n+1)); new_cards+=("$BOARD/todo/risk-$(printf '%03d' "$n")-$slug.md"); done
  begin_split
  n="$risks"
  for slug in "$@"; do
    n=$((n+1))
    rid="risk-$(printf '%03d' "$n")-$slug"
    cat > "$BOARD/todo/$rid.md" <<EOF
---
id: $rid
title: Accepted limitation — $slug
phase: $phase
agent: $agent
reviewer: $reviewer
status: todo
modules: [$modules]
depends_on: []
repo: $repo
severity: <Critical | High, as the reviewer graded it>
parent: $ID
source: review of $ID round 2, $(today) — accepted at the decomposition limit
created: $(today)
claimed_by:
claimed_at:
branch:
---

# $rid — accepted limitation: $slug

## INDEX
1. [What was accepted](#what-was-accepted)
2. [Why it was accepted](#why-it-was-accepted)
3. [Acceptance criteria](#acceptance-criteria)
4. [Pre-flight](#pre-flight)
5. [Review](#review)
6. [Handoff log](#handoff-log)

## What was accepted

A Critical/High finding on \`$ID\` survived three bounded review loops on
progressively narrower cards. From \`$ID\`'s round-2 verdict:

> <finding, verbatim>

\`\`\`sh
<the exact command or steps that show the defect>
\`\`\`

## Why it was accepted

Decomposition reached depth $MAX_DEPTH. Further splitting was judged not to help.
Work proceeded deliberately with this defect known and recorded — it was not
dismissed, and it keeps its original severity.

- Cost of living with it: <what it costs, and whom>
- What would change the decision: <what would change it>

## Acceptance criteria

- [ ] AC1 — The finding is reproduced, and either fixed or shown not to be real.
- [ ] AC2 — If fixed, the class is addressed, not only this instance.
- [ ] AC3 — \`board/HANDOFF.md\` no longer lists it under Known gaps.

This card is claimable by anyone, at any time. On a code card it gates the chain: the chain's
passed scope stays off main until this card passes (standards/split-code-cards.md).

## Pre-flight

- [ ] Checked against \`factory/agents/$reviewer.md\`'s checklist (two kinds: name both) on <date>, <n> items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | <file:line, or the command and its result> | <yes/no> |

## Review

- Reviewer agent: \`$reviewer\`
- Round 1: pending
- Round 2: pending — fresh

## Handoff log

- $(today) $SESSION: filed by split.sh --accept from $ID at depth $depth.
EOF
    kr_own "$BOARD/todo/$rid.md"
    kr_git add -- "$BOARD/todo/$rid.md"
    ok "accepted and filed $rid"
  done

  handoff_log_heading "$src"                   # the marker is read below it
  {
    printf '\n## Review — round 2 outcome: ACCEPTED LIMITATION\n\n'
    printf 'VERDICT: FAIL (round 2) at decomposition depth %s. Further splitting was\n' "$depth"
    printf 'judged not to help, so the surviving finding was **accepted and recorded**\n'
    printf 'rather than parked. This card is closed; the work proceeds.\n\n'
    printf '| Surviving finding | Recorded as |\n|---|---|\n'
    for slug in "$@"; do printf '| %s | `risk-*-%s` in `todo/` |\n' "$slug" "$slug"; done
    printf '\nSee standards/review-loop.md#depth-guard. On a code card the chain'"'"'s passed scope stays off main until the `risk-` card passes.\n'
  } >> "$src"
  kr_own "$src"
  handoff_append "$src" "round 2 FAIL at depth $depth; finding(s) accepted and recorded as risk cards. Closed, not parked."
  kr_git add -- "$src"
  kr_commit_paths "split($ID): accepted at depth $depth, $# risk card(s) filed" "$src" "${new_cards[@]}"
  kr_publish "the accepted limitation on '$ID'"
  next_steps "round 2 accepted at depth $depth" \
    "add each finding to projects/$PROJECT/board/HANDOFF.md under Known gaps" "${new_cards[@]}"
  exit 0
fi

# ----------------------------------------------------------------- split path
n=0
for slug in "$@"; do n=$((n+1)); new_cards+=("$BOARD/todo/$ID.f$n-$slug.md"); done
begin_split
n=0
for slug in "$@"; do
  n=$((n+1))
  cid="$ID.f$n-$slug"
  cat > "$BOARD/todo/$cid.md" <<EOF
---
id: $cid
title: Fix surviving finding — $slug
phase: $phase
agent: $agent
reviewer: $reviewer
status: todo
modules: [$modules]
depends_on: []
repo: $repo
severity: <Critical | High, as the reviewer graded it>
parent: $ID
depth: $child_depth
source: review of $ID round 2, $(today)
created: $(today)
claimed_by:
claimed_at:
branch:
---

# $cid — fix surviving finding: $slug

## INDEX
1. [The finding, verbatim](#the-finding-verbatim) — the contract
2. [Reproduction](#reproduction)
3. [Acceptance criteria](#acceptance-criteria)
4. [Files to load](#files-to-load)
5. [Out of scope](#out-of-scope)
6. [Pre-flight](#pre-flight)
7. [Review](#review)
8. [Handoff log](#handoff-log)

## The finding, verbatim

Paste the reviewer's row and its concrete failure from \`$ID\`'s round-2 verdict,
**unedited**. Rewriting it is how a finding becomes a different, easier problem.

> <finding, verbatim>

## Reproduction

\`\`\`sh
<the exact command or steps that show the defect>
\`\`\`

Observed $(today): <what happens>

## Acceptance criteria

- [ ] AC1 — Given the input in the reproduction, when it is run, then the defect
      is gone — shown by that same reproduction now producing <what>.
- [ ] AC2 — The **class** is addressed, not only this instance: state where else
      this shape occurs and what was found.
- [ ] AC3 — A regression check fails without the fix.

If the finding is disputed, AC1 becomes "determine whether the finding is real,
with evidence"; closing with "it was not, and here is why" is a valid outcome.

## Files to load

| Path | Why |
|---|---|
| <the file the finding names> | the defect |
| \`projects/$PROJECT/board/done/$ID.md\` | the parent's round-2 verdict |

## Out of scope

- The parent card's other scope — it passed and is closed.

## Pre-flight

- [ ] Checked against \`factory/agents/$reviewer.md\`'s checklist (two kinds: name both) on <date>, <n> items fixed.

| AC | Evidence (file:line or command) | Met? |
|---|---|---|
| AC1 | <file:line, or the command and its result> | <yes/no> |

## Review

- Reviewer agent: \`$reviewer\`
- Round 1: pending — **not** a reviewer who graded either round of \`$ID\`
- Round 2: pending — fresh

## Handoff log

- $(today) $SESSION: created by split.sh from $ID round 2 (depth $child_depth).
EOF
  kr_own "$BOARD/todo/$cid.md"
  kr_git add -- "$BOARD/todo/$cid.md"
  ok "created fix card $cid"
done

handoff_log_heading "$src"                     # the marker is read below it
{
  printf '\n## Review — round 2 outcome: SPLIT\n\n'
  printf 'VERDICT: FAIL (round 2). The surviving finding(s) were moved to their own\n'
  printf 'cards with fresh review loops. This card'"'"'s remaining scope passed and is\n'
  printf 'closed — it is **not** parked.\n\n'
  printf '| Surviving finding | Fix card |\n|---|---|\n'
  n=0; for slug in "$@"; do n=$((n+1)); printf '| %s | `%s.f%s-%s` |\n' "$slug" "$ID" "$n" "$slug"; done
  printf '\nSee standards/review-loop.md#the-split.\n'
} >> "$src"
kr_own "$src"
handoff_append "$src" "round 2 FAIL; split into $n fix card(s). Remaining scope closed, not parked."
kr_git add -- "$src"
kr_commit_paths "split($ID): $n fix card(s) from round 2" "$src" "${new_cards[@]}"
kr_publish "the split of '$ID'"
next_steps "round 2 split into $n fix card(s)" "" "${new_cards[@]}"
exit 0
