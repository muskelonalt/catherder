#!/usr/bin/env bash
# CatHerder one-line installer.
#
#   curl -fsSL https://raw.githubusercontent.com/muskelonalt/catherder/main/install.sh | bash
#
# Installs CatHerder for every AI coding agent it finds on this machine:
#   - Claude Code: the full plugin, from this repo's marketplace
#   - Gemini CLI:  the extension (the repo's "gemini" branch)
#   - Codex and other Agent Skills readers: skills in ~/.agents/skills
# Add --project to also set up the current project for Cursor, GitHub Copilot and
# any AGENTS.md reader:
#
#   curl -fsSL https://raw.githubusercontent.com/muskelonalt/catherder/main/install.sh | bash -s -- --project
#
# Safe to run again: it updates what's there and never deletes your own files.
set -euo pipefail

REPO="muskelonalt/catherder"
PROJECT=0
for arg in "$@"; do
  case "$arg" in
    --project) PROJECT=1 ;;
    -h|--help) sed -n '2,16p' "$0" 2>/dev/null || true; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; exit 1 ;;
  esac
done

say()  { printf '🐈 %s\n' "$*"; }
skip() { printf '   %s\n' "$*"; }
have() { command -v "$1" >/dev/null 2>&1; }

# Fetch the repo once (or use a local checkout via CATHERDER_SRC).
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
if [ -n "${CATHERDER_SRC:-}" ]; then
  SRC="$CATHERDER_SRC"
else
  have curl || { echo "CatHerder needs curl." >&2; exit 1; }
  curl -fsSL "https://codeload.github.com/$REPO/tar.gz/refs/heads/main" | tar -xz -C "$TMP"
  SRC="$(find "$TMP" -mindepth 1 -maxdepth 1 -type d | head -n 1)"
fi
[ -f "$SRC/.claude-plugin/plugin.json" ] || { echo "Couldn't read the CatHerder files." >&2; exit 1; }
DONE=0

# Claude Code: the full plugin (skills, hook, /laser).
if have claude; then
  say "Claude Code: installing the plugin"
  claude plugin marketplace add "$REPO" >/dev/null 2>&1 || claude plugin marketplace update catherder-plugins >/dev/null 2>&1 || true
  if claude plugin install catherder@catherder-plugins >/dev/null 2>&1; then DONE=$((DONE+1)); else skip "couldn't install; in Claude Code run: /plugin install catherder --marketplace $REPO"; fi
fi

# Gemini CLI: the extension lives at the root of the repo's "gemini" branch.
if have gemini; then
  say "Gemini CLI: installing the extension"
  if gemini extensions install "https://github.com/$REPO" --ref gemini; then DONE=$((DONE+1)); else skip "already installed? update with: gemini extensions update catherder"; fi
fi

# Agent Skills (Codex and other tools that read ~/.agents/skills): provider-neutral skills.
SKILLS_DIR="${AGENTS_SKILLS_DIR:-$HOME/.agents/skills}"
if have codex || [ -d "$HOME/.agents" ] || [ -d "$HOME/.codex" ]; then
  say "Codex and Agent Skills readers: installing skills to $SKILLS_DIR"
  mkdir -p "$SKILLS_DIR"
  for s in herding herd headcount vet catsitter catflap; do
    rm -rf "$SKILLS_DIR/$s.catherder-tmp"
    cp -R "$SRC/skills/$s" "$SKILLS_DIR/$s.catherder-tmp"
    find "$SKILLS_DIR/$s.catherder-tmp" -name '*.md' -print0 | xargs -0 perl -pi -e '
      s/Claude Code/the coding agent/g; s/Claude\x27s/the assistant\x27s/g; s/\bClaude\b/the assistant/g;'
    rm -rf "$SKILLS_DIR/$s"
    mv "$SKILLS_DIR/$s.catherder-tmp" "$SKILLS_DIR/$s"
  done
  DONE=$((DONE+1))
fi

# Per-project setup: Cursor, GitHub Copilot and AGENTS.md readers.
if [ "$PROJECT" = 1 ]; then
  say "This project ($(pwd)): Cursor rule and commands, Copilot instructions and prompts, AGENTS.md"
  I="$SRC/integrations"
  mkdir -p .cursor/rules .cursor/commands .github/prompts
  cp "$I/cursor/.cursor/rules/catherder.mdc" .cursor/rules/
  cp "$I"/cursor/.cursor/commands/*.md .cursor/commands/
  cp "$I"/copilot/.github/prompts/*.prompt.md .github/prompts/
  # Add CatHerder's section to shared instruction files without touching the rest.
  add_section() {  # file
    local f="$1" start="<!-- catherder:start -->" end="<!-- catherder:end -->"
    touch "$f"
    perl -0pi -e "s/\n?\Q$start\E.*?\Q$end\E\n?//s" "$f"
    { [ -s "$f" ] && printf '\n'; printf '%s\n' "$start"; cat "$I/AGENTS.md"; printf '%s\n' "$end"; } >> "$f"
  }
  add_section AGENTS.md
  add_section .github/copilot-instructions.md
  DONE=$((DONE+1))
fi

if [ "$DONE" = 0 ]; then
  say "No supported AI coding agent found here (Claude Code, Gemini CLI or Codex)."
  skip "For a project using Cursor or GitHub Copilot, run this again with --project."
  skip "For the Claude app: Customize → Plugins → Add marketplace → $REPO"
else
  say "Done. Start a long task and look for \"Collar on: …\"."
fi
