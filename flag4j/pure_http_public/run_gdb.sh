#!/bin/bash
pkill -f server-debug 2>/dev/null
sleep 0.5
cd /home/folly/ctf/flag4j/pure_http_public
gdb -q ./bin/server-debug \
  -ex "set follow-fork-mode child" \
  -ex "set detach-on-fork off" \
  -ex "run 9002" \
  > /tmp/gdb9002.log 2>&1 &
echo "gdb pid $!"