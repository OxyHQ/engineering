#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ORG_SOURCE="$SCRIPT_DIR/org/CLAUDE.md"
PERSONAL_SOURCE="$SCRIPT_DIR/personal/CLAUDE.md"
ORG_TARGET="/etc/claude-code/CLAUDE.md"
PERSONAL_TARGET="$HOME/.claude/CLAUDE.md"

echo "=== Oxy Dev Config Installer ==="
echo ""

# --- Org-level config ---
echo "[1/2] Installing org-level CLAUDE.md → $ORG_TARGET"
if [ ! -d "/etc/claude-code" ]; then
    sudo mkdir -p /etc/claude-code
fi
sudo cp "$ORG_SOURCE" "$ORG_TARGET"
sudo chmod 644 "$ORG_TARGET"
echo "      Done."

# --- Personal config ---
echo "[2/2] Installing personal CLAUDE.md → $PERSONAL_TARGET"
mkdir -p "$HOME/.claude"
cp "$PERSONAL_SOURCE" "$PERSONAL_TARGET"
echo "      Done."

echo ""
echo "=== Installation complete ==="
echo "  Org config:      $ORG_TARGET"
echo "  Personal config:  $PERSONAL_TARGET"
echo ""
echo "Restart Claude Code for changes to take effect."
