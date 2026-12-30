#!/usr/bin/env bash
# Can any agentic tool run the factory? (p0f-47) Two things drift if nobody checks them:
#   1. the routers: AGENTS.md is the source; CLAUDE.md is the line "@AGENTS.md" and nothing
#      else (blank lines aside, and CRLF line ends tolerated), because any other line in it, of any
#      shape, reaches Claude Code only: a router Codex never sees. The same holds for the other files
#      Claude Code loads: .claude/CLAUDE.md, CLAUDE.local.md, .claude/rules/**/*.md and a CLAUDE.md
#      or CLAUDE.local.md in any subfolder (https://code.claude.com/docs/en/memory), each of which
#      may be absent, and symlinks among them (a linked rules folder, subfolder or file) are followed.
#      A CLAUDE.md or CLAUDE.local.md under node_modules/ or .git/ is left out: a package's or git's own file is not this repo's rule, and
#      node_modules is too large to walk. Only those exact names count, not claude.md (ACCEPTED
#      LIMITATION, p0f-51.m1, though a case-insensitive disk such as macOS's may let Claude Code load it;
#      and find -L walks any link, so a link out of the repo, or to node_modules under another name, is read);
#   2. Claude-only tool names (AskUserQuestion, TodoWrite, subagent, the `Agent` tool) in a rule:
#      each must sit on a line that says "Claude Code", as one way to meet a neutral need.
#      Agent files' `tools:` front matter is Claude Code's grant, and is left out. The names
#      AskUserQuestion, TodoWrite and sub-agent / subagent match in any case, and so does a
#      backticked agent tool (`agent` tool, `Agent tool`). The Agent tool matches as "Agent"
#      capitalised or in capitals, then "tool(s)" in any case ("Agent Tool", "AGENT TOOL"), at
#      EVERY position: after "the", after bold, brackets, quotes or a comma, in a list, as a label
#      ("Agent tool:"), at the start of a line, heading or table cell, wrapped or indented, and after
#      "e.g.". Emphasis or backticks on either word ("**Agent** tool", "Agent **tool**", "_Agent tool_")
#      and any run of spaces, tabs, non-breaking spaces or hyphens between the words ("Agent  tool",
#      "Agent-tool") do not hide it. Each line is first normalised, one for one: an HTML entity for a
#      space or dash (&nbsp; &#160; &ndash; ...), an inline tag (<b>, </em>, <br> ...), a link's target
#      ("[Agent](x) tool"), every Unicode space, dash, zero-width character and curly quote, and the
#      characters " ' ~ ( ) [ ] { } all become a space, so quotes, brackets, tags, links and
#      strikethrough around one word do not hide it either. Nothing is exempt: a line-based check
#      cannot tell an opening from a hard-wrapped mid-sentence use, so neutral prose that trips it is
#      reworded (loud over-matching beats a silent miss). ACCEPTED LIMITATIONS, not defects: the
#      everyday lowercase "the agent tool", "Agent tool-use", "tool_use", "non-Agent tool", a name
#      split across two lines, a name split inside a word ("Ag<ZWSP>ent"), any HTML tag outside the
#      list in the code (lowercase or mixed case: <q>, <ins>, <Em>), a reference link ("[Agent][1]"),
#      a link with a title ("[Agent](x "title")"), a backslash-escaped emphasis mark ("\*Agent\*"), an
#      HTML comment between the words, a numeric entity outside the list (&#8209; &#8239; &#32;),
#      a fullwidth letter ("Ａgent"), and any other variant not listed here; a new variant is
#      recorded here, not filed as a card (coordinator ruling 2026-12-29, owner-delegated: this
#      was the last card of the p0f-48 chain). ACCEPTED OVER-MATCHING, also not defects: normalising
#      turns quotes and brackets into spaces, so neutral prose such as "Spawn it (Agent) - tools
#      differ." or "The {Agent} {tool}." is flagged; reword it. UTF-8: the script asks for a UTF-8
#      locale (the first of en_US.UTF-8, C.UTF-8, en_US.utf8, C.utf8 that `locale charmap` reports),
#      and the byte patterns for Unicode spaces, dashes and quotes work without one. A file that is
#      not valid UTF-8 is reported, not skipped, only where BSD sed (macOS, checked here) exits
#      non-zero on an illegal byte in that locale; with no UTF-8 locale such a file goes unreported.
#      GNU sed (Linux) is UNVERIFIED: it is not known to reject invalid UTF-8, so there the self-test
#      "... even when it holds no name" would likely FAIL and a Latin-1 rule file would pass
#      unreported. A URL is blanked first, up to a space, ")", ",", ">", "|" or a
#      backtick, so a name written right after one is still found, but the report prints each line as
#      written. It fails when it read no file; its label says how many it read.
# It first proves on scratch copies that it catches both, then checks the real repos.
# Usage: any-tool.sh [<repo-dir>...]   default: this checkout and the app repo beside it
# exit 0 = all agree

