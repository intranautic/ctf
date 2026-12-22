#!/bin/bash
cd ~/ctf/pwnable.tw/starbound
echo "=== pivot candidate 0x08048e48 ==="
objdump -d -M intel starbound --start-address=0x08048e40 --stop-address=0x08048e52
echo "=== PLT/GOT ==="
readelf -sW starbound 2>/dev/null | grep -E 'puts|read|strtol|system|printf' | head -20
objdump -R starbound 2>/dev/null | grep -E 'puts|read|strtol'
objdump -d -M intel starbound --start-address=0x08048800 --stop-address=0x08048c20 | grep -E 'puts@plt>|read@plt>|strtol@plt>:' -A2 | head -30
echo "=== gcc -m32 check ==="
which gcc; echo 'int f(){return 42;}' > /tmp/t.c && gcc -m32 -nostdlib -shared -o /tmp/libt.so /tmp/t.c && echo "m32 stub OK" && file /tmp/libt.so
echo "=== local libc version ==="
strings -a /usr/lib32/libc.so.6 | grep -m1 "GNU C Library"
python3 - <<'PY'
from pwn import *
e=ELF('starbound',checksec=False)
print("puts plt", hex(e.plt['puts']), "got", hex(e.got['puts']))
print("read plt", hex(e.plt['read']), "got", hex(e.got['read']))
print("strtol plt", hex(e.plt['strtol']), "got", hex(e.got['strtol']))
print("main", hex(e.symbols['main']))
for a in (0x804a792,0x804a722,0x804a853,0x804a871,0x804a87b,0x804a883,0x804a92f,0x804a8ec,0x804a9fe):
    print(hex(a), repr(e.read(a,40).split(b'\x00')[0]))
PY
