#!/usr/bin/env bash

opts="-hide_banner -loglevel error"

echo "ffmpeg $opts -i "'${i}'" -c:v libx264 -crf 18 -preset medium -pix_fmt yuv420p -c:a copy -movflags +faststart "'${i}.h264.mp4'
