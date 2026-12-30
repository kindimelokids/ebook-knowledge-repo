#!/usr/bin/env bash
# Move a claimed card to its next column. Only the claim holder may do this,
# unless the claim is stale and --force-stale is given.
# Valid sources: in-progress/, review/, and blocked/ (Amit resolved the blocker).
# Usage: release.sh <card-id> <todo|in-progress|review|blocked|done> [-m "note"] [options]
#   --external            blocked/ only: the card waits on something outside the factory
#   --force-stale         break a claim older than FACTORY_STALE_HOURS; needs -m
#   --ungraded            leaving review/: nobody graded this round, so give it back; needs -m
#   --claimed-as <name>   release your own card under the exact name in claimed_by
#   --merge               done/ only, a code card whose round has VERDICT: PASS: first merge
#                         card/<id> with merge-card.sh (the full suite again, on the
#                         merge result), then write the closure line with the merge commit
#                         in its Review section and release, in one knowledge-repo commit.
#                         Never a split-code chain card (split-code-cards.md) or a split or
#                         accepted closure, whose branches do not merge this way. A merge that
#                         fails releases nothing and exits with merge-card.sh's code
#                         (1, or 4-7: definition-of-done.md, Merging in your own worktree)
#   --suite '<command>'   with --merge and --ci: the suite merge-card.sh runs instead of the full
#                         one (default `npm test`). Only a full suite that passed in CI on the
#                         very commit merged may stand in for the full one on the merge result
#   --ci <run-url>        with --merge: the GitHub Actions run of the full suite on card/<id>'s
#                         head. Before anything merges it reads the run's page (curl, no login)
#                         and refuses unless it shows Success for that exact commit and the
#                         head contains origin's main; with --suite, merge-card.sh --tested then
#                         refuses a merge that is not that commit's tree. The closure line names the
#                         suite that ran on the merge result and this run
#   in-progress -> review       author work complete, awaiting a reviewer
#   review      -> in-progress  round-1 FAIL, or a merge that failed after a round-1 PASS:
#                               the author fixes it for round 2. Refused once
#                               both rounds are graded: split instead
#   review      -> done         PASS, split or accepted limitation recorded on the card
#   in-progress|review -> blocked   EXTERNAL dependency only (--external); never a
#                               review outcome — a failed round 2 splits instead,
#                               see split.sh and standards/review-loop.md
#   blocked     -> todo         the blocker is resolved; reason required; any session
#   in-progress|review -> todo  abandoned cleanly; claim dropped
# Folding (a different form: it takes a list, not a destination):
#   release.sh --folded <known-issues-list> -m "folded into <list-name>" <card-id>...
#   todo -> done   the cards' content now lives in the named known-issues-*.md, which
#                  must exist and hold each id. Unclaimed product document cards only
#                  (phase 1-5): never a code card, a factory card (phase 0, or a module
#                  in factory/, AGENTS.md or CLAUDE.md) or a phase 6-8 card, whose
#                  follow-ups stay cards (standards/review-loop.md, Follow-up cards). One
#                  commit and one push for all the ids; any refusal moves none.

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

