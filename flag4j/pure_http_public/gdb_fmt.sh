#!/bin/bash
cd /home/folly/ctf/flag4j/pure_http_public
gdb -q ./bin/server-debug \
  -ex "set follow-fork-mode child" \
  -ex "break *handle_contact_us+265" \
  -ex "run 9002" \
  > /tmp/gdb9002.log 2>&1 &
echo $!