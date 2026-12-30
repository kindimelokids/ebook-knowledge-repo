#!/usr/bin/env bash
# Is the ebook-app/tests/PENDING rule kept? (p0f-63-test-first-branches-merge-with-implementer.m1-gathered)
# The rule: a test-first card puts its suite's directory on one line of tests/PENDING, naming the implementer
# cards that will pass it; each implementer card removes its own id; the line goes when no open id is left
# (definition-of-done.md §Per-card-kind gates, test-writer.md, implementer.md). Two things drift:
#   (a) a test-first card (agent: test-writer) whose diff adds a suite under tests/ with no line for that
#       directory, so master's `npm test` goes red when the card merges. The diff is `git diff <base>...<head>`
#       in the app repo, filtered to added files named *.test.ts; the lines are read at <head>. Directory
#       spelling is compared as written (case included), and a line for a parent directory covers a nested one.
#   (b) a line that still names a card in done/: its suite is skipped although that card has finished.
# (b) runs on every use, on origin/master's tests/PENDING; (a) runs when --card is given.
# LEFTOVERS held the two lines that predated the rule; their ids left tests/PENDING by
# p0f-63-test-first-branches-merge-with-implementer.m1-gathered.f1-clean-pending-leftovers,
# and a self-test keeps LEFTOVERS empty.
# It first proves on scratch copies that it catches each, then checks the real board and app.
# Usage: pending-rule.sh [--card <id> [--base <ref>] [--head <ref>]] [<knowledge-repo-dir>]
#   --base default origin/master; --head default card/<id> (local, else origin/). A merged card:
#   --base <merge>^1 --head <merge>. The app repo is $FACTORY_APP_ROOT, else ../ebook-app beside the repo.
# exit 0 = sound

set -uo pipefail
CARD=""; BASE=""; HEAD=""; ROOT=""
while [ $# -gt 0 ]; do
  case "$1" in
    --card) CARD="${2:-}"; shift 2 ;;
    --base) BASE="${2:-}"; shift 2 ;;
    --head) HEAD="${2:-}"; shift 2 ;;
    -*) echo "usage: pending-rule.sh [--card <id> [--base <ref>] [--head <ref>]] [<knowledge-repo-dir>]" >&2; exit 1 ;;
    *) ROOT="$1"; shift ;;
  esac
done
[ -n "$ROOT" ] || ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
APP="${FACTORY_APP_ROOT:-$(cd "$ROOT/.." && pwd)/ebook-app}"
# <dir>:<done card id> pairs exempt from (b); empty, and a self-test fails if any is added.
LEFTOVERS=''

