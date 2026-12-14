#!/usr/bin/env python3
"""Virtual controllers for GMSDLGamepad's autotest on Linux (needs root). They exist only while this script runs.

    sudo python3 tools/linux/virtual_pads.py dualsense [--bus usb|bluetooth] [--seconds 120]
    sudo python3 tools/linux/virtual_pads.py wheel [--seconds 120]

dualsense: a DualSense on /dev/uhid that speaks the real one's reports, so SDL's own driver talks to it. It holds Cross, R1 and the
  microphone button, turns left at 10 degrees per second, lies flat, has 85 percent of battery, and answers what the game
  tells it with its sticks, triggers and touchpad:
      left stick x  = first byte of R2's trigger effect      left stick y  = first byte of L2's
      right stick x, y = red, green of the light             touch x = blue * 7 (of 1920), y = player lights * 20 (of 1070)
      L2, R2 = low and high rumble motor
wheel: a joystick with force feedback on /dev/uinput. Axis 0 = level of the last constant force, axis 1 = 1 while something runs.
"""
import argparse, fcntl, os, select, struct, time, zlib

DESTROY, OUTPUT, GET_REPORT, GET_REPLY, CREATE2, INPUT2, SET_REPORT, SET_REPLY = 1, 6, 9, 10, 11, 12, 13, 14


def crc(seed, data):
    return struct.pack("<I", zlib.crc32(bytes([seed]) + data))


class DualSense:
    def __init__(self, bt):
        self.bt, self.tick, self.out = bt, 0, dict(r=0, l=0, red=0, green=0, blue=0, lights=0, low=0, high=0)

        def rep(rid, size, kind):
            return bytes([0x85, rid, 0x06, 0x00, 0xFF, 0x09, rid, 0x15, 0x00, 0x26, 0xFF, 0x00, 0x75, 0x08, 0x95, size, kind, 0x02])
        desc = bytes([0x05, 0x01, 0x09, 0x05, 0xA1, 0x01])
        desc += rep(0x31, 77, 0x81) + rep(0x31, 77, 0x91) if bt else rep(1, 63, 0x81) + rep(2, 47, 0x91)
        desc += rep(5, 40, 0xB1) + rep(9, 19, 0xB1) + rep(0x20, 63, 0xB1) + bytes([0xC0])
        self.fd = os.open("/dev/uhid", os.O_RDWR)
        os.write(self.fd, struct.pack("<I128s64s64sHHIIII", CREATE2, b"DualSense Wireless Controller", b"gmsdl/virtual", b"aa:bb:cc:dd:ee:f1",
                                      len(desc), 5 if bt else 3, 0x054C, 0x0CE6, 0x0100, 0) + desc)

    def feature(self, rid):
        if rid == 5:  # calibration: 10 degrees per second = 128 (a nominal one needs 160), 1 g = 8192
            v = [0, 0, 0] + [6912, -6912] * 3 + [540, 540] + [8192, -8192] * 3
            d = bytes([5]) + struct.pack("<%dh" % len(v), *v)
            d = d.ljust(41, b"\0")
        elif rid == 9:
            d = (bytes([9, 0xF1, 0xEE, 0xDD, 0xCC, 0xBB, 0xAA])).ljust(20, b"\0")
        elif rid == 0x20:
            d = bytearray(64)
            d[0], d[44], d[45] = 0x20, 0x30, 0x06  # firmware 0x0630
            d = bytes(d)
        else:
            return b""
        return d[:-4] + crc(0xA3, d[:-4]) if self.bt else d

    def state(self):
        self.tick += 1
        o, s = self.out, bytearray(63)
        s[0], s[1], s[2], s[3], s[4], s[5], s[6] = o["r"], o["l"], o["red"], o["green"], o["low"], o["high"], self.tick & 255
        s[7], s[8], s[9] = 0x08 | 0x20, 0x02, 0x04
        struct.pack_into("<I", s, 11, self.tick)
        struct.pack_into("<6h", s, 15, 0, 128, 0, 0, 8192, 0)
        struct.pack_into("<I", s, 27, (self.tick * 4000 * 3) & 0xFFFFFFFF)  # thirds of a microsecond, 250 reports per second
        x, y = o["blue"] * 7, o["lights"] * 20
        s[32], s[33], s[34], s[35] = 1, x & 255, (x >> 8) | (y & 15) << 4, y >> 4
        s[36] = 0x80
        s[52], s[53] = 0x08, 0x08
        if not self.bt:
            return bytes([1]) + bytes(s)
        d = (bytes([0x31, 0x01]) + bytes(s)).ljust(74, b"\0")
        return d + crc(0xA1, d)

    def told(self, d):
        if self.bt:
            if len(d) != 78 or d[0] != 0x31:
                return
            if d[74:] != crc(0xA2, d[:74]):
                print("output with a wrong checksum", d.hex(), flush=True)
                return
            e = d[3:50] if d[2] == 0x10 else d[2:49]
        else:
            if d[0] != 2 or len(d) < 48:
                return
            e = d[1:48]
        o = self.out
        if e[0] & 0x02 or e[38] & 0x04:
            o["high"], o["low"] = e[2], e[3]
        if e[0] & 0x04:
            o["r"] = e[10]
        if e[0] & 0x08:
            o["l"] = e[21]
        if e[1] & 0x04:
            o["red"], o["green"], o["blue"] = e[44:47]
        if e[1] & 0x10:
            o["lights"] = e[43] & 31
        print("output", e.hex(), flush=True)

    def run(self, end):
        due = time.time()
        while time.time() < end:
            if time.time() >= due:
                due += 0.004
                d = self.state()
                os.write(self.fd, struct.pack("<IH", INPUT2, len(d)) + d)
            if not select.select([self.fd], [], [], max(0, due - time.time()))[0]:
                continue
            ev = os.read(self.fd, 4380)
            kind = struct.unpack_from("<I", ev)[0]
            if kind == OUTPUT:
                self.told(ev[4:4 + struct.unpack_from("<H", ev, 4 + 4096)[0]])
            elif kind == SET_REPORT:
                rid, _, rtype, size = struct.unpack_from("<IBBH", ev, 4)
                os.write(self.fd, struct.pack("<IIH", SET_REPLY, rid, 0))
                if rtype == 1:
                    self.told(ev[12:12 + size])
            elif kind == GET_REPORT:
                rid, rnum, _ = struct.unpack_from("<IBB", ev, 4)
                d = self.feature(rnum)
                os.write(self.fd, struct.pack("<IIHH", GET_REPLY, rid, 0 if d else 5, len(d)) + d)
        os.write(self.fd, struct.pack("<I", DESTROY))


