#!/bin/bash

echo "Copy files .."

sshpass -p "xxxxxxxx" scp -r -v ./nginx-server/* igicom_pisaacs@emerson.edu@streammachine.emerson.edu:/usr/local/streaming-camera 

echo "Done"

exit 0

