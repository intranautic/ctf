#!/bin/bash
cd /tmp/orig
readelf -n server_orig | sed -n '1,30p'
echo ====dynsym====
readelf -Ws server_orig | grep -E 'stack_chk|strcpy|printf|fprintf|system' | head
echo ====disasm request_dump====
objdump -d -M intel --disassemble=request_dump server_orig | sed -n '1,40p'
echo ====disasm insert_body_param====
objdump -d -M intel --disassemble=insert_body_param server_orig | sed -n '1,50p'
echo ====sections====
readelf -S server_orig | grep -E 'debug|symtab'
echo ====cmp with current bin/server====
md5sum server_orig /home/folly/ctf/flag4j/pure_http_public/bin/server /home/folly/ctf/flag4j/pure_http_public/bin/server-debug 2>/dev/null
