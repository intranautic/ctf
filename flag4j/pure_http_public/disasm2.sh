#!/bin/bash
cd /home/folly/ctf/flag4j/pure_http_public
objdump -d -M intel --disassemble=insert_body_param bin/server | sed -n '1,80p'
echo ==================
objdump -d -M intel --disassemble=parse_request bin/server | sed -n '1,60p'
