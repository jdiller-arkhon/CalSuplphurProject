#!/usr/bin/env bash
# 6 s bumpers (hero 2.5 s + end card 3.5 s) and stills/thumbnails pulled from the finished films.
set -euo pipefail; cd "$(dirname "$0")/../Final-Exports"
# name | hero-start | endcard-start | still times
J="01_Arkhon-Industries_Beyond-What-Is_16x9_1080p|5.2|40.5|1 7 24 41
02_RouteHQ-with-Lane_Work-Reimagined_16x9_1080p|1.0|29.8|2 12 18 31
03_Roster_Built-for-Those-Who-Fly_16x9_1080p-upscaled|13.0|27.6|2 9 14 29
04_Roster_A-Higher-Standard-of-Perspective_16x9_1080p-upscaled|31.0|30.4|1 5 14 32"
while IFS='|' read -r n h e ts; do
  b=bumpers-6s/${n/16x9/16x9_6s}.mp4
  ffmpeg -nostdin -v error -y -ss $h -t 2.5 -i $n.mp4 -ss $e -t 3.5 -i $n.mp4 -filter_complex "[0:v]fade=out:st=2.2:d=0.3[a];[1:v]fade=in:d=0.3,fade=out:st=3.0:d=0.5[b];[0:a]afade=in:d=0.3[x];[1:a]afade=out:st=2.8:d=0.7[y];[a][x][b][y]concat=n=2:v=1:a=1[v][o]" -map "[v]" -map "[o]" -c:v libx264 -crf 18 -c:a aac -b:a 256k -movflags +faststart "$b"
  i=0; for t in $ts; do i=$((i+1)); ffmpeg -nostdin -v error -y -ss $t -i $n.mp4 -frames:v 1 stills/${n%%_16x9*}_still$i.png; done
  ffmpeg -nostdin -v error -y -ss ${ts##* } -i $n.mp4 -frames:v 1 -vf scale=1280:720 -q:v 2 stills/${n%%_16x9*}_thumbnail_1280x720.jpg
  echo "$b"
done <<< "$J"
