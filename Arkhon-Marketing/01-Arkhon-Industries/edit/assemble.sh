#!/usr/bin/env bash
# 01 Arkhon Industries — "Beyond What Is". Reproducible FFmpeg assembly.
set -euo pipefail
cd "$(dirname "$0")"
S=../source; L=../../Shared-Cinematic-Identity/layers; C=../../Brand-Assets
GRADE="eq=contrast=1.06:saturation=0.86:gamma=0.97,curves=master='0/0.02 0.25/0.22 0.75/0.78 1/0.97',vignette=PI/5,noise=alls=4:allf=t,format=yuv420p"
V="fps=24,scale=1920:1080:flags=lanczos,setsar=1,format=yuv420p"
seg(){ # in out start dur [speed]
  local sp=${5:-1}
  ffmpeg -v error -y -ss "$3" -i "$1" -t "$(echo "$4/$sp" | bc -l)" -an -vf "setpts=$sp*PTS,$V,$GRADE" -c:v libx264 -crf 14 -preset slow "$2"
}
ui(){ # still -> slow push on obsidian, with honest caption
  ffmpeg -v error -y -loop 1 -t "$3" -i "$1" -i "$4" -filter_complex \
  "color=c=0x0B0B0F:s=1920x1080:r=24:d=$3[bg];[0:v]scale=1600:-1,format=rgba[s];[s]scale='1600+t*14':-1:eval=frame[z];[bg][z]overlay=(W-w)/2:(H-h)/2+20[o];[o][1:v]overlay=0:0,$V,fade=in:st=0:d=0.35,fade=out:st=$(echo "$3-0.35"|bc):d=0.35" \
  -c:v libx264 -crf 14 -preset slow "$2"
}
seg $S/A_pencil.mp4   s1.mp4 0   5.6 0.9
seg $S/A_ridge.mp4    s2.mp4 0   5.0
seg $S/A_studio.mp4   s3.mp4 0   5.0
seg $S/A_engineer.mp4 s4.mp4 2.2 2.8
seg $S/A_solar_drone.mp4 s5.mp4 0 6.2 1.24
ui  $C/Roster/captures/roster-1920x1080.png s6.mp4 3.6 $L/cap_roster.png
ui  $C/RouteHQ/captures/02-home-urgent-reply-draft.png s7.mp4 4.2 $L/cap_routehq.png
seg $S/A_aluminum_sweep.mp4 s8.mp4 0 5.2 1.04
# end card 12.4s: lockup fades in, tagline, url, fade out
ffmpeg -v error -y -f lavfi -i "color=c=0x0B0B0F:s=1920x1080:r=24:d=12.4" -loop 1 -i $L/arkhon_lockup.png -loop 1 -i $L/arkhon_line.png -loop 1 -i $L/arkhon_url.png -filter_complex \
"[1:v]format=rgba,fade=in:st=0.3:d=1.4:alpha=1[a];[2:v]format=rgba,fade=in:st=3.9:d=0.6:alpha=1[b];[3:v]format=rgba,fade=in:st=5.2:d=0.6:alpha=1[c];[0:v][a]overlay=shortest=1[x];[x][b]overlay=shortest=1[y];[y][c]overlay=shortest=1,fade=out:st=11.2:d=1.2,$V" -t 12.4 -c:v libx264 -crf 14 -preset slow s9.mp4
printf "file '%s'\n" s1.mp4 s2.mp4 s3.mp4 s4.mp4 s5.mp4 s6.mp4 s7.mp4 s8.mp4 s9.mp4 > list.txt
ffmpeg -v error -y -f concat -safe 0 -i list.txt -c copy picture.mp4
D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 picture.mp4)
# mix: music bed ducked under VO, VO offset 0.6s, loudness to -14 LUFS (web)
ffmpeg -v error -y -i picture.mp4 -i $S/music.mp3 -i $S/vo.mp3 -filter_complex \
"[1:a]atrim=0:$D,afade=out:st=$(echo "$D-2.5"|bc):d=2.5,volume=0.55[m];[2:a]adelay=600|600,highpass=f=80,acompressor=threshold=-20dB:ratio=3:attack=5:release=120,volume=1.0,apad=whole_dur=$D[v];[v]asplit[v1][v2];[m][v1]sidechaincompress=threshold=0.05:ratio=6:attack=20:release=400[md];[md][v2]amix=inputs=2:duration=first:normalize=0,loudnorm=I=-14:TP=-1.5:LRA=9[a]" \
-map 0:v -map "[a]" -c:v copy -c:a aac -b:a 256k -ar 48000 -shortest -movflags +faststart ../../Final-Exports/01_Arkhon-Industries_Beyond-What-Is_16x9_1080p.mp4
echo done
