#!/usr/bin/env bash
# Checks that the generated agents are up to date and listed, that files named in the skills exist and that every manifest has the same version.
cd "$(dirname "$0")/.." || exit 1
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
fails=0
bash scripts/build-agents.sh "$tmp"
diff -r "$tmp" agents || { echo "FAIL agents/ is out of date: run scripts/build-agents.sh"; fails=1; }
for f in agents/claude/*.md; do
  jq -e --arg f "./$f" '.agents | index($f)' .claude-plugin/plugin.json > /dev/null || { echo "FAIL $f is not listed in .claude-plugin/plugin.json"; fails=1; }
done
# Files a skill points to must exist.
for s in skills/*/SKILL.md; do
  for r in $(grep -oE '`(\.\./setup/)?(guides|templates|presets)/[a-z-]+\.md`' "$s" | tr -d '`'); do
    [[ -f "${s%/*}/$r" ]] || { echo "FAIL $s points to $r, which does not exist"; fails=1; }
  done
done
for m in package.json .antigravity-plugin/plugin.json; do
  [[ $(jq -r .version .claude-plugin/plugin.json) == $(jq -r .version "$m") ]] || { echo "FAIL $m has another version"; fails=1; }
done
((fails)) || echo passed
exit $fails
