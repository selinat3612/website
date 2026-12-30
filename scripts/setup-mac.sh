#!/usr/bin/env bash
# Set up a Mac to work on the site. Safe to run again.
set -euo pipefail
cd "$(dirname "$0")/.."

# A new Homebrew isn't on the PATH until the terminal is reopened.
for brew in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if ! command -v brew >/dev/null && [[ -x $brew ]]; then eval "$("$brew" shellenv)"; fi
done
command -v brew >/dev/null || { echo "Install Homebrew first: https://brew.sh" >&2; exit 1; }

brew bundle --file=Brewfile
pre-commit install
echo "Ready. Preview the site with: scripts/preview.sh"
