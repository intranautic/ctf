#!/bin/bash
cd /home/folly/ctf/pwnable.tw/ghost_party || exit 1
ROOT=/home/folly/ctf/pwnable.tw/stupid_boss/run/root
echo "--- hashes ---"
md5sum libc_64.so.6
md5sum $ROOT/lib/x86_64-linux-gnu/libc-2.23.so 2>/dev/null
md5sum $ROOT/lib/x86_64-linux-gnu/libc.so.6 2>/dev/null
echo "--- ld version ---"
$ROOT/lib/x86_64-linux-gnu/ld-2.23.so --version | head -1
echo "--- libstdc++ ---"
ls -la $ROOT/usr/lib/x86_64-linux-gnu/libstdc++.so.6
echo "--- try running ---"
echo 5 | $ROOT/lib/x86_64-linux-gnu/ld-2.23.so --library-path $ROOT/lib/x86_64-linux-gnu:$ROOT/usr/lib/x86_64-linux-gnu ./ghostparty 2>&1 | tail -8
