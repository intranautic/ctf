#!/bin/bash
cd /home/folly/ctf/pwnable.tw/ghost_party || exit 1
ldd --version | head -1
echo "--- try LD_PRELOAD ---"
echo 5 | LD_PRELOAD=./libc_64.so.6 timeout 5 ./ghostparty 2>&1 | tail -5
echo "exit: $?"
echo "--- docker? ---"
which docker podman patchelf
