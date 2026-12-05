# Shared FFmpeg helpers for the Arkhon campaign. Source from a film's edit/ dir.
L=../../Shared-Cinematic-Identity/layers; C=../../Brand-Assets
GRADE="eq=contrast=1.06:saturation=0.86:gamma=0.97,curves=master='0/0.02 0.25/0.22 0.75/0.78 1/0.97',vignette=PI/5,noise=alls=4:allf=t,format=yuv420p"
V="fps=24,scale=1920:1080:flags=lanczos,setsar=1,format=yuv420p"
ENC="-c:v libx264 -crf 16 -preset medium -pix_fmt yuv420p"
# seg in out start outdur [slow]   (slow>1 slows the clip; source span = outdur/slow)
seg(){ local sl=${5:-1}; ffmpeg -v error -y -ss "$3" -t "$(echo "$4/$sl"|bc -l)" -i "$1" -an -vf "setpts=$sl*PTS,$V,$GRADE,trim=duration=$4" $ENC "$2"; }
# ui src out dur caption [start]  — still or screen recording floated on obsidian with slow push
ui(){ local in=(-loop 1 -t "$3" -i "$1"); [[ $1 == *.mp4 ]] && in=(-ss "${5:-0}" -t "$3" -i "$1")
  ffmpeg -v error -y "${in[@]}" -loop 1 -i "$4" -filter_complex "color=c=0x0B0B0F:s=1920x1080:r=24:d=$3[bg];[0:v]fps=24,scale=1560:-1,format=rgba[s];[s]scale='1560+t*10':-2:eval=frame[z];[bg][z]overlay=(W-w)/2:(H-h)/2-10:shortest=1[o];[o][1:v]overlay=0:0:shortest=1,$V,fade=in:st=0:d=0.3,fade=out:st=$(echo "$3-0.3"|bc):d=0.3" -t "$3" $ENC "$2"; }
# card out dur a b c tb tc fadeout
card(){ ffmpeg -v error -y -f lavfi -i "color=c=0x0B0B0F:s=1920x1080:r=24:d=$2" -loop 1 -i "$3" -loop 1 -i "$4" -loop 1 -i "$5" -filter_complex \
"[1:v]format=rgba,fade=in:st=0.2:d=1.0:alpha=1[a];[2:v]format=rgba,fade=in:st=$6:d=0.5:alpha=1[b];[3:v]format=rgba,fade=in:st=$7:d=0.5:alpha=1[c];[0:v][a]overlay=shortest=1[x];[x][b]overlay=shortest=1[y];[y][c]overlay=shortest=1,fade=out:st=$8:d=1,$V" -t "$2" $ENC "$1"; }
# finish out vo music vo_delay_ms  — concat s*.mp4 in list order, ducked mix, -14 LUFS
finish(){ printf "file '%s'\n" "${SEGS[@]}" > list.txt; ffmpeg -v error -y -f concat -safe 0 -i list.txt -c copy picture.mp4
  local D; D=$(ffprobe -v error -show_entries format=duration -of csv=p=0 picture.mp4)
  ffmpeg -v error -y -i picture.mp4 -i "$3" -i "$2" -filter_complex \
"[1:a]apad,atrim=0:$D,afade=out:st=$(echo "$D-2.5"|bc):d=2.5,volume=0.55[m];[2:a]adelay=$4|$4,highpass=f=80,acompressor=threshold=-20dB:ratio=3:attack=5:release=120,apad=whole_dur=$D[v];[v]asplit[v1][v2];[m][v1]sidechaincompress=threshold=0.05:ratio=6:attack=20:release=400[md];[md][v2]amix=inputs=2:duration=first:normalize=0,loudnorm=I=-14:TP=-1.5:LRA=9[a]" \
  -map 0:v -map "[a]" -c:v libx264 -crf 18 -preset slow -maxrate 20M -bufsize 40M -c:a aac -b:a 256k -ar 48000 -movflags +faststart "$1"; }
