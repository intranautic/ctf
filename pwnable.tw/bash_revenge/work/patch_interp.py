import shutil, struct, os, sys

BD = '/home/folly/ctf/pwnable.tw/bash_revenge/public/chroot'
src = BD + '/bin/bash'
dst = '/home/folly/ctf/pwnable.tw/bash_revenge/work/bash_dbg'
shutil.copy(src, dst)
data = bytearray(open(dst, 'rb').read())

# parse program headers to find PT_INTERP
e_phoff = struct.unpack_from('<Q', data, 0x20)[0]
e_phentsize = struct.unpack_from('<H', data, 0x36)[0]
e_phnum = struct.unpack_from('<H', data, 0x38)[0]
for i in range(e_phnum):
    off = e_phoff + i * e_phentsize
    p_type = struct.unpack_from('<I', data, off)[0]
    if p_type == 3:  # PT_INTERP
        p_offset = struct.unpack_from('<Q', data, off + 8)[0]
        p_filesz = struct.unpack_from('<Q', data, off + 32)[0]
        print('PT_INTERP at', hex(p_offset), 'size', p_filesz)
        old = bytes(data[p_offset:p_offset+p_filesz])
        print('old:', old)
        new = b'/tmp/ld.so\x00'
        assert len(new) <= p_filesz
        data[p_offset:p_offset+p_filesz] = new + b'\x00' * (p_filesz - len(new))
        break
open(dst, 'wb').write(data)
os.chmod(dst, 0o755)
print('patched')
