#!/bin/bash

VID_SOURCE="rtsp://snapstream:emersoncollege@soccamera1.emerson.edu/MediaInput/h264/stream_2"
VIDEO_OPTS="-vcodec libx264 -video_size 800x600 -b:v 512k"
# OUTPUT="rtmp://server325.cloud.snapstream.com/snapstream/statehousecamera?key=cWf1VvKE8AjMgDuZnmIPDi7wyYLcrfv9"
VID_OUTPUT="rtmp://localhost:1935/live/livestream1"
AUDIO_OPTS="-c:a aac"

ffmpeg -rtsp_transport tcp -i $VID_SOURCE $VIDEO_OPTS $AUDIO_OPTS -f flv $VID_OUTPUT