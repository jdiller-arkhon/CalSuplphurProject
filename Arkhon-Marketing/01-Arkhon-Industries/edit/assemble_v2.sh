#!/usr/bin/env bash
# 01 Arkhon Industries v2 — "One Line". One unbroken journey: pencil line -> river -> ridge -> solar farm -> drone -> machined metal -> logo.
# Transitions T1-T3 are generated with start_image/end_image = last/first frames of the neighbouring shots (seamless joins). No UI.
set -euo pipefail; cd "$(dirname "$0")"; source ../../Shared-Cinematic-Identity/lib.sh; S=../source
seg $S/A_pencil.mp4        v1.mp4 0    4.5
seg $S/T1_dive.mp4         v2.mp4 0.04 5.0
seg $S/A_ridge.mp4         v3.mp4 0.04 5.0
seg $S/T2_descend.mp4      v4.mp4 0.04 5.0
seg $S/A_solar_drone.mp4   v5.mp4 0.04 5.0
seg $S/T3_lines.mp4        v6.mp4 0.04 5.0
seg $S/A_aluminum_sweep.mp4 v7.mp4 0.04 2.7
card v8.mp4 11.0 $L/arkhon_lockup.png $L/arkhon_line.png $L/arkhon_url.png 2.4 3.6 10.0
SEGS=(v1.mp4 v2.mp4 v3.mp4 v4.mp4 v5.mp4 v6.mp4 v7.mp4 v8.mp4)
finish ../../Final-Exports/01_Arkhon-Industries_One-Line_v2_16x9_1080p.mp4 $S/vo_v2_sterling.mp3 $S/music_v2.mp3 400
echo done