# fold_refusal <card-file>: why a card may not be folded, or nothing. Only a product
# document card's follow-up is folded (review-loop.md, Follow-up cards). A card with no
# numeric phase is judged by its repo and modules alone.
fold_refusal() {
  local f="$1" phase m mods
  ! is_code_card "$f" || { echo "it changes the app repo; code is never folded into a list"; return; }
  mods="$(fm_list "$f" modules)" || { echo "its 'modules' list cannot be read whole, so it may be a factory card"; return; }
  phase="$(fm_get "$f" phase)"
  [ "$phase" != 0 ] || { echo "it is a factory card (phase 0); its follow-up stays a card"; return; }
  while IFS= read -r m; do
    m="${m#./}"; while [ "${m%/}" != "$m" ]; do m="${m%/}"; done
    case "$m" in factory|factory/*|AGENTS.md|CLAUDE.md)
      echo "it is a factory card (module '$m'); its follow-up stays a card"; return ;; esac
  done <<< "$mods"
  case "$phase" in 6|7|8) echo "it is a phase $phase card (code, end-to-end, operations or investigation); its follow-up stays a card" ;; esac
}

# --- folded: todo/ -> done/ for a card whose content is in a known-issues list ------
# Refuses before it changes anything, so a bad id in a long list moves nothing.
if [ "${1:-}" = "--folded" ]; then
  FUSAGE="usage: release.sh --folded <known-issues-list> -m 'folded into <list-name>' <card-id>..."
  shift
  [ $# -ge 1 ] && [ -n "$1" ] || die "--folded needs the list: $FUSAGE"
  LIST="$1"; shift; NOTE=""; IDS=()
  while [ $# -gt 0 ]; do
    case "$1" in
      -m) [ $# -ge 2 ] || die "-m needs a note: -m \"why\""; NOTE="$2"; shift 2 ;;
      -*) die "--folded takes only -m besides the ids: $FUSAGE" ;;
      *) IDS+=("$1"); shift ;;
    esac
  done
  [ "${#IDS[@]}" -gt 0 ] || die "--folded needs at least one card id: $FUSAGE"
  [ -n "$NOTE" ] || die "--folded needs a note naming the list: -m 'folded into <list-name>'"
  case "$LIST" in /*) lpath="$LIST" ;; *) lpath="$KR_ROOT/$LIST" ;; esac
  lname="$(basename "$lpath")"
  case "$lname" in known-issues-*.md) ;; *) die "'$LIST' is not a known-issues list: its name must be known-issues-<name>.md" ;; esac
  [ -f "$lpath" ] || die "the known-issues list '$LIST' does not exist"
  case "$NOTE" in *"$lname"*) ;; *) die "the note must name the list it went into ($lname): -m 'folded into $lname'" ;; esac
  lpath="$(cd "$(dirname "$lpath")" && pwd -P)/$lname"
  rel="${lpath#"$(cd "$KR_ROOT" && pwd -P)"/}"
  [ "$rel" != "$lpath" ] || die "the list must be inside this checkout ($KR_ROOT)"

  session_id >/dev/null
  require_clean_board
  SESSION="$(session_id)"
  # Unclaimed todo/ cards are what claim.sh races for. So a rejected push is never rebased
  # over: the fold is undone, origin is read again, and every check runs again on it.
  ATTEMPTS="$(env_int FACTORY_CLAIM_ATTEMPTS 4 1)"; attempt=0
  while :; do
  attempt=$((attempt+1))
  kr_sync
  srcs=(); dsts=(); seen=" "
  for ID in "${IDS[@]}"; do
    case "$seen" in *" $ID "*) die "card '$ID' is named twice" ;; esac
    seen="$seen$ID "
    loc="$(card_path "$ID" || true)"
    [ -n "$loc" ] || die "no card '$ID' on the board"
    [ "${loc%%:*}" = todo ] || die "card '$ID' is in ${loc%%:*}/; only an unclaimed todo/ card can be folded"
    f="${loc#*:}"
    [ -z "$(fm_get "$f" claimed_by)" ] || die "card '$ID' is claimed by '$(fm_get "$f" claimed_by)'; a claimed card is not folded"
    why="$(fold_refusal "$f")"
    [ -z "$why" ] || die "card '$ID' is not folded: $why (standards/review-loop.md, Follow-up cards)"
    esc="$(printf '%s' "$ID" | sed 's/[][\.*^$/+?(){}|]/\\&/g')"
    grep -qE "(^|[^A-Za-z0-9._-])${esc}(\.?($|[^A-Za-z0-9._-]))" "$lpath" \
      || die "'$lname' does not hold the id '$ID', so its content is not folded there"
    srcs+=("$f"); dsts+=("$BOARD/done/$ID.md")
  done

  kr_begin_move "${srcs[@]}" "${dsts[@]}"
  n=0
  for ID in "${IDS[@]}"; do
    src="${srcs[$n]}"; dst="${dsts[$n]}"; n=$((n+1))
    kr_git mv "$src" "$dst"
    fm_set "$dst" status done
    tmp="$dst.tmp.$$"
    awk -v m="## Review — outcome: FOLDED into $rel" -v l="$rel" '
      /^## Handoff log/ && !done { print m; print ""; print "Folded, not reviewed: its content is in " l "."; print ""; done = 1 }
      { print }
      END { if (!done) { print ""; print m } }' "$dst" > "$tmp" && mv "$tmp" "$dst"
    kr_own "$dst"
    handoff_append "$dst" "released to done/ as folded into $rel. $NOTE"
    kr_git add -- "$dst"
  done
  kr_commit_paths "release(${IDS[0]}$([ "${#IDS[@]}" -eq 1 ] || echo " +$(( ${#IDS[@]} - 1 )) more")): folded -> done ($SESSION)" "${srcs[@]}" "${dsts[@]}"
  pushed=0; kr_push || pushed=$?
  [ "$pushed" -ne 0 ] || break
  kr_take_back "${srcs[@]}" "${dsts[@]}"
  [ "$pushed" -eq 1 ] || die "could not push the fold, and not because origin moved. Nothing was moved. git said:
$KR_PUSH_ERR"
  [ "$attempt" -lt "$ATTEMPTS" ] || lost "push rejected $attempt times while folding; the board is busy. Nothing was moved. Retry later. git said:
$KR_PUSH_ERR"
  warn "origin moved while folding (attempt $attempt/$ATTEMPTS); checking every card again"
  done
  ok "folded ${#IDS[@]} card(s) into $rel; they are in done/"
  exit 0
fi

[ $# -ge 2 ] || die "usage: release.sh <card-id> <todo|in-progress|review|blocked|done> [-m note] [--external] [--ungraded] [--force-stale] [--claimed-as name] [--merge [--ci run-url [--suite cmd]]]"
ID="$1"; DEST="$2"; shift 2
NOTE=""; FORCE_STALE=0; EXTERNAL=0; UNGRADED=0; CLAIMED_AS=""; MERGE=0; SUITE=""; CI=""
while [ $# -gt 0 ]; do
  case "$1" in
    -m) [ $# -ge 2 ] || die "-m needs a note: -m \"why\""; NOTE="$2"; shift 2 ;;
    --force-stale) FORCE_STALE=1; shift ;;
    --external) EXTERNAL=1; shift ;;
    --ungraded) UNGRADED=1; shift ;;
    --claimed-as) [ $# -ge 2 ] && [ -n "$2" ] || die "--claimed-as needs the name in claimed_by: --claimed-as '<name>'"
      CLAIMED_AS="$2"; shift 2 ;;
    --merge) MERGE=1; shift ;;
    --suite) [ $# -ge 2 ] && [ -n "$2" ] || die "--suite needs a command: --suite 'npm test'"; SUITE="$2"; shift 2 ;;
    --ci) [ $# -ge 2 ] && [ -n "$2" ] || die "--ci needs the URL of the branch head's CI run"; CI="$2"; shift 2 ;;
    *) die "unknown argument: $1" ;;
  esac
done
# An owner needs no force, and force has checks that an owner would skip.
[ -z "$CLAIMED_AS" ] || [ "$FORCE_STALE" -eq 0 ] || die "--claimed-as and --force-stale exclude each other: the first is for your own
  card under its earlier name, the second breaks somebody else's old claim"
case "$DEST" in todo|in-progress|review|blocked|done) ;; *) die "destination must be todo|in-progress|review|blocked|done" ;; esac
[ "$MERGE" -eq 0 ] || [ "$DEST" = done ] || die "--merge merges a card that passed review, on its way to done/ (not $DEST/)"
[ -z "$SUITE" ] || [ "$MERGE" -eq 1 ] || die "--suite is the suite of --merge's merge: release.sh $ID done --merge --ci <run-url> --suite '<command>'"
[ -z "$CI" ] || [ "$MERGE" -eq 1 ] || die "--ci is the CI run of --merge's branch: release.sh $ID done --merge --ci <run-url>"
[ -z "$SUITE" ] || [ -n "$CI" ] || die "--suite runs less than the full suite on the merge result, so it needs --ci <run-url>:
  the GitHub Actions run whose full suite passed on card/$ID's head (definition-of-done.md, Merging).
  Without it, leave out --suite: the full suite runs on the merge result."
case "$CI" in ""|https://github.com/*/*/actions/runs/[0-9]*) ;;
  *) die "--ci takes a GitHub Actions run URL, https://github.com/<owner>/<repo>/actions/runs/<id>, not '$CI'" ;; esac

