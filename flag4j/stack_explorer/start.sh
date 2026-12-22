#!/bin/bash

LISTEN_PORT=${LISTEN_PORT:-"9999"}
echo "Listening on port ${LISTEN_PORT}"

while :
do
    socat "TCP-LISTEN:${LISTEN_PORT},reuseaddr,fork" EXEC:'/home/challenge/stack_explorer'
done
