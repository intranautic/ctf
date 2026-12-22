import socket, sys, time

HOST = sys.argv[1] if len(sys.argv) > 1 else 'worker01.flag4jobs.live'
PORT = int(sys.argv[2]) if len(sys.argv) > 2 else 12582

s = socket.create_connection((HOST, PORT), timeout=8)
s.sendall(b'GET / HTTP/1.1\r\nHost: x\r\n\r\n')
time.sleep(0.5)
try:
    data = s.recv(65536)
except Exception as e:
    data = b'<recv error: %r>' % e
print(repr(data[:800]))
s.close()
