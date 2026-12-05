#!/usr/bin/env bash
# 03 Roster — Pilots: "Built for Those Who Fly". 720p generated plates upscaled to 1080p (not native).
set -euo pipefail; cd "$(dirname "$0")"; source ../../Shared-Cinematic-Identity/lib.sh; S=../source; R=$C/Roster/captures
seg $S/P_case.mp4 s1.mp4 0 4.6 1.0                          # "Before every flight... the ritual."
seg $S/P_preflight.mp4 s2.mp4 1.0 3.0                       # "Check the gear. Check the sky."
seg $S/P_takeoff.mp4 s3.mp4 0 3.6 1.03                      # "Check it again."
seg $S/P_orbit.mp4 s4.mp4 0 5.0 1.0                         # "You earned your certificate..."
ui  $R/pilots-1920x1080.png s5.mp4 4.4 $L/cap_rsite.png     # "Roster is built for pilots..."
ui  $R/pilots-scroll-1920x1080.mp4 s6.mp4 4.4 $L/cap_rsite.png 4   # pay shown / credentials reviewed
card s7.mp4 10.0 $L/rp_a.png $L/rp_b.png $L/rp_c.png 0.6 1.8 9.0
SEGS=(s1.mp4 s2.mp4 s3.mp4 s4.mp4 s5.mp4 s6.mp4 s7.mp4)
finish ../../Final-Exports/03_Roster_Built-for-Those-Who-Fly_16x9_1080p-upscaled.mp4 $S/vo.mp3 $S/music.mp3 500
echo done
