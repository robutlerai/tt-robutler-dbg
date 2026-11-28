"""test_twin.py: the simulation twin of the bring-up programs. Each cocotb test runs ONE program of ../programs.py, the same
generator the demo board runs, and answers its operations against the gate-level netlists of the layout (tb.v) with the
SDF of one corner annotated. Every operation and its answer is written to the trace; every row is judged; the test fails if
any judged row fails.

Clock 1.024 MHz; SPI bit-banged at SCK = clk / 8 (the design's limit), as the board does it. Two things only a simulator
needs: the reset-less ripple flops (heartbeat and island dividers) are given a start value (silicon starts them wherever it
starts, a simulator at X), and the analog blocks are behavioural stand-ins (tb.v). For the modulator the stand-in replays
the recorded post-layout transient simulation's bitstream for the ua[3] voltage under test.

Environment: TWIN_OUT (where traces and rows go), CORNER (tt, ss or ff, for the file names).
"""
import json
import os
import sys
from pathlib import Path

import cocotb
from cocotb.triggers import ClockCycles, FallingEdge, Timer

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import programs  # noqa: E402
from tt_d_model import FRAME_BITS, ID, A_SCRATCH, rd_frame, frame as mk_frame  # noqa: E402

CLK_PS = 976563                     # 1.024 MHz
HALF_PS = 4 * CLK_PS                # SCK half period: SCK = clk / 8
OUT = Path(os.environ.get('TWIN_OUT', str(HERE / 'results')))
CORNER = os.environ.get('CORNER', 'tt')
E = json.load(open(HERE.parent / 'expected_values.json'))
# the recorded post-layout bitstreams (sky130 tt, 27 C, 1.80 V, 1.024 MHz; the bit register, one bit per clock)
REPLICA = json.load(open(HERE / 'replica_bits.json'))


def bit(v, i):
    s = str(v)[::-1]
    return {'0': 0, '1': 1}.get(s[i])


def byte(v):
    s = str(v)
    return None if any(c not in '01' for c in s) else int(s, 2)


