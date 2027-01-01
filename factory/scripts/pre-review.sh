#!/usr/bin/env bash
# Run before release.sh: catches, mechanically, the defects that most often fail a code
# card's round 1, runs the card's own tests, and writes the Pre-flight's AC table from them.
# The review stays as strict as before; this only spares it the easy ones.
# Usage: pre-review.sh <card-id> <app-worktree> [--tests] [--write] [--runner '<command>']
#   --tests  also run the card's tests (t), one file at a time, and print the AC table
#   --runner the command that runs one test file, its path appended (default below)
#   --write  --tests, then write the result into the card's Pre-flight section, between
#            "<!-- pre-review.sh: begin" and "<!-- pre-review.sh: end -->" (a block written
#            earlier is replaced), and add a handoff line. Only a card in in-progress/. Once,
#            it also writes a Self-review block (one unticked line per class of the table in
#            standards/review-lessons.md, between "<!-- self-review: begin" and "<!-- self-review:
#            end -->"; a later --write leaves it and its ticks alone). It commits nothing: fill
#            every "?" in the table, tick the checklist line, commit.
# Exit 0: every check passed. 1: a check failed (each failure is named). 2: bad usage or
# something that could not be read (no such card, not a git worktree, no main branch).
# Checks, on the diff <base>...HEAD of the worktree. The base is the app's main branch, or on a
# split-code chain card the chain's tip, as `chain.sh --tip <card-id>` names it, so the parent's
# commits are not read as this card's (a chain whose tip chain.sh cannot name: exit 2).
# A chain card whose branch merged origin/master after that tip (the start brief's way to update a branch):
# the merge's side (every commit reachable from the last main commit the branch holds) is left out of (a),
# (b), (c), (d), the review tier, the card's tests and the AC evidence: only a file one of the card's own
# commits touched is read, (c) walks only its own commits, and a NOTE line says it. A card in no chain, and
# a chain card that never merged master, are read as before. A merge commit's own changes count as the
# card's when its result for a file is not what a clean 3-way merge of its parents gives (a hand-resolved conflict,
# a file added in it). Known limit: a hunk master made in a file the card also changed is still read as the card's.
#   (a) every changed file lies under one of the card's `modules:` (module_overlap's rule; a
#       module written "ebook-app/<path>" is read as "<path>"); a package-lock.json is under
#       the module that declares the package.json of its own directory
#   (b) no line added under src/ builds a `new URL('./...` or `new URL('../...` (any quote,
#       spaces and line breaks allowed) in a file that uses import.meta.url: the bundler
#       reads that as an asset to resolve. Comments are not read (line and block, also after
#       code), nor is code already on main. Every line a hit starts on is named
#   (c) tests came first: a commit that touches only test files precedes the first commit
#       that touches src/ (tests/PENDING does not count as a test file), or a card in
#       `depends_on:` that is done and has `agent: test-writer` put the tests on main
#   (d) no `.only(`, `.skip(`, `.todo(`, `.only.each`-style call, `{ only: true }`-style
#       option, TODO or FIXME is added under src/, test/ or tests/
#   (e) `git status --porcelain` is empty
# Warnings, printed as "WARN" and never a failure:
#   (m) the diff changes a file under src/ or factory/scripts/ and no line of the card's Pre-flight starts "- Mutant:"
#       (standards/review-lessons.md, Self-run mutants)
#   (s) with --write: review-lessons.md is missing or has no class rows, so no Self-review block
#   (t) with --tests: each of the card's tests passes. The card's tests are the test files
#       ("*.test.*", "*.spec.*") at HEAD that the diff changed, that lie under a module in
#       `modules:`, or that reach such a module (lib.sh's app_tests_reaching: by its path, as
#       an import of src/modules/orders/x.ts reaches src/modules/orders; through helpers and
#       support.ts; or through the running app, for src/app and modules with a .tsx file),
#       less any under a directory tests/PENDING lists. They run with --runner (default the
#       app's runner, `node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1`)
#       and the file's path after it, from the worktree's root. The full suite runs in CI on
#       the branch before review, and on the merge in merge-card.sh (definition-of-done.md).
# Always printed, never a failure: the card's tests (TESTS) and the review tier (REVIEW), by the
# rule of review-loop.md, Review depth: "full" if a changed path, a module or the card's title
# holds a word for money or deletion (effort xhigh: XHIGH_RE), if a changed path or module is one
# that holds money or deletion (xhigh: XHIGH_MODULES_RE) or one always reviewed in full (high:
# FULL_MODULES_RE), if they hold a word for auth, admin, an
# account, a secret or a migration (high: FULL_RE), or if over LIGHT_MAX_LINES lines of
# non-test files changed (high); else "light" (effort medium).
# The AC table: one row per "AC<n>" in the card's Acceptance criteria. Its evidence is each test
# (it/test/describe) in the card's tests whose name holds that id and that is the card's own: a
# line its commits added or changed, or a name with the card's short id ("p6-f02-18" of
# "p6-f02-18-author-name"; when any test names it, only those). Each comes with file:line, its
# file's result and the commit of the line. Met is "yes" only if such a test's file passed, "no" if
# all failed, and "?" with no evidence if no such test names it: the author fills that in.
# The app's main branch is the one chain_main finds (FACTORY_APP_MAIN, else origin's HEAD).
# Paths are read as they are (core.quotepath=off): a non-ASCII name or one with a space.
# It fetches only on a chain card (chain.sh --tip fetches origin), and writes nothing but the
# card, with --write: its git runs with --no-optional-locks, so the worktree's index is not
# refreshed (lib.sh and chain.sh read only commits and refs).

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

