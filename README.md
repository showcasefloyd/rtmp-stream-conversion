# rtmp-stream-conversion

For life, liberty and streaming cameras

This project uses Docker and Docker Compose to set up a couple of cotainers to handel the streaming and conversion of an RTSP Live Camera Stream

## NGINX RTMP Streaming

Based on the https://github.com/DavidBindloss/nginx-rtmp-ffmpeg project files can be found in the /nginx-server folder


## Streaming Camera Systemd Service for Red Hat Linux

There is a simple service to start and stop the docker containers as well. The script can be found in the directory `systemd-services` in a folder call `streaming-camera`. To use the use just place the file in the `/etc/systemd/system` folder and enable it by running `sudo systemctl daemon-reload`

sudo chmod 755 streaming-camera.service

To control the service you can use the following commands

__START__

    sudo systemctl start streaming-camera.service

__STOP__

    sudo systemctl stop streaming-camera.service

__RESTART__

    sudo systemctl start streaming-camera.service

__ENABLE TO RUN AT BOOT__

    sudo systemctl enable streaming-camera.service

__DISABLE TO RUN AT BOOT__

    sudo systemctl disable streaming-camera.service


## Crontab 

Currently the HLS stream can stop working after 48 to 72 hours. No solution has been found to the issue curretly
To guard against this I have installed a crontab to restart the docker container for the ffpmeg script every 2 days at 1am 

    * 1 */2 * * cd /usr/local/streaming-camera && /usr/local/bin/docker-compose restart camera >/dev/null 2>&1


## RedHar and SELinux

For some reason the systemd service would not work with out a change in the label to the docker-compose script. This oneline fixed the problem

`sudo chcon -Rt container_runtime_exec_t ./docker-compose`