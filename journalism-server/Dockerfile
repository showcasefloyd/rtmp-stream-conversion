FROM alpine:latest

RUN apk add --no-cache ffmpeg \
    bash

WORKDIR /camera

ADD ./scripts .

RUN chmod 775 *.sh  && sh ./rtsp-to-rtmp.sh


