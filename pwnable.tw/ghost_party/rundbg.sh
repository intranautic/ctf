#!/bin/bash
cd /home/folly/ctf/pwnable.tw/ghost_party || exit 1
timeout 30 python3 -u xpl.py -d > debug.log 2>&1
echo "EXIT=$?"
tail -40 debug.log
