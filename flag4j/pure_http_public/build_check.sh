#!/bin/bash
cd /home/folly/ctf/flag4j/pure_http_public
make 2>&1 | tail -5
file bin/server bin/server-debug
python3 - <<'EOF'
from pwn import ELF, context
context.log_level = 'error'
for p in ['bin/server', 'bin/server-debug']:
    e = ELF(p)
    print(p, e.checksec())
EOF
