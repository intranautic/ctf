#!/bin/bash
cd ~/ctf/pwnable.tw/starbound
for-range() {
  echo "=== $1 - $2 ==="
  objdump -d -M intel starbound --start-address=$1 --stop-address=$2
  echo
}
for-range 0x08048ce0 0x08048f27
for-range 0x0804930e 0x080494de
echo "=== rodata strings with VA ==="
python3 - <<'PY'
data=open('starbound','rb').read()
# parse strings in .rodata roughly: file offsets 0x1e80-0x2c00 -> VA = off+0x8048000+? use readelf sections
import subprocess,re
out=subprocess.check_output(['readelf','-S','starbound']).decode()
print(out)
PY
