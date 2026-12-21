import sys
b = open(sys.argv[1], 'rb').read()
if len(b) % 4: b += b'\0' * (4 - len(b) % 4)
with open(sys.argv[2], 'w') as f:
    for i in range(0, len(b), 4):
        w = b[i] | b[i+1]<<8 | b[i+2]<<16 | b[i+3]<<24
        f.write(f"{w:08x}\n")