LIGHT_MAX_LINES=200     # review-loop.md, Review depth: "200 changed source lines"
usage() { printf "usage: pre-review.sh <card-id> <app-worktree> [--tests] [--write] [--runner '<command>']\n" >&2; exit 2; }
bad() { printf 'ERROR %s\n' "$*" >&2; exit 2; }
id=""; wt=""; RUN=0; WRITE=0
CARD_TESTS="node --import ./test/helpers/tsx-register.ts --test --test-concurrency=1"
while [ $# -gt 0 ]; do
  case "$1" in
    --tests) RUN=1 ;;
    --write) RUN=1; WRITE=1 ;;
    --runner) [ $# -ge 2 ] && [ -n "$2" ] || bad "--runner needs a command: --runner '<command>'"; CARD_TESTS="$2"; shift ;;
    -*) usage ;;
    *) if [ -z "$id" ]; then id="$1"; elif [ -z "$wt" ]; then wt="$1"; else usage; fi ;;
  esac
  shift
done
[ -n "$id" ] && [ -n "$wt" ] || usage

loc="$(card_path "$id")" || bad "no card '$id' on the board"
card="${loc#*:}"
[ "$WRITE" -eq 0 ] || [ "${loc%%:*}" = in-progress ] \
  || bad "--write fills the Pre-flight of a card in in-progress/; '$id' is in ${loc%%:*}/"
[ "$WRITE" -eq 0 ] || grep -q '^## Pre-flight' "$card" \
  || bad "card '$id' has no '## Pre-flight' section to write into (factory/templates/task-card.md has one)"
[ -d "$wt" ] && git -C "$wt" rev-parse --git-dir >/dev/null 2>&1 || bad "'$wt' is not a git worktree"
# A path with a non-ASCII byte (₹) is printed as it is; no optional lock, so the index is not refreshed.
g() { git --no-optional-locks -C "$wt" -c core.quotepath=off "$@"; }
CHAIN_REPO="$wt"
base="$(chain_main)" || bad "no main branch found in '$wt': set FACTORY_APP_MAIN"
chain_has_ref "$base" || bad "'$base' does not exist in '$wt'"

TMPD="$(mktemp -d)" || bad "cannot make a temp directory"
trap 'rm -rf "$TMPD"' EXIT
# A split-code chain card's diff starts at the chain's tip: its parent's commits are not on main.
main="$base"
rc=0; tip="$(FACTORY_APP_ROOT="$wt" "$(dirname "${BASH_SOURCE[0]}")/chain.sh" --tip "$id" 2>"$TMPD/chain")" || rc=$?
case "$rc" in
  0) base="$tip"; chain_has_ref "$base" || bad "chain.sh --tip $id named '$base', which does not exist in '$wt'" ;;
  3) ;;                          # in no chain: main
  *) bad "chain.sh --tip $id could not name the chain's tip, so the card's own diff cannot be read: $(sed '1s/^FAIL //' "$TMPD/chain")" ;;
