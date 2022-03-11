# rtmp-stream-conversion

This project uses Docker and Docker Compose to set up a couple of containers to handle the streaming and conversion of an RTSP Live Camera Video into something that can be consumed by other services.

## NGINX RTMP Streaming

Based on the <https://github.com/DavidBindloss/nginx-rtmp-ffmpeg> project files can be found in the /nginx-server folder

## Streaming Camera Systemd Service for Red Hat Linux

There is a simple service to start and stop the docker containers as well. The script can be found in the directory `systemd-services` in a folder call `streaming-camera`. To use the use just place the file in the `/etc/systemd/system` folder and enable it by running `sudo systemctl daemon-reload`

sudo chmod 755 streaming-camera.service

To control the service you can use the following commands

Start Command

    sudo systemctl start streaming-camera.service

Stop Command

    sudo systemctl stop streaming-camera.service

Restart Command

    sudo systemctl start streaming-camera.service

Enable to run at bootup

    sudo systemctl enable streaming-camera.service

Disable to run at bootup

    sudo systemctl disable streaming-camera.service

## Crontab

Currently the FFMpeg script can sometimes stop working after 48 to 72 hours. No solution has been found to the issue curretly.
To guard against this I have installed a crontab to restart the docker container for the ffpmeg script every day at 2am and 5pm as a percaution

    * 2,17 * * * cd /usr/local/streaming-camera && /usr/local/bin/docker-compose restart camera >/dev/null 2>&1

## Red Hat and SELinux

For some reason the systemd service would not work with out a change in the label to the docker-compose script. This oneline fixed the problem

`sudo chcon -Rt container_runtime_exec_t ./docker-compose`

## To build / run the Docker Compose manually

Using the Terminal you must start and stop the application in the folder /usr/local/streaming-camera

cd /usr/local/streaming-camera

START
sudo docker-compose up -d

STOP
sudo docker-compose down

TO RESTART
sudo docker-compose restart
