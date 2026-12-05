#!/usr/bin/env bash
# 02 RouteHQ featuring Lane — "Monday, handled". Real UI, sample company data (Coastline Mechanical).
set -euo pipefail; cd "$(dirname "$0")"; source ../../Shared-Cinematic-Identity/lib.sh; S=../source; R=$C/RouteHQ/captures; K=$L/cap_sample.png
seg $S/R_office.mp4 s1.mp4 0 7.0 1.4                      # "Monday. Seven a.m. ... overdue."
ui  $R/12-morning-digest.png s2.mp4 3.3 $K                  # "This is RouteHQ."
ui  $R/lane-04-brief-me.mp4 s3.mp4 4.0 $K 6                 # "Lane lays out your morning..."
ui  $R/02-home-urgent-reply-draft.png s4.mp4 2.2 $K         # "It drafts the reply."
ui  $R/lane-03-warranty-answer-with-sources.mp4 s5.mp4 4.2 $K 9   # "answers from your own files... source"
ui  $R/03-messages-draft-awaiting-approval.png s6.mp4 3.2 $K # "nothing goes out until you approve it"
ui  $R/14-lane-plan-approved.png s7.mp4 2.6 $K              # "on your own computer"
card s8.mp4 9.5 $L/rq_a.png $L/rq_b.png $L/rq_c.png 2.6 4.6 8.5
SEGS=(s1.mp4 s2.mp4 s3.mp4 s4.mp4 s5.mp4 s6.mp4 s7.mp4 s8.mp4)
finish ../../Final-Exports/02_RouteHQ-with-Lane_Work-Reimagined_16x9_1080p.mp4 $S/vo.mp3 $S/music.mp3 500
echo done
