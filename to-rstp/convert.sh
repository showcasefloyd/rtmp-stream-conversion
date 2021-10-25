#!/bin/bash
VIDSOURCE="rtsp://snapstream:emersoncollege@soccamera1.emerson.edu/MediaInput/h264/stream_4"
AUDIO_OPTS="-c:a aac -b:a 160000 -ac 2"
VIDEO_OPTS="-s 854x480 -c:v libx264 -b:v 800000"
OUTPUT_HLS="-hls_time 10 -hls_list_size 6 -hls_wrap 10 -start_number 1"
ffmpeg -i "$VIDSOURCE" -y $AUDIO_OPTS $VIDEO_OPTS $OUTPUT_HLS ./feed/playlist.m3u8