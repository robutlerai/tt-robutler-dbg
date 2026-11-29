# board.py: runs the bring-up programs (programs.py) on Tiny Tapeout's demo board, MicroPython with the board's SDK
# (ttboard). Copy tt_d_model.py, programs.py, board.py and expected_values.json to the board (and, to compare against the
# simulation, the traces/ folder), then on the REPL:
#     import board; board.run_all()          or   board.run('p3_signature')
# Each result is one JSON line on the USB console: {"program", "name", "value", "expect", "ok", "unit", ...}. A line with
# "operator" is a step for the bench instruments (the source-measure unit on ua[*]); the program waits for Enter there when
# board.PAUSE is True.
#
# SPI is bit-banged: the design samples SCK with its own clock (SCK at most clk / 8, CS_N high for at least 4 clk between
# frames), and MicroPython pin writes are tens of microseconds apart, far slower than that limit at 1.024 MHz.
import json, time
from ttboard.demoboard import DemoBoard
from ttboard.mode import RPMode
import programs
from tt_d_model import rd_frame

F_CLK = programs.F_CLK
PAUSE = False
TT = None
# The RP2040 GPIOs that carry uo[3] and uo[4] (the modulator's bit and sampling phase), for the PIO capture. The runner
# reads them from the SDK's pin objects; set them here by hand if your SDK version names the pins differently.
UO3_GPIO = None
UO4_GPIO = None
SCK, SDI, CSN = 0, 1, 2


def board():
    global TT
    if TT is None:
        TT = DemoBoard.get()
        TT.mode = RPMode.ASIC_RP_CONTROL
        TT.shuttle.tt_um_robutler_dbg.enable()
        TT.ui_in.value = 0x04                 # CS_N high
        TT.clock_project_PWM(F_CLK)
        reset()
    return TT


def reset():
    TT.reset_project(True)
    time.sleep_ms(1)
    TT.reset_project(False)
    time.sleep_ms(1)


def _pin(i, v):
    TT.ui_in[i] = v


def frame(word, nbits=24):
    _pin(CSN, 0)
    r = 0
    for b in range(nbits - 1, -1, -1):
        _pin(SDI, (word >> b) & 1)
        r = (r << 1) | (int(TT.uo_out.value) & 1)   # SDO is stable before the rising edge
        _pin(SCK, 1)
        _pin(SCK, 0)
    _pin(CSN, 1)
    time.sleep_us(20)                                # >= 4 clk with CS_N high
    return r


def wr(a, d):
    frame(0x800000 | (a & 0x7F) << 16 | (d & 0xFFFF))
    return frame(rd_frame(a)) & 0xFFFF           # the reply to the write comes in the next frame: the value as written


def rd(a):
    frame(rd_frame(a))
    return frame(rd_frame(a)) & 0xFFFF


def _gpio(name):
    try:
        p = getattr(TT.pins, name)
        for k in ('raw_pin', 'pin'):
            q = getattr(p, k, None)
            if q is not None:
                s = str(q)
                if 'GPIO' in s:
                    return int(s.split('GPIO')[1].split(',')[0].split(')')[0])
    except Exception:
        pass
    return None


def capture(n):
    """n bits of uo[3], each on a rising edge of uo[4], with a PIO state machine (the loop runs at clk = 1.024 MHz)."""
    import rp2
    from machine import Pin
    g3 = UO3_GPIO if UO3_GPIO is not None else _gpio('uo_out3')
    g4 = UO4_GPIO if UO4_GPIO is not None else _gpio('uo_out4')
    if g3 is None or g4 is None:
        print(json.dumps({'error': 'set board.UO3_GPIO and board.UO4_GPIO from the demo board pinout'}))
        return []

    @rp2.asm_pio(in_shiftdir=rp2.PIO.SHIFT_LEFT, autopush=True, push_thresh=32)
    def cap():
        wait(0, gpio, g4)
        wait(1, gpio, g4)
        in_(pins, 1)
    sm = rp2.StateMachine(0, cap, freq=125_000_000, in_base=Pin(g3))
    sm.active(1)
    words = [sm.get() for _ in range((n + 31) // 32)]
    sm.active(0)
    bits = []
    for w in words:
        for i in range(31, -1, -1):
            bits.append((w >> i) & 1)
    return bits[:n]


def do(op):
    k = op[0]
    if k == 'wr':
        return wr(op[1], op[2])
    if k == 'rd':
        return rd(op[1])
    if k == 'frame':
        return frame(op[1], op[2])
    if k == 'ui':
        _pin(op[1], op[2])
        return None
    if k == 'uo':
        return int(TT.uo_out.value)
    if k == 'uio':
        return int(TT.uio_in.value)
    if k == 'wait':
        time.sleep_us(int(op[1] * 1e6 / F_CLK) + 50)
        return None
    if k == 'clk_stop':
        TT.clock_project_stop()
        return None
    if k == 'clk_step':
        for _ in range(op[1]):
            TT.clock_project_once()
        return None
    if k == 'clk_run':
        TT.clock_project_PWM(F_CLK)
        return None
    if k == 'reset':
        reset()
        return None
    if k == 'capture':
        return capture(op[1])
    if k in ('peek', 'stimulus'):
        return None
    if k == 'smu':
        # a source-measure step of the characterization plan: the bench host (smu_host.py) makes it; here it is printed as an
        # operator step and answers None, so its row is recorded for the bench, not judged on the board
        print(json.dumps({'operator': 'smu', 'what': op[1], 'args': op[2]}))
        return None
    raise ValueError('unknown operation %s' % k)


def _trace(name):
    try:
        return json.load(open('traces/%s.json' % name))['ops']
    except Exception:
        return None


def run(name, **opt):
    board()
    E = json.load(open('expected_values.json'))
    fn = dict(programs.PROGRAMS)[name]
    ref = _trace(name) if name not in ('p2_rings', 'p8_modulator') else None
    g = fn(E, opt)
    res, n_ok, n_bad, i = None, 0, 0, 0
    while True:
        try:
            op = g.send(res)
        except StopIteration:
            break
        if op[0] == 'row':
            _, rn, v, ex, ok, unit, extra = op
            if extra.get('sim_only'):
                res = None
                continue
            r = {'program': name, 'name': rn, 'value': v, 'expect': ex, 'ok': ok, 'unit': unit}
            r.update(extra)
            print(json.dumps(r))
            n_ok += ok is True
            n_bad += ok is False
            res = None
            continue
        if op[0] == 'note':
            print(json.dumps({'program': name, 'operator': op[1]}))
            if PAUSE:
                input('Enter when done: ')
            res = None
            continue
        res = do(op)
        if ref is not None and op[0] in ('rd', 'wr', 'frame'):
            while i < len(ref) and ref[i][0] not in ('rd', 'wr', 'frame'):
                i += 1
            if i < len(ref):
                if ref[i][2] != res:
                    print(json.dumps({'program': name, 'trace_mismatch': i, 'op': list(op), 'simulation': ref[i][2], 'board': res}))
                    n_bad += 1
                i += 1
    print(json.dumps({'program': name, 'summary': 'PASS' if n_bad == 0 else 'FAIL', 'checks_ok': n_ok, 'checks_failed': n_bad}))
    return n_bad == 0


def run_all(ua3_V=None):
    ok = True
    for name, _ in programs.PROGRAMS:
        if name == 'p8_modulator':
            if ua3_V is None:
                continue
            ok = run(name, ua3_V=ua3_V) and ok
        else:
            ok = run(name) and ok
    print(json.dumps({'summary_all': 'PASS' if ok else 'FAIL'}))
    return ok
