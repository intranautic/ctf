#!/bin/bash
cd /home/folly/ctf/flag4j/pure_http_public

# make sure we have a server running from THIS directory
if ! ss -ltn 2>/dev/null | grep -q ':9002'; then
    nohup ./bin/server 9002 >/tmp/server9002.log 2>&1 &
    sleep 0.5
fi

python3 exploit.py 127.0.0.1 9002 2>&1 | grep -a '===='

echo '--- pid/cwd of server ---'
for p in $(ls /proc | grep -E '^[0-9]+$'); do
    if tr '\0' ' ' < /proc/$p/cmdline 2>/dev/null | grep -q 'bin/server 9002'; then
        echo "pid $p cwd: $(readlink /proc/$p/cwd)"
    fi
done
