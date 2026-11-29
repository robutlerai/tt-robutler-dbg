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


class Bench:
    """The twin's stand-in for the characterization plan's source-measure unit (p9_charplan's 'smu' steps). It reads the
    switch enables the gate-level netlist ACTUALLY drives (dut_en, probe_en, keeper_en, ant_gate_en, rep_ena, ui[6]) and
    answers with the plan's own value (expected_values.json "charplan", from results/expected/expected.json) for the one
    structure those enables connect to the pin: the corner's value where the plan has one, else its tt value. No structure
    connected answers None (an open pin: the source-measure unit sits at compliance); two or more connected answers None too
    (contention), so a wrong decode can never read as a pass. It proves the path and the scale, not the process."""

    def __init__(self, twin):
        self.t, self.C, self.ua3, self.ua2 = twin, E['charplan'], 0.0, 0.0
        self.pump_edges = 0          # CCLK edges already turned into erase (E4)

    def erase_shift(self):
        """E4: the 1 nA point's shift of comb 8's curve from the erase the pump has done so far: CCLK = rep_clk AND rep_ui[1] (the
        replica's C_DIG), counted at the gate level; the gate rise is TCAD's ngspice table at the corner's plate (charplan.erase),
        less the pump's 0.1 ms rise, and the read slope is TCAD's -1.25 V per V."""
        ER = self.C.get('erase')
        n = self.t.cclk_edges
        if not ER or n == 0:
            return 0.0
        import math
        tab = sorted((float(a), b) for a, b in ER['by_corner'].get(CORNER, ER['by_corner']['tt'])['dvfg_V'].items())
        te = n / 1.024e6 - ER['rise_s']
        if te <= 0:
            return 0.0
        for (t0, y0), (t1, y1) in zip(tab, tab[1:]):
            if te <= t1 or (t1, y1) == tab[-1]:
                dv = y0 * math.exp((math.log(y1) - math.log(y0)) * (math.log(te) - math.log(t0)) / (math.log(t1) - math.log(t0)))
                return ER['read_shift_V_per_V'] * dv

    def _int(self, name):
        s = str(getattr(self.t.dut, name).value)
        return None if any(c not in '01' for c in s) else int(s, 2)

    def _one(self, v):
        if v is None or v == 0 or v & (v - 1):
            return None
        return v.bit_length()          # 1-based index of the one bit

    def island_sweep(self, v):
        """p11: the island current the source-measure unit reads at ua[2] = v: static leakage, plus the island clock's current
        when the gate-level isl_clk is toggling (an edge in the last 4 clocks), plus ring 16's switching current when isl_ro_en is
        high, each the REDA SPICE prediction of the corner (island_sweep). Below the corner's read limit the island's outputs
        read 0 at the core (tb isl_powered = 0), as the 1.8 V core cannot read a lower island level."""
        S = E['island_sweep']
        PC = S['by_corner'].get(CORNER) or S['by_corner']['tt']
        self.t.dut.isl_powered.value = 1 if v >= PC['read_limit_V'] - 1e-9 else 0
        pt = PC['points'].get('%.2f' % v)
        if pt is None:
            return None
        from cocotb.utils import get_sim_time
        clk_on = get_sim_time('ns') - self.t.isl_clk_last_ns < 4 * 977
        ro = self._int('isl_ro_en') == 1
        return (pt['I_static_A'] or 0.0) + ((pt['I_clk_A'] or 0.0) if clk_on else 0.0) + ((pt['I_dyn_A'] or 0.0) if ro else 0.0)

    def reading(self, what, a):
        dut = self._int('dut_en')
        pe = self._int('probe_en')
        kp = self._int('keeper_en')
        ag = self._int('ant_gate_en')
        k = self._one(dut)
        if what == 'force_i_read_v' and a.get('pin') == 'ua0':
            if k is None or not 1 <= k <= 4:
                return None
            if self._one(pe) != 14:      # the chain's low side returns through PROBE 14: without it no current flows
                return None
            rs = [x for x in (self.C.get('resistors') or {}).values() if x['mode_dut'] == k]
            r = rs[0]['nominal_ohm'] if rs else [x for x in self.C['via_chains'].values() if x['mode_dut'] == k][0]['point_ohm']
            return a['i_A'] * r
        if what == 'force_v_read_i' and a.get('pin') == 'ua0':
            if dut == 0:
                return self.C['combs']['mode0_baseline']['by_corner_A'].get(CORNER, self.C['combs']['mode0_baseline']['by_corner_A']['tt'])
            if k is None:
                return None
            if k == 5 and 'antenna_fg' in self.C:   # antenna A as a floating gate: the family's stand-in curve at the corner
                vg = self.ua3 if ag == 1 else 0.0
                c = self.C['antenna_fg']['standin_by_corner'].get(CORNER) or self.C['antenna_fg']['standin_by_corner']['tt']
                return c.get('%.2f' % (round(vg * 10) / 10))
            if k in (5, 6):
                A = [x for x in self.C['antenna'].values() if isinstance(x, dict) and x.get('mode_dut') == k][0]
                vg = self.ua3 if ag == 1 else 0.0        # gates float low without the gate switch
                key = '%.2f' % (round(vg * 10) / 10)
                return A['id_A'][key]['tt'] if key in A['id_A'] else None
            FGS = {F['mode_dut']: F for F in (self.C.get('floating_gates') or [dict(self.C['floating_gate'])])}
            if k in FGS:                     # a floating-gate pFET: source on ua[2]; the device's stand-in curve at the corner
                if self.ua2 < 1.0 or kp == 1:
                    return None if kp == 1 else 0.0
                c = FGS[k]['standin_by_corner'].get(CORNER) or FGS[k]['standin_by_corner']['tt']
                s = self.erase_shift() if k == 8 else 0.0
                if s == 0.0:
                    return c.get('%.1f' % a.get('v_V', 0.0))
                # erased: the curve moves by s along Vd (log-linear between the stand-in's 0.1 V points)
                import math
                x = a.get('v_V', 0.0) - s
                g = sorted((float(q), w) for q, w in c.items())
                if x <= g[0][0]:
                    return g[0][1]
                if x >= g[-1][0]:
                    return g[-1][1]
                for (x0, y0), (x1, y1) in zip(g, g[1:]):
                    if x0 <= x <= x1:
                        if y0 * y1 > 0:
                            return math.copysign(math.exp(math.log(abs(y0)) + (math.log(abs(y1)) - math.log(abs(y0))) * (x - x0) / (x1 - x0)), y0)
                        return y0 + (y1 - y0) * (x - x0) / (x1 - x0)
            if str(k) in (self.C.get('na_modes') or {}):
                return None                  # E4: MODE 7 opens the Kelvin path to dangling metal
            if k == 7:
                key = 'mode7_combf'
                i = self.C['combs'][key]['by_corner_A'].get(CORNER, self.C['combs'][key]['by_corner_A']['tt'])
                return i + (1e-4 if kp == 1 else 0.0)   # a keeper on sinks the forced 1.8 V: far above any leakage
            return None
        if what == 'force_v_read_i' and a.get('pin') == 'ua2' and a.get('p11'):
            return self.island_sweep(a['v_V'])
        if what == 'force_v_read_i' and a.get('pin') == 'ua2':
            if (self.t.ui >> 6) & 1:
                return None                  # the plan reads the island at rest only with ui[6] low
            return self.C['island_current']['by_corner_A'].get(CORNER, self.C['island_current']['by_corner_A']['tt'])
        if what == 'read_v' and a.get('pin') == 'ua5':
            p = self._one(pe)
            if p is None:
                return None
            P = self.C['probe_nodes'].get(str(p))
            if P is None:
                return None
            if self._int('rep_ena') != 1:
                return 0.0                   # the replica is not powered: its nodes sit at ground
            return P['ff_V'] if CORNER == 'ff' else P['tt_V']
        return None