class Twin:
    def __init__(self, dut):
        self.dut, self.ui, self.running, self.trace = dut, 0x04, False, []
        self.replica = None

    # ---- clock: free-running or single-stepped, like the board's PWM clock and clock_project_once
    async def _clock(self):
        while True:
            if self.running:
                self.dut.clk.value = 1
                await Timer(CLK_PS // 2, unit='ps')
                self.dut.clk.value = 0
                await Timer(CLK_PS - CLK_PS // 2, unit='ps')
            else:
                await Timer(CLK_PS, unit='ps')

    async def step(self, n):
        for _ in range(n):
            self.dut.clk.value = 1
            await Timer(CLK_PS // 2, unit='ps')
            self.dut.clk.value = 0
            await Timer(CLK_PS - CLK_PS // 2, unit='ps')

    async def wait(self, n):
        if self.running:
            await ClockCycles(self.dut.clk, n)
        else:
            await Timer(n * CLK_PS, unit='ps')

    async def start(self):
        d = self.dut
        d.clk.value = 0
        d.ui_in.value = self.ui
        d.rst_n.value = 0
        d.chain_open.value = 0
        d.comb_short.value = 0
        d.isl_powered.value = 1
        d.rep_uo.value = 0
        await Timer(CLK_PS // 4, unit='ps')
        for i in range(8):                  # start values for the reset-less ripple flops (simulation only)
            getattr(d.u_core, 'e_hb_%d__u' % i).Q.value = 1
        for i in range(4):
            getattr(d.u_isl, 'e_dv_%d__u' % i).Q.value = 1
        await Timer(5, unit='ns')
        self.running = True
        cocotb.start_soon(self._clock())
        await self.wait(5)
        d.rst_n.value = 1
        await self.wait(5)

    def _set(self, sck, sdi, csn):
        self.ui = (self.ui & 0xF8) | sck | sdi << 1 | csn << 2
        self.dut.ui_in.value = self.ui

    async def frame(self, word, nbits=FRAME_BITS):
        rx = 0
        self._set(0, 0, 0)
        await Timer(HALF_PS, unit='ps')
        for i in range(nbits - 1, -1, -1):
            b = (word >> i) & 1
            self._set(0, b, 0)
            await Timer(HALF_PS, unit='ps')
            s = bit(self.dut.uo_out.value, 0)
            assert s is not None, 'SDO is X'
            rx = rx << 1 | s
            self._set(1, b, 0)
            await Timer(HALF_PS, unit='ps')
        self._set(0, 0, 0)
        await Timer(HALF_PS, unit='ps')
        self._set(0, 0, 1)
        await Timer(2 * HALF_PS, unit='ps')
        if os.environ.get('TWIN_DEBUG'):
            self.dut._log.info('frame tx %06X (%d bits) rx %06X', word, nbits, rx)
        return rx

    async def capture(self, n):
        """drive the modulator stand-in with the recorded bits (the bit changes while the phase is low and the phase rises a
        quarter period later, as the replica's bit register and sampling phase do) and take uo[3] at the pins on each rising
        edge of uo[4], through the gate-level feed-throughs."""
        got = []
        for b in list(self.replica or [])[:n]:
            await FallingEdge(self.dut.clk)
            self.dut.rep_uo.value = b
            await Timer(CLK_PS // 4, unit='ps')
            self.dut.rep_uo.value = b | 2
            for _ in range(100):
                await Timer(1, unit='ns')
                if bit(self.dut.uo_out.value, 4) == 1:
                    break
            got.append(bit(self.dut.uo_out.value, 3))
            await Timer(CLK_PS // 4, unit='ps')
            self.dut.rep_uo.value = b
        return got

    async def do(self, op):
        k, d = op[0], self.dut
        if k == 'wr':
            await self.frame(((0x80 | (op[1] & 0x7F)) << 16) | (op[2] & 0xFFFF))
            return await self._rd_tail(op[1], 0x80 | (op[1] & 0x7F))
        if k == 'rd':
            await self.frame(rd_frame(op[1]))
            return await self._rd_tail(op[1])
        if k == 'frame':
            return await self.frame(op[1], op[2])
        if k == 'ui':
            self.ui = self.ui & ~(1 << op[1]) | (op[2] & 1) << op[1]
            d.ui_in.value = self.ui
            await Timer(20, unit='ns')
            return None
        if k == 'uo':
            return byte(d.uo_out.value)
        if k == 'uio':
            return byte(d.uio_out.value)
        if k == 'wait':
            await self.wait(op[1])
            return None
        if k == 'clk_stop':
            if self.running:
                await FallingEdge(d.clk)
            self.running = False
            await Timer(CLK_PS // 2, unit='ps')
            return None
        if k == 'clk_step':
            await self.step(op[1])
            return None
        if k == 'clk_run':
            self.running = True
            await self.wait(2)
            return None
        if k == 'reset':
            d.rst_n.value = 0
            await self.wait(5)
            d.rst_n.value = 1
            await self.wait(5)
            return None
        if k == 'capture':
            return await self.capture(op[1])
        if k == 'peek':
            return byte(getattr(d, op[1]).value)
        if k == 'stimulus':
            if op[1] == 'replica_bits':
                self.replica = REPLICA['%.2f' % op[2]]['bits']
            else:
                getattr(d, op[1]).value = op[2]
                await Timer(20, unit='ns')
            return None
        raise ValueError(k)

    async def _rd_tail(self, addr, named=None):
        # the reply to a frame comes in the NEXT frame, as on the board: a read frame of the same address clocks it out. The
        # reply's first byte names the frame it answers (the address, with the write bit for a write).
        r = await self.frame(rd_frame(addr))
        want = (addr & 0x7F) if named is None else named
        assert r >> 16 == want, 'reply names %#x, expected %#x' % (r >> 16, want)
        return r & 0xFFFF


async def run_program(dut, name, **opt):
    t = Twin(dut)
    await t.start()
    g = dict(programs.PROGRAMS)[name](E, opt)
    res, rows, ops = None, [], []
    while True:
        try:
            op = g.send(res)
        except StopIteration:
            break
        if op[0] == 'row':
            _, rn, v, ex, ok, unit, extra = op
            r = {'name': rn, 'value': v, 'expect': ex, 'ok': ok, 'unit': unit}
            r.update(extra)
            rows.append(r)
            dut._log.info('%-34s %-22s expect %-22s %s', rn, json.dumps(v)[:22], json.dumps(ex)[:22], {True: 'PASS', False: 'FAIL', None: 'recorded'}[ok])
            res = None
            continue
        if op[0] == 'note':
            res = None
            continue
        res = await t.do(op)
        ops.append([op[0], list(op[1:]), res])
    OUT.mkdir(parents=True, exist_ok=True)
    key = name + ('' if not opt.get('tag') else '_' + opt['tag'])
    bad = [r for r in rows if r['ok'] is False]
    json.dump({'program': name, 'corner': CORNER, 'options': opt, 'pass': not bad, 'rows': rows, 'ops': ops,
               'conditions': 'gate-level netlists of the layout, %s SDF (cell delays; interconnect delays of at most 23 ps left out), '
                             'Icarus Verilog, clk 1.024 MHz, SPI at clk / 8' % CORNER},
              open(OUT / ('%s.%s.json' % (key, CORNER)), 'w'), indent=1)
    assert not bad, 'failed rows: %s' % ', '.join(r['name'] for r in bad)


@cocotb.test()
async def p1_registers(dut):
    await run_program(dut, 'p1_registers')


@cocotb.test()
async def p2_rings(dut):
    # a ring in a timed simulation costs one event per stage per period: a 1,024-clock window instead of the board's 65,535
    sel = [int(x) for x in os.environ.get('RINGS', '').split(',') if x]
    await run_program(dut, 'p2_rings', gate=int(os.environ.get('RING_GATE') or 1024), rings=sel or None,
                      tag=os.environ.get('RING_TAG', ''))


@cocotb.test()
async def p3_signature(dut):
    await run_program(dut, 'p3_signature')


@cocotb.test()
async def p4_scan(dut):
    await run_program(dut, 'p4_scan')


@cocotb.test()
async def p5_chains_combs_antenna(dut):
    await run_program(dut, 'p5_chains_combs_antenna')


@cocotb.test()
async def p6_island(dut):
    await run_program(dut, 'p6_island')


@cocotb.test()
async def p7_load_probe(dut):
    await run_program(dut, 'p7_load_probe')


@cocotb.test()
async def p8_modulator_105(dut):
    n = len(REPLICA['1.05']['bits'])
    await run_program(dut, 'p8_modulator', ua3_V=1.05, bits=n - 12, skip=12, tag='1.05V')


@cocotb.test()
async def p8_modulator_075(dut):
    n = len(REPLICA['0.75']['bits'])
    await run_program(dut, 'p8_modulator', ua3_V=0.75, bits=n - 12, skip=12, tag='0.75V')


@cocotb.test()
async def frame_shape_regression(dut):
    """A read frame must carry the address in bits 22..16. The shape frame(addr & 0x7F) puts it in the data bits and reads
    address 0 (the ID) whatever was asked: this test shows that on the netlist and pins the shape the runners use."""
    assert rd_frame(A_SCRATCH) == 0x0A0000 and rd_frame(0x7F) == 0x7F0000
    t = Twin(dut)
    await t.start()
    await t.frame(mk_frame(A_SCRATCH, 0x5A, True))
    await t.frame(rd_frame(A_SCRATCH))
    good = await t.frame(rd_frame(A_SCRATCH))
    await t.frame(A_SCRATCH & 0x7F)              # the old shape, twice
    old = await t.frame(A_SCRATCH & 0x7F)
    dut._log.info('read SCRATCH: correct frame -> %06X, old frame shape -> %06X', good, old)
    assert good == (A_SCRATCH << 16 | 0x5A), 'the read frame did not return SCRATCH: %06X' % good
    assert old & 0xFFFF == ID and old >> 16 == 0, 'the old frame shape no longer reads address 0: %06X' % old
