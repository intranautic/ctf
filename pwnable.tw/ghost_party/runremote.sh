#!/bin/bash
cd /home/folly/ctf/pwnable.tw/ghost_party || exit 1
timeout 90 python3 -u xpl.py -r
