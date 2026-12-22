#!/bin/bash
# Launch the challenge bash 4.3.0 with its bundled loader/libc, as an interactive shell.
cd /home/folly/ctf/pwnable.tw/bash_revenge/public/chroot || exit 1
exec ./lib64/ld-linux-x86-64.so.2 --library-path ./lib/x86_64-linux-gnu ./bin/bash --noprofile --norc -i
