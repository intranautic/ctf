#!/usr/bin/env python3
"""Read a file from the msgpack TFTP service."""

import argparse
import socket

import msgpack


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("host", nargs="?", default="127.0.0.1")
    parser.add_argument("port", nargs="?", type=int, default=69)
    parser.add_argument("filename", nargs="?", default="flag")
    args = parser.parse_args()

    request = msgpack.packb([1, args.filename, "octet"], use_bin_type=False)
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
        sock.settimeout(5)
        sock.sendto(request, (args.host, args.port))
        packet, peer = sock.recvfrom(0x10000)

    response = msgpack.unpackb(packet, raw=False)
    if not isinstance(response, list) or len(response) != 4 or response[0] != 3:
        raise RuntimeError(f"unexpected response from {peer}: {response!r}")
    print(response[3].decode() if isinstance(response[3], bytes) else response[3])


if __name__ == "__main__":
    main()

