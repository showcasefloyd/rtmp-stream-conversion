#!/bin/bash

#
# To us this script export your the variable COPY_PASS with your password using 
# any local shell .env or .profile file
#
# Example: COPY_PASS="xxxxxxxxx"
#

COPY_USER="igicom_pisaacs@emerson.edu";
URL="streammachine.emerson.edu"

echo "User: $COPY_USER -- Copying files to $URL"

sshpass -p "$COPY_PASS" scp -r -v ./nginx-server/ $COPY_USER@:$URL/usr/local/streaming-camera 

echo "Done"

exit 0

