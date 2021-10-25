#!/bin/bash
VIDSOURCE="rtsp://snapstream:emersoncollege@soccamera1.emerson.edu/MediaInput/h264/stream_4"
AUDIO_OPTS="-c:a aac -b:a 160000 -ac 2"
VIDEO_OPTS="-tune zerolatency -vcodec libx264 -pix_fmt + -c:v copy -f flv "
VIDOUTPUT="rtmp://localhost:1935/live"
ffmpeg -an -rtsp_transport tcp -i "$VIDSOURCE" $VIDEO_OPTS "$VIDOUTPUT"