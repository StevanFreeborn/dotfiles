#!/usr/bin/env bash
# run_once_linux_configure-shell.sh
# Configures zsh as the default shell.
# This script runs once (unless deleted from the chezmoi state).

set -euo pipefail

if [ "$(uname -s)" != "Linux" ]; then
    echo "Skipping: Linux only."
    exit 0
fi

echo "==> Configuring shell environment (Linux)..."

# --- Set zsh as default shell ---
ZSH_PATH=$(command -v zsh 2>/dev/null || echo "")

if [ -z "$ZSH_PATH" ]; then
    echo "  ERROR: zsh is not installed. Run the package install script first."
    exit 1
fi

CURRENT_SHELL=$(getent passwd "$USER" | cut -d: -f7)

if [ "$CURRENT_SHELL" != "$ZSH_PATH" ]; then
    echo "  Setting zsh as default shell..."
    chsh -s "$ZSH_PATH"
    echo "  Default shell set to: $ZSH_PATH"
else
    echo "  zsh is already the default shell"
fi

echo "==> Shell configuration complete!"
echo "    NOTE: Log out and back in (or restart your terminal) for shell changes to take effect."
