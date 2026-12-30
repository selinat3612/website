#!/usr/bin/env bash
# Check that every media:<key> the content refers to exists in the R2 bucket, by asking
# extra.media_url for it (posters too, for videos). Run by pre-commit and CI.
set -euo pipefail
cd "$(dirname "$0")/.."

base=$(sed -n 's/^media_url *= *"\(.*\)"/\1/p' zola.toml)
[[ -n $base ]] || { echo "check-media: no media_url in zola.toml" >&2; exit 1; }

# Runs on the Bash 3.2 that macOS ships, so no mapfile.
keys=()
while IFS= read -r key; do keys+=("$key"); done < <(grep -rhoE "media:[^]'\"[:space:]]+" content | sed 's/^media://' | sort -u)
[[ ${#keys[@]} -gt 0 ]] || exit 0

missing=0
for key in "${keys[@]}"; do
    urls=("$base/$key")
    [[ $key =~ \.(mp4|webm)$ ]] && urls+=("$base/${key%.*}.jpg")
    for url in "${urls[@]}"; do
        code=$(curl -sS -o /dev/null -I -w '%{http_code}' --retry 2 "$url" || echo "error")
        if [[ $code != 200 ]]; then
            echo "check-media: $url -> $code (upload it with scripts/media.sh)" >&2
            missing=1
        fi
    done
done
exit $missing
