#!/bin/bash

PASS="xxxxxx";
USER="igicom_pisaacs@emerson.edu";
URL="streammachine.emerson.edu"

echo "User: $USER -- Copying files to $URL"

sshpass -p "$PASS" scp -r -v ./nginx-server/ $USER@:$URL/usr/local/streaming-camera 

echo "Done"

exit 0

