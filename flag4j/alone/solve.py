#!/usr/bin/env python3
import socket
import sys
import time

HOST = sys.argv[1] if len(sys.argv) > 1 else "127.0.0.1"
PORT = int(sys.argv[2]) if len(sys.argv) > 2 else 9000

# Winning set of cells to mark (black) for the fixed 10x10 Hitori grid.
# Derived from reverse engineering game's win checks (sub_1461).
MARKS = [
    (0, 1), (0, 6),
    (1, 2), (1, 5), (1, 8),
    (2, 0), (2, 3), (2, 9),
    (3, 2), (3, 6), (3, 8),
    (4, 0), (4, 3), (4, 7),
    (5, 4), (5, 6), (5, 8),
    (6, 0), (6, 2),
    (7, 4), (7, 7), (7, 9),
    (8, 1), (8, 3), (8, 5), (8, 8),
    (9, 0), (9, 6),
]

def main():
    s = socket.create_connection((HOST, PORT), timeout=5)
    s.settimeout(2)
    buf = b""
    # read initial prompt
    try:
        while True:
            chunk = s.recv(4096)
            if not chunk:
                break
            buf += chunk
            if b">" in buf:
                break
    except socket.timeout:
        pass

    # send all marks
    for r, c in MARKS:
        s.sendall(f"M {r} {c}\n".encode())
        time.sleep(0.02)
    # trigger win check
    s.sendall(b"W\n")

    # collect output
    out = b""
    end = time.time() + 3
    while time.time() < end:
        try:
            chunk = s.recv(4096)
            if not chunk:
                break
            out += chunk
        except socket.timeout:
            break

    s.close()
    text = (buf + out).decode(errors="replace")
    print(text)
    import re
    m = re.search(r"F4J\{[^}]*\}", text)
    if m:
        print("FLAG:", m.group(0))

if __name__ == "__main__":
    main()