SESSION="$(session_id)"
STALE_HOURS="$(env_int FACTORY_STALE_HOURS 24 0)"
require_clean_board
kr_sync

loc="$(card_path "$ID" || true)"
[ -n "$loc" ] || die "no card '$ID' on the board"
col="${loc%%:*}"; src="${loc#*:}"
case "$col" in
  in-progress|review|blocked) ;;
  *) die "card '$ID' is in $col/; only in-progress/, review/ and blocked/ cards can be released" ;;
esac
if [ "$UNGRADED" -eq 1 ]; then
  [ "$col" = "review" ] && [ "$DEST" != "done" ] \
    || die "--ungraded is for a card that leaves review/ without having been graded (it is in $col/, going to $DEST/)"
  [ -n "$NOTE" ] || die "--ungraded needs a reason: -m 'why nobody graded this round'"
fi
[ "$col" = "$DEST" ] && die "card '$ID' is already in $DEST/"

# blocked/ is an escalation, not a grave. Once Amit resolves the blocker the card
# must be able to return to the pool, and the session that escalated it is long
# gone — so ownership is not required, but a reason is.
if [ "$col" = "blocked" ]; then
  [ "$DEST" = "todo" ] || die "a blocked card can only be released to todo/ (got '$DEST')"
  [ -n "$NOTE" ] || die "unblocking requires the resolution: release.sh $ID todo -m 'amit decided ...'"
