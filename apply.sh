#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 Installing packages via Nix..."
nix-env -i -f "$SCRIPT_DIR/packages.nix"
echo "✨ Packages are ready."
