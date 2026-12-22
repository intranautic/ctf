#!/bin/bash
BD=/home/folly/ctf/pwnable.tw/bash_revenge/public/chroot
W=/home/folly/ctf/pwnable.tw/bash_revenge/work
ln -sf $BD/lib64/ld-linux-x86-64.so.2 /tmp/ld.so
python3 $W/patch_interp.py
LD_LIBRARY_PATH=$BD/lib/x86_64-linux-gnu $W/bash_dbg --version | head -1
