#!/bin/bash
# VIDSOURCE="rtsp://snapstream:emersoncollege@soccamera1.emerson.edu/MediaInput/h264/stream_4"
# AUDIO_OPTS="-c:a aac -b:a 160000 -ac 2"
# VIDEO_OPTS="-tune zerolatency -vcodec libx264 -pix_fmt + -c:v copy -f flv "
# VIDOUTPUT="rtmp://localhost:1935/live"
# ffmpeg -an -rtsp_transport tcp -i "$VIDSOURCE" $VIDEO_OPTS "$VIDOUTPUT"

ffmpeg -rtsp_transport tcp -i rtsp://snapstream:emersoncollege@soccamera1.emerson.edu/MediaInput/h264/stream_4 -video_size 800x600 -b:v 512k -f flv rtmp://localhost:1935/live/livestream1

# ffmpeg -i rtsp://snapstream:emersoncollege@soccamera1.emerson.edu/MediaInput/h264/stream_4 -r 25 -s 640x480 -f flv -an rtmp://localhost:1935/live/livestream1

# ffmpeg -f lavfi -i anullsrc -rtsp_transport tcp -i "rtsp://admin:admin@192.168.1.2/mode=real&idc=1&ids=1" -tune zerolatency -vcodec libx264 -g 60 -keyint_min 60 -r 30 -pix_fmt + -b:v 4000k -acodec copy -ar 44100 -b:a 128k -strict experimental -f flv  "rtmp://live-api.facebook.com:80/rtmp/STREAM-KEY"

# ffmpeg -i rtsp://snapstream:emersoncollege@soccamera1.emerson.edu/MediaInput/h264/stream_4 -f flv rtmp://localhost:1935/live/livestream1

# ffmpeg -f lavfi -i anullsrc -rtsp_transport tcp -i rtsp://snapstream:emersoncollege@soccamera1.emerson.edu/MediaInput/h264/stream_4 -tune zerolatency -vcodec libx264 -g 60 -keyint_min 60 -keyint_minkeyint_min 30 -pix_fmt + -b:v 4000k -acodec copy -ar 44100 -b:a 128k -strict experimental -f flv rtmp://localhost:1935/live/livestream1

ps | grep