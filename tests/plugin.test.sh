#!/usr/bin/env bash
# Checks that the generated agents are up to date and that every manifest has the same version.
cd "$(dirname "$0")/.." || exit 1
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
fails=0
bash scripts/build-agents.sh "$tmp"
diff -r "$tmp" agents || { echo "FAIL agents/ is out of date: run scripts/build-agents.sh"; fails=1; }
for m in package.json .antigravity-plugin/plugin.json; do
  [[ $(jq -r .version .claude-plugin/plugin.json) == $(jq -r .version "$m") ]] || { echo "FAIL $m has another version"; fails=1; }
done
((fails)) || echo passed
exit $fails