fi

owner="$(fm_get "$src" claimed_by)"
if [ "$col" != "blocked" ] && [ "$owner" != "${CLAIMED_AS:-$SESSION}" ]; then
  if [ "$FORCE_STALE" -ne 1 ]; then
    if [ -z "$owner" ]; then
      die "card '$ID' is in $col/ but its claimed_by is empty, so it was moved by hand.
  Nobody can release it as its owner. Break the claim and say why:
    --force-stale -m 'why'   (works once claimed_at is ${STALE_HOURS}h old, or missing)"
    fi
    # Print a command that works as it stands: FACTORY_SESSION takes only names
    # this factory would accept, and the caller's own flags have to survive.
    rest="$ID $DEST"
    [ "$EXTERNAL" -ne 1 ] || rest="$rest --external"
    [ "$UNGRADED" -ne 1 ] || rest="$rest --ungraded"
    [ -z "$NOTE" ] || rest="$rest -m $(shquote "$NOTE")"
    if valid_session_id "$owner"; then
      again="FACTORY_SESSION=$(shquote "$owner") $(shquote "$LIB_DIR/release.sh") $rest"
    else
      again="$(shquote "$LIB_DIR/release.sh") $rest --claimed-as $(shquote "$owner")"
    fi
    die "card '$ID' is claimed by '$owner', not you (${CLAIMED_AS:-$SESSION}).
  Never release another session's card. If its session is gone, use --force-stale,
  which only works on a claim older than ${STALE_HOURS}h.
  If this session made that claim under its earlier name, run:
    $again"
  fi
  # --force-stale breaks someone else's claim. Prove it is actually stale first:
  # without this check any session can evict a live claim and two sessions end up
  # working the same card.
  at="$(fm_get "$src" claimed_at)"
  claimed_epoch="$(epoch_of "$at" || true)"
  if [ -n "$claimed_epoch" ]; then
    if [ "$claimed_epoch" -ge $(( $(date +%s) - STALE_HOURS*3600 )) ]; then
      die "claim on '$ID' by '$owner' is only $(( ( $(date +%s) - claimed_epoch ) / 60 )) minute(s) old, not stale (>${STALE_HOURS}h). Refusing to break a live claim."
    fi
  else
    warn "card '$ID' has no parseable claimed_at ('$at'); treating it as hand-moved"
  fi
  [ -n "$NOTE" ] || die "--force-stale requires a reason: -m 'why this claim is being broken'"
fi

ungraded_asked="$UNGRADED"
# What the current round came to: its "- Round N:" line and the verdict under it.
case "$col:$DEST" in review:*|*:review) require_closed_fences "$src" ;; esac
round="$(this_round "$src")"; line="${round%% *}"; verdict="${round#* }"
closing="$(card_closure "$src" || true)"
case "$col:$closing" in review:SPLIT|review:ACCEPTED) ;; review:*) require_round_line "$src" ;; esac
where="under its '- Round N:' line"
[ "$line" -eq 0 ] || where="under the '- Round $(fm_get "$src" review_round):' line at line $line of the card"

