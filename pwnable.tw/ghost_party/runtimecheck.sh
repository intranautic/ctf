#!/bin/bash
cd /home/folly/ctf/pwnable.tw/ghost_party || exit 1
echo "--- dynamic deps ---"
ldd ./ghostparty
echo "--- docker ---"
docker ps 2>&1 | head -3
docker images 2>&1 | head -10
echo "--- search for old ld/libc on disk ---"
find / -name 'ld-2.2*.so' -o -name 'ld-linux-x86-64.so.2' 2>/dev/null | head -20