esac
# merge_differs <merge commit> <file>: 0 if the merge's result for the file is not what a clean 3-way merge gives:
# ours = the first parent, then each other parent in turn with the merge-base of the two as base (git merge-file, as
# an octopus does). A conflict in that merge, or a file only some of the three hold and not merged by the rule
# "the side that changed it wins", counts as the card's too: its resolution is the card's work.
merge_differs() {
  local mc="$1" f="$2" cur b sb st p n=0
  cur="$(g rev-parse -q --verify "$mc^1:$f" 2>/dev/null || true)"
  for p in $(g rev-list --parents -n 1 "$mc" | cut -d' ' -f3-); do
    n=$((n+1))
    b="$(g merge-base "$mc^1" "$p" 2>/dev/null || true)"
    [ -n "$b" ] || return 0
    sb="$(g rev-parse -q --verify "$b:$f" 2>/dev/null || true)"
    st="$(g rev-parse -q --verify "$p:$f" 2>/dev/null || true)"
    if [ -n "$cur" ] && [ -n "$sb" ] && [ -n "$st" ] && [ "$cur" != "$sb" ] && [ "$st" != "$sb" ] && [ "$cur" != "$st" ]; then
      g cat-file blob "$cur" > "$TMPD/mo"; g cat-file blob "$sb" > "$TMPD/mb"; g cat-file blob "$st" > "$TMPD/mt"
      if git merge-file -p "$TMPD/mo" "$TMPD/mb" "$TMPD/mt" > "$TMPD/mr" 2>/dev/null; then cur="$(git hash-object "$TMPD/mr")"; else return 0; fi
    elif [ "$cur" = "$sb" ]; then cur="$st"        # the card's side did not change it: master's side wins
    elif [ "$st" = "$sb" ] || [ "$cur" = "$st" ]; then :
    else return 0; fi                               # changed differently, a file added or deleted on both sides
  done
  [ "$n" -gt 0 ] || return 0
  [ "$cur" != "$(g rev-parse -q --verify "$mc:$f" 2>/dev/null || true)" ]
}
# The card's own range. A chain card that merged origin/master after its tip: the merge's side (every commit
# reachable from the last main commit the branch holds, M) is not the card's, so its commits and files are left
# out. DIFFR is the diff's range, OWN the commits it walks; both are the plain ones when no master was merged.
DIFFR=("$base...HEAD"); OWN=("$base..HEAD"); M=""
if [ "$rc" -eq 0 ]; then
  M="$(g merge-base HEAD "$main" 2>/dev/null || true)"
  if [ -n "$M" ] && ! g merge-base --is-ancestor "$M" "$base" 2>/dev/null; then DIFFR=("$base" HEAD); OWN=(HEAD "^$base" "^$M"); else M=""; fi
fi
LOG="$TMPD/out"; : > "$LOG"
fails=0
emit() { printf '%s\n' "$1"; printf '%s\n' "$1" >> "$LOG"; }    # printed, and kept for --write
pass() { emit "PASS ($1) $2"; }
flag() { emit "FAIL ($1) $2"; fails=$((fails+1)); }
short() { g rev-parse --short "$1"; }

changed="$(g diff --name-only --no-renames "${DIFFR[@]}")"
# With master merged, only a file one of the card's own commits touched is the card's (the diff from the tip also holds master's).
if [ -n "$M" ]; then
  { g log --no-merges --format= --name-only --no-renames "${OWN[@]}"
    # What a merge commit itself adds or resolves is the card's too: a file it changes against its first parent
    # whose result is not what a clean 3-way merge of its other parents gives (merge_differs).
    for mc in $(g rev-list --merges "${OWN[@]}"); do
      g diff --name-only --no-renames "$mc^1" "$mc" | while IFS= read -r mf; do
        [ -z "$mf" ] || ! merge_differs "$mc" "$mf" || printf '%s\n' "$mf"
      done
    done; } | sort -u > "$TMPD/ownfiles"
  changed="$(printf '%s\n' "$changed" | grep -Fxf "$TMPD/ownfiles" || true)"
fi
mods="$(fm_list "$card" modules)" || bad "the card's modules: list cannot be read"
# A card writes its modules as "<app name>/<path>"; the diff has paths from the app's root.
mods="$(printf '%s\n' "$mods" | sed "s|^$APP_NAME/||")"
# The same, one array item per line: an entry is never a glob ("[orderId]" is not "o" here).
mod_list=()
while IFS= read -r m; do [ -z "$m" ] || mod_list+=("$m"); done <<EOT
$mods
EOT
shown="$(printf '%s' "$mods" | tr '\n' ' ')"

emit "pre-review $id: $base...HEAD in $wt"
[ -z "$M" ] || emit "NOTE origin/master was merged (up to $(short "$M")): the files and commits of that merge are not read as the card's"

