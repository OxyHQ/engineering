#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ORG_SOURCE="$SCRIPT_DIR/org/CLAUDE.md"
PERSONAL_SOURCE="$SCRIPT_DIR/personal/CLAUDE.md"
PERSONAL_TARGET="$HOME/.claude/CLAUDE.md"

# Determine org target based on OS
if [[ "$OSTYPE" == "darwin"* ]]; then
    ORG_TARGET="/Library/Application Support/ClaudeCode/CLAUDE.md"
    ORG_DIR="/Library/Application Support/ClaudeCode"
else
    ORG_TARGET="/etc/claude-code/CLAUDE.md"
    ORG_DIR="/etc/claude-code"
fi

ORG_ONLY=false
if [[ "${1:-}" == "--org-only" ]]; then
    ORG_ONLY=true
fi

echo "=== Oxy Dev Config Installer ==="
echo ""

# --- Org-level config ---
echo "[1/2] Installing org-level CLAUDE.md"
echo "      Target: $ORG_TARGET"
if [ ! -d "$ORG_DIR" ]; then
    sudo mkdir -p "$ORG_DIR"
fi
sudo cp "$ORG_SOURCE" "$ORG_TARGET"
sudo chmod 644 "$ORG_TARGET"
echo "      Done."

# --- Personal config ---
if [ "$ORG_ONLY" = true ]; then
    echo "[2/2] Skipping personal config (--org-only)"
else
    echo "[2/2] Installing personal CLAUDE.md"
    echo "      Target: $PERSONAL_TARGET"
    mkdir -p "$HOME/.claude"
    if [ -f "$PERSONAL_TARGET" ]; then
        echo "      Backing up existing → ${PERSONAL_TARGET}.backup"
        cp "$PERSONAL_TARGET" "${PERSONAL_TARGET}.backup"
    fi
    cp "$PERSONAL_SOURCE" "$PERSONAL_TARGET"
    echo "      Done."
fi

echo ""
echo "=== Installation complete ==="
echo ""
echo "Restart Claude Code for changes to take effect."
