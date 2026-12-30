#!/usr/bin/env bash
# Preview the site, drafts included, at http://127.0.0.1:1111, or the port it prints if that is taken. Uses Zola if it is installed
# (Homebrew, or inside the Nix shell), or else the Nix shell's.
#   scripts/preview.sh [any other `zola serve` options]
set -euo pipefail
cd "$(dirname "$0")/.."
PATH="$PATH:/opt/homebrew/bin:/usr/local/bin" # apps opened from the Dock may not have Homebrew's

if command -v zola >/dev/null; then
    exec zola serve --drafts --port 1111 "$@"
elif command -v nix >/dev/null; then
    exec nix develop -c zola serve --drafts --port 1111 "$@"
fi
echo "Zola isn't installed. On a Mac, run scripts/setup-mac.sh" >&2
exit 1
