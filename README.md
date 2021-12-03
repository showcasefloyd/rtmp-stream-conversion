# rtmp-stream-conversion

For life, liberty and streaming cameras

This project uses Docker and Docker Compose to set up a couple of cotainers to handel the streaming and conversion of an RTSP Live Camera Stream

## NGINX RTMP Streaming

Based on the https://github.com/DavidBindloss/nginx-rtmp-ffmpeg project files can be found in the /nginx-server folder


## Red5

This repo has an example of using Red5 Streaming Server for local testing. Files reside in the red5-server folder

# Notes

`docker build -t journalism:VERSION_NUMBER`

`docker run -d -p 1935:1935 -p 8080:8080 --name nginx-rtmp journalism:v9`