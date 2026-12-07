#!/usr/bin/env bash
# 01 Arkhon Industries v4 — "One Line", premium SaaS/AI cut. New 720p hero shots P1-P4 (upscaled to 1080p, not native) + best existing 1080p shots.
set -euo pipefail; cd "$(dirname "$0")"; source ../../Shared-Cinematic-Identity/lib.sh; S=../source
seg $S/A_pencil.mp4        w1.mp4 0    4.5        # "Somebody once looked at the world... no."
seg $S/P1_lattice.mp4      w2.mp4 0    6.0 1.2    # "it isn't finished yet."
seg $S/P2_citylight.mp4    w3.mp4 0    6.0 1.2    # "Every road... every light... a line"
seg $S/A_ridge.mp4         w4.mp4 0.5  4.1        # "We're the people who don't leave it alone."
seg $S/P3_dronescan.mp4    w5.mp4 0.6  3.8        # "Roster puts professional pilots in the sky."
seg $S/P4_lanes.mp4        w6.mp4 0    6.0 1.2    # "RouteHQ, with Lane, takes the weight off..."
seg $S/A_aluminum_sweep.mp4 w7.mp4 0.04 1.8       # "Different work. Same refusal."
card w8.mp4 11.0 $L/arkhon_lockup.png $L/arkhon_line.png $L/arkhon_url.png 2.2 3.4 10.0
SEGS=(w1.mp4 w2.mp4 w3.mp4 w4.mp4 w5.mp4 w6.mp4 w7.mp4 w8.mp4)
finish ../../Final-Exports/01_Arkhon-Industries_One-Line_v5-Gideon_16x9_1080p-mixed.mp4 $S/vo_v4_gideon_t1.mp3 $S/music_v2.mp3 400
echo done
