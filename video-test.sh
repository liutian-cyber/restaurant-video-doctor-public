#!/usr/bin/env bash
set -euo pipefail
mkdir -p evidence
ffmpeg -hide_banner -loglevel error -f lavfi -i testsrc2=size=320x240:rate=10 -t 3 -c:v libx264 -y evidence/control.mp4
ffprobe -v error -show_format -show_streams -of json evidence/control.mp4 > evidence/metadata.json
ffmpeg -hide_banner -loglevel error -i evidence/control.mp4 -vf fps=1 -y evidence/frame-%03d.jpg
test -s evidence/frame-001.jpg
printf 'Synthetic video evidence test passed.\n'
