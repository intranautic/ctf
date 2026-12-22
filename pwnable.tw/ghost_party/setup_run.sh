#!/bin/bash
# sets up run/ with the challenge libc + old runtime pieces
cd /home/folly/ctf/pwnable.tw/ghost_party || exit 1
ROOT=/home/folly/ctf/pwnable.tw/stupid_boss/run/root
mkdir -p run
ln -sf /home/folly/ctf/pwnable.tw/ghost_party/libc_64.so.6 run/libc.so.6
ln -sf $ROOT/usr/lib/x86_64-linux-gnu/libstdc++.so.6.0.21 run/libstdc++.so.6
ln -sf $ROOT/lib/x86_64-linux-gnu/libm-2.23.so run/libm.so.6 2>/dev/null || ln -sf $ROOT/lib/x86_64-linux-gnu/libm.so.6 run/libm.so.6
ln -sf $ROOT/lib/x86_64-linux-gnu/libgcc_s.so.1 run/libgcc_s.so.1 2>/dev/null
ls -la run/
echo "--- test ---"
echo 5 | $ROOT/lib/x86_64-linux-gnu/ld-2.23.so --library-path ./run:$ROOT/lib/x86_64-linux-gnu:$ROOT/usr/lib/x86_64-linux-gnu ./ghostparty 2>&1 | tail -3
