#!/usr/bin/env bash
# 04 Roster — Businesses: "A Higher Standard of Perspective". 720p plates upscaled to 1080p (not native).
set -euo pipefail; cd "$(dirname "$0")"; source ../../Shared-Cinematic-Identity/lib.sh; S=../source; R=$C/Roster/captures
seg $S/B_topdown.mp4 s1.mp4 0 5.0 1.0                       # "story from above. The foundation."
seg $S/B_roof.mp4 s2.mp4 0 3.4                              # "The frame. The roof going on."
ui  $R/home-hero-1920x1080.png s3.mp4 4.4 $L/cap_rsite.png  # "a dedicated aerial team"
seg $S/B_pm.mp4 s4.mp4 0 3.5                                # credentials / deliverables you approve
ui  $R/solutions-construction-1920x1080.png s5.mp4 2.4 $L/cap_rsite.png  # Construction progress
ui  $R/solutions-inspections-1920x1080.png s6.mp4 2.2 $L/cap_rsite.png   # Roof and structure inspections
ui  $R/solutions-real-estate-1920x1080.png s7.mp4 2.2 $L/cap_rsite.png   # Real estate media
seg $S/B_dusk.mp4 s8.mp4 0 5.0                              # OC & LA / "Roster. A higher standard..."
card s9.mp4 8.0 $L/rb_a.png $L/rb_b.png $L/rb_c.png 0.4 1.6 7.0
SEGS=(s1.mp4 s2.mp4 s3.mp4 s4.mp4 s5.mp4 s6.mp4 s7.mp4 s8.mp4 s9.mp4)
finish ../../Final-Exports/04_Roster_A-Higher-Standard-of-Perspective_16x9_1080p-upscaled.mp4 $S/vo.mp3 $S/music.mp3 500
echo done
