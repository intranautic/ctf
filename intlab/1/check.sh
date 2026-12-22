#!/bin/bash
cd /home/folly/ctf/intlab/1
file user_input
readelf -hW user_input | grep -E 'Type|Entry|Machine'
readelf -lW user_input | grep -E 'GNU_RELRO|GNU_STACK|LOAD'
readelf -dW user_input | grep -E 'BIND_NOW|FLAGS|NEEDED'
echo '--- symbols ---'
readelf -sW user_input | grep -E 'FUNC.*GLOBAL' | head -40