set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
# A UTF-8 locale, so that sed and grep read a rule file as characters, not bytes; a file that is
# not valid UTF-8 is then reported, not skipped. Without one the byte patterns below still work.
for l in en_US.UTF-8 C.UTF-8 en_US.utf8 C.utf8; do
  if [ "$(LC_ALL=$l locale charmap 2>/dev/null)" = UTF-8 ]; then export LC_ALL=$l; break; fi
done
# Characters that stand for a space or a break between words, as UTF-8 bytes (so they work in any
# locale): every Unicode space (NBSP, U+1680, U+2000-200A, U+2028-2029, U+202F, U+205F, U+3000),
# zero-width character (U+200B-200D, U+2060, U+FEFF, soft hyphen) and dash (U+2010-2015, U+2212,
# U+FE63, U+FF0D), and curly or angle quotes. Each is replaced by one space before matching.
UNI=""
for c in '\302\240' '\341\232\200' '\342\200\250' '\342\200\251' '\342\200\257' '\342\201\237' '\343\200\200' \
  '\342\201\240' '\357\273\277' '\302\255' '\342\210\222' '\357\271\243' '\357\274\215' \
  '\342\200\230' '\342\200\231' '\342\200\232' '\342\200\234' '\342\200\235' '\342\200\236' '\302\253' '\302\273'; do
  UNI="$UNI|$(printf "$c")"
done
for c in 200 201 202 203 204 205 206 207 210 211 212 213 214 215 220 221 222 223 224 225; do # U+2000-200D, U+2010-2015
  UNI="$UNI|$(printf "\\342\\200\\$c")"
done
UNI="${UNI#|}"
# Between the two words of "Agent tool": any run of spaces, tabs, a non-breaking space, a hyphen, or
# emphasis marks (* _ and backticks), so "Agent  tool", "Agent-tool", "**Agent** tool" and "Agent **tool**" count.
NBSP="$(printf '\302\240')"
SEP='('"$NBSP"'|[[:space:]*_`-])+'
# Spelling-insensitive names, which include a backticked `agent` tool in any case; and the bare
# Agent tool: "Agent" capitalised (or all capitals) and "tool" in any case, so "the agent tool" in
# everyday prose is not it, and a hyphen on either side makes it part of another word ("non-Agent
# tool", "Agent tool-use", "tool_use"). No position is exempt.
NAMES_I="askuserquestion|todowrite|sub-?agent|\`agent${SEP}tools?([^[:alnum:]_-]|\$)"
NAMES_S="(^|[^[:alnum:]-])A(gent|GENT)${SEP}[Tt][Oo][Oo][Ll][Ss]?_*([^[:alnum:]_-]|\$)"

