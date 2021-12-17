#!/bin/bash

sleep 1

VID_SOURCE="rtsp://philisaacs:Showcasefloyd@statehouse.emerson.edu/MediaInput/h264/stream_1"
GLOBALS="-threads 2 -rtsp_transport tcp -use_wallclock_as_timestamps 1 -async 1"
#VIDEO_OPTS="-c:v libx264 -profile:v main -bf 0"
VIDEO_OPTS="-c:v copy"
AUDIO_OPTS="-c:a copy"
# VID_OUTPUT="rtmp://server325.cloud.snapstream.com/snapstream/statehousecamera?key=cWf1VvKE8AjMgDuZnmIPDi7wyYLcrfv9"
VID_OUTPUT="rtmp://nginx:1935/live/livestream1"

echo "Starting Emerson College State House Camera Stream";

#ffmpeg -nostdin -rtsp_transport tcp -r 15 -i $VID_SOURCE $VIDEO_OPTS $AUDIO_OPTS -f flv $VID_OUTPUT > /dev/null 2>&1 < /dev/null

ffmpeg $GLOBALS -i $VID_SOURCE $VIDEO_OPTS $AUDIO_OPTS -f flv $VID_OUTPUT

