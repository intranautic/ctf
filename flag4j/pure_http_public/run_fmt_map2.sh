#!/bin/bash
cd /home/folly/ctf/flag4j/pure_http_public
pkill -f 'bin/server' 2>/dev/null
pkill -f 'gdb -q' 2>/dev/null
sleep 0.3
gdb -q -batch -x gdb_fmt_map2.txt ./bin/server-debug > /tmp/gdb_fmt_map2.log 2>&1 &
GPID=$!
sleep 1.5
python3 - <<'EOF'
import socket, time
body = b"email=AAAA"
req = (b"POST /contact-us HTTP/1.1\r\nHost: x\r\nContent-Type: application/x-www-form-urlencoded\r\n"
       b"Content-Length: " + str(len(body)).encode() + b"\r\nConnection: close\r\n\r\n" + body)
s = socket.create_connection(("127.0.0.1", 9007), 5)
s.sendall(req)
time.sleep(0.2)
try:
    s.recv(4096)
except Exception:
    pass
s.close()
EOF
wait $GPID
cat /tmp/gdb_fmt_map2.log