# The files Claude Code loads as instructions besides the root CLAUDE.md, one path per line (paths may
# hold spaces): .claude/CLAUDE.md, CLAUDE.local.md, every .md under .claude/rules/ (rules may sit in
# subfolders) and a CLAUDE.md or CLAUDE.local.md in any subfolder, outside node_modules/ and .git/. Source: https://code.claude.com/docs/en/memory (p0f-51). Each is held to the CLAUDE.md rule.
# Symlinks are followed (find -L): a linked rules folder, subfolder or .md file is read, as Claude Code
# resolves them. find -L stops at a link loop and says so on stderr, which is dropped: a loop ends, not hangs.
other_claude_files() {
  local r="$1" f
  for f in "$r/.claude/CLAUDE.md" "$r/CLAUDE.local.md"; do [ -f "$f" ] && printf '%s\n' "$f"; done
  [ -d "$r/.claude/rules" ] && find -L "$r/.claude/rules" -name '*.md' -type f 2>/dev/null | sort
  # a CLAUDE.md or CLAUDE.local.md in any subfolder (p0f-51.m1): Claude Code loads it on reading files
  # there. node_modules/ and .git/ are pruned (a package's or git's own files are not this repo's rules,
  # and node_modules is large); the root files are listed above or in routers(), so not twice.
  find -L "$r" \( -name node_modules -o -name .git \) -prune -o \( -name CLAUDE.md -o -name CLAUDE.local.md \) -type f -print 2>/dev/null |
    grep -v -x -F -e "$r/CLAUDE.md" -e "$r/.claude/CLAUDE.md" -e "$r/CLAUDE.local.md" | sort
  return 0
}
# Prints one line per line of file $1 that is not "@AGENTS.md" or blank. Carriage returns are dropped
# first, so a CRLF file (a Windows checkout with core.autocrlf=true) is read as an LF one.
only_import() {
  tr -d '\r' < "$1" | grep -n -v -x -E '@AGENTS.md|[[:space:]]*' |
    sed "s|^|$1:|; s|\$| (only '@AGENTS.md' may stand here)|"
}
# Prints one line per defect in repo $1; prints nothing when it is sound.
routers() {
  local r="$1" f
  [ -f "$r/AGENTS.md" ] || { echo "$r: no AGENTS.md"; return; }
  grep -q '^## INDEX' "$r/AGENTS.md" || echo "$r/AGENTS.md: no '## INDEX' heading"
  if [ -f "$r/CLAUDE.md" ]; then
    tr -d '\r' < "$r/CLAUDE.md" | grep -qx '@AGENTS.md' || echo "$r/CLAUDE.md: no '@AGENTS.md' line of its own"
    only_import "$r/CLAUDE.md"
  else
    echo "$r: no CLAUDE.md, so Claude Code would not import AGENTS.md"
  fi
  while IFS= read -r f; do only_import "$f"; done < <(other_claude_files "$r")
}
files_of() { # the rule files of repo $1, one path per line; paths may hold spaces
  local r="$1" f
  for f in "$r/AGENTS.md" "$r/CLAUDE.md" "$r/README.md"; do [ -f "$f" ] && printf '%s\n' "$f"; done
  [ -d "$r/factory" ] && find "$r/factory" -name '*.md' -not -path '*/node_modules/*'
  return 0
}
count_files() { files_of "$1" | grep -c .; }
# Prints one line per Claude-only name off a "Claude Code" line in repo $1, and one line
# when there was nothing to read: a check that read no file has proved nothing.
names_in() {
  local r="$1" f keep n=0
  while IFS= read -r f; do
    n=$((n + 1))
    case "$f" in */factory/agents/*.md) keep='^[0-9]+:tools:|Claude Code' ;; *) keep='Claude Code' ;; esac
    # a link's path (".../en/sub-agents") is an address, not a use of the tool: blank it first. Then
    # normalise each line, one for one: an entity, an inline tag, a link's target, and any Unicode
    # space, dash, zero-width or quote character become a space; so do " ' ~ ( ) [ ] { }
    # (the line number is unchanged, and the report prints the line as written)
    sed -E -e 's#https?://[^[:space:]),>|`]*##g' \
      -e 's/&(nbsp|ensp|emsp|thinsp|ndash|mdash|zwsp|#160|#8203|#8211|#8212|#x[aA]0|#x200[bB]);/ /g' \
      -e 's#</?(b|B|i|I|u|U|s|S|a|A|em|EM|strong|STRONG|code|CODE|tt|kbd|span|SPAN|del|mark|samp|var|small|sub|sup|br|BR|font)( [^>]*)?/?>#  #g' \
      -e 's/\]\([^) ]*\)/ /g' -e "s/$UNI/ /g" -e "s/[][\"'~(){}]/ /g" "$f" > "$T/stripped" 2>/dev/null ||
      { echo "$f: could not be read as UTF-8, so nothing was checked in it"; continue; }
    # the matches are found in the stripped copy (same line numbers); the report prints each line as written
    { grep -n -i -E "$NAMES_I" "$T/stripped"; grep -n -E "$NAMES_S" "$T/stripped"; } | cut -d: -f1 | sort -un |
      while IFS= read -r n; do printf '%s:%s\n' "$n" "$(sed -n "${n}p" "$f")"; done | grep -v -E "$keep" | sed "s|^|$f:|"
  done < <(files_of "$r")
  [ "$n" -gt 0 ] || echo "$r: read no rule files, so nothing was checked"
}

fail=0
# expect <label> <defects> <want>: want is `none`, or `only:<ERE>`: at least one defect, and every
# defect line matches the ERE, so a self-test passes only for the defect it plants (a stray second
# defect makes it fail instead of passing for the wrong reason; same form as known-issues-rule.sh).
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
mkdir -p "$T/ok/factory/agents" "$T/bad"
printf '# AGENTS.md\n\n## INDEX\n| a | b |\n' > "$T/ok/AGENTS.md"
printf '@AGENTS.md\n\n' > "$T/ok/CLAUDE.md"
printf -- '---\ntools: Read, AskUserQuestion\n---\nAsk (in Claude Code, `AskUserQuestion`).\n' > "$T/ok/factory/agents/x.md"
cp "$T/ok/AGENTS.md" "$T/bad/"
printf '# CLAUDE.md\n\n@AGENTS.md\n\n## INDEX\n| a | c |\n' > "$T/bad/CLAUDE.md"
expect "self-test: a CLAUDE.md that only imports passes"          "$(routers "$T/ok")" none
expect "self-test: a CLAUDE.md with its own routing fails"        "$(routers "$T/bad")" 'only:CLAUDE\.md:[0-9]+:.* \(only '\''@AGENTS\.md'\'' may stand here\)'
for extra in '- **Starting any session**: read OLD-HANDOFF.md' '1. Never ask Amit.' 'A rule in prose.' '# CLAUDE.md'; do
  printf '@AGENTS.md\n%s\n' "$extra" > "$T/bad/CLAUDE.md"
  expect "self-test: ... and so does a CLAUDE.md with: $extra"     "$(routers "$T/bad")" 'only:CLAUDE\.md:2:.* \(only '\''@AGENTS\.md'\'' may stand here\)'
done
printf '\n\n' > "$T/bad/CLAUDE.md"
expect "self-test: a CLAUDE.md without the @AGENTS.md line fails"  "$(routers "$T/bad")" 'only:/bad/CLAUDE\.md: no '\''@AGENTS\.md'\'' line of its own$'
printf '@AGENTS.md\n' > "$T/bad/CLAUDE.md"; printf '# AGENTS.md\n\nno heading\n' > "$T/bad/AGENTS.md"
expect "self-test: an AGENTS.md without an INDEX heading fails"   "$(routers "$T/bad")" 'only:/bad/AGENTS\.md: no '\''## INDEX'\'' heading$'
cp "$T/ok/AGENTS.md" "$T/bad/"
rm "$T/bad/CLAUDE.md"
expect "self-test: a repo with no CLAUDE.md fails"                "$(routers "$T/bad")" 'only:: no CLAUDE\.md, so Claude Code would not import AGENTS\.md'
rm "$T/bad/AGENTS.md"
expect "self-test: a repo with no AGENTS.md fails"                "$(routers "$T/bad")" 'only:/bad: no AGENTS\.md$'
# p0f-51 AC1: every file Claude Code loads besides CLAUDE.md is held to the same rule
cp "$T/ok/AGENTS.md" "$T/bad/"; printf '@AGENTS.md\n' > "$T/bad/CLAUDE.md"
mkdir -p "$T/bad/.claude/rules/sub"
for f in .claude/CLAUDE.md CLAUDE.local.md .claude/rules/style.md .claude/rules/sub/deep.md; do
  printf 'Never ask Amit.\n' > "$T/bad/$f"; fre="$(printf '%s' "$f" | sed 's/\./\\./g')"
  expect "self-test: a rule in $f fails"                         "$(routers "$T/bad")" 'only:/bad/'"$fre"':1:Never ask Amit\. \(only '\''@AGENTS\.md'\'' may stand here\)'
  printf '@AGENTS.md\n\n' > "$T/bad/$f"
  expect "self-test: ... but only an @AGENTS.md import in it passes" "$(routers "$T/bad")" none
  rm "$T/bad/$f"
done
printf 'Never ask Amit.\n' > "$T/bad/.claude/rules/notes.txt"
expect "self-test: a non-.md file under .claude/rules is not read"  "$(routers "$T/bad")" none
rm -r "$T/bad/.claude"
# p0f-51 round 1 (High 1): symlinked rules are read, as Claude Code resolves them; a link loop ends
mkdir -p "$T/bad/shared" "$T/bad/.claude"; printf 'Never ask Amit.\n' > "$T/bad/shared/x.md"
ln -s ../shared "$T/bad/.claude/rules"
expect "self-test: a rule in a linked .claude/rules folder fails"  "$(routers "$T/bad")" 'only:/bad/\.claude/rules/x\.md:1:Never ask Amit\. \(only '\''@AGENTS\.md'\'' may stand here\)'
rm "$T/bad/.claude/rules"; mkdir "$T/bad/.claude/rules"
ln -s ../../shared/x.md "$T/bad/.claude/rules/linked.md"
expect "self-test: a rule in a linked .md file under .claude/rules fails" "$(routers "$T/bad")" 'only:/bad/\.claude/rules/linked\.md:1:Never ask Amit\. \(only '\''@AGENTS\.md'\'' may stand here\)'
rm "$T/bad/.claude/rules/linked.md"; ln -s ../../shared "$T/bad/.claude/rules/team"
expect "self-test: a rule in a linked subfolder of .claude/rules fails" "$(routers "$T/bad")" 'only:/bad/\.claude/rules/team/x\.md:1:Never ask Amit\. \(only '\''@AGENTS\.md'\'' may stand here\)'
printf '@AGENTS.md\n' > "$T/bad/shared/x.md"
expect "self-test: ... but a linked file of only @AGENTS.md passes" "$(routers "$T/bad")" none
printf 'Never ask Amit.\n' > "$T/bad/shared/x.md"; ln -s ../rules "$T/bad/.claude/rules/loop"
expect "self-test: a link loop under .claude/rules ends, and the rule beside it still fails" "$(routers "$T/bad" 2>&1)" 'only:/bad/\.claude/rules/team/x\.md:1:Never ask Amit\. \(only '\''@AGENTS\.md'\'' may stand here\)'
rm -r "$T/bad/.claude" "$T/bad/shared"
# p0f-51 AC2: a CLAUDE.md of @AGENTS.md with CRLF line ends passes, and a rule after it still fails
printf '@AGENTS.md\r\n\r\n' > "$T/bad/CLAUDE.md"
expect "self-test: a CRLF CLAUDE.md of @AGENTS.md passes"          "$(routers "$T/bad")" none
printf '@AGENTS.md\r\nNever ask Amit.\r\n' > "$T/bad/CLAUDE.md"
expect "self-test: a CRLF CLAUDE.md with a rule still fails"       "$(routers "$T/bad")" 'only:CLAUDE\.md:2:Never ask Amit\. \(only '\''@AGENTS\.md'\'' may stand here\)'
mkdir -p "$T/bad/.claude"; printf '@AGENTS.md\r\n' > "$T/bad/.claude/CLAUDE.md"; printf '@AGENTS.md\r\n' > "$T/bad/CLAUDE.md"
expect "self-test: a CRLF .claude/CLAUDE.md of @AGENTS.md passes"  "$(routers "$T/bad")" none
# p0f-51.m1 AC1: a CLAUDE.md (or CLAUDE.local.md) in any subfolder (Claude Code loads it on reading files there) is held to
# the same rule, one level down, deeper, or through a linked folder; node_modules/ and .git/ are left out
for f in sub/CLAUDE.md sub/deeper/still/CLAUDE.md 'sp ace/CLAUDE.md' .claude/agents/CLAUDE.md sub/CLAUDE.local.md; do
  mkdir -p "$T/bad/$(dirname "$f")"; printf 'Never ask Amit.\n' > "$T/bad/$f"; fre="$(printf '%s' "$f" | sed 's/\./\\./g')"
  expect "self-test: a rule in $f fails"                         "$(routers "$T/bad")" 'only:/bad/'"$fre"':1:Never ask Amit\. \(only '\''@AGENTS\.md'\'' may stand here\)'
  printf '@AGENTS.md\n\n' > "$T/bad/$f"
  expect "self-test: ... but only an @AGENTS.md import in it passes" "$(routers "$T/bad")" none
  rm -r "$T/bad/${f%%/*}"; mkdir -p "$T/bad/.claude"; printf '@AGENTS.md\r\n' > "$T/bad/.claude/CLAUDE.md"
done
mkdir -p "$T/shared/deep"; printf 'Never ask Amit.\n' > "$T/shared/deep/CLAUDE.md"; ln -s ../shared "$T/bad/linked"
expect "self-test: a rule in a CLAUDE.md under a linked subfolder fails" "$(routers "$T/bad")" 'only:/bad/linked/deep/CLAUDE\.md:1:Never ask Amit\. \(only '\''@AGENTS\.md'\'' may stand here\)'
ln -s . "$T/shared/loop"
expect "self-test: a link loop beside it ends, and the rule still fails" "$(routers "$T/bad" 2>&1)" 'only:/bad/linked/deep/CLAUDE\.md:1:Never ask Amit\. \(only '\''@AGENTS\.md'\'' may stand here\)'
rm "$T/bad/linked"; rm -r "$T/shared"
for d in node_modules/pkg .git/x; do
  mkdir -p "$T/bad/$d" "$T/bad/sub/$d"; printf 'Never ask Amit.\n' | tee "$T/bad/$d/CLAUDE.md" > "$T/bad/sub/$d/CLAUDE.md"
  expect "self-test: a CLAUDE.md under ${d%%/*}/ is not read"     "$(routers "$T/bad")" none
  rm -r "$T/bad/${d%%/*}" "$T/bad/sub"
done
printf 'Never ask Amit.\n' > "$T/bad/sub.md"; mkdir -p "$T/bad/sub"; printf 'Never ask Amit.\n' > "$T/bad/sub/claude.md"
expect "self-test: a file not named exactly CLAUDE.md is not read" "$(routers "$T/bad")" none
rm -r "$T/bad/sub" "$T/bad/sub.md"
# the root CLAUDE.md, CLAUDE.local.md and .claude/CLAUDE.md are each reported once, not again as a subfolder file
printf '@AGENTS.md\nNever ask Amit.\n' > "$T/bad/CLAUDE.md"; printf 'Never ask Amit.\n' | tee "$T/bad/.claude/CLAUDE.md" > "$T/bad/CLAUDE.local.md"
expect "self-test: the root, root local and .claude CLAUDE.md are each reported once" "$([ "$(routers "$T/bad" | grep -c .)" = 3 ] || echo "report was: $(routers "$T/bad")")" none
rm -r "$T/bad/.claude"; rm "$T/bad/CLAUDE.local.md" "$T/bad/CLAUDE.md" "$T/bad/AGENTS.md"
expect "self-test: a Claude name on a Claude Code line passes"    "$(names_in "$T/ok")" none
printf 'Ask with `AskUserQuestion`.\n' >> "$T/ok/factory/agents/x.md"
expect "self-test: a Claude name with no Claude Code fails"       "$(names_in "$T/ok")" 'only:/factory/agents/x\.md:5:.*AskUserQuestion'
# p0f-48 AC1: a checkout whose path holds a space is read, not skipped
mkdir -p "$T/sp ace"; cp -R "$T/ok" "$T/sp ace/ok"
expect "self-test: a Claude name in a checkout with a space in its path fails" "$(names_in "$T/sp ace/ok")" 'only:/sp ace/ok/factory/agents/x\.md:5:.*AskUserQuestion'
head -4 "$T/ok/factory/agents/x.md" > "$T/x.md" && mv "$T/x.md" "$T/ok/factory/agents/x.md"
# p0f-48 AC2: unticked and differently cased spellings are found; a column heading is not
for line in 'Dispatch a Subagent with the Agent tool.' 'Dispatch a subagent.' 'Use the Agent tool here.' 'Ask with askuserquestion.'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: ... and so does: $line"                      "$(names_in "$T/ok")" 'only:/factory/agents/y\.md:1:'
done
printf '| Agent | Role |\n|---|---|\nAn agentic tool reads it.\n' > "$T/ok/factory/agents/y.md"
expect "self-test: an Agent column heading passes"                "$(names_in "$T/ok")" none
# p0f-48.m1 AC2: no "the", no backticks, a hyphen, a plural: still found
for line in 'Use Agent tool to dispatch.' 'Spawn a sub-agent.' 'Use the Agent tools here.' 'Call `Agent` tool now.' 'Spawn Sub-Agents.'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: ... and so does: $line"                      "$(names_in "$T/ok")" 'only:/factory/agents/y\.md:1:'
done
# p0f-48.m1 AC4: everyday lowercase wording and a hyphenated compound are not the tool
for line in 'Whatever the agent tool is, read AGENTS.md first.' 'The Agent tool-use loop is not meant.' 'A non-Agent tool reads it.'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: ... but this passes: $line"                  "$(names_in "$T/ok")" none
done
# p0f-48.m2.f1: a capitalised "Agent tool(s)" is the tool at every position, an opening included:
# an exemption of openings let a wrapped or indented mid-sentence use, and "e.g. Agent tool", pass
for line in 'Agent tools differ by product; read AGENTS.md first.' '## Agent tools' '| Agent tool | Notes |' 'Read it. Agent tools differ.' \
  '  Agent tools differ by product.' 'Spawn one, e.g. Agent tool, per card.' 'Use the tool, i.e. Agent tool.'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: ... and so does: $line"                      "$(names_in "$T/ok")" 'only:/factory/agents/y\.md:1:'
done
printf '1. For each card in review, spawn one fresh reviewer with the\n   Agent tool, and wait for its verdict.\n' > "$T/ok/factory/agents/y.md"
expect "self-test: ... and so does an Agent tool wrapped onto an indented list line" "$(names_in "$T/ok")" 'only:/factory/agents/y\.md:2:'
printf 'Spawn one reviewer per card with the\nAgent tool and wait for its verdict.\n' > "$T/ok/factory/agents/y.md"
expect "self-test: ... and so does an Agent tool wrapped onto a line start"          "$(names_in "$T/ok")" 'only:/factory/agents/y\.md:2:'
# p0f-48.m2 round 1 (High 1): after bold, italics, brackets, quotes, a comma, as a label: still the tool
for line in 'Spawn the reviewer with the **Agent tool**.' 'Spawn the reviewer with the *Agent tool*.' 'Dispatch reviewers (Agent tool).' \
  'Spawn it with "Agent tool".' 'Reviewers run in parallel, Agent tool or not.' 'Agent tool: spawn one reviewer per card.' \
  '- Agent tool: spawn one reviewer per card.' '1. Agent tool to spawn the reviewer.' '## Agent tool: spawn' '| Agent tool: spawn | x |' \
  'Use the Agent tool' 'Dispatch via Agent tool' 'Dispatch with the `Agent` tool.' 'Use the Agent tool:' 'Read it. Then use Agent tools.'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: ... and so does: $line"                      "$(names_in "$T/ok")" 'only:/factory/agents/y\.md:1:'
done
# p0f-48.m2.f1: the report prints the line as written, with its line number
printf 'Fine.\nRead it. Agent tools differ. Use the Agent tool.\n' > "$T/ok/factory/agents/y.md"
expect "self-test: the report prints the original line, numbered" "$([ "$(names_in "$T/ok")" = "$T/ok/factory/agents/y.md:2:Read it. Agent tools differ. Use the Agent tool." ] || echo "report was: $(names_in "$T/ok")")" none
# p0f-48.m3 AC1: "tool" in any case; AC2: emphasis or backticks on either word; AC4: any space, NBSP, tab or hyphen between
NBSP="$(printf '\302\240')"; TAB="$(printf '\t')"
for line in 'Use the Agent Tool here.' '## Agent Tool' 'Use the AGENT TOOL here.' 'Use the Agent TOOLS here.' \
  'Use the **Agent** tool here.' 'Use the *Agent* tool here.' 'Use the _Agent_ tool here.' 'Use the Agent **tool** here.' \
  'Use the _Agent tool_ here.' 'Use the `agent` **tool** here.' 'Use the **AGENT TOOL** here.' \
  "Use the Agent${NBSP}tool here." 'Use the Agent  tool here.' "Use the Agent${TAB}tool here." 'Use the Agent-tool here.' 'Use the Agent - Tool here.'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: ... and so does: $line"                      "$(names_in "$T/ok")" 'only:/factory/agents/y\.md:1:'
done
for line in 'The Agent tool_use loop is not meant.' 'The Agent Toolkit is not meant.' 'A non-Agent Tool reads it.' 'Agent | Tool'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: ... but this passes: $line"                  "$(names_in "$T/ok")" none
done
# p0f-48.m3 AC3: the report prints each line as written (a URL kept, leading blanks kept), with its number
for line in 'Spawn with the Agent tool (https://code.claude.com/docs/en/sub-agents).' 'See https://x.y/a|AskUserQuestion|' \
  '    Indented, with https://x.y/z and the Agent tool.'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: the report prints as written: $line" "$([ "$(names_in "$T/ok")" = "$T/ok/factory/agents/y.md:1:$line" ] || echo "report was: $(names_in "$T/ok")")" none
done
# p0f-48.m4 AC1: quotes, tags, links, strikethrough or brackets around "Agent" alone do not hide it
LQ="$(printf '\342\200\234')"; RQ="$(printf '\342\200\235')"; LS="$(printf '\342\200\230')"; RS="$(printf '\342\200\231')"
for line in 'Use the "Agent" tool here.' "Use the 'Agent' tool here." "Use the ${LQ}Agent${RQ} tool here." "Use the ${LS}Agent${RS} tool here." \
  'Use the <b>Agent</b> tool here.' 'Use the <em>Agent</em> <code>tool</code> here.' 'Use the [Agent](x) tool here.' 'Use the [Agent](../a/b.md) tool here.' \
  'Use the ~~Agent~~ tool here.' 'Use the (Agent) tool here.' 'Use the {Agent} tool here.' 'Use the Agent<br>tool here.' 'Use the "Agent tool" here.' '<Agent tool name> is not an inline tag.'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: ... and so does: $line"                      "$(names_in "$T/ok")" 'only:/factory/agents/y\.md:1:'
done
# p0f-48.m4 AC2: any Unicode space, dash or zero-width character, or an entity, between the words
ZW="$(printf '\342\200\213')"; ENDASH="$(printf '\342\200\223')"; EMDASH="$(printf '\342\200\224')"; NBHY="$(printf '\342\200\221')"
THIN="$(printf '\342\200\211')"; NNBSP="$(printf '\342\200\257')"; IDEO="$(printf '\343\200\200')"; BOM="$(printf '\357\273\277')"
for line in 'Use the Agent&nbsp;tool here.' "Use the Agent${ZW}tool here." "Use the Agent${ZW} tool here." "Use the Agent ${ZW}tool here." \
  "Use the Agent${ENDASH}tool here." "Use the Agent ${EMDASH} tool here." "Use the Agent${NBHY}tool here." "Use the Agent${THIN}tool here." \
  "Use the Agent${NNBSP}tool here." "Use the Agent${IDEO}tool here." "Use the Agent${BOM}tool here." 'Use the Agent&#160;tool here.' 'Use the Agent&ndash;tool here.'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: ... and so does: $line"                      "$(names_in "$T/ok")" 'only:/factory/agents/y\.md:1:'
done
for line in 'Use the "agent" tool here.' 'See [Agent](x) and the tool.' 'Agent (tool-use) is not meant.' '| Agent | Tool |'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: ... but this passes: $line"                  "$(names_in "$T/ok")" none
done
printf 'Use the %sAgent%s tool here.\n' "$LQ" "$RQ" > "$T/ok/factory/agents/y.md"
expect "self-test: the report prints a curly-quoted line as written" "$([ "$(names_in "$T/ok")" = "$T/ok/factory/agents/y.md:1:Use the ${LQ}Agent${RQ} tool here." ] || echo "report was: $(names_in "$T/ok")")" none
printf 'Fine.\377 Use the Agent tool.\n' > "$T/ok/factory/agents/y.md"
expect "self-test: a file that is not UTF-8 is reported, not skipped" "$(names_in "$T/ok")" 'only:/factory/agents/y\.md: could not be read as UTF-8, so nothing was checked in it'
printf 'Fine.\377 Nothing to see here.\n' > "$T/ok/factory/agents/y.md"
expect "self-test: ... even when it holds no name"                "$(names_in "$T/ok")" 'only:/factory/agents/y\.md: could not be read as UTF-8, so nothing was checked in it'
# p0f-48.m2 AC4: a backticked name is the tool in any case
for line in 'Dispatch with the `agent` tool.' 'Dispatch with the `agent` tools.' 'Dispatch with `Agent tool`.' 'Dispatch with `agent tool`.'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: ... and so does: $line"                      "$(names_in "$T/ok")" 'only:/factory/agents/y\.md:1:'
done
printf 'Use the agent tool to dispatch a reviewer.\n' > "$T/ok/factory/agents/y.md"
expect "self-test: ... but plain lowercase wording passes"        "$(names_in "$T/ok")" none
# p0f-48.m2 AC5: a name written straight after a URL, past a pipe or a backtick, is still found
for line in '\|https://x.y/a\|AskUserQuestion\|' 'See https://x.y/docs`AskUserQuestion`' '| https://x.y/a|TodoWrite |'; do
  printf '%s\n' "$line" > "$T/ok/factory/agents/y.md"
  expect "self-test: ... and so does: $line"                      "$(names_in "$T/ok")" 'only:/factory/agents/y\.md:1:'
done
# a link whose path holds the name is not a use of the tool; the same line with a real use is
printf 'Docs: (https://code.claude.com/docs/en/sub-agents, https://x.y/skills).\n' > "$T/ok/factory/agents/y.md"
expect "self-test: a name only inside a URL passes"                "$(names_in "$T/ok")" none
printf 'Spawn a sub-agent (https://code.claude.com/docs/en/sub-agents).\n' > "$T/ok/factory/agents/y.md"
expect "self-test: a name beside a URL still fails"                "$(names_in "$T/ok")" 'only:/factory/agents/y\.md:1:'
printf 'Use Agent tool to dispatch, in Claude Code.\n' > "$T/ok/factory/agents/y.md"
expect "self-test: a bare Agent tool on a Claude Code line passes" "$(names_in "$T/ok")" none
rm "$T/ok/factory/agents/y.md"
# p0f-48 AC3: the check counts the files it read, and fails when it read none
expect "self-test: a repo with files reports a count of 3"         "$([ "$(count_files "$T/sp ace/ok")" = 3 ] || echo "count was $(count_files "$T/sp ace/ok")")" none
mkdir -p "$T/empty"
expect "self-test: a repo with no files read fails"                "$(names_in "$T/empty")" 'only:: read no rule files, so nothing was checked$'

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
  expect "no Claude-only name outside a Claude Code line in $r ($(count_files "$r") files read)" "$(names_in "$r")" none
done
exit "$fail"
