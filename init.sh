#!/usr/bin/env bash
set -euo pipefail

# Check if the nix command is available
if command -v nix >/dev/null 2>&1; then
  echo "✅ Nix is already installed."
else
  echo "🚀 Installing Nix..."
  sh <(curl -L https://install.determinate.systems/nix) install
fi

# Path to nix-daemon.sh
NIX_PROFILE_SCRIPT="/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh"

# Source only if nix is not yet available in the current session
if [ -f "$NIX_PROFILE_SCRIPT" ] && ! command -v nix >/dev/null 2>&1; then
  echo "🔄 Sourcing nix-daemon.sh for current session..."
  # shellcheck disable=SC1090
  . "$NIX_PROFILE_SCRIPT"
fi

echo "✨ Nix is ready."

# Check if the mise command is available
if command -v mise >/dev/null 2>&1; then
  echo "✅ mise is already installed."
else
  echo "🚀 Installing mise..."
  curl https://mise.run | sh
fi

# Activate mise for current session
if [ -f "${HOME}/.local/bin/mise" ] && ! command -v mise >/dev/null 2>&1; then
  eval "$("${HOME}/.local/bin/mise" activate bash)"
fi

echo "ℹ️  Add the following line to your shell profile (~/.bashrc, ~/.zshrc, etc.):"
echo '  eval "$(~/.local/bin/mise activate bash)"   # for bash'
echo '  eval "$(~/.local/bin/mise activate zsh)"    # for zsh'

echo "✨ mise is ready."

echo "ℹ️  Run ./apply.sh to install packages."