# (a) modules
n=0
while IFS= read -r f; do
  [ -n "$f" ] || continue
  ok=1
  # A lockfile goes with the package.json of its directory: a card that declares one has both.
  case "$f" in package-lock.json|*/package-lock.json) also="${f%package-lock.json}package.json" ;; *) also="" ;; esac
  for m in ${mod_list[@]+"${mod_list[@]}"}; do
    module_overlap "$f" "$m" && { ok=0; break; }
    [ -z "$also" ] || ! module_overlap "$also" "$m" || { ok=0; break; }
  done
  [ "$ok" -eq 0 ] || { flag a "$f is not under any of the card's modules (modules: ${shown:-none declared})"; n=$((n+1)); }
done <<EOT
$changed
EOT
[ "$n" -gt 0 ] || pass a "every changed file is under a declared module"

# (b) a relative new URL added in a changed src/ file that uses import.meta.url.
# The awk program blanks comments, then looks for the pattern across line breaks, and names
# each line a hit starts on when any line it spans was added. It prints nothing, and exits 1,
# when the file has no import.meta.url outside comments.
B_AWK='
BEGIN { n = split(added, a, ","); for (i = 1; i <= n; i++) isadd[a[i] + 0] = 1
        sq = "\047"; bt = sprintf("%c", 96)
        re = "new[[:space:]]+URL[[:space:]]*\\([[:space:]]*[" sq "\"" bt "]\\.\\.?/" }
{ line = $0; out = ""; q = ""; i = 1; len = length(line)
  while (i <= len) {
    c = substr(line, i, 1); d = substr(line, i, 2)
    if (inblock) { if (d == "*/") { inblock = 0; i += 2; out = out " " } else i++; continue }
    if (q != "") { out = out c; if (c == "\\") { out = out substr(line, i + 1, 1); i += 2; continue }
                   if (c == q) q = ""; i++; continue }
    if (d == "//") break
    if (d == "/*") { inblock = 1; i += 2; out = out " "; continue }
    if (c == sq || c == "\"" || c == bt) q = c
    out = out c; i++ }
  off[NR] = length(text) + 1; text = text out "\n"; last = NR }
END { if (text !~ /import\.meta\.url/) exit 1
      rest = text; base = 0
      while (match(rest, re)) {
        s = base + RSTART; e = s + RLENGTH - 1
        for (l = 1; l < last && off[l + 1] <= s; l++) ;
        for (m = l; m < last && off[m + 1] <= e; m++) ;
        for (k = l; k <= m; k++) if (k in isadd) { if (!(l in said)) print l; said[l] = 1; found = 1; break }
        base += RSTART; rest = substr(rest, RSTART + 1) }
      exit !found }'
