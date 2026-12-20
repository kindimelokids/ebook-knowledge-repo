#!/usr/bin/env bash
# Move a claimed card to its next column. Only the claim holder may do this,
# unless the claim is stale and --force-stale is given.
# Valid sources: in-progress/, review/, and blocked/ (Amit resolved the blocker).
# Usage: release.sh <card-id> <todo|in-progress|review|blocked|done> [-m "note"] [options]
#   --external            blocked/ only: the card waits on something outside the factory
#   --force-stale         break a claim older than FACTORY_STALE_HOURS; needs -m
#   --claimed-as <name>   release your own card under the exact name in claimed_by
#   in-progress -> review       author work complete, awaiting a reviewer
#   review      -> in-progress  round-1 FAIL; author fixes Critical/High. Refused once
#                               both rounds are graded: split instead
#   review      -> done         PASS, split or accepted limitation recorded on the card
#   in-progress|review -> blocked   EXTERNAL dependency only (--external); never a
#                               review outcome — a failed round 2 splits instead,
#                               see split.sh and standards/review-loop.md
#   blocked     -> todo         the blocker is resolved; reason required; any session
#   in-progress|review -> todo  abandoned cleanly; claim dropped

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

[ $# -ge 2 ] || die "usage: release.sh <card-id> <todo|in-progress|review|blocked|done> [-m note] [--external] [--force-stale] [--claimed-as name]"
ID="$1"; DEST="$2"; shift 2
NOTE=""; FORCE_STALE=0; EXTERNAL=0; CLAIMED_AS=""
while [ $# -gt 0 ]; do
  case "$1" in
    -m) [ $# -ge 2 ] || die "-m needs a note: -m \"why\""; NOTE="$2"; shift 2 ;;
    --force-stale) FORCE_STALE=1; shift ;;
    --external) EXTERNAL=1; shift ;;
    --claimed-as) [ $# -ge 2 ] && [ -n "$2" ] || die "--claimed-as needs the name in claimed_by: --claimed-as '<name>'"
      CLAIMED_AS="$2"; shift 2 ;;
    *) die "unknown argument: $1" ;;
  esac
done
# An owner needs no force, and force has checks that an owner would skip.
[ -z "$CLAIMED_AS" ] || [ "$FORCE_STALE" -eq 0 ] || die "--claimed-as and --force-stale exclude each other: the first is for your own
  card under its earlier name, the second breaks somebody else's old claim"
case "$DEST" in todo|in-progress|review|blocked|done) ;; *) die "destination must be todo|in-progress|review|blocked|done" ;; esac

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

[ "$col" != "review" ] || require_countable_verdicts "$src"

# done/ is reached by passing review, or by a recorded split / accepted
# limitation — both of which are closures, not failures left hanging.
if [ "$DEST" = "done" ]; then
  [ "$col" = "review" ] || die "card '$ID' must pass through review/ before done/ (it is in $col/)"
  closing="$(last_verdict "$src")"
  card_closure "$src" >/dev/null || die "card '$ID' has no closing record. The last verdict on it: ${closing:-none}.
  If the review passed, paste the reviewer's verdict block into the card's
  '## Review' section, under its '- Round N:' line, so that the first verdict there is
  this, with nothing else on that line:
VERDICT: PASS
  If round 2 failed, run:
    factory/scripts/split.sh $ID <slug-per-surviving-finding>
  See factory/standards/review-loop.md#the-verdict"
fi

# Two rounds per card, counted on the card. A round that ends without a PASS or
# FAIL (the reviewer could not grade it, or the card was abandoned first) was not
# spent, so it is given back. But "no verdict here" can also mean a FAIL that is not
# pasted, or not where the scripts read it, and giving that round back would allow a
# third. So a card goes back to its author only with a record, and text that looks
# like an unread verdict stops every move. Once both are graded the only ways out are done/ and
# split.sh, which works from review/; leaving review/ any other way would strand
# the card, since no third round can start.
rounds="$(fm_get "$src" review_round)"; [ -n "$rounds" ] || rounds=0
rounds_before="$rounds"
case "$rounds" in *[!0-9]*) die "card '$ID' has a review_round that is not a number: '$rounds'" ;; esac
no_third_round="card '$ID' has used both review rounds, and there is no third.
  Split what still fails into its own card; the rest of this one closes:
    factory/scripts/split.sh $ID <slug-per-surviving-finding>
  See factory/standards/review-loop.md#the-split"
back=""
if [ "$col" = "review" ] && [ "$DEST" != "done" ] && [ "$rounds" -gt 0 ]; then
  case "$(this_rounds_verdict "$src")" in
    PASS|FAIL) [ "$rounds" -lt "$MAX_ROUNDS" ] || die "$no_third_round" ;;
    BLOCKED) rounds=$((rounds-1)) ;;
    *)
      if [ "$DEST" = "in-progress" ] || unread_verdicts "$src"; then
        die "no verdict for round $rounds can be read on card '$ID'.
  If it was graded, paste the reviewer's block under its own '- Round $rounds:' line, with
  the verdict alone on its line, in a fence longer than any inside it. Check the block of
  the round before too: one that is not closed hides what follows.
  If nobody graded it, write this under that line instead, and the round is given back:
VERDICT: BLOCKED
  Commit and push the card, then release again. See factory/standards/review-loop.md#the-verdict"
      fi
      back="round $rounds has no verdict on this card and is given back. "
      warn "${back}If it was graded, the verdict belongs on the card."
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
  case "$NOTE" in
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

dst="$BOARD/$DEST/$ID.md"
kr_git mv "$src" "$dst"
fm_set "$dst" status "$DEST"
[ "$rounds" = "${rounds_before:-0}" ] || fm_set "$dst" review_round "$rounds"
[ "$DEST" != "review" ] || fm_set "$dst" review_records "$(review_records "$dst")"
if [ "$DEST" = "todo" ]; then                 # back to the pool: drop the claim
  fm_set "$dst" claimed_by ""
  fm_set "$dst" claimed_at ""
fi
if [ "$col" = "blocked" ]; then
  handoff_append "$dst" "UNBLOCKED by $SESSION. $NOTE"
elif [ "$FORCE_STALE" -eq 1 ] && [ "$owner" != "$SESSION" ]; then
  handoff_append "$dst" "STALE CLAIM BROKEN by $SESSION (was '$owner'). $back$NOTE"
else
  what="released to $DEST/"
  [ "$DEST" != "review" ] || what="$what (round $rounds)"
  [ -z "$CLAIMED_AS" ] || what="$what, claimed as '$CLAIMED_AS'"
  handoff_append "$dst" "$what. $back${NOTE:-}"
fi

kr_git add -- "$dst"
kr_commit_paths "release($ID): -> $DEST ($SESSION)" "$src" "$dst"

kr_publish "the release of '$ID'"           # releases do not race: only the holder releases
ok "released $ID -> $DEST/"
[ "$DEST" = "done" ] && say "next: factory/scripts/cleanup.sh --card $ID --apply"
exit 0
