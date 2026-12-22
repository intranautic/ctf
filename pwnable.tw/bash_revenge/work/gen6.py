pre = bytearray(b' ' * 128)
print(len(pre))
pre[0x7f] = 0x0a
print('ok')
