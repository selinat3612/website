#!/usr/bin/env bash
# Encode a video for the web and upload it, with a poster frame, to the R2 media bucket.
# Videos never go in git: pages refer to them as "media:<key>" (templates/components/figure.html).
#
#   scripts/media.sh clip.mov pace/slip.mp4           # with sound, player controls
#   scripts/media.sh --loop clip.mov pace/slip.mp4    # silent, for autoplay loops (like a GIF)
#   scripts/media.sh --no-upload clip.mov pace/slip.mp4   # encode only, to look at it first
#   scripts/media.sh --raw report.pdf pace/report.pdf     # upload any file as it is
#
# Encoded files land in media/<key> (gitignored), so you can check them before they go up.
# Settings: MEDIA_BUCKET (default selina-tran-media), MAX_WIDTH (1280), CRF (26; lower is
# better quality and bigger). Uploading needs `npx wrangler login` once, or CLOUDFLARE_API_TOKEN.
set -euo pipefail

bucket=${MEDIA_BUCKET:-selina-tran-media}
max_width=${MAX_WIDTH:-1280}
crf=${CRF:-26}
loop=false upload=true raw=false

while [[ $# -gt 0 && $1 == --* ]]; do
    case $1 in
        --loop) loop=true ;;
        --no-upload) upload=false ;;
        --raw) raw=true ;;
        -h | --help) sed -n '2,14p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        *) echo "unknown option $1" >&2; exit 2 ;;
    esac
    shift
done
[[ $# -eq 2 ]] || { echo "usage: $0 [--loop] [--no-upload] [--raw] <input> <key>" >&2; exit 2; }
input=$1 key=${2#/}

root=$(cd "$(dirname "$0")/.." && pwd)
out="$root/media/$key"
mkdir -p "$(dirname "$out")"

put() { # put <file> <key> <content-type>
    npx --yes wrangler@4 r2 object put "$bucket/$2" --remote --file "$1" \
        --content-type "$3" --cache-control "public, max-age=2592000"
}

if $raw; then
    cp "$input" "$out"
    type=$(file --brief --mime-type "$out" 2>/dev/null || echo application/octet-stream)
    $upload && put "$out" "$key" "$type"
    echo "uploaded $key ($(du -h "$out" | cut -f1))"
    exit 0
fi

[[ $key == *.mp4 ]] || { echo "key must end in .mp4 (H.264 plays everywhere)" >&2; exit 2; }
poster="${out%.*}.jpg"

audio=(-c:a aac -b:a 128k)
$loop && audio=(-an)
# H.264 High profile, yuv420p (Safari), even dimensions, at most max_width wide, never upscaled.
# +faststart puts the index at the front so playback starts before the download ends.
ffmpeg -hide_banner -loglevel warning -stats -y -i "$input" \
    -vf "scale='min($max_width,iw)':-2:flags=lanczos,format=yuv420p" \
    -c:v libx264 -preset slow -crf "$crf" -profile:v high -movflags +faststart \
    "${audio[@]}" "$out"
ffmpeg -hide_banner -loglevel error -y -i "$out" -frames:v 1 -q:v 3 "$poster"

echo "encoded media/$key ($(du -h "$out" | cut -f1)), poster $(du -h "$poster" | cut -f1)"

if $upload; then
    put "$out" "$key" video/mp4
    put "$poster" "${key%.*}.jpg" image/jpeg
    echo "uploaded to r2://$bucket/$key"
fi

attrs=""
$loop && attrs=" source_attributes={['autoplay muted loop playsinline']}"
cat <<EOF

In the page:
{% <figure src={['media:$key']}$attrs> %}
Caption.
{% </figure> %}
EOF
