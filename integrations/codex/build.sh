#!/usr/bin/env bash
# Builds catherder-codex.zip, a skills-only package for OpenAI's plugin portal
# (ChatGPT and Codex). It reuses this repo's skills with provider-neutral wording,
# and leaves out the hook and the Claude-only /laser test.
# Run from anywhere: bash integrations/codex/build.sh   ->  dist/catherder-codex.zip
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
OUT="$ROOT/dist"
WORK="$(mktemp -d)"
PKG="$WORK/catherder"
mkdir -p "$PKG/.claude-plugin" "$PKG/skills" "$OUT"

for s in herding herd headcount vet catsitter catflap; do
  cp -R "$ROOT/skills/$s" "$PKG/skills/$s"
done
cp "$ROOT/LICENSE" "$PKG/LICENSE"
cp "$ROOT/integrations/codex/README-codex.md" "$PKG/README.md"

# Provider-neutral wording.
find "$PKG/skills" -name '*.md' -print0 | xargs -0 perl -pi -e '
  s/Claude Code/the coding agent/g;
  s/Claude\x27s/the assistant\x27s/g;
  s/\bClaude\b/the assistant/g;
  s/^(\s*)the assistant /$1The assistant /;
'

cat > "$PKG/.claude-plugin/plugin.json" <<'EOF'
{
  "name": "catherder",
  "version": "0.5.1",
  "description": "Keeps long tasks on course, however shiny the laser pointer: a written brief, automatic headcounts for drift, logged changes of plan and handoffs to a new session.",
  "author": { "name": "muskelonalt", "url": "https://github.com/muskelonalt" },
  "homepage": "https://github.com/muskelonalt/catherder",
  "license": "MIT"
}
EOF

rm -f "$OUT/catherder-codex.zip"
(cd "$WORK" && zip -qr "$OUT/catherder-codex.zip" catherder -x '*.DS_Store' '*__pycache__*')
rm -rf "$WORK"
echo "Built $OUT/catherder-codex.zip"
