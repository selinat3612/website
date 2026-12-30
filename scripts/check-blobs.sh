#!/usr/bin/env bash
# Fail if any commit in a range adds a file over the size limit or a video, archive or design file, even one a
# later commit deletes (it would stay in history). CI runs it on every push and PR, so it also
# catches commits made with --no-verify or without the hooks installed.
#
#   scripts/check-blobs.sh origin/main..HEAD
#   MAX_KB=2048 scripts/check-blobs.sh <range>
set -euo pipefail
range=${1:?usage: $0 <rev-range>}
max=$(( ${MAX_KB:-2048} * 1024 ))
pattern='\.(mp4|m4v|mov|webm|mkv|avi|gif|zip|tar|gz|7z|psd|ai|fig|sketch|xd)$'

bad=0
while read -r type sha size path; do
    [[ $type == blob ]] || continue
    if (( size > max )); then
        echo "check-blobs: $path is $((size / 1024)) KB (limit ${MAX_KB:-2048} KB)" >&2; bad=1
    fi
    if grep -qiE "$pattern" <<<"$path"; then
        echo "check-blobs: $path does not belong in git (videos: scripts/media.sh; design files: export to PNG or SVG)" >&2; bad=1
    fi
done < <(git rev-list --objects "$range" -- | git cat-file --batch-check='%(objecttype) %(objectname) %(objectsize) %(rest)')

if (( bad )); then
    echo "Remove the file from the branch's history (e.g. git rebase -i, drop or amend the commit) and force-push." >&2
fi
exit $bad
