#!/bin/bash
cd ~/ctf/pwnable.tw/starbound
echo "== OpenSSL imports =="
objdump -T starbound | grep -i openssl
echo
echo "== symbols 0x08057xxx-0x08058xxx =="
nm starbound | sort | grep -E '^0805[78]'
echo
echo "== function symbols =="
nm starbound | grep -iE ' (cmd_|do_|readn|init|main)'
