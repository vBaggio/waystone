#!/usr/bin/env bash
# Builds the agents of each tool from src/agents/, the only place to edit them.
# Each tool has its own names for models and tools, so the header changes and the instructions do not.
# Usage: scripts/build-agents.sh [output folder, default agents]
cd "$(dirname "$0")/.." || exit 1
out=${1:-agents}; mkdir -p "$out/claude"
build() { # tool, source, target
  awk -v tool="$1" -v src="$2" '
    /^---$/ && n < 2 { n++; print; if (n == 1) print "# Generated from " src " by scripts/build-agents.sh. Do not edit."; next }
    n >= 2 { print; next }
    /^(claude|antigravity):$/ { block = substr($0, 1, length($0) - 1); next }
    /^  / && block { if (block == tool) print substr($0, 3); next }
    { block = ""; print }' "$2" > "$3"
}
for f in src/agents/*.md; do
  build antigravity "$f" "$out/${f##*/}"
  build claude "$f" "$out/claude/${f##*/}"
done
