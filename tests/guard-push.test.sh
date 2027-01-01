#!/usr/bin/env bash
# Runs scripts/guard-push.sh against throwaway repos. Nothing is pushed.
here=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
fails=0; total=0
new() { git init -q -b "$2" "$tmp/$1"; git -C "$tmp/$1" -c user.name=t -c user.email=t@example.com -c commit.gpgsign=false commit -q --allow-empty -m x; }
new onmain main; new onblock main; new plain main
mkdir -p "$tmp"/{onmain,onblock}/.waystone
echo '- **Protected branches:** `main`, `release`' | tee "$tmp/onmain/.waystone/config.md" > "$tmp/onblock/.waystone/config.md"
git -C "$tmp/onblock" switch -qc b1-login
check() { # expected exit code, repo, command. Runs once in each tool's format.
  total=$((total+2)); local out want=""
  out=$(jq -n --arg c "$3" --arg d "$tmp/$2" '{cwd:$d,workspacePaths:[$d],toolCall:{name:"run_command",args:{CommandLine:$c}}}' | bash "$here/scripts/guard-push.sh" 2>/dev/null); got=$?
  [[ $1 == 2 ]] && want=deny
  [[ $got == 0 && "$(jq -r '.decision // empty' <<<"$out")" == "$want" ]] || { fails=$((fails+1)); echo "FAIL antigravity want '$want' got $got '$out': [$2] $3"; }
  jq -n --arg c "$3" --arg d "$tmp/$2" '{cwd:$d,tool_input:{command:$c}}' | bash "$here/scripts/guard-push.sh" 2>/dev/null; got=$?
  [[ $got == "$1" ]] || { fails=$((fails+1)); echo "FAIL want $1 got $got: [$2] $3"; }
}
check 2 onmain 'git push'
check 2 onmain 'git push origin'
check 2 onmain 'git push -u origin HEAD'
check 2 onmain 'git push origin main 2>&1 | tail -3'
check 2 onmain 'npm test && git push'
check 2 onmain 'git push; echo done'
check 2 onmain '(git push)'
check 2 onmain 'if true; then git push; fi'
check 2 onmain 'GIT_TRACE=1 git push'
check 2 onmain $'git status\ngit push'
check 2 onmain $'cat > a.txt <<EOF\nhello\nEOF\ngit push'
check 2 onblock 'git push origin main'
check 2 onblock 'git push origin "main"'
check 2 onblock 'git push origin HEAD:main'
check 2 onblock 'git push origin +b1-login:refs/heads/main'
check 2 onblock 'git push origin release'
check 2 onblock 'git push --all origin'
check 2 onblock 'git push && git push origin main'
check 2 onblock "git -C $tmp/onmain push"
check 2 onblock 'git -C ../onmain push'
check 0 onblock 'git push'
check 0 onblock 'git push 2>&1'
check 0 onblock 'git push -u origin b1-login'
check 0 onblock 'git push origin HEAD'
check 0 onblock 'git push origin main-menu'
check 0 onmain 'git push origin b1-login'
check 0 onmain 'git stash push -m wip'
check 0 onmain 'git commit -m "push the button"'
check 0 onmain 'echo "git push origin main"'
check 0 onmain $'cat > a.txt <<\'EOF\'\ngit push origin main\nEOF'
check 0 onmain 'git status'
check 0 plain 'git push origin main'
git -C "$tmp/onblock" config push.default upstream
git -C "$tmp/onblock" remote add origin "$tmp/onmain"; git -C "$tmp/onblock" fetch -q origin
git -C "$tmp/onblock" branch -q -u origin/main
check 2 onblock 'git push'
echo "$((total-fails))/$total passed"; exit $((fails>0))
