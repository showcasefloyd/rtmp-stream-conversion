#!/bin/bash

#
# To us this script export your the variable COPY_PASS with your password using 
# any local shell .env or .profile file
#
# Example: COPY_PASS="xxxxxxxxx"
#

echo "Which project do you want to upload?"
echo "Enter 1 for development, 2 for production"
read -p "Enter project: " project  


COPY_USER="igicom_pisaacs@emerson.edu";
URL="streammachine.emerson.edu"

echo "User: $COPY_USER -- Copying files to $URL"

if [ $project = "1" ];
then
echo "Uploading the development-camera folder"

#scp -r ~/local_dir igicom_pisaacs@emerson.edu@streammachine.emerson.edu:/home/igicom_pisaacs@emerson.edu/
sshpass -p "$COPY_PASS" scp -r -v ./development-camera/* $COPY_USER@$URL:/usr/local/development-camera/
#scp -r -v ./development-camera/ $COPY_USER@:$URL/usr/local/development-camera 
else
echo "Uploading the streaming-camera folder"
sshpass -p "$COPY_PASS" scp -r -v ./streaming-camera/* $COPY_USER@$URL:/usr/local/streaming-camera/
fi

echo "Done"
exit 0
