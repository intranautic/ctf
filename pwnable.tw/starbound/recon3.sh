#!/bin/bash
cd ~/ctf/pwnable.tw/starbound
echo "=== xrefs to cmds table 0x8058154 / 0x805817c ==="
objdump -d -M intel starbound | grep -n -E '8058154|805817c|805816|8058170'
echo
echo "=== strings (.rodata, menu-related) ==="
strings -t x starbound | sed -n '1,200p'
echo
echo "=== cmd_view ==="
objdump -d -M intel starbound --start-address=0x08048f27 --stop-address=0x080494de | head -250
