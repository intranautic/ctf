import socket, sys

HOST = sys.argv[1] if len(sys.argv) > 1 else 'worker01.flag4jobs.live'
PORT = int(sys.argv[2]) if len(sys.argv) > 2 else 10348

def http_get(path):
    s = socket.create_connection((HOST, PORT), 8)
    s.sendall(('GET %s HTTP/1.1\r\nHost: x\r\n\r\n' % path).encode())
    s.settimeout(4)
    data = b''
    try:
        while True:
            c = s.recv(65536)
            if not c:
                break
            data += c
    except socket.timeout:
        pass
    s.close()
    return data

for p in ['/assets/logs/rce_out.txt', '/assets/logs/contacts.log', '/assets/flag.txt']:
    d = http_get(p)
    head, _, body = d.partition(b'\r\n\r\n')
    print(p, head.split(b'\r\n')[0])
    print(body[:1200].decode(errors='replace'))
    print('---')
