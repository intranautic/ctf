"""Parse the gdb_fmt_map2 log, classify each positional arg."""
import re, subprocess, sys

LOG = '/tmp/gdb_fmt_map2.log'

def parse():
    qwords = {}
    base = None
    for line in open(LOG, errors='replace'):
        m = re.match(r'(0x[0-9a-f]+):\s+(0x[0-9a-f]+)\s+(0x[0-9a-f]+)', line.strip())
        if m:
            addr = int(m.group(1), 16)
            if base is None:
                base = addr
            qwords[addr] = int(m.group(2), 16)
            qwords[addr + 8] = int(m.group(3), 16)
    return base, qwords

base, q = parse()
if base is None:
    print('no dump found in log')
    sys.exit(1)

print(f'rsp(arg5) = {base:#x}')
# snapshot of the stack for lookups
def stack_get(a):
    return q.get(a, 0)

# classify
for n in range(5, 205):
    a = base + 8 * (n - 5)
    v = q.get(a, 0)
    tag = ''
    if 0x7ff000000000 <= v <= 0x7fffffffffff:
        tag = f'STACK -> [{v:#x}] = {stack_get(v):#x}'
        tgt = stack_get(v)
        if tgt and 0x7ff000000000 <= tgt <= 0x7fffffffffff:
            tag += f' -> [{tgt:#x}] = {stack_get(tgt):#x}'
        if tgt and 0x555555554000 <= tgt <= 0x555555556000:
            tag += '  (points at a ret-addr-ish?)'
    elif 0x555555554000 <= v <= 0x555555556000:
        tag = 'PIE/TEXT'
    elif 0x7ffff7d00000 <= v <= 0x7ffff7ffe000:
        tag = 'LIBC/LD'
    elif v == 0:
        tag = 'NULL'
    elif 0x555555559000 <= v <= 0x555555600000:
        tag = 'HEAP?'
    else:
        tag = ''
    if v:
        print(f'%{n:3d}$ = {v:#018x}  {tag}')
