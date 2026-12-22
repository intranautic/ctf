#!/bin/bash
BD=/home/folly/ctf/pwnable.tw/bash_revenge/public/chroot
echo "--- direct with LD_LIBRARY_PATH ---"
LD_LIBRARY_PATH=$BD/lib/x86_64-linux-gnu $BD/bin/bash --version 2>&1 | head -3
echo "--- loader ---"
cd $BD && ./lib64/ld-linux-x86-64.so.2 --library-path ./lib/x86_64-linux-gnu ./bin/bash --version 2>&1 | head -3
