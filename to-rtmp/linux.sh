#!/bin/bash

VID_SOURCE="rtsp://snapstream:emersoncollege@soccamera1.emerson.edu/MediaInput/h264/stream_2"
VIDEO_OPTS="-vcodec libx264 -video_size 1280x720 -b:v 2048k"
AUDIO_OPTS="-c:a copy"
VID_OUTPUT="rtmp://server325.cloud.snapstream.com/snapstream/statehousecamera?key=cWf1VvKE8AjMgDuZnmIPDi7wyYLcrfv9"
# VID_OUTPUT="rtmp://localhost:1935/live/livestream1"

echo "Starting Emerson College State House Camera Stream";

ffmpeg -rtsp_transport -r 15 tcp -i  $VID_SOURCE $VIDEO_OPTS $AUDIO_OPTS -f flv $VID_OUTPUT
