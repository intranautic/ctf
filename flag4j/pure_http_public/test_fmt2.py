import socket
body=b'email=AAAA'
req=b'POST /contact-us HTTP/1.1\r\nHost: x\r\nContent-Length: %d\r\n\r\n%s'%(len(body),body)
s=socket.create_connection(('127.0.0.1',9005),timeout=5)
s.sendall(req)
print(repr(s.recv(100)))
s.close()
