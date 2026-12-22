#!/bin/bash
cd /home/folly/ctf/flag4j/pure_http_public
gdb -q ./bin/server-debug \
  -ex "set follow-fork-mode child" \
  -ex "break request_dump" \
  -ex "run 9010" \
  > /tmp/gdb9010.log 2>&1 &
echo $!