class Twin:
    def __init__(self, dut):
        self.dut, self.ui, self.running, self.trace = dut, 0x04, False, []
        self.replica = None
        self.bench = Bench(self)
        self.isl_clk_last_ns = -1e18   # p11: the time of the gate-level isl_clk's last rising edge
        self.cclk_edges = 0          # E4: rising edges of CCLK = rep_clk AND rep_ui[1] (the replica's C_DIG gate), from the netlist

    async def _cclk(self):
        from cocotb.triggers import RisingEdge
        while True:
            await RisingEdge(self.dut.rep_clk)
            if bit(self.dut.rep_ui.value, 1) == 1:
                self.cclk_edges += 1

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

    async def _islclk(self):
        from cocotb.triggers import RisingEdge
        from cocotb.utils import get_sim_time
        while True:
            await RisingEdge(self.dut.isl_clk)
            self.isl_clk_last_ns = get_sim_time('ns')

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
        cocotb.start_soon(self._islclk())
        cocotb.start_soon(self._cclk())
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
            if op[1] == 'cclk_edges':
                return self.cclk_edges
            return byte(getattr(d, op[1]).value)
        if k == 'smu':
            return self.bench.reading(op[1], op[2])
        if k == 'stimulus':
            if op[1] in ('ua3_V', 'ua2_V'):
                setattr(self.bench, op[1][:3], float(op[2]))
                return None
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
                      tag=os.environ.get('RING_TAG', ''), corner=CORNER)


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


@cocotb.test()
async def p9_floating_gate(dut):
    await run_program(dut, 'p9_floating_gate')


@cocotb.test()
async def p10_charplan(dut):
    await run_program(dut, 'p10_charplan', corner=CORNER, erase_clocks=int(os.environ.get('ERASE_CLOCKS') or 2048))


@cocotb.test()
async def p11_island_sweep(dut):
    await run_program(dut, 'p11_island_sweep', corner=CORNER, gate=int(os.environ.get('RING_GATE') or 1024))
