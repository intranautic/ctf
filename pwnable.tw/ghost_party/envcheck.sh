#!/bin/bash
cd /home/folly/ctf/pwnable.tw/ghost_party || exit 1
ls -la
file ghostparty
echo "--- python ---"
python3 --version
python3 -c "import pwn; print('pwntools', pwn.__version__)" 2>&1 | tail -1
echo "--- gdb ---"
which gdb
echo "--- checksec ---"
python3 -c "from pwn import *; e=ELF('ghostparty'); print(e.checksec())" 2>&1 | tail -2
