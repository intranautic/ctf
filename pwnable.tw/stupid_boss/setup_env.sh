#!/bin/bash
set -e
cd /home/folly/ctf/pwnable.tw/stupid_boss/run
mkdir -p root deb
cd deb
for f in \
  http://archive.ubuntu.com/ubuntu/pool/main/g/gccgo-6/libgcc1_6.0.1-0ubuntu1_amd64.deb \
  http://archive.ubuntu.com/ubuntu/pool/main/g/gcc-5/libstdc++6_5.3.1-14ubuntu2_amd64.deb \
  http://archive.ubuntu.com/ubuntu/pool/main/g/glibc/libc6_2.23-0ubuntu3_amd64.deb ; do
  n=$(basename "$f")
  test -f "$n" || curl -sO "$f"
done
cd ..
for d in deb/*.deb; do dpkg-deb -x "$d" root; done
ls root/usr/lib/x86_64-linux-gnu/libstdc++* root/lib/x86_64-linux-gnu/libm.so.6 root/lib/x86_64-linux-gnu/libgcc_s.so.1 2>/dev/null || true
echo "== test run =="
echo "1" | ./ld-2.23.so --library-path .:root/usr/lib/x86_64-linux-gnu:root/lib/x86_64-linux-gnu ./stupid 2>&1 | head -25
