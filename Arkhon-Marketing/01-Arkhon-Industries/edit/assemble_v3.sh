#!/usr/bin/env bash
# 01 Arkhon Industries v3 — "One Line" motion-graphics cut. Picture = deterministic three.js render (../motion/scene.html, render.js)
# + product name cards + real logo end card. Narration: Sterling (vo_v2_sterling.mp3). Score: music_v2.mp3. No generated footage, no UI.
set -euo pipefail; cd "$(dirname "$0")"; source ../../Shared-Cinematic-Identity/lib.sh; S=../source
ffmpeg -v error -y -framerate 24 -i ../motion/frames/f%05d.png -loop 1 -i $L/lab_roster.png -loop 1 -i $L/lab_rq.png -filter_complex \
"[0:v]format=yuv444p,noise=alls=5:allf=t,format=rgba[m];\
[1:v]format=rgba,fade=in:st=21.4:d=0.5:alpha=1,fade=out:st=24.1:d=0.4:alpha=1[r];\
[2:v]format=rgba,fade=in:st=24.8:d=0.5:alpha=1,fade=out:st=28.4:d=0.4:alpha=1[q];\
[m][r]overlay=shortest=1[x];[x][q]overlay=shortest=1,trim=duration=33,$V" $ENC m1.mp4
card m2.mp4 11.0 $L/arkhon_lockup.png $L/arkhon_line.png $L/arkhon_url.png 2.2 3.4 10.0
ffmpeg -v error -y -i m1.mp4 -i m2.mp4 -filter_complex "[0:v][1:v]xfade=transition=fade:duration=0.9:offset=32.0,format=yuv420p" $ENC m12.mp4
SEGS=(m12.mp4)
finish ../../Final-Exports/01_Arkhon-Industries_One-Line_v3-motion_16x9_1080p.mp4 $S/vo_v2_sterling.mp3 $S/music_v2.mp3 400
echo done
