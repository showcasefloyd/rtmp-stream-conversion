#!/bin/bash

ffmpeg -f lavfi -i anullsrc -rtsp_transport tcp -i rtsp://snapstream:emersoncollege@soccamera1.emerson.edu/MediaInput/h264/stream_4 -tune zerolatency -vcodec libx264 -g 60 -keyint_min 60 -r 30 -pix_fmt + -b:v 4000k -acodec copy -ar 44100 -b:a 128k -strict experimental -f flv rtmp://server325.cloud.snapstream.com/snapstream/statehousecamera?key=cWf1VvKE8AjMgDuZnmIPDi7wyYLcrfv9