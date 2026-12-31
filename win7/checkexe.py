"""Fails unless an executable starts on Windows 7: checkexe.py <exe>.

Windows refuses one whose header asks for a newer version than its own
("not a valid Win32 application"), which is what the official Go writes.
"""
import struct
import sys

with open(sys.argv[1], "rb") as f:
    head = f.read(4096)
pe = struct.unpack_from("<I", head, 0x3C)[0]
if head[pe : pe + 4] != b"PE\0\0":
    sys.exit("not a Windows executable")
opt = pe + 24
system = struct.unpack_from("<HH", head, opt + 40)
subsystem = struct.unpack_from("<HH", head, opt + 48)
print("needs Windows %d.%d, subsystem %d.%d" % (system + subsystem))
if system > (6, 1) or subsystem > (6, 1):
    sys.exit("Windows 7 (6.1) won't start this")
