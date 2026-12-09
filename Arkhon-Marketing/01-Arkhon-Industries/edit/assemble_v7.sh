#!/usr/bin/env bash
# 01 Arkhon Industries v7 (v6 + Seedance opening shot) — "One Line", black + bright-white monochrome cut.
# Seven new 2K stills (source/bw/) animated locally with slow camera moves; Gideon VO (take 1); new score music_v3.
set -euo pipefail; cd "$(dirname "$0")"; source ../../Shared-Cinematic-Identity/lib.sh; S=../source; B=$S/bw
MONO="hue=s=0,eq=contrast=1.12:gamma=0.95,curves=master='0/0 0.18/0.06 0.7/0.78 1/1',vignette=PI/4.5,noise=alls=5:allf=t,format=yuv420p"
# still <img> <out> <dur> <zoom-start> <zoom-end> <pan: c|l|r|u|d>
still(){
  local f=$(echo "$3*24"|bc|cut -d. -f1) z0=$4 z1=$5 x y
  case $6 in
    l) x="(iw-iw/zoom)*(1-on/$f)"; y="(ih-ih/zoom)/2";;
    r) x="(iw-iw/zoom)*(on/$f)";   y="(ih-ih/zoom)/2";;
    u) x="(iw-iw/zoom)/2"; y="(ih-ih/zoom)*(1-on/$f)";;
    d) x="(iw-iw/zoom)/2"; y="(ih-ih/zoom)*(on/$f)";;
    *) x="(iw-iw/zoom)/2"; y="(ih-ih/zoom)/2";;
  esac
  ffmpeg -nostdin -v error -y -loop 1 -i "$1" -vf "scale=7680:-2:flags=lanczos,zoompan=z='$z0+($z1-$z0)*on/$f':x='$x':y='$y':d=$f:s=1920x1080:fps=24,setsar=1,$MONO,fade=in:st=0:d=0.25" -frames:v $f $ENC "$2"
}
still $B/I1_line.png   v1.mp4 3.4  1.00 1.18 c   # "Everything that has ever changed the world... began as a line"
ffmpeg -nostdin -v error -y -i $S/S1_pencil_seedance480.mp4 -an -vf "setpts=1.25*PTS,fps=24,scale=1920:1080:flags=lanczos,setsar=1,$MONO,fade=in:st=0:d=0.25,trim=duration=5" $ENC v2.mp4   # Seedance 2.5, 480p upscaled to 1080p (not native)
still $B/I1_line.png   v2b.mp4 2.5  1.10 1.25 c   # "And someone... refused to."
still $B/I3_bridge.png v3.mp4 3.7  1.00 1.15 u   # "Every bridge. Every skyline."
still $B/I4_city.png   v4.mp4 3.3  1.15 1.00 c   # "Every light that's on tonight"
still $B/I5_ridge.png  v5.mp4 3.1  1.00 1.12 c   # "someone who wouldn't stop at good enough."
still $B/I6_drone.png  v6.mp4 3.4  1.00 1.14 d   # "Roster puts professional pilots in the sky."
still $B/I7_trade.png  v7.mp4 5.1  1.12 1.00 l   # "RouteHQ, with Lane, gives the people who build their time back."
still $B/I1_line.png   v8.mp4 2.7  1.30 1.00 c   # "Different work. Same refusal."
card v9.mp4 11.0 $L/arkhon_lockup.png $L/arkhon_line.png $L/arkhon_url.png 2.2 3.4 10.0
SEGS=(v1.mp4 v2.mp4 v2b.mp4 v3.mp4 v4.mp4 v5.mp4 v6.mp4 v7.mp4 v8.mp4 v9.mp4)
finish ../../Final-Exports/01_Arkhon-Industries_One-Line_v7-Mono-Seedance_16x9_1080p-mixed.mp4 $S/vo_v4_gideon_t1.mp3 $S/music_v3.mp3 400
echo done