# leftovers <label> <PENDING file> <knowledge-repo> <exempt pairs>: one line per id on a line of the file
# whose card is in done/ (board of project any), naming the card and the line.
leftovers() {
  local label="$1" file="$2" r="$3" exempt="$4" n=0 line dir id f
  [ -f "$file" ] || { echo "$label: $file: no such file"; return; }
  while IFS= read -r line || [ -n "$line" ]; do
    n=$((n+1))
    line="${line%$'\r'}"   # npm test splits on \r?\n, so a CRLF file is a valid PENDING
    set -f; set -- $line; set +f
    [ $# -gt 0 ] || continue
    case "$1" in "#"*) continue ;; esac
    dir="${1%/}"; shift
    for id in "$@"; do
      for f in "$r"/projects/*/board/done/"$id".md; do
        [ -f "$f" ] || continue
        case " $exempt " in *" $dir:$id "*) continue ;; esac
        echo "$label:$n: $dir names $id, a card in done/ (remove the id; delete the line if no open id is left)"
      done
    done
  done < "$file"
}
# uncovered <app repo> <base> <head> <card id> <knowledge-repo>: one line per directory under tests/ that
# the card's diff adds a *.test.ts suite to with no line in tests/PENDING at <head>. Only a card whose
# `agent:` is test-writer is checked; a card not on the board is a defect.
uncovered() {
  local app="$1" base="$2" head="$3" id="$4" r="$5" card="" f agent="" files dir seen="" l d cov
  for f in "$r"/projects/*/board/*/"$id".md; do [ -f "$f" ] && card="$f" && break; done
  [ -n "$card" ] || { echo "$id: not on the board"; return; }
  agent="$(sed -n '2,/^---$/{s/^agent:[[:space:]]*//p;}' "$card" | head -1)"
  [ "$agent" = test-writer ] || return 0
  files="$(git -C "$app" diff --name-only --no-renames --diff-filter=A "$base...$head" -- tests 2>/dev/null)" \
    || { echo "$id: cannot read the diff $base...$head in $app"; return; }
  if [ -z "$files" ] && git -C "$app" merge-base --is-ancestor "$head" "$base" 2>/dev/null; then
    echo "$id: $head is already in $base, so the diff $base...$head is empty and checked nothing; for a merged card use --base <merge>^1 --head <merge>"
    return
  fi
  local pend; pend="$(git -C "$app" show "$head:tests/PENDING" 2>/dev/null | awk '!/^[[:space:]]*(#|$)/{print $1}' | sed 's|/$||')"
  printf '%s\n' "$files" | grep -E '\.test\.ts$' | while IFS= read -r f; do
    dir="$(dirname "$f")"
    case " $seen " in *" $dir "*) continue ;; esac
    seen="$seen $dir"
    cov=no
    while IFS= read -r l; do
      [ -n "$l" ] || continue
      case "$dir" in "$l"|"$l"/*) cov=yes ;; esac
    done <<EOP
$pend
EOP
    [ "$cov" = yes ] || echo "$id: the diff adds a suite under $dir ($f) with no line for $dir in tests/PENDING"
  done
}

fail=0
# app_fetch <app repo>: fetch origin without a prompt or a stall (no passphrase, no host-key question),
# keeping the repo's own ssh command ($GIT_SSH_COMMAND, else core.sshCommand, else ssh; a lone $GIT_SSH is git's)
app_fetch() {
  local ssh="${GIT_SSH_COMMAND:-$(git -C "$1" config core.sshCommand)}"
  if [ -z "$ssh" ] && [ -n "${GIT_SSH:-}" ]; then   # a lone GIT_SSH: git picks its ssh; only the prompt is turned off
    GIT_TERMINAL_PROMPT=0 git -C "$1" fetch -q origin
    return
  fi
  GIT_TERMINAL_PROMPT=0 GIT_SSH_COMMAND="${ssh:-ssh} -o BatchMode=yes -o ConnectTimeout=20" git -C "$1" fetch -q origin
}
# expect <label> <defects> <want>: want is `none`, or `only:<ERE>`: at least one defect, and every
# defect line matches the ERE, so a self-test passes only for the defect it plants.
expect() {
  local ok=no
  case "$3" in
    none) [ -z "$2" ] && ok=yes ;;
    only:*) [ -n "$2" ] && ! printf '%s\n' "$2" | grep -q -v -E -- "${3#only:}" && ok=yes ;;
    *) echo "FAIL $1: unknown want '$3'"; fail=1; return ;;
  esac
  if [ "$ok" = yes ]; then echo "ok   $1"
  else fail=1; echo "FAIL $1 (want $3)"; [ -z "$2" ] || printf '%s\n' "$2" | sed 's/^/     /'; fi
}

# --- self-test on scratch copies -------------------------------------------------
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
export GIT_AUTHOR_NAME=test GIT_AUTHOR_EMAIL=test@example.invalid GIT_COMMITTER_NAME=test GIT_COMMITTER_EMAIL=test@example.invalid
B=projects/p/board
# kr <dir>: a scratch knowledge repo: open cards `open-1`, `open-2`; done cards `done-1`, `done-2`;
# a test-first card `tf-1` (agent: test-writer) and an implementer card `impl-1`.
kr() {
  mkdir -p "$1/$B/done" "$1/$B/todo" "$1/$B/in-progress"
  : > "$1/$B/todo/open-1.md"; : > "$1/$B/in-progress/open-2.md"
  : > "$1/$B/done/done-1.md"; : > "$1/$B/done/done-2.md"
  printf -- '---\nid: tf-1\nagent: test-writer\n---\n' > "$1/$B/in-progress/tf-1.md"
  printf -- '---\nid: impl-1\nagent: implementer\n---\n' > "$1/$B/in-progress/impl-1.md"
}
HDR='# header line
# another header line
'
pend() { printf '%s%s' "$HDR" "$1" > "$2"; }   # pend <lines> <file>

kr "$T/kr"
# --- (b) a line naming a done card
pend 'tests/s1  open-1 open-2
tests/s2  open-2
' "$T/p-ok"
expect "self-test (b): lines naming open cards only pass"                    "$(leftovers "x" "$T/p-ok" "$T/kr" "")" none
pend '' "$T/p-empty"
expect "self-test (b): a PENDING with only a header passes"                  "$(leftovers "x" "$T/p-empty" "$T/kr" "")" none
pend 'tests/s1  open-1 done-1
' "$T/p-b1"
expect "self-test (b): a line naming a done card fails, naming card and line" "$(leftovers "x" "$T/p-b1" "$T/kr" "")" \
  'only:^x:3: tests/s1 names done-1, a card in done/ \(remove the id; delete the line if no open id is left\)$'
pend 'tests/s1  open-1
tests/s2  done-1 done-2 open-2
' "$T/p-b2"
expect "self-test (b): every done id on a line is named, on the right line"   "$(leftovers "x" "$T/p-b2" "$T/kr" "")" \
  'only:^x:4: tests/s2 names done-[12], a card in done/ .*$'
got="$(leftovers "x" "$T/p-b2" "$T/kr" "" | wc -l | tr -d ' ')"
expect "self-test (b): two done ids on one line give two defects"            "$([ "$got" = 2 ] || echo "got $got defect lines, not 2")" none
pend 'tests/s1  open-1 done-1
' "$T/p-b3"
expect "self-test (b): a listed leftover is accepted"                        "$(leftovers "x" "$T/p-b3" "$T/kr" "tests/s1:done-1")" none
expect "self-test (b): a leftover does not cover the same id on another dir"  "$(leftovers "x" "$T/p-b3" "$T/kr" "tests/s9:done-1")" \
  'only:^x:3: tests/s1 names done-1, a card in done/ '
expect "self-test (b): a leftover does not cover another id on its dir"       "$(leftovers "x" "$T/p-b3" "$T/kr" "tests/s1:done-2")" \
  'only:^x:3: tests/s1 names done-1, a card in done/ '
printf 'tests/s1  open-1\n  # indented comment done-1\n\n   \ntests/s2  open-2\n' > "$T/p-b4"
expect "self-test (b): comments and blank lines are not read"                 "$(leftovers "x" "$T/p-b4" "$T/kr" "")" none
printf '# header\r\ntests/s1  open-1 done-1\r\ntests/s2  done-2\r\n' > "$T/p-crlf"
expect "self-test (b): CRLF line endings do not hide a done id in last position" "$(leftovers "x" "$T/p-crlf" "$T/kr" "")" \
  'only:^x:[23]: tests/s[12] names done-[12], a card in done/ '
got="$(leftovers "x" "$T/p-crlf" "$T/kr" "" | wc -l | tr -d ' ')"
expect "self-test (b): CRLF endings give one defect per done id"                "$([ "$got" = 2 ] || echo "got $got defect lines, not 2")" none
expect "self-test (b): a missing PENDING file fails"                         "$(leftovers "x" "$T/none" "$T/kr" "")" \
  'only:^x: .*no such file'

# --- (a) a test-first card's diff
# app <dir> <PENDING lines>: a scratch app repo with commit `base`: tests/old/old.test.ts and a PENDING header
app() {
  mkdir -p "$1/tests/old"; git -C "$1" init -q -b master
  printf 'it\n' > "$1/tests/old/old.test.ts"; pend "$2" "$1/tests/PENDING"
  git -C "$1" add -A; git -C "$1" commit -q -m base; git -C "$1" branch base
}
# on <dir> <branch> <PENDING lines> <file>...: a branch from base adding files, and PENDING set to the lines
on() {
  local d="$1" b="$2" l="$3" f; shift 3
  git -C "$d" checkout -q -b "$b" base
  for f in "$@"; do mkdir -p "$d/$(dirname "$f")"; printf 'it\n' > "$d/$f"; done
  pend "$l" "$d/tests/PENDING"; git -C "$d" add -A; git -C "$d" commit -q -m "$b"
}
A="$T/app"; app "$A" ''
on "$A" ok     'tests/s1  impl-1
' tests/s1/a.test.ts
expect "self-test (a): a suite with its line passes"                         "$(uncovered "$A" base ok tf-1 "$T/kr")" none
on "$A" nol    '' tests/s1/a.test.ts
expect "self-test (a): a suite with no line fails, naming card and dir"       "$(uncovered "$A" base nol tf-1 "$T/kr")" \
  'only:^tf-1: the diff adds a suite under tests/s1 \(tests/s1/a\.test\.ts\) with no line for tests/s1 in tests/PENDING$'
on "$A" two    '' tests/s1/a.test.ts tests/s1/b.test.ts tests/s3/c.test.ts
got="$(uncovered "$A" base two tf-1 "$T/kr" | wc -l | tr -d ' ')"
expect "self-test (a): one defect per directory, not per file"               "$([ "$got" = 2 ] || echo "got $got defect lines, not 2")" none
on "$A" case   'tests/S1  impl-1
' tests/s1/a.test.ts
expect "self-test (a): a line spelled in another case does not count"         "$(uncovered "$A" base case tf-1 "$T/kr")" \
  'only:^tf-1: the diff adds a suite under tests/s1 '
on "$A" other  'tests/s2  impl-1
' tests/s1/a.test.ts
expect "self-test (a): a line for another directory does not count"           "$(uncovered "$A" base other tf-1 "$T/kr")" \
  'only:^tf-1: the diff adds a suite under tests/s1 '
on "$A" parent 'tests/s1  impl-1
' tests/s1/deep/a.test.ts
expect "self-test (a): a line for a parent directory covers a nested suite"   "$(uncovered "$A" base parent tf-1 "$T/kr")" none
on "$A" slash  'tests/s1/  impl-1
' tests/s1/a.test.ts
expect "self-test (a): a trailing slash on the line is allowed"               "$(uncovered "$A" base slash tf-1 "$T/kr")" none
on "$A" prefix 'tests/s1  impl-1
' tests/s1x/a.test.ts
expect "self-test (a): tests/s1 does not cover tests/s1x"                     "$(uncovered "$A" base prefix tf-1 "$T/kr")" \
  'only:^tf-1: the diff adds a suite under tests/s1x '
on "$A" impl   '' tests/s1/a.test.ts
expect "self-test (a): an implementer card is not asked for a line"           "$(uncovered "$A" base impl impl-1 "$T/kr")" none
on "$A" nontest '' tests/s1/helper.ts tests/s1/README.md
expect "self-test (a): added files that are not *.test.ts are not suites"     "$(uncovered "$A" base nontest tf-1 "$T/kr")" none
git -C "$A" checkout -q -b edit base; printf 'more\n' >> "$A/tests/old/old.test.ts"; git -C "$A" commit -q -am edit
expect "self-test (a): a suite edited, not added, needs no line"              "$(uncovered "$A" base edit tf-1 "$T/kr")" none
expect "self-test (a): a card not on the board fails"                        "$(uncovered "$A" base ok ghost-1 "$T/kr")" \
  'only:^ghost-1: not on the board'
expect "self-test (a): an unknown ref fails"                                 "$(uncovered "$A" base nosuchref tf-1 "$T/kr")" \
  'only:^tf-1: cannot read the diff base\.\.\.nosuchref'
git -C "$A" checkout -q master; git -C "$A" merge -q --no-ff -m merge nol 2>/dev/null
expect "self-test (a): a merge commit is checked as <merge>^1 .. <merge>"     "$(uncovered "$A" master^1 master tf-1 "$T/kr")" \
  'only:^tf-1: the diff adds a suite under tests/s1 '

git -C "$A" checkout -q -b ren base; mkdir -p "$A/tests/moved"; git -C "$A" mv tests/old/old.test.ts tests/moved/old.test.ts
pend '' "$A/tests/PENDING"; git -C "$A" add -A; git -C "$A" commit -q -m ren
expect "self-test (a): a suite moved into a new directory needs a line there"  "$(uncovered "$A" base ren tf-1 "$T/kr")" \
  'only:^tf-1: the diff adds a suite under tests/moved '
expect "self-test (a): a card already merged into the base fails, not ok"      "$(uncovered "$A" master nol tf-1 "$T/kr")" \
  'only:^tf-1: .*already in master'
expect "self-test (a): a merged card with its merge range is still checked"    "$(uncovered "$A" master^1 master tf-1 "$T/kr")" \
  'only:^tf-1: the diff adds a suite under tests/s1 '
# app_fetch must not prompt: an ssh stub records what it is given
printf '#!/bin/sh\necho "prompt=$GIT_TERMINAL_PROMPT args=$*" > "%s/ssh-seen"\nexit 1\n' "$T" > "$T/ssh-stub"; chmod +x "$T/ssh-stub"
git -C "$A" remote add origin ssh://example.invalid/x.git
GIT_SSH_COMMAND="$T/ssh-stub" app_fetch "$A" > /dev/null 2>&1
seen="$(cat "$T/ssh-seen" 2>/dev/null)"
want=no; case "$seen" in ("prompt=0 args="*BatchMode=yes*ConnectTimeout=*) want=yes ;; esac
expect "self-test: the app fetch runs with prompts off and ssh in batch mode" \
  "$([ "$want" = yes ] || echo "ssh saw: ${seen:-nothing}")" none

# a repo's own core.sshCommand must survive: the stub is the repo's ssh, and it must see its own options and ours
printf '#!/bin/sh\necho "prompt=$GIT_TERMINAL_PROMPT args=$*" > "%s/ssh-seen2"\nexit 1\n' "$T" > "$T/ssh-cfg"; chmod +x "$T/ssh-cfg"
git -C "$A" config core.sshCommand "$T/ssh-cfg -i mykey -o IdentitiesOnly=yes"
( unset GIT_SSH_COMMAND; app_fetch "$A" > /dev/null 2>&1 )
seen="$(cat "$T/ssh-seen2" 2>/dev/null)"
want=no; case "$seen" in ("prompt=0 args=-i mykey -o IdentitiesOnly=yes "*BatchMode=yes*ConnectTimeout=*) want=yes ;; esac
expect "self-test: the app fetch keeps the repo's core.sshCommand and its options" \
  "$([ "$want" = yes ] || echo "ssh saw: ${seen:-nothing}")" none
git -C "$A" config --unset core.sshCommand
# GIT_SSH alone (no GIT_SSH_COMMAND, no core.sshCommand): git's own choice stands, so the wrapper must be the one run
printf '#!/bin/sh\necho ran > "%s/ssh-seen3"\nexit 1\n' "$T" > "$T/ssh-old"; chmod +x "$T/ssh-old"
( unset GIT_SSH_COMMAND; GIT_SSH="$T/ssh-old" app_fetch "$A" > /dev/null 2>&1 )
seen="$(cat "$T/ssh-seen3" 2>/dev/null)"
expect "self-test: the app fetch leaves a lone GIT_SSH wrapper to git"           "$([ "$seen" = ran ] || echo "GIT_SSH wrapper not run")" none
# the real path goes through app_fetch, not a bare git fetch
bare="$(grep -c -E 'git -C "\$APP"[^|]* fetch' "$0")"; via="$(grep -c 'app_fetch "\$APP"' "$0")"
expect "the real path fetches through app_fetch, never a bare git fetch"        "$([ "$bare" = 0 ] && [ "$via" -ge 1 ] || echo "bare fetches: $bare, app_fetch calls: $via")" none

# --- the real board and app --------------------------------------------------------
expect "LEFTOVERS is empty: no tests/PENDING line is exempt from (b)"            "$LEFTOVERS" none
# pending_at <ref>: tests/PENDING of the app at <ref> in $T/pending-real, or a defect line when it cannot be read
pending_at() {
  git -C "$APP" show "$1:tests/PENDING" > "$T/pending-real" 2>/dev/null || echo "$APP: cannot read tests/PENDING at $1"
}
if ! git -C "$APP" rev-parse --git-dir > /dev/null 2>&1; then
  expect "the app repo is at $APP" "$APP: not a git repository (set FACTORY_APP_ROOT)" none
else
  app_fetch "$APP" 2> /dev/null || echo "note: could not fetch the app's origin; using the origin/master already here"
  out="$(pending_at origin/master)"
  [ -n "$out" ] || out="$(leftovers "origin/master:tests/PENDING" "$T/pending-real" "$ROOT" "$LEFTOVERS")"
  expect "app origin/master: no tests/PENDING line names a card in done/" "$out" none
  if [ -n "$CARD" ]; then
    [ -n "$BASE" ] || BASE=origin/master
    if [ -z "$HEAD" ]; then
      for HEAD in "card/$CARD" "origin/card/$CARD"; do git -C "$APP" rev-parse --verify -q "$HEAD^{commit}" > /dev/null && break; HEAD=""; done
      [ -n "$HEAD" ] || HEAD="card/$CARD"
    fi
    expect "card $CARD: every suite its diff adds has a tests/PENDING line ($BASE...$HEAD)" "$(uncovered "$APP" "$BASE" "$HEAD" "$CARD" "$ROOT")" none
    out="$(pending_at "$HEAD")"
    [ -n "$out" ] || out="$(leftovers "$HEAD:tests/PENDING" "$T/pending-real" "$ROOT" "$LEFTOVERS")"
    expect "card $CARD: its tests/PENDING names no card in done/" "$out" none
  fi
fi
exit "$fail"
