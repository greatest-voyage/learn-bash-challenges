#!/bin/bash

IMAGE="huntersand/bash-challenge:level1"
CONTAINER="bash-level1"
PORT=2222

docker pull $IMAGE
docker rm -f $CONTAINER 2>/dev/null
docker run -d -p $PORT:22 --name $CONTAINER $IMAGE

sleep 2

echo "Connecting..."
ssh player@localhost -p $PORT -t bash