# done/ is reached by passing review, or by a recorded split / accepted
# limitation — both of which are closures, not failures left hanging.
if [ "$DEST" = "done" ]; then
  [ "$col" = "review" ] || die "card '$ID' must pass through review/ before done/ (it is in $col/)"
  [ "$closing" = SPLIT ] || [ "$closing" = ACCEPTED ] || [ "$verdict" = PASS ] \
    || die "card '$ID' has no closing record. The verdict of this round: ${verdict/#-/none}.
  If the review passed, paste the reviewer's verdict block into the card's '## Review'
  section, $where, so that the first
  verdict there is this, with nothing else on that line:
VERDICT: PASS
  If it is there already, look at the fences above it: a review that has a fence inside
  needs a longer one around it.
  If round 2 failed, run:
    factory/scripts/split.sh $ID <slug-per-surviving-finding>
  See factory/standards/review-loop.md#the-verdict"
fi

# --merge: a code card that passed, and is no card of a split-code chain, whose branches merge by
# their own rules. Refused here, before anything is merged.
if [ "$MERGE" -eq 1 ]; then
  is_code_card "$src" || die "--merge merges card/$ID into the app, but card '$ID' changes no app repo (repo: $(fm_get "$src" repo)).
  Release it without --merge."
  case "$closing" in SPLIT|ACCEPTED)
    die "card '$ID' closed by a split or an accepted limitation; its branch never merges this way
  (definition-of-done.md, Split code cards). Release it without --merge." ;; esac
  chain_load
  if [ -n "$(chain_parent_of "$ID")" ] || printf '%s' "$CHAIN_IDX" | awk -v id="$ID" '$2 == id { f = 1 } END { exit !f }'; then
    die "card '$ID' is a card of a split-code chain, which merges by its own rules: chain.sh --may-merge,
  then merge-card.sh (split-code-cards.md, Closing a chain card). Release it without --merge."
  fi
fi

# Two rounds per card, counted on the card. A round that ends without a PASS or FAIL
# was not spent, so it is given back. But a round whose FAIL is not pasted, or not where
# the scripts read it, looks the same, and giving that one back would allow a third. So
# the scripts never guess: a card leaves review/ with a verdict under the line of its
# round, or with --ungraded, which records a BLOCKED there. Once both rounds are graded
# the only ways out are done/ and split.sh, which works from review/; leaving review/
# any other way would strand the card, since no third round can start.
rounds="$(fm_get "$src" review_round)"; [ -n "$rounds" ] || rounds=0
rounds_before="$rounds"
case "$rounds" in *[!0-9]*) die "card '$ID' has a review_round that is not a number: '$rounds'" ;; esac
no_third_round="card '$ID' has used both review rounds, and there is no third.
  Split what still fails into its own card; the rest of this one closes:
    factory/scripts/split.sh $ID <slug-per-surviving-finding>
  See factory/standards/review-loop.md#the-split"
if [ "$col" = "review" ] && [ "$DEST" != "done" ] && [ "$rounds" -gt 0 ]; then
  case "$verdict" in
    PASS|FAIL)
      [ "$UNGRADED" -eq 0 ] || die "card '$ID' has a $verdict for this round (line $line), so the round was graded"
      [ "$rounds" -lt "$MAX_ROUNDS" ] || die "$no_third_round" ;;
    BLOCKED) rounds=$((rounds-1)); UNGRADED=0 ;;
    *)
      [ "$UNGRADED" -eq 1 ] || die "card '$ID' has no verdict for round $rounds.
  If it was graded, paste the reviewer's block $where,
  with the verdict alone on its line; if it stands elsewhere on the card, move it. In a
  fence, that fence must be longer than any inside it. Commit, push, and release again.
  If nobody graded it:
    factory/scripts/release.sh $ID $DEST$([ "$DEST" != blocked ] || echo " --external") --ungraded -m 'why'
  See factory/standards/review-loop.md#the-verdict"
      rounds=$((rounds-1)) ;;
  esac
fi
if [ "$col" = "in-progress" ] && [ "$DEST" = "review" ]; then
  [ "$rounds" -lt "$MAX_ROUNDS" ] || die "$no_third_round"
  rounds=$((rounds+1))
fi