n=0
while IFS= read -r f; do
  case "$f" in src/*) ;; *) continue ;; esac
  addl="$(g diff -U0 --no-renames "${DIFFR[@]}" -- "$f" | awk '
    /^@@ / { match($0, /\+[0-9]+(,[0-9]+)?/); r = substr($0, RSTART + 1, RLENGTH - 1)
             c = split(r, p, ","); from = p[1] + 0; cnt = (c > 1) ? p[2] + 0 : 1
             for (i = 0; i < cnt; i++) printf "%d,", from + i }')"
  at="$(g show "HEAD:$f" 2>/dev/null | awk -v added="$addl" "$B_AWK")" || continue
  while IFS= read -r l; do
    flag b "$f:$l adds a relative new URL(...) and the file uses import.meta.url: use join(dirname(fileURLToPath(import.meta.url)), ...)"
    n=$((n+1))
  done <<EOL
$at
EOL
done <<EOT
$changed
EOT
[ "$n" -gt 0 ] || pass b "no relative new URL with import.meta.url under src/"

# (c) tests first, or from a done test-writer card this card depends on
tw=""
for d in $(fm_list "$card" depends_on || true); do
  cp="$(card_path "$d")" || continue
  [ "${cp%%:*}" = done ] && [ "$(fm_get "${cp#*:}" agent)" = test-writer ] && { tw="$d"; break; }
done
seen_test_only=1; first_src=""; first_test=""
for c in $(g log --reverse --no-merges --format=%H "${OWN[@]}"); do
  # tests/PENDING lists tests still to pass: emptying it is not writing a test
  files="$(g diff-tree --no-commit-id --name-only --no-renames -r "$c" | grep -vx 'tests/PENDING' || true)"
  [ -n "$files" ] || continue
  if printf '%s\n' "$files" | grep -q '^src/'; then first_src="$c"; break; fi
  only=0
  while IFS= read -r f; do app_is_test "$f" || { only=1; break; }; done <<EOT
$files
EOT
  [ "$only" -ne 0 ] || { seen_test_only=0; [ -n "$first_test" ] || first_test="$c"; }
done
if [ -n "$tw" ]; then pass c "the failing tests came from $tw, a done test-writer card this card depends on"
elif [ -z "$first_src" ]; then pass c "no commit touches src/, so there is nothing the tests must precede"
elif [ "$seen_test_only" -eq 0 ]; then pass c "a test-only commit ($(short "$first_test")) precedes the first commit that touches src/ ($(short "$first_src"))"
else flag c "no commit touching only test files precedes the first commit that touches src/ ($(printf '%.7s' "$first_src")): commit the failing tests first (tests/PENDING does not count; tests a done test-writer card in depends_on put on main do)"; fi

# (d) skipped, exclusive or unfinished tests, TODO and FIXME added under src/ test/ tests/
dpaths=(src test tests); spaths=()
if [ -n "$M" ]; then
  dpaths=()
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    spaths+=("$f"); case "$f" in src/*|test/*|tests/*) dpaths+=("$f") ;; esac
  done <<EOT
$changed
EOT
fi
hits=""
# No path to read (a merged card with no own file under src/ test/ tests/): nothing to diff, and no "&&" list inside $( ): its status would abort under set -e.
if [ "${#dpaths[@]}" -gt 0 ]; then hits="$(g diff -U0 --no-renames "${DIFFR[@]}" -- "${dpaths[@]}" | awk '
  /^\+\+\+ / { f = substr($0, 7); sub(/\t$/, "", f); next }   # git ends a path with a space in a tab
  /^@@ / { match($0, /\+[0-9]+/); ln = substr($0, RSTART + 1, RLENGTH - 1) + 0; next }
  /^\+/ { line = substr($0, 2)
          if (line ~ /\.(only|skip|todo)[[:space:]]*(\(|\.each)|(^|[{,[:space:]])(only|skip|todo)[[:space:]]*:[[:space:]]*true|TODO|FIXME/) printf "%s:%d: %s\n", f, ln, line
          ln++ }')"; fi
if [ -n "$hits" ]; then
  while IFS= read -r h; do flag d "added $h"; done <<EOT
$hits
EOT
else pass d "no .only, .skip, .todo, only/skip/todo option, TODO or FIXME added under src/, test/ or tests/"; fi

# (e) clean tree
dirty="$(g status --porcelain)"
if [ -n "$dirty" ]; then
  while IFS= read -r h; do flag e "uncommitted: $h"; done <<EOT
$dirty
EOT
else pass e "the working tree is clean"; fi

# (m) self-run mutants (review-lessons.md, Self-run mutants): a card that changes code (src/ or factory/scripts/) lists them in its
# Pre-flight as "- Mutant: ..." lines. A warning, never a failure.
if printf '%s\n' "$changed" | grep -q -e '^src/' -e '^factory/scripts/' \
   && ! awk '/^## /{p=($0 ~ /^## Pre-flight/); next} p && /^[[:space:]]*- Mutant:/ {f=1} END {exit !f}' "$card"; then
  emit "WARN (m) the card changes code (src/ or factory/scripts/) and its Pre-flight lists no mutant: break your own code, then list each as '- Mutant: <file:line> <change>, killed by <test>' (factory/standards/review-lessons.md, Self-run mutants)"
fi
# (s) the Self-review block --write puts in the Pre-flight: one unticked line per class of review-lessons.md
LESSONS="$(dirname "${BASH_SOURCE[0]}")/../standards/review-lessons.md"
classes=""
[ -f "$LESSONS" ] && classes="$(awk -F'|' '/^## /{p=($0 ~ /^## The classes/); next}
  p && /^\| *[0-9]+ *\|/ { for (i = 2; i <= 4; i++) gsub(/^ +| +$/, "", $i); printf "- [ ] %s. %s: %s\n", $2, $3, $4 }' "$LESSONS")"
[ "$WRITE" -eq 0 ] || [ -n "$classes" ] \
  || emit "WARN (s) no class found in $LESSONS (section '## The classes'), so no Self-review block is written"

# (t) the card's tests: changed, under a module, or reaching a module; not pending
pending="$(g show HEAD:tests/PENDING 2>/dev/null | awk '!/^[[:space:]]*(#|$)/ { d = $1; sub(/\/+$/, "", d); print d }' || true)"
is_pending() { local d; for d in $pending; do case "$1" in "$d"/*) return 0 ;; esac; done; return 1; }
at_head="$(g ls-tree -r --name-only HEAD)"
{
  while IFS= read -r f; do
    [ -n "$f" ] && app_runnable_test "$f" || continue
    in_mod=1; for m in ${mod_list[@]+"${mod_list[@]}"}; do module_overlap "$f" "$m" && { in_mod=0; break; }; done
    if [ "$in_mod" -eq 0 ] || printf '%s\n' "$changed" | grep -qxF -- "$f"; then printf '%s\n' "$f"; fi
  done <<EOT
$at_head
EOT
  app_tests_reaching "$wt" HEAD ${mod_list[@]+"${mod_list[@]}"}
} | sort -u > "$TMPD/all"
# One path per line, so a path with a space stays one file; results are "<path><TAB>pass|fail".
tests=""; skipped=""
while IFS= read -r f; do
  [ -n "$f" ] || continue
  if is_pending "$f"; then skipped="$skipped $f"; else tests="$tests$f
"; fi
done < "$TMPD/all"
ntests="$(printf '%s' "$tests" | grep -c . || true)"
emit "TESTS (t) $ntests test file(s) are this card's:$(printf '%s' "$tests" | awk '{ printf " %s", $0 } END { if (!NR) printf " none" }')"
[ -z "$skipped" ] || emit "TESTS (t) skipped, under a directory tests/PENDING lists:$skipped"
npass=0; nfail=0; results=""
if [ "$RUN" -eq 1 ]; then
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    if ( cd "$wt" && bash -c "$CARD_TESTS \"\$1\"" _ "$f" ) > "$TMPD/run" 2>&1 </dev/null; then
      pass t "$f"; npass=$((npass+1)); results="$results$f	pass
"
    else
      flag t "$f failed: run it alone with: $CARD_TESTS $f"; nfail=$((nfail+1)); results="$results$f	fail
"
      tail -n 15 "$TMPD/run" | sed 's/^/    /'
    fi
  done <<EOT
$tests
EOT
  [ "$ntests" -gt 0 ] || pass t "no test file is this card's, so none ran"
fi

# The review tier (review-loop.md, Review depth): set by paths and size, not by the author.
# Light is the exception: any word or module below makes it full. The words are this
# project's own for money, deletion, access and secrets; the modules are always full,
# whatever the words. Light needs none of them and at most LIGHT_MAX_LINES source lines.
lc() { tr '[:upper:]' '[:lower:]'; }
XHIGH_RE='₹|(^|[^a-z])(pay|pays|paid|paying|unpaid|payments?|pric(e|es|ed|ing)|quot(e|es|ed|ing)|buy|buys|buying|bought|credits?|credited|charg(e|es|ed|ing)|amounts?|rupees?|payouts?|refunds?|refunded|refunding|billing|metering|invoic[a-z]*|chargebacks?|razorpay|webhooks?|buyers?|payers?|prepaid|repaid|refundable|debit(s|ed)?|checkout|purchas(e|es|ed|ing)|balances?|spen(d|ds|t|ding)|dollars?|paise|currenc(y|ies)|usd|inr|costs?|owed|settl(e|es|ed|ing|ement|ements)|tax(es)?|subscriptions?|cents?|fees?|wallets?|mandat(e|es|ed|ing)|renewals?|gst|discount(s|ed|ing)?|delet[a-z]*|eras[a-z]*|purg[a-z]*|forget[a-z]*|gdpr|remov[a-z]* (a |an |the |every |all |their )?users?)([^a-z]|$)'
FULL_RE='(^|[^a-z])(auth|authn|authz|authenticat[a-z]*|authori[sz][a-z]*|admin[a-z]*|log-?in|log-?out|sign[- ]?(in|out|up)|passwords?|tokens?|secrets?|roles?|permissions?|sessions?|accounts?|migrat[a-z]*)([^a-z]|$)|\.sql$|(^|/)db(/|$)'
# Modules that hold money or deletion, from the module map and the app (p0f-67.f1): xhigh, whatever the words.
XHIGH_MODULES_RE='(^|/)src/modules/(orders|catalog|ledger|edits|fixes|account-closure|library|blob-store)(/|$)|(^|/)src/app/(new|orders)(/|$)'
FULL_MODULES_RE='(^|/)src/app/api(/|$)|(^|/)(admin|billing|payments?|accounts?|auth)(/|$)'
names="$(printf '%s\n%s\n' "$changed" "$mods" | sed '/^$/d')"
title="$(fm_get "$card" title)"
srclines=0
if [ -z "$M" ] || [ "${#spaths[@]}" -gt 0 ]; then srclines="$(g diff --numstat --no-renames "${DIFFR[@]}" ${spaths[@]+-- "${spaths[@]}"} | awk -F '\t' '
  $3 ~ /^(test|tests|demo\/test)\// || $3 ~ /\.(test|spec)\./ || $3 ~ /\/__tests__\// { next }
  $1 ~ /^[0-9]+$/ { n += $1 + $2 } END { print n + 0 }')"; fi
hit() { { printf '%s\n' "$names" | lc | grep -E "$1" | sed -n 1p; printf '%s\n' "$title" | lc | grep -qE "$1" && echo "the title" || true; } | sed -n 1p; }
x="$(hit "$XHIGH_RE" || true)"; f="$(hit "$FULL_RE" || true)"
xm="$({ printf '%s\n' "$names" | lc | grep -E "$XHIGH_MODULES_RE" || true; } | sed -n 1p)"
fm="$({ printf '%s\n' "$names" | lc | grep -E "$FULL_MODULES_RE" || true; } | sed -n 1p)"
if [ -n "$x" ]; then tier="full (effort xhigh)"; why="money or deletion: $x"
elif [ -n "$xm" ]; then tier="full (effort xhigh)"; why="a module that holds money or deletion, always reviewed in full: $xm"
elif [ -n "$fm" ]; then tier="full (effort high)"; why="a module always reviewed in full: $fm"
elif [ -n "$f" ]; then tier="full (effort high)"; why="auth, admin, account, secret or migration: $f"
elif [ "$srclines" -gt "$LIGHT_MAX_LINES" ]; then tier="full (effort high)"; why="$srclines changed source lines, over $LIGHT_MAX_LINES"
else tier="light (effort medium)"; why="$srclines changed source lines (at most $LIGHT_MAX_LINES), no money, deletion, auth, admin, secret or migration word or module"; fi
emit "REVIEW $tier: $why"

if [ "$fails" -gt 0 ]; then verdict="FAIL pre-review $id: $fails problem(s)"; else verdict="OK pre-review $id: all checks passed"; fi
emit "$verdict"
summary="${verdict%% *},${verdict#*:}"          # "OK, all checks passed" or "FAIL, 2 problem(s)"
[ "$RUN" -eq 1 ] || { [ "$fails" -eq 0 ] || exit 1; exit 0; }

# The Pre-flight block: what the run shows, and the AC table from it. Nothing is ticked
# without a passing test that names the criterion.
acs="$(awk '/^## /{p=($0 ~ /^## Acceptance criteria/); next}
  p && match($0, /^[[:space:]]*- \[[ xX]\][[:space:]]+AC[0-9]+[a-z]?/) { s = substr($0, RSTART, RLENGTH); sub(/.*[[:space:]]/, "", s); print s }' "$card")"
# The card's own evidence: a test this card's commits added or changed, or one whose name holds the
# card's short id ("p6-f02-18" of "p6-f02-18-author-name"); if any names that id, only those.
mine="$(g rev-list "${OWN[@]}")"
cid="$(printf '%s' "$id" | sed -E 's/^(p[0-9]+-f[0-9]+-[0-9]+[a-z]?)-.*/\1/')"
evidence() { # evidence <AC id> -> "file:line<TAB>name" per test that names it
  local f
  while IFS= read -r f; do
    [ -n "$f" ] || continue
    g show "HEAD:$f" 2>/dev/null | awk -v f="$f" -v id="$1" '
      BEGIN { sq = "\047"; bt = sprintf("%c", 96) }
      /(^|[^A-Za-z0-9_.])(it|test|describe)(\.[a-z]+)*[[:space:]]*\(/ {
        if (!match($0, "(^|[^A-Za-z0-9])" id "([^0-9A-Za-z]|$)")) next
        s = $0; if (!match(s, "\\([[:space:]]*[\"" sq bt "]")) next
        q = substr(s, RSTART + RLENGTH - 1, 1); s = substr(s, RSTART + RLENGTH); name = ""
        for (k = 1; k <= length(s); k++) { ch = substr(s, k, 1)
          if (ch == "\\") { name = name substr(s, k + 1, 1); k++; continue }
          if (ch == q) break
          name = name ch }
        gsub(/\|/, "\\|", name); gsub(bt, sq, name)
        printf "%s:%d\t%s\n", f, NR, name }'
  done <<EOT
$tests
EOT
}
{
  printf -- '- pre-review %s at `%s` (base `%s`), %s: %s. Review tier: %s: %s.\n' \
    "$id" "$(short HEAD)" "$(short "$base")" "$(today)" "$summary" "$tier" "$why"
  printf '  The card'"'"'s tests (`pre-review.sh --tests`): %s file(s), %s pass, %s fail' "$ntests" "$npass" "$nfail"
  printf '%s' "$results" | awk -F '\t' 'NF { printf "%s `%s` %s", (n++ ? "," : ":"), $1, $2 } END { print "." }'
  printf '\n  | AC | Evidence (file:line or command) | Met? |\n  |---|---|---|\n'
  for a in $acs; do
    ev=""; met="?"; : > "$TMPD/ev"
    while IFS="$(printf '\t')" read -r at name; do
      [ -n "$at" ] || continue
      c="$(g blame -L "${at##*:},${at##*:}" --porcelain HEAD -- "${at%:*}" 2>/dev/null | sed -n '1s/ .*//p' || true)"
      own=0; case "$name" in *"$cid"*) own=1 ;; esac
      [ "$own" -eq 1 ] || { [ -n "$c" ] && printf '%s\n' "$mine" | grep -qx -- "$c"; } || continue
      printf '%s\t%s\t%s\t%s\n' "$own" "$at" "$c" "$name" >> "$TMPD/ev"
    done <<EOT
$(evidence "$a")
EOT
    want=0; ! grep -q '^1' "$TMPD/ev" || want=1
    while IFS="$(printf '\t')" read -r own at c name; do
      [ "$own" -ge "$want" ] || continue
      r="$(printf '%s' "$results" | awk -F '\t' -v f="${at%:*}" '$1 == f { print $2 }')"
      if [ -n "$c" ]; then c="$(short "$c")"; else c="?"; fi
      ev="$ev${ev:+; }\`$at\` $name ($r, $c)"
      if [ "$r" = pass ]; then met=yes; elif [ "$met" != yes ]; then met=no; fi
    done < "$TMPD/ev"
    printf '  | %s | %s | %s |\n' "$a" "${ev:-?}" "$met"
  done
  printf '\n  ```\n'; sed 's/^/  /' "$LOG"; printf '  ```\n'
} > "$TMPD/block"
printf '\n'; cat "$TMPD/block"

if [ "$WRITE" -eq 1 ]; then
  # The Self-review block, written once at the end of the Pre-flight section: a later --write keeps the author's ticks.
  if [ -n "$classes" ] && ! grep -q '^<!-- self-review: begin' "$card"; then
    { printf '%s\n' "<!-- self-review: begin. Written once by pre-review.sh --write from factory/standards/review-lessons.md -->" \
        "Self-review (\`factory/standards/review-lessons.md\`): tick each class once checked, or say on its line why it cannot apply." \
        "$classes" \
        "  Mutants, one line each: \`- Mutant: <file:line> <change>, killed by <test file:line>\`." \
        "<!-- self-review: end -->"; } > "$TMPD/sr"
    awk -v blk="$TMPD/sr" '
      function put() { while ((getline l < blk) > 0) print l; close(blk); done = 1 }
      /^## / { if (inpf && !done) { put(); print "" } inpf = ($0 ~ /^## Pre-flight/) }
      { print }
      END { if (!done) { print ""; put() } }' "$card" > "$TMPD/card"
    cat "$TMPD/card" > "$card"
  fi
  # Replace the block written before, or put it at the end of the Pre-flight section.
  awk -v blk="$TMPD/block" '
    function put() { print "<!-- pre-review.sh: begin. Written by pre-review.sh --write; fill every ? by hand -->"
                     while ((getline l < blk) > 0) print l; close(blk); print "<!-- pre-review.sh: end -->"; done = 1 }
    /^<!-- pre-review.sh: begin/ { skip = 1; next }
    skip { if (/^<!-- pre-review.sh: end -->/) { skip = 0; after = 1 } next }
    after { after = 0; if ($0 == "") next }          # the blank line put() wrote after it
    /^## / { if (inpf && !done) { put(); print "" } inpf = ($0 ~ /^## Pre-flight/) }
    { print }
    END { if (!done) { print ""; put() } }' "$card" > "$TMPD/card"
  cat "$TMPD/card" > "$card"
  handoff_append "$card" "pre-review at \`$(short HEAD)\`: $summary; the card's tests $npass pass, $nfail fail; review tier $tier."
  say "wrote the Pre-flight block and a handoff line into $card; fill every ?, tick the checklist line, commit"
fi
[ "$fails" -eq 0 ] || exit 1
