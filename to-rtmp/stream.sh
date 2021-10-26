#!/bin/bash

VID_SOURCE="rtsp://snapstream:emersoncollege@soccamera1.emerson.edu/MediaInput/h264/stream_4"
# AUDIO_OPTS="-acodec copy -ar 44100 -b:a 128k -strict experimental"
# VIDEO_OPTS="-tune zerolatency -vcodec libx264 -g 60 -keyint_min 60 -r 30 -pix_fmt + -b:v 4000k"
# OUTPUT="rtmp://server325.cloud.snapstream.com/snapstream/statehousecamera?key=cWf1VvKE8AjMgDuZnmIPDi7wyYLcrfv9"
OUTPUT="rtmp://localhost:1935/live/livestream1"

# ffmpeg -f lavfi -i anullsrc -rtsp_transport tcp -i $VID_SOURCE -tune zerolatency -vcodec libx264 -g 60 -keyint_min 60 -r 30 -pix_fmt + -b:v 4000k -acodec copy -ar 44100 -b:a 128k -strict experimental -f flv $VID_OUTPUT

ffmpeg -rtsp_transport tcp -i $VID_SOURCE -video_size 800x600 -b:v 512k -f flv $OUTPUT
