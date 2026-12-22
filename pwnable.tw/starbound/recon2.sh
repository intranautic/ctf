#!/bin/bash
cd ~/ctf/pwnable.tw/starbound
echo "=== init ==="
objdump -d -M intel starbound --start-address=0x080496e8 --stop-address=0x08049c03
echo
echo "=== do_bye ==="
objdump -d -M intel starbound --start-address=0x08049c03 --stop-address=0x08049cc2
echo
echo "=== readn ==="
objdump -d -M intel starbound --start-address=0x08049919 --stop-address=0x0804994c
echo
echo "=== cmd_set_name ==="
objdump -d -M intel starbound --start-address=0x0804994c --stop-address=0x08049982
echo
echo "=== cmd_set_ip ==="
objdump -d -M intel starbound --start-address=0x08049982 --stop-address=0x08049ab7
echo
echo "=== cmd_settings ==="
objdump -d -M intel starbound --start-address=0x08048d11 --stop-address=0x08048d2f
