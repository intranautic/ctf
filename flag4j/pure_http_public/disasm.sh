#!/bin/bash
cd /home/folly/ctf/flag4j/pure_http_public
objdump -d -M intel --disassemble=handle_contact_us bin/server-debug | head -80
echo "=================== request_dump ==================="
objdump -d -M intel --disassemble=request_dump bin/server-debug | head -120
