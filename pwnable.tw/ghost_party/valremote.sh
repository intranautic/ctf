#!/bin/bash
# Validate the ghost_party PoC against the remote service, several attempts.
cd /home/folly/ctf/pwnable.tw/ghost_party || exit 1
for i in 1 2 3 4 5; do
  echo "=== REMOTE RUN $i ==="
  timeout 40 python3 -u xpl.py -r 2>&1 | grep -E "SHELL_OK|FLAG\{|Failed|gaierror|Connection|Traceback|uid=" || true
  echo "--- end run $i ---"
  sleep 5
done
