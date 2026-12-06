#!/usr/bin/env bash
# 9:16 adaptation: full 16:9 frame scaled to width, centred, over a darkened blurred fill. No re-generation.
set -euo pipefail; cd "$(dirname "$0")/../Final-Exports"
for f in 0[1234]_*16x9*.mp4; do [[ $f == *MASTER* ]] && continue; o=9x16/${f/16x9/9x16}
ffmpeg -v error -y -i "$f" -filter_complex "[0:v]split[a][b];[a]scale=-2:1920,crop=1080:1920,boxblur=40:2,eq=brightness=-0.25:saturation=0.7[bg];[b]scale=1080:-2[fg];[bg][fg]overlay=0:(H-h)/2,format=yuv420p" -c:v libx264 -crf 19 -preset medium -c:a copy -movflags +faststart "$o"; echo "$o"; done