# blocked/ is for dependencies outside the factory's reach, never for a review
# result. A round-2 failure splits into narrower cards (split.sh) or, at the
# decomposition limit, is accepted and recorded. Work never parks on a review.
if [ "$DEST" = "blocked" ]; then
  [ -n "$NOTE" ] || die "blocked/ requires a reason: release.sh $ID blocked --external -m 'waiting on <what>'"
  if [ "$EXTERNAL" -ne 1 ]; then
    die "blocked/ is only for an EXTERNAL dependency, and needs --external.
  If a review failed, do NOT park the card:
    factory/scripts/split.sh $ID <slug-per-surviving-finding>
  At the decomposition limit, accept and proceed instead:
    factory/scripts/split.sh --accept $ID <slug>
  See factory/standards/review-loop.md#the-split"
  fi
  # With --ungraded there is no outcome that the reason could be about.
  [ "$ungraded_asked" -eq 1 ] || case "$NOTE" in
    *review*|*round*|*Critical*|*High*|*finding*)
      die "that reason reads like a review outcome, which never parks a card.
  Use split.sh instead — see factory/standards/review-loop.md#the-split" ;;
  esac
fi

# A review round is expensive and there are only two per card, so it is never
# spent on something the reviewer's own checklist would have caught.
if [ "$DEST" = "review" ] && [ "$col" = "in-progress" ]; then
  grep -qE '^[[:space:]]*-[[:space:]]*\[[xX]\][[:space:]]*Checked against|^Pre-flight:' "$src" \
    || die "card '$ID' has no completed pre-flight.
  Walk the checklist in the reviewer agent file this card names, fix what it
  catches, then tick the card's Pre-flight item. See
  factory/standards/review-loop.md#pre-flight"
  require_committed_output "$ID" "$src"
fi

# --ci: the run must be of the very commit to merge and show Success, and that commit must contain
# origin's main, so that the merge result is the tree CI passed (merge-card.sh --tested holds it so
# through any re-merge). A card already on main merges nothing and runs nothing: no check.
CI_HEAD=""
if [ -n "$CI" ]; then
  chain_fetch
  CI_HEAD="$(app_git rev-parse -q --verify "card/$ID^{commit}" 2>/dev/null)" || die "--ci: no branch card/$ID in $APP_ROOT"
  ci_main="$(chain_main)" || die "--ci: cannot tell the app's main branch; set FACTORY_APP_MAIN"
  if app_git merge-base --is-ancestor "$CI_HEAD" "$ci_main"; then
    CI_HEAD=""
  else
    app_git merge-base --is-ancestor "$ci_main" "$CI_HEAD" || die "card/$ID ($CI_HEAD) does not contain $ci_main: CI tested it without main's latest commits; nothing merged.
  Merge $ci_main into card/$ID, push, wait for that head's CI run to show Success, then run this again with its URL."
    page="$(curl -fsSL --max-time 60 "$CI" 2>/dev/null)" || die "--ci: cannot read $CI (curl failed); nothing merged. Check the URL, or try again."
    shas="$(printf '%s\n' "$page" | grep -oE '/commit/[0-9a-f]{40}' | sed 's|^/commit/||' | sort -u | tr '\n' ' ' || true)"
    [ "$shas" = "$CI_HEAD " ] || die "the CI run $CI is of commit ${shas:-(none on its page)}, not card/$ID's head $CI_HEAD; nothing merged.
  Give the run of that head: https://github.com/<owner>/<repo>/actions?query=branch%3Acard%2F$ID"
    printf '%s\n' "$page" | tr '\n\t' '  ' | sed 's/<[^>]*>/ /g' | tr -s ' ' | grep 'Status Success' >/dev/null \
      || die "the CI run $CI does not show Status Success: it is still running, or did not pass; nothing merged.
  Wait for it to pass, or fix card/$ID, push, and give the new run."
  fi
fi

