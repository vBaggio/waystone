#!/usr/bin/env bash
# Stops the agent from pushing straight to a protected branch.
# Acts only in projects that have .waystone/config.md. Needs jq; without it, the guard is off.
# It reads the command before it runs, so switching branch and pushing must be separate commands.
# Serves Claude Code (.claude-plugin/plugin.json) and Antigravity (hooks.json), which send and expect different JSON.
# This catches accidents. It is not a security barrier: use branch protection on the server for that.
command -v jq >/dev/null || exit 0
input=$(cat)
cmd=$(jq -r '.tool_input.command // .toolCall.args.CommandLine // empty' <<<"$input")
[[ "$cmd" == *push* ]] || exit 0
antigravity=$(jq -r 'if .toolCall then 1 else empty end' <<<"$input")
cwd=$(jq -r '[.toolCall.args.Cwd, .cwd, .workspacePaths[0]?] | map(select(. != null and . != "")) | first // empty' <<<"$input")
[[ -n "$cwd" ]] || cwd=${CLAUDE_PROJECT_DIR:-.}

# Text inside a heredoc is usually a file being written, not a command.
code=$(awk '
  skip { line=$0; sub(/^\t+/, "", line); if (line == word) skip=0; next }
  { print
    if (match($0, /<<-?[ ]*["\047\\]?[A-Za-z_][A-Za-z0-9_]*/) && substr($0, RSTART, 3) != "<<<") {
      word=substr($0, RSTART, RLENGTH); gsub(/^<<-?[ ]*["\047\\]?/, "", word); skip=1 } }' <<<"$cmd")

# Only "git ... push" where a command can start, so quoting it in a message does not count.
start='(^|[;&|(!]|(^|[[:space:]])(then|do|else))[[:space:]]*([A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*[[:space:]]+)*'
opt='(-[Cc][[:space:]]+[^[:space:];&|]+|--?[^[:space:];&|]+)'
segments=$(tr -d "\"'" <<<"$code" | grep -oE "${start}git([[:space:]]+$opt)*[[:space:]]+push([[:space:]][^;&|)]*)?\$|${start}git([[:space:]]+$opt)*[[:space:]]+push([[:space:]][^;&|)]*)?[;&|)]")
[[ -n "$segments" ]] || exit 0

while read -r seg; do
  seg=${seg%[;&|)]}
  [[ -n "$seg" ]] || continue
  dir=$cwd
  if [[ "$seg" =~ [[:space:]]-C[[:space:]]+([^[:space:]]+).*[[:space:]]push ]]; then
    dir=${BASH_REMATCH[1]/#\~/$HOME}
    [[ "$dir" == /* ]] || dir=$cwd/$dir
  fi
  root=$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null) || continue
  [[ -f "$root/.waystone/config.md" ]] || continue

  # Protected: main, master, the remote's default branch and "Protected branches" in config.md.
  protected=" main master $(git -C "$root" symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null | sed 's#^origin/##') "
  protected+="$(sed -nE 's/^- \*\*Protected branches:\*\*//p' "$root/.waystone/config.md" | tr -d '`' | tr ',' ' ') "
  branch=$(git -C "$dir" symbolic-ref --short HEAD 2>/dev/null)
  is_protected() { [[ -n "$1" && "$protected" == *" $1 "* ]]; }

  args=$(sed -E 's/^.*[[:space:]]push([[:space:]]+|$)//' <<<"$seg")
  blocked=""
  # These publish every local branch, the protected ones included.
  [[ " $args " =~ [[:space:]](--all|--mirror|--branches)[[:space:]] ]] && blocked=1
  pos=()
  read -ra words <<<"$args"
  for w in "${words[@]}"; do [[ "$w" == -* || "$w" =~ ^[0-9]*\> ]] || pos+=("$w"); done
  if (( ${#pos[@]} <= 1 )); then
    # With no refspec, the target can be the current branch or the one it tracks.
    upstream=$(git -C "$dir" rev-parse --abbrev-ref '@{upstream}' 2>/dev/null)
    mode=$(git -C "$dir" config push.default)
    is_protected "$branch" && blocked=1
    [[ "$mode" == upstream || "$mode" == tracking ]] && is_protected "${upstream#*/}" && blocked=1
  else
    for ref in "${pos[@]:1}"; do
      target=${ref#+}; target=${target##*:}; target=${target#refs/heads/}
      [[ "$target" == HEAD || "$target" == @ ]] && target=$branch
      is_protected "$target" && blocked=1
    done
  fi
  if [[ -n "$blocked" ]]; then
    msg="Waystone: pushing straight to a protected branch is blocked. Push the feature's branch and open a pull request."
    [[ -n "$antigravity" ]] && { jq -n --arg r "$msg" '{decision:"deny",reason:$r}'; exit 0; }
    echo "$msg" >&2
    exit 2
  fi
done <<<"$segments"
exit 0
