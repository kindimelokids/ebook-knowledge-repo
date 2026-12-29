#!/usr/bin/env bash
# Can any agentic tool run the factory? (p0f-47) Two things drift if nobody checks them:
#   1. the routers: AGENTS.md is the source; CLAUDE.md is the line "@AGENTS.md" and nothing
#      else (blank lines aside), because any other line in it, of any shape, reaches Claude
#      Code only: a router Codex never sees;
#   2. Claude-only tool names (AskUserQuestion, TodoWrite, subagent, the `Agent` tool) in a rule:
#      each must sit on a line that says "Claude Code", as one way to meet a neutral need.
#      Agent files' `tools:` front matter is Claude Code's grant, and is left out.
# It first proves on scratch copies that it catches both, then checks the real repos.
# Usage: any-tool.sh [<repo-dir>...]   default: this checkout and the app repo beside it
# exit 0 = all agree

set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
NAMES='AskUserQuestion|TodoWrite|subagent|`Agent` tool'

# Prints one line per defect in repo $1; prints nothing when it is sound.
routers() {
  local r="$1"
  [ -f "$r/AGENTS.md" ] || { echo "$r: no AGENTS.md"; return; }
  grep -q '^## INDEX' "$r/AGENTS.md" || echo "$r/AGENTS.md: no '## INDEX' heading"
  [ -f "$r/CLAUDE.md" ] || { echo "$r: no CLAUDE.md, so Claude Code would not import AGENTS.md"; return; }
  grep -qx '@AGENTS.md' "$r/CLAUDE.md" || echo "$r/CLAUDE.md: no '@AGENTS.md' line of its own"
  grep -n -v -x -E '@AGENTS.md|[[:space:]]*' "$r/CLAUDE.md" | sed "s|^|$r/CLAUDE.md:|; s|\$| (only '@AGENTS.md' may stand here)|"
}
names() {
  local f
  for f in "$@"; do
    [ -f "$f" ] || continue
    case "$f" in */factory/agents/*.md) keep='^[0-9]+:tools:|Claude Code' ;; *) keep='Claude Code' ;; esac
    grep -n -E "$NAMES" "$f" | grep -v -E "$keep" | sed "s|^|$f:|"
  done
}
files_of() {
  local r="$1"
  printf '%s\n' "$r/AGENTS.md" "$r/CLAUDE.md" "$r/README.md"
  [ -d "$r/factory" ] && find "$r/factory" -name '*.md' -not -path '*/node_modules/*'
}

fail=0
expect() { # <label> <defects> <want: none|some>
  if { [ "$3" = none ] && [ -z "$2" ]; } || { [ "$3" = some ] && [ -n "$2" ]; }; then echo "ok   $1"
  else fail=1; echo "FAIL $1"; [ -z "$2" ] || printf '%s\n' "$2" | sed 's/^/     /'; fi
}

# --- self-test on scratch copies -------------------------------------------------
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
mkdir -p "$T/ok/factory/agents" "$T/bad"
printf '# AGENTS.md\n\n## INDEX\n| a | b |\n' > "$T/ok/AGENTS.md"
printf '@AGENTS.md\n\n' > "$T/ok/CLAUDE.md"
printf -- '---\ntools: Read, AskUserQuestion\n---\nAsk (in Claude Code, `AskUserQuestion`).\n' > "$T/ok/factory/agents/x.md"
cp "$T/ok/AGENTS.md" "$T/bad/"
printf '# CLAUDE.md\n\n@AGENTS.md\n\n## INDEX\n| a | c |\n' > "$T/bad/CLAUDE.md"
expect "self-test: a CLAUDE.md that only imports passes"          "$(routers "$T/ok")" none
expect "self-test: a CLAUDE.md with its own routing fails"        "$(routers "$T/bad")" some
for extra in '- **Starting any session**: read OLD-HANDOFF.md' '1. Never ask Amit.' 'A rule in prose.' '# CLAUDE.md'; do
  printf '@AGENTS.md\n%s\n' "$extra" > "$T/bad/CLAUDE.md"
  expect "self-test: ... and so does a CLAUDE.md with: $extra"     "$(routers "$T/bad")" some
done
rm "$T/bad/CLAUDE.md"
expect "self-test: a repo with no CLAUDE.md fails"                "$(routers "$T/bad")" some
expect "self-test: a Claude name on a Claude Code line passes"    "$(names $(files_of "$T/ok"))" none
printf 'Ask with `AskUserQuestion`.\n' >> "$T/ok/factory/agents/x.md"
expect "self-test: a Claude name with no Claude Code fails"       "$(names $(files_of "$T/ok"))" some
# p0f-48 AC1: a checkout whose path holds a space is read, not skipped
mkdir -p "$T/sp ace"; cp -R "$T/ok" "$T/sp ace/ok"
expect "self-test: a Claude name in a checkout with a space in its path fails" "$(names $(files_of "$T/sp ace/ok"))" some
head -4 "$T/ok/factory/agents/x.md" > "$T/x.md" && mv "$T/x.md" "$T/ok/factory/agents/x.md"
# p0f-48 AC2: unticked and differently cased spellings are found; a column heading is not
for line in 'Dispatch a Subagent with the Agent tool.' 'Dispatch a subagent.' 'Use the Agent tool here.' 'Ask with askuserquestion.'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: ... and so does: $line"                      "$(names $(files_of "$T/ok"))" some
done
printf '| Agent | Role |\n|---|---|\nAn agentic tool reads it.\n' > "$T/ok/factory/agents/y.md"
expect "self-test: an Agent column heading passes"                "$(names $(files_of "$T/ok"))" none
rm "$T/ok/factory/agents/y.md"
# p0f-48 AC3: the check counts the files it read, and fails when it read none
expect "self-test: a repo with files reports a count of 3"         "$([ "$(count_files "$T/sp ace/ok")" = 3 ] || echo "count was $(count_files "$T/sp ace/ok")")" none
mkdir -p "$T/empty"
expect "self-test: a repo with no files read fails"                "$(names_in "$T/empty")" some

# --- the real repos ---------------------------------------------------------------
if [ $# -eq 0 ]; then
  source "$ROOT/factory/scripts/lib.sh"
  set -- "$ROOT"
  if [ -d "$APP_ROOT" ]; then set -- "$@" "$APP_ROOT"
  else echo "note no app repo at $APP_ROOT: checked this checkout only"; fi
fi
for r in "$@"; do
  r="$(cd "$r" && pwd)"
  expect "routers agree in $r"                        "$(routers "$r")" none
  expect "no Claude-only name outside a Claude Code line in $r" "$(names $(files_of "$r"))" none
done
exit "$fail"
