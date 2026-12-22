#!/bin/bash
for d in /home /opt /usr/local /root /srv /tmp; do
  [ -d "$d" ] || continue
  echo "=== $d ==="
  timeout 20 find "$d" \( -name 'ld-2.2*.so' -o -name 'ld-linux-x86-64.so.2' -o -name 'libc-2.23.so' -o -name 'libc.so.6' -o -name 'libstdc++.so.6*' \) 2>/dev/null | head -40
done
echo "=== done ==="
