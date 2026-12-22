#!/bin/bash
cd /home/folly/ctf/flag4j/pure_http_public
pkill -f 'bin/server' 2>/dev/null
sleep 0.3
nohup ./bin/server 9001 > /tmp/server9001.log 2>&1 &
echo "server pid $!"
sleep 0.3
head -5 /tmp/server9001.log