# --merge: merge first. Nothing on the board has changed yet, so a failure leaves nothing to undo.
MERGED=""
if [ "$MERGE" -eq 1 ]; then
  rfile="$(mktemp)"
  if [ -n "$SUITE" ]; then say "merging card/$ID with merge-card.sh: \`$SUITE\` runs on the merge result; CI ran the full suite on its head"
  else say "merging card/$ID with merge-card.sh: the full suite runs on the merge result"; fi
  set -- "$ID" --result "$rfile"
  [ -z "$SUITE" ] || set -- "$@" --suite "$SUITE"
  [ -z "$CI_HEAD" ] || [ -z "$SUITE" ] || set -- "$@" --tested "$CI_HEAD"    # only a narrower suite leans on CI
  rc=0; "$LIB_DIR/merge-card.sh" "$@" || rc=$?
  MERGED="$(cat "$rfile")"; rm -f "$rfile"
  if [ "$rc" -ne 0 ] || [ -z "$MERGED" ]; then
    printf 'FAIL %s\n' "merge-card.sh exited $rc, so card '$ID' was not released and stays in $col/.
  Its message above says what failed and what to do (definition-of-done.md, Merging in your own
  worktree); then run this again." >&2
    [ "$rc" -ne 0 ] || rc=1
    exit "$rc"
  fi
  read -r MERGED_AT MERGED_MAIN MERGED_HOW <<<"$MERGED"
  MERGED_SHORT="$(app_git rev-parse --short "$MERGED_AT")"
  # the closure says what ran on the merge result, and never more
  if [ "$MERGED_HOW" = already ]; then
    MERGED_RAN="Already merged as \`$MERGED_SHORT\` on the app's $MERGED_MAIN when \`release.sh --merge\` ran, so no suite ran (\`merge-card.sh\`)"
  elif [ -n "$SUITE" ]; then
    MERGED_RAN="Merged by \`release.sh --merge\` as \`$MERGED_SHORT\` on the app's $MERGED_MAIN; \`merge-card.sh\` ran \`$SUITE\` on the merge result, and the full suite passed in CI on the branch head, the same tree ($CI)"
  else
    MERGED_RAN="Merged by \`release.sh --merge\` as \`$MERGED_SHORT\` on the app's $MERGED_MAIN; \`merge-card.sh\` ran the full suite (\`npm test\`) on the merge result${CI:+, and CI passed the branch head ($CI)}"
  fi
fi

dst="$BOARD/$DEST/$ID.md"
kr_begin_move "$src" "$dst"                 # undone if anything below fails
kr_git mv "$src" "$dst"
fm_set "$dst" status "$DEST"
[ "$rounds" = "${rounds_before:-0}" ] || fm_set "$dst" review_round "$rounds"
if [ "$DEST" = "review" ]; then
  open_round "$dst" "$rounds"
  lines="$(card_verdicts "$dst" "$rounds")"; fm_set "$dst" review_lines "${lines##* }"
fi
if [ "$UNGRADED" -eq 1 ]; then
  [ "$line" -gt 0 ] || { open_round "$dst" "$rounds_before"; line="$(card_verdicts "$dst" "$rounds_before")"; line="${line%% *}"; }
  insert_after "$dst" "$line" "
VERDICT: BLOCKED

Not graded: $NOTE
A verdict that comes later is no round. Paste it below this line as input for the next one."
fi
if [ -n "$MERGED" ]; then                     # the closure, in the commit that closes the card
  insert_after "$dst" "$(card_verdicts "$dst" end)" "- Closure: Passed (round $rounds, \`VERDICT: PASS\`), $(today). $MERGED_RAN."
fi
if [ "$DEST" = "todo" ]; then                 # back to the pool: drop the claim
  fm_set "$dst" claimed_by ""
  fm_set "$dst" claimed_at ""
fi
if [ "$col" = "blocked" ]; then
  handoff_append "$dst" "UNBLOCKED by $SESSION. $NOTE"
elif [ "$FORCE_STALE" -eq 1 ] && [ "$owner" != "$SESSION" ]; then
  handoff_append "$dst" "STALE CLAIM BROKEN by $SESSION (was '$owner'). $NOTE"
else
  what="released to $DEST/"
  [ "$DEST" != "review" ] || what="$what (round $rounds)"
  [ -z "$CLAIMED_AS" ] || what="$what, claimed as '$CLAIMED_AS'"
  [ -z "$MERGED" ] || what="$what; merged card/$ID as \`$MERGED_SHORT\` on $MERGED_MAIN (merge-card.sh)"
  handoff_append "$dst" "$what. ${NOTE:-}"
fi

kr_git add -- "$dst"
kr_commit_paths "release($ID): -> $DEST ($SESSION)" "$src" "$dst"

kr_publish "the release of '$ID'"           # releases do not race: only the holder releases
ok "released $ID -> $DEST/"
[ "$DEST" = "done" ] && say "next: factory/scripts/cleanup.sh --card $ID --apply"
exit 0