EV_KEY, EV_ABS, EV_FF, EV_UINPUT = 1, 3, 0x15, 0x101
FF = dict(periodic=0x51, constant=0x52, spring=0x53, friction=0x54, damper=0x55, inertia=0x56, ramp=0x57, square=0x58, triangle=0x59, sine=0x5A, saw_up=0x5B, saw_down=0x5C,
          gain=0x60, autocenter=0x61)


def iow(d, nr, size):
    return d << 30 | size << 16 | ord("U") << 8 | nr


def wheel(end):
    fd = os.open("/dev/uinput", os.O_RDWR | os.O_NONBLOCK)
    for bit in (EV_KEY, EV_ABS, EV_FF):
        fcntl.ioctl(fd, iow(1, 100, 4), bit)
    for b in range(0x120, 0x128):
        fcntl.ioctl(fd, iow(1, 101, 4), b)
    for b in FF.values():
        fcntl.ioctl(fd, iow(1, 107, 4), b)
    for a in (0, 1, 2):
        fcntl.ioctl(fd, iow(1, 103, 4), a)
        fcntl.ioctl(fd, iow(1, 4, 28), struct.pack("<Hxxiiiiii", a, 0, -32767, 32767, 0, 0, 0))
    fcntl.ioctl(fd, iow(1, 3, 92), struct.pack("<HHHH80sI", 3, 0x046D, 0xC266, 1, b"GMSDL virtual wheel", 16))
    fcntl.ioctl(fd, iow(0, 1, 0))
    running = set()

    def axis(a, v):
        os.write(fd, struct.pack("<qqHHi", 0, 0, EV_ABS, a, v) + struct.pack("<qqHHi", 0, 0, 0, 0, 0))

    while time.time() < end:
        if not select.select([fd], [], [], 0.2)[0]:
            continue
        _, _, kind, code, value = struct.unpack("<qqHHi", os.read(fd, 24))
        if kind == EV_UINPUT and code == 1:  # an effect arrives or changes
            buf = bytearray(struct.pack("<Ii", value, 0) + bytes(96))
            fcntl.ioctl(fd, iow(3, 200, 104), buf)
            etype, eid, direction = struct.unpack_from("<HhH", buf, 8)
            level = struct.unpack_from("<h", buf, 8 + 16)[0]
            if etype == FF["constant"]:
                axis(0, max(-32767, level))
            print(f"effect {eid} type {etype:#x} direction {direction} first value {level}", flush=True)
            fcntl.ioctl(fd, iow(1, 201, 104), bytes(buf))
        elif kind == EV_UINPUT and code == 2:
            buf = bytearray(struct.pack("<IiI", value, 0, 0))
            fcntl.ioctl(fd, iow(3, 202, 12), buf)
            eid = struct.unpack_from("<I", buf, 8)[0]
            running.discard(eid)
            axis(1, 32767 if running else 0)
            print(f"erased {eid}", flush=True)
            fcntl.ioctl(fd, iow(1, 203, 12), bytes(buf))
        elif kind == EV_FF:
            if code < 0x60:
                (running.add if value else running.discard)(code)
                axis(1, 32767 if running else 0)
            print(f"{'gain' if code == 0x60 else 'center' if code == 0x61 else 'run'} {code} {value}", flush=True)
    fcntl.ioctl(fd, iow(0, 2, 0))


ap = argparse.ArgumentParser()
ap.add_argument("what", choices=["dualsense", "wheel"])
ap.add_argument("--bus", default="usb", choices=["usb", "bluetooth"])
ap.add_argument("--seconds", type=float, default=120)
a = ap.parse_args()
stop = time.time() + a.seconds
wheel(stop) if a.what == "wheel" else DualSense(a.bus == "bluetooth").run(stop)
