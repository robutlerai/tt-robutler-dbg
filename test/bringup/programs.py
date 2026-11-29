# programs.py: the bring-up programs of tt_um_robutler_dbg, one per structure.
#
# Each program is a generator that YIELDS bus operations and receives their results. It never touches hardware itself, so the
# same program runs on the Tiny Tapeout demo board (board.py, MicroPython) and in the simulation twin (twin/test_twin.py,
# cocotb on the gate-level netlist with SDF). The register sequences are therefore identical in both by construction.
#
# Operations (the runner answers each one):
#   ('wr', addr, data)        SPI write; answers the register's value as read back
#   ('rd', addr)              SPI read; answers the 16-bit value
#   ('frame', word, nbits)    one raw SPI frame; answers the bits shifted out during it
#   ('ui', bit, level)        set one ui_in pin (ui[3..7]; ui[0..2] belong to SPI)
#   ('uo',) / ('uio',)        read uo_out / uio_in as a byte
#   ('wait', n)               let the clock run n cycles
#   ('clk_stop',) ('clk_step', n) ('clk_run',)   stop the clock, single-step it n cycles, restart it
#   ('reset',)                pulse rst_n
#   ('capture', n)            n bits of uo[3], each taken on a rising edge of uo[4]; answers a list of 0/1
#   ('peek', name)            simulation only: an internal decode net; the board answers None and the check is skipped
#   ('stimulus', name, value) simulation only: the stand-in for an analog block (an open via chain, a shorted comb, the
#                             modulator's recorded bitstream); the board ignores it
#   ('smu', what, args)       a source-measure step of the characterization plan (expected_values.json "charplan", from
#                             results/expected/expected.json): what = 'force_i_read_v' {pin, i_A, sense}, 'force_v_read_i'
#                             {pin, v_V}, 'read_v' {pin}; answers the reading. The board prints it for the bench host
#                             (smu_host.py) and answers None; the twin answers from its bench stand-in, which reads the
#                             gate-level switch enables, so a wrong mux path gives a wrong or missing reading
#   ('note', text)            a step the operator does with bench instruments (the source-measure unit on ua[*])
#   ('row', name, value, expect, ok, unit, extra)   one result; ok is True, False or None (recorded, not judged)
#
# Uses only what MicroPython has (no f-strings, no imports beyond the model).
from tt_d_model import (A_ID, A_CTRL, A_GATE, A_COUNT, A_SEED, A_LEN, A_SIG, A_PROBE, A_MODE, A_STATUS, A_SCRATCH, A_CTRL2,
                        ID, MASK, ctrl, ctrl2, frame, misr_run)

F_CLK = 1024000


def row(name, value, expect=None, ok=None, unit='', **extra):
    return ('row', name, value, expect, ok, unit, extra)


def hexs(v):
    return None if v is None else '0x%04X' % v


# ---------------------------------------------------------------------------------------------------------------- 1
def p1_registers(E, opt):
    """SPI readout: the first reply is the ID; every register reads its reset value; every writable register reads back what
    was written; read-only and unused addresses ignore writes; a short frame changes nothing; uo[6] echoes ui[7]; uo[7] is
    clk / 256."""
    r = yield ('frame', frame(A_ID), 24)
    yield row('first_reply', hexs(r & MASK), hexs(ID), (r & MASK) == ID and (r >> 16) == 0)
    reset_vals = {A_ID: ID, A_CTRL: 0, A_GATE: 0, A_COUNT: 0, A_SEED: 0, A_LEN: 0, A_SIG: 0, A_PROBE: 0, A_MODE: 0, A_SCRATCH: 0, A_CTRL2: 0}
    for a in sorted(reset_vals):
        v = yield ('rd', a)
        yield row('reset.%02X' % a, hexs(v), hexs(reset_vals[a]), v == reset_vals[a])
    st = yield ('rd', A_STATUS)
    yield row('reset.STATUS_counters', hexs(st & 0xF000), '0x0000', st & 0xF000 == 0)
    for a, pats, mask in ((A_SCRATCH, (0x5A, 0xA5, 0xFF, 0x00), 0x00FF), (A_GATE, (0x1234, 0xFFFF, 0x0000), 0xFFFF),
                          (A_SEED, (0xACE1, 0x0001, 0x0000), 0xFFFF), (A_LEN, (0x00FF, 0x0000), 0xFFFF),
                          (A_PROBE, (0x5, 0xF, 0x0), 0x000F), (A_MODE, (0x81, 0x7F, 0x00), 0x00FF),
                          (A_CTRL2, (0x077F, 0x0000), 0x07FF), (A_CTRL, (ctrl(div_k=12), ctrl(island_en=1), 0), 0x4F1F)):
        for p in pats:
            v = yield ('wr', a, p)
            yield row('rw.%02X.%04X' % (a, p), hexs(v), hexs(p & mask), v == p & mask)
    for a in (A_ID, A_COUNT, A_SIG, 0x0C, 0x30, 0x7F):
        v0 = yield ('rd', a)
        yield ('wr', a, 0x5555)
        v = yield ('rd', a)
        yield row('readonly.%02X' % a, hexs(v), hexs(v0), v == v0)
    yield ('wr', A_SCRATCH, 0x3C)
    yield ('frame', frame(A_SCRATCH, 0x77, True) >> 1, 23)
    r = yield ('frame', frame(A_ID), 24)
    yield row('short_frame_reply', '0x%02X' % (r >> 16), '0xEE', (r >> 16) == 0xEE)
    v = yield ('rd', A_SCRATCH)
    yield row('short_frame_ignored', hexs(v), '0x003C', v == 0x3C)
    for lvl in (1, 0, 1, 0):
        yield ('ui', 7, lvl)
        yield ('wait', 2)
        u = yield ('uo',)
        yield row('echo.%d' % lvl, (u >> 6) & 1, lvl, (u >> 6) & 1 == lvl)
    yield ('clk_stop',)
    prev = ((yield ('uo',)) >> 7) & 1
    rises, n = [], 0
    while len(rises) < 3 and n < 1000:
        yield ('clk_step', 1)
        n += 1
        b = ((yield ('uo',)) >> 7) & 1
        if b and not prev:
            rises.append(n)
        prev = b
    yield ('clk_run',)
    gaps = [b - a for a, b in zip(rises, rises[1:])]
    yield row('heartbeat_clk_per_rise', gaps, [256, 256], gaps == [256, 256], 'clk')


# ---------------------------------------------------------------------------------------------------------------- 2
def p2_rings(E, opt):
    """Every ring at the divider of the expected-values file: COUNT over GATE clocks gives
    f = COUNT x 16 x 2^div_k x f_clk / GATE, judged against the band (ss 100 C .. ff -40 C static timing of the layout).
    opt['gate'] sets the window (65,535 on the board; shorter in simulation, where each ring costs one event per stage).
    opt['corner'] (the twin only) judges each ring against that corner's static-timing value within 2 count steps instead."""
    gate = opt.get('gate', 65535)
    rings = opt.get('rings') or sorted(int(k) for k in E['rings'])
    yield ('ui', 6, 1)                       # ring 16 lives on the island: its I/O enable (the island supply is on ua[2])
    for sel in rings:
        R = E['rings'][str(sel)]
        k = R['div_k']
        isl = 1 if sel == 16 else 0
        yield ('wr', A_CTRL, ctrl(cnt_clear=1))
        yield ('wr', A_GATE, gate)
        yield ('wr', A_CTRL, ctrl(ro_sel=sel, div_k=k, island_en=isl))
        yield ('wait', 40)                   # the ring and the divider settle
        yield ('wr', A_CTRL, ctrl(ro_sel=sel, div_k=k, island_en=isl, cnt_start=1))
        yield ('wait', gate + 8)
        st = yield ('rd', A_STATUS)
        c = yield ('rd', A_COUNT)
        yield ('wr', A_CTRL, ctrl())
        f = c * 16 * (1 << k) * F_CLK / gate / 1e6
        lo, hi = R['f_MHz_band']
        done = bool(st >> 15 & 1) and not (st >> 11 & 1)
        band_ok = done and lo <= f <= hi
        corner = opt.get('corner')
        if corner in ('tt', 'ss', 'ff'):
            # the twin: judged against this corner's static-timing value within 2 count steps (the band's ss and ff edges ARE
            # those values, so a twin run at a corner lands on either side of its edge by a count); band_ok is still recorded
            pt = {'tt': R['f_MHz_tt'], 'ss': lo, 'ff': hi}[corner]
            step = 16 * (1 << k) * F_CLK / gate / 1e6
            ok = done and abs(f - pt) <= 2 * step
            yield row('ring.%d.%s' % (sel, R['name']), round(f, 2), [round(pt - 2 * step, 2), round(pt + 2 * step, 2)], ok, 'MHz', count=c,
                      gate=gate, div_k=k, f_MHz_corner_prediction=pt, count_step_MHz=round(step, 3), band=[lo, hi], band_ok=band_ok,
                      f_MHz_tt_prediction=R['f_MHz_tt'], status=hexs(st))
        else:
            yield row('ring.%d.%s' % (sel, R['name']), round(f, 2), [lo, hi], band_ok, 'MHz', count=c, gate=gate, div_k=k,
                      f_MHz_tt_prediction=R['f_MHz_tt'], status=hexs(st))
    yield ('ui', 6, 0)
    yield ('wr', A_GATE, 100)                # no ring selected: no edges
    yield ('wr', A_CTRL, ctrl(cnt_start=1))
    yield ('wait', 110)
    c = yield ('rd', A_COUNT)
    yield row('ring.none', c, 0, c == 0, 'count')


# ---------------------------------------------------------------------------------------------------------------- 3
def p3_signature(E, opt):
    """LFSR + MISR at speed: for each (seed, length) the signature and the LFSR's final state equal the model's."""
    rows = opt.get('misr') or [(int(r['seed'], 16), r['length']) for r in E['misr']]
    for seed, n in rows:
        yield ('wr', A_CTRL2, 0)
        yield ('wr', A_SEED, seed)
        yield ('wr', A_LEN, n)
        yield ('wr', A_CTRL, ctrl(misr_run=1))
        yield ('wait', n + 8)
        st = yield ('rd', A_STATUS)
        u = yield ('uio',)
        sig = yield ('rd', A_SIG)
        lf = yield ('rd', A_SEED)
        esig, elf = misr_run(seed, n)
        ok = bool(st >> 13 & 1) and not (st >> 12 & 1) and (u >> 5) & 1 == 1 and sig == esig and lf == elf
        yield row('misr.%04X.%d' % (seed, n), hexs(sig), hexs(esig), ok, 'code', lfsr=hexs(lf), lfsr_expect=hexs(elf))


# ---------------------------------------------------------------------------------------------------------------- 4
def scan_pattern(n):
    """a known pattern: the first n bits of a 16-bit LFSR from 0xACE1, with a 1 forced first so a stuck-at-0 cannot pass."""
    l, out = 0xACE1, [1]
    while len(out) < n:
        fb = ((l >> 15) ^ (l >> 13) ^ (l >> 12) ^ (l >> 10)) & 1
        l = ((l << 1) | fb) & 0xFFFF
        out.append(l & 1)
    return out


def p4_scan(E, opt):
    """Scan chain: in test mode (ui[5]) with scan enable (ui[3]) every flop of the control logic is one shift register from
    ui[4] to uo[2]. Shift in a known pattern of chain-length bits, then shift it out with zeros behind it: the bits leave in
    order, and the zeros follow. Ends with a reset."""
    n = E['scan_chain_flops']
    pat = scan_pattern(n)
    yield ('clk_stop',)
    yield ('ui', 5, 1)
    yield ('ui', 3, 1)
    for b in pat:
        yield ('ui', 4, b)
        yield ('clk_step', 1)
    got = []
    yield ('ui', 4, 0)
    for _ in range(n + 8):
        got.append(((yield ('uo',)) >> 2) & 1)
        yield ('clk_step', 1)
    yield ('ui', 3, 0)
    yield ('ui', 5, 0)
    yield ('clk_run',)
    yield ('reset',)
    first = ''.join(str(b) for b in got[:32])
    yield row('scan.pattern_out', first, ''.join(str(b) for b in pat[:32]), got[:n] == pat, 'bits', length=n)
    yield row('scan.zeros_follow', got[n:], [0] * 8, got[n:] == [0] * 8, 'bits')
    v = yield ('rd', A_ID)
    yield row('scan.spi_after_reset', hexs(v), hexs(ID), v == ID)


# ---------------------------------------------------------------------------------------------------------------- 5
def p5_chains_combs_antenna(E, opt):
    """Via chains (licon+mcon, via, via2, via3): with the chain driver and the keepers on, each far end follows the driven
    level (STATUS[3:0] and uio[3:0]). STATUS[4] and STATUS[5] are the drains of the thick and the thin floating-gate pFETs
    (p9): each reads 1 when its device conducts (ua[2] powered, gate charge low), so they are recorded, not judged, with uio[4]. Antenna pair: MODE selects
    device A (long gate line) or B (short) onto the Kelvin pins with ua[3] on the gates; the source-measure unit takes the
    Id-Vg curves. In simulation the stand-ins also open one chain, to show the flags catch it."""
    for lvl in (1, 0):
        yield ('wr', A_MODE, 1 << 5 | 1 << 6 | lvl << 7)
        yield ('wait', 4)
        st = yield ('rd', A_STATUS)
        u = yield ('uio',)
        want = 0xF if lvl else 0
        yield row('chains.level%d' % lvl, '0x%X' % (st & 0xF), '0x%X' % want, st & 0xF == want and u & 0xF == want, 'flags', uio=u & 0xF)
    yield ('stimulus', 'chain_open', 0b0100)            # simulation only: chain 2 (via2) broken
    yield ('wr', A_MODE, 1 << 5 | 1 << 6 | 1 << 7)
    yield ('wait', 4)
    st = yield ('rd', A_STATUS)
    yield row('chains.open_via2_flagged', '0x%X' % (st & 0xF), '0xB', None if st is None else st & 0xF == 0xB, 'flags', sim_only=True)
    yield ('stimulus', 'chain_open', 0)
    yield ('wr', A_MODE, 0)
    st = yield ('rd', A_STATUS)
    u = yield ('uio',)
    yield row('fg.thick_drain_flag', None if st is None else (st >> 4) & 1, None, None, 'flag')
    yield row('fg.thin_drain_flag', (st >> 5) & 1, None, None, 'flag', uio4=(u >> 4) & 1)
    for dut, name in ((5, 'A_long_gate_line'), (6, 'B_short_gate_line')):
        m = dut | 1 << 4
        v = yield ('wr', A_MODE, m)
        en = yield ('peek', 'dut_en')
        ag = yield ('peek', 'ant_gate_en')
        yield row('antenna.%s.select' % name, hexs(v), hexs(m), v == m and (en is None or (en == 1 << (dut - 1) and ag == 1)), 'code',
                  dut_en=en, ant_gate_en=ag)
        yield ('note', 'antenna %s on the Kelvin pins: sweep ua[3] (gates) 0 to 1.8 V, read Id on ua[0]; the A-B Vth difference is judged on the bench' % name)
    yield ('wr', A_MODE, 0)


# ---------------------------------------------------------------------------------------------------------------- 6
def p6_island(E, opt):
    """Supply island (its own supply on ua[2]): nothing drives it until ui[6] AND CTRL.island_en; then a constant 1 entered
    at the chain's input comes out of its 64 flops (STATUS[7], uio[6]), a 0 follows it, and with the chain folded into the
    MISR the signature is the model's."""
    yield ('wr', A_CTRL2, ctrl2(chain_src=1))
    yield ('wr', A_CTRL, ctrl(island_en=1))
    yield ('wait', 200)
    st = yield ('rd', A_STATUS)
    yield row('island.gated_with_ui6_low', (st >> 8) & 1, 0, (st >> 8) & 1 == 0, 'flag')
    yield ('ui', 6, 1)
    yield ('wait', 2 * 64 + 20)
    st = yield ('rd', A_STATUS)
    u = yield ('uio',)
    yield row('island.active', (st >> 8) & 1, 1, (st >> 8) & 1 == 1 and (st >> 9) & 1 == 1, 'flag')
    yield row('island.chain_passes_1', (st >> 7) & 1, 1, (st >> 7) & 1 == 1 and (u >> 6) & 1 == 1, 'bit')
    yield ('wr', A_CTRL2, ctrl2(chain_src=0))
    yield ('wait', 2 * 64 + 20)
    st = yield ('rd', A_STATUS)
    yield row('island.chain_passes_0', (st >> 7) & 1, 0, (st >> 7) & 1 == 0, 'bit')
    yield ('wr', A_CTRL2, ctrl2(chain_src=1, misr_src=1))
    yield ('wait', 2 * 64 + 20)
    yield ('wr', A_SEED, 0x5EED)
    yield ('wr', A_LEN, 500)
    yield ('wr', A_CTRL, ctrl(island_en=1, misr_run=1))
    yield ('wait', 510)
    sig = yield ('rd', A_SIG)
    esig, _ = misr_run(0x5EED, 500, chain_bits=lambda i: 1)
    yield row('island.chain_into_misr', hexs(sig), hexs(esig), sig == esig, 'code')
    yield ('ui', 6, 0)
    yield ('wr', A_CTRL, ctrl())
    yield ('wr', A_CTRL2, 0)
    yield ('note', 'island current at rest: ua[2] at 1.8 V with ui[6] low, read on the source-measure unit')


# ---------------------------------------------------------------------------------------------------------------- 7
def p7_load_probe(E, opt):
    """Load bank and probe selection for the IR-drop measurement: PROBE picks one node onto ua[5]; CTRL2.load adds 0 to 4
    load steps. On the bench each (tap, steps) point is one ua[5] voltage on the source-measure unit."""
    for p in range(16):
        v = yield ('wr', A_PROBE, p)
        en = yield ('peek', 'probe_en')
        yield row('probe.%d' % p, v, p, v == p and (en is None or en == (1 << p) >> 1), 'code', probe_en=en)
    for tap in (10, 11, 12, 13):
        yield ('wr', A_PROBE, tap)
        for steps in range(5):
            load = (1 << steps) - 1
            v = yield ('wr', A_CTRL2, ctrl2(load=load))
            en = yield ('peek', 'load_en')
            yield row('irdrop.tap%d.steps%d' % (tap, steps), hexs(v), hexs(load), v == load and (en is None or en == load), 'code', load_en=en)
            yield ('note', 'read ua[5] (PROBE %d, %d load steps)' % (tap, steps))
    yield ('wr', A_CTRL2, 0)
    yield ('wr', A_PROBE, 0)
    en = yield ('peek', 'probe_en')
    yield row('probe.off', en, 0, en is None or en == 0, 'code', sim_only=True)


# ---------------------------------------------------------------------------------------------------------------- 8
def p8_modulator(E, opt):
    """Delta-sigma modulator: power the replica up (CTRL2.power_up, dither off, input not shorted), let it settle, capture
    uo[3] on the rising edges of uo[4], and judge the density of ones against the band for the ua[3] voltage applied
    (opt['ua3_V']; the source-measure unit sets it). In simulation the recorded post-layout bitstream stands in for the
    analog loop and passes through the gate-level path to uo[3] and uo[4]."""
    ua3 = opt.get('ua3_V', 1.05)
    n = opt.get('bits', 4096)
    skip = opt.get('skip', 12)
    band = None
    for r in E['modulator']:
        if abs(r['ua3_V'] - ua3) < 1e-6:
            band = r['density_band']
    yield ('stimulus', 'replica_bits', ua3)               # simulation only: the recorded bitstream for this ua[3]
    yield ('note', 'set ua[3] to %.3f V (DC, through <= 500 ohm)' % ua3)
    v = yield ('wr', A_CTRL2, ctrl2(power_up=1))
    yield row('modulator.power_up', hexs(v), hexs(ctrl2(power_up=1)), v == ctrl2(power_up=1), 'code')
    bits = yield ('capture', n + skip)
    bits = bits[skip:]
    d = sum(bits) / len(bits) if bits else None
    ok = None if (band is None or d is None) else band[0] <= d <= band[1]
    yield row('modulator.density.%.2fV' % ua3, None if d is None else round(d, 4), band, ok, 'ratio', bits=len(bits),
              ones=sum(bits) if bits else None)
    yield ('wr', A_CTRL2, 0)


# ---------------------------------------------------------------------------------------------------------------- 9
def p9_floating_gate(E, opt):
    """Two floating-gate pFETs with the same read hookup, both in the comb 8 slot: thin oxide (MODE.dut = 8) and thick oxide (5 V
    devices, MODE.dut = 7, its drain on comb 7's Kelvin net). Each: source and well on ua[2], drain on the Kelvin pins (ua[0]
    force, ua[1] sense), its poly gate floating and coupled to the drain by a MOS capacitor. Only the thin one also has a
    minimum thin tunnelling capacitor to the erase pump's plate (comb 7's slot holds the pump): the thick one has no
    electrical erase and is the drift-free reference. The erase pump runs while CTRL2[5] (modulator power up) is 1: its clock CCLK is clk AND that bit inside the
    replica, so the register part checks, at the gate level, that the replica's power-up line rises with CTRL2[5] and with no
    other CTRL2 bit (simulation: CCLK edges counted from the netlist's own clock and power-up outputs). The bench part is the
    source-measure unit's: read the Id against V(drain) curve at ua[2] = 1.8 V, inject with short pulses at a raised ua[2] and
    the drain low, erase with timed pump pulses (MODE 0, CTRL2[5] = 1), read again after each, and repeat the read over days for
    retention. The island must be off while ua[2] is raised above 1.8 V (ui[6] low, CTRL island enable 0): ua[2] is also the
    island supply. Running the modulator (p8) also erases the gate."""
    for m, name in ((7, 'thick'), (8, 'thin')):
        v = yield ('wr', A_MODE, m)
        en = yield ('peek', 'dut_en')
        yield row('fg.select_%s' % name, hexs(v), hexs(m), v == m and (en is None or en == 1 << (m - 1)), 'code', dut_en=en)
    yield ('wr', A_MODE, 0)
    # the pump's clock: CCLK = clk AND rep_ui[1] (C_DIG); rep_ui[1] is CTRL2[5]. Counted over 64 clocks for CTRL2 = 0, each other
    # writable bit alone, then bit 5 (simulation only: on the board the pump is not observable except through the erase)
    n = 64
    stray = []
    for bitn in [None] + [x for x in range(11) if x != 5]:
        yield ('wr', A_CTRL2, 0 if bitn is None else 1 << bitn)
        e0 = yield ('peek', 'cclk_edges')
        yield ('wait', n)
        e1 = yield ('peek', 'cclk_edges')
        if e0 is not None and e1 is not None and e1 != e0:
            stray.append('bit %s: %d edges' % (bitn, e1 - e0))
        if e0 is None:
            stray = None
            break
    yield row('pump.cclk_off', 'none' if stray == [] else stray, 'no CCLK edge for CTRL2 = 0 or any single bit but 5',
              None if stray is None else stray == [], 'edges', sim_only=True, clocks=n)
    yield ('wr', A_CTRL2, 1 << 5)
    e0 = yield ('peek', 'cclk_edges')
    yield ('wait', n)
    e1 = yield ('peek', 'cclk_edges')
    yield ('wr', A_CTRL2, 0)
    e2 = yield ('peek', 'cclk_edges')
    yield ('wait', n)
    e3 = yield ('peek', 'cclk_edges')
    on = None if e0 is None else e1 - e0
    yield row('pump.cclk_on', on, n, None if on is None else abs(on - n) <= 1, 'edges', sim_only=True,
              note='CTRL2[5] = 1: one CCLK edge per clock')
    off = None if e2 is None else e3 - e2
    yield row('pump.cclk_stops', off, 0, None if off is None else off == 0, 'edges', sim_only=True)
    yield ('note', 'floating gate: ua[2] = 1.8 V, sweep ua[0] 0 to 1.8 V with ua[1] as the remote sense, read Id on ua[0] (the first curve gives the initial charge)')
    yield ('note', 'floating gate: injection pulses, ua[2] raised (at most 3.3 V, island off) with ua[0] held at 0 V, pulse length and count logged; read the curve again after each')
    yield ('note', 'floating gate: erase (thin only; the thick one has no tunnelling capacitor), MODE 0, ua[2] 1.8 V, keepers off, CTRL2[5] = 1 for a timed pulse (start with 1 ms; the pump needs about 0.1 ms), then 0; read the curve again after each (the 1 nA point moves by about -1.25 V per V of gate rise)')
    yield ('note', 'floating gate: retention, the same read at 1 h, 1 day and later')


# ---------------------------------------------------------------------------------------------------------------- 10
def _one_hot(v, bit):
    return v is not None and v == 1 << bit


def _in(v, band):
    return v is not None and band[0] <= v <= band[1]


def p10_charplan(E, opt):
    """The characterization plan's bench rows (expected.json via expected_values.json "charplan"), each step as on the bench:
    set the switches, check the switch enables are exactly the ones the step needs (simulation: peek; the board checks them
    through the reading itself), make the source-measure reading, judge it against the plan's band. Steps: via chain Kelvin
    resistance (MODE 1..4, PROBE 14 low side), antenna nfet Id-Vg (MODE 5, 6 with ua[3] on the gates), comb leakage against
    the MODE 0 baseline (MODE 7, 8, keepers off), island current at rest (ui[6] low), and the replica's probe nodes on ua[5]
    (PROBE 1..9, replica powered up, ua[3] = 1.05 V). In the twin the readings come from a stand-in that returns the plan's own
    value for whatever structure the gate-level enables connect (the plan's tt value where it has no value for the corner): it
    proves the path and the scale, not the process."""
    C = E['charplan']
    corner = opt.get('corner', 'tt')
    # ---- via chains: +-100 uA on ua[0], sense ua[1], low side on PROBE 14
    resk = {r['mode_dut']: (n, r) for n, r in (C.get('resistors') or {}).items()}
    for nm in ('licon_mcon', 'via', 'via2', 'via3'):
        R = C['via_chains'][nm]
        k = R['mode_dut']
        if k in resk:
            rn, RR = resk[k]
            yield ('wr', A_MODE, k)
            yield ('wr', A_PROBE, 14)
            en = yield ('peek', 'dut_en')
            pe = yield ('peek', 'probe_en')
            yield row('charplan.res.%s.path' % rn, None if en is None else '0x%02X/0x%04X' % (en, pe), '0x%02X/0x%04X' % (1 << (k - 1), 1 << 13),
                      None if en is None else (_one_hot(en, k - 1) and _one_hot(pe, 13)), 'enables', sim_only=True, step='resistors', mode=k, probe=14)
            v = yield ('smu', 'force_i_read_v', {'pin': 'ua0', 'i_A': RR['force_A'], 'sense': 'ua1', 'low': 'PROBE 14'})
            r = None if v is None else v / RR['force_A']
            yield row('charplan.res.%s.R' % rn, None if r is None else round(r, 1), RR['band_ohm'], None if r is None and en is None else _in(r, RR['band_ohm']),
                      'ohm', step='resistors', mode=k, probe=14, pins='ua0 force %g A, ua1 sense minus PROBE 14' % RR['force_A'],
                      nominal_ohm=RR['nominal_ohm'], note='replaces via chain %s in this revision' % nm)
            for ia in RR.get('sweep_A') or []:
                v = yield ('smu', 'force_i_read_v', {'pin': 'ua0', 'i_A': ia, 'sense': 'ua1', 'low': 'PROBE 14'})
                yield row('charplan.res.%s.R_at_%gA' % (rn, ia), None if v is None else round(v / ia, 1), None, None, 'ohm', step='resistors', mode=k,
                          note='recorded: R(V) of the n-well/substrate junction')
            yield row('charplan.via.%s.R' % nm, 'replaced by resistor %s' % rn, None, None, '', step='via_chains', mode=k)
            continue
        yield ('wr', A_MODE, k)
        yield ('wr', A_PROBE, 14)
        en = yield ('peek', 'dut_en')
        pe = yield ('peek', 'probe_en')
        path = None if en is None else (_one_hot(en, k - 1) and _one_hot(pe, 13))
        yield row('charplan.via.%s.path' % nm, None if en is None else '0x%02X/0x%04X' % (en, pe), '0x%02X/0x%04X' % (1 << (k - 1), 1 << 13),
                  path, 'enables', sim_only=True, step='via_chains', mode=k, probe=14)
        vp = yield ('smu', 'force_i_read_v', {'pin': 'ua0', 'i_A': 100e-6, 'sense': 'ua1'})
        vn = yield ('smu', 'force_i_read_v', {'pin': 'ua0', 'i_A': -100e-6, 'sense': 'ua1'})
        r = None if vp is None or vn is None else (vp - vn) / 200e-6
        yield row('charplan.via.%s.R' % nm, None if r is None else round(r, 1), R['band_ohm'], None if r is None and en is None else _in(r, R['band_ohm']),
                  'ohm', step='via_chains', mode=k, probe=14, pins='ua0 force, ua1 sense', plan_point_ohm=R['point_ohm'])
    yield ('wr', A_PROBE, 0)
    # ---- antenna pair: Vd 0.1 V on ua[0] (sense ua[1]), ua[3] on the gates 0..1.8 V (with charplan.antenna_fg: A is a floating-gate
    # nFET whose control gate is the ua[3] line, recorded; B the gate-driven reference, judged; the modulator off while ua[3] sweeps)
    AF = C.get('antenna_fg')
    if AF:
        yield ('wr', A_CTRL2, 0)
        c2 = yield ('rd', A_CTRL2)
        yield row('charplan.antenna.modulator_off', hexs(c2), '0x0000 (bit 5 power_up = 0)', None if c2 is None else (c2 >> 5) & 1 == 0, 'code',
                  step='antenna', note='ua[3] is also the modulator input: the modulator stays off while the gate line sweeps')
    curves = {}
    for key in ('nfet_A_long', 'nfet_B_short'):
        A = C['antenna'][key]
        k = A['mode_dut']
        fg = bool(AF) and key == 'nfet_A_long'
        yield ('wr', A_MODE, k | 1 << 4)
        en = yield ('peek', 'dut_en')
        ag = yield ('peek', 'ant_gate_en')
        yield row('charplan.antenna.%s.path' % key, None if en is None else '0x%02X/%s' % (en, ag), '0x%02X/1' % (1 << (k - 1)),
                  None if en is None else (_one_hot(en, k - 1) and ag == 1), 'enables', sim_only=True, step='antenna', mode=k | 16)
        cur = []
        for vg in sorted(A['id_A'], key=float):
            yield ('stimulus', 'ua3_V', float(vg))
            i = yield ('smu', 'force_v_read_i', {'pin': 'ua0', 'v_V': A['vd_V'], 'sense': 'ua1', 'ua3_V': float(vg)})
            cur.append((float(vg), i))
            if fg:
                fam = AF['by_corner'].get(corner) or AF['by_corner']['tt']
                b = fam.get(vg, {}).get('band_A')
                yield row('charplan.antenna_fg.A.Id.%sV' % vg, i, b, None, 'A', step='antenna', mode=k | 16, device='A floating gate',
                          pins='ua0 force 0.1 V, ua1 sense, ua3 control gate', note='recorded: the stored charge is unknown; expect = the family range')
            else:
                b = A['id_A'][vg]['band']
                yield row('charplan.antenna.%s.Id.%sV' % (key, vg), i, b, None if i is None and en is None else _in(i, b), 'A', step='antenna',
                          mode=k | 16, pins='ua0 force 0.1 V, ua1 sense, ua3 gate', plan_tt_A=A['id_A'][vg]['tt'])
        curves[key] = cur
    if AF:
        def at10n(cur):
            for (v0, i0), (v1, i1) in zip(cur, cur[1:]):
                if i0 is None or i1 is None:
                    return None
                if v0 == cur[0][0] and i0 >= 1e-8:
                    return v0
                if 0 < i0 < 1e-8 <= i1:
                    import math
                    return round(v0 + (v1 - v0) * (math.log(1e-8) - math.log(i0)) / (math.log(i1) - math.log(i0)), 4)
            return None
        va, vb = at10n(curves['nfet_A_long']), at10n(curves['nfet_B_short'])
        yield row('charplan.antenna_fg.A.vcg_10nA', va, [0.0, 1.8], None, 'V', step='antenna', note='Vcg where A reaches 10 nA; none inside the sweep = charge too negative')
        yield row('charplan.antenna_fg.B.vcg_10nA', vb, [0.0, 1.8], None, 'V', step='antenna')
        sh = None if va is None or vb is None else round(va - vb, 4)
        yield row('charplan.antenna_fg.shift_A_minus_B', sh, AF['shift_10nA_V'].get(corner) or AF['shift_10nA_V'].get('tt'), None, 'V',
                  step='antenna', note='recorded with the family range of the shift; Vfg0 follows from it with the coupling ratio (TCAD)')
    yield ('wr', A_MODE, 0)
    # ---- combs: 1.8 V on ua[0], keepers off, ua[2] at 0 V; leakage against the MODE 0 baseline
    cb = C['combs']
    yield ('stimulus', 'isl_powered', 0)
    base = None
    for mm, why in (C.get('na_modes') or {}).items():
        yield row('charplan.comb.%s.I' % ('mode7_combf' if mm == '7' else 'mode%s' % mm), 'n/a', None, None, '', step='combs', mode=int(mm), note=why)
    for key, k in [(kk, mm) for kk, mm in (('mode0_baseline', 0), ('mode7_combf', 7)) if mm not in [F['mode_dut'] for F in (C.get('floating_gates') or [])]
                   and str(mm) not in (C.get('na_modes') or {})]:
        yield ('wr', A_MODE, k)
        en = yield ('peek', 'dut_en')
        kp = yield ('peek', 'keeper_en')
        want = 0 if k == 0 else 1 << (k - 1)
        yield row('charplan.comb.%s.path' % key, None if en is None else '0x%02X/keeper %s' % (en, kp), '0x%02X/keeper 0' % want,
                  None if en is None else (en == want and kp == 0), 'enables', sim_only=True, step='combs', mode=k)
        i = yield ('smu', 'force_v_read_i', {'pin': 'ua0', 'v_V': cb['force_V']})
        b = cb[key]['band_A']
        yield row('charplan.comb.%s.I' % key, i, b, None if i is None and en is None else _in(i, b), 'A', step='combs', mode=k,
                  pins='ua0 force 1.8 V, ua2 at 0 V', plan_corner_A=cb[key]['by_corner_A'].get(corner))
        if k == 0:
            base = i
        else:
            d = None if i is None or base is None else i - base
            yield row('charplan.comb.%s.delta' % key, d, ['<', cb['judge_delta_below_A']], None if d is None and en is None else (d is not None and d < cb['judge_delta_below_A']),
                      'A', step='combs', mode=k, judge='I(mode) - I(mode 0) below 10 nA')
    yield ('stimulus', 'isl_powered', 1)
    yield ('wr', A_MODE, 0)
    # ---- floating gates (one Id sweep per device of charplan.floating_gates: variant D has comb 8 = thin, comb 7 = thick):
    # ua[2] = 1.8 V on source and well, sweep ua[0] 0..1.8 V (sense ua[1]), keepers off, island off; the initial charge is
    # unknown, so each point's band is the whole simulated family of that device at the corner
    yield ('ui', 6, 0)
    yield ('wr', A_CTRL, ctrl())
    for F in C.get('floating_gates') or [dict(C['floating_gate'], label='fg')]:
        m = F['mode_dut']
        tag = 'fg_' + F['label'] if F['label'] != 'fg' else 'fg'
        yield ('stimulus', 'ua2_V', F['ua2_V'])
        yield ('wr', A_MODE, m)
        en = yield ('peek', 'dut_en')
        kp = yield ('peek', 'keeper_en')
        yield row('charplan.%s.path' % tag, None if en is None else '0x%02X/keeper %s' % (en, kp), '0x%02X/keeper 0' % (1 << (m - 1)),
                  None if en is None else (en == 1 << (m - 1) and kp == 0), 'enables', sim_only=True, step='floating_gate', mode=m)
        fam = F['by_corner'].get(corner) or F['by_corner']['tt']
        for vd in sorted(fam, key=float):
            i = yield ('smu', 'force_v_read_i', {'pin': 'ua0', 'v_V': float(vd), 'sense': 'ua1', 'ua2_V': F['ua2_V']})
            bnd = fam[vd]['band_A']
            yield row('charplan.%s.Id.%sV' % (tag, vd), i, bnd, None if i is None and en is None else _in(i, bnd), 'A', step='floating_gate',
                      mode=m, device=F['label'], pins='ua2 1.8 V source, ua0 force, ua1 sense',
                      note='band = the simulated family over the initial gate charges')
        yield ('stimulus', 'ua2_V', 0.0)
        yield ('wr', A_MODE, 0)
        if m in (7, 8):
            yield row('charplan.comb.%s.I' % ('mode7_combf' if m == 7 else 'mode8_combn'), 'replaced by the floating gate', None, None, '',
                      step='combs', mode=m, note='this comb slot holds a floating-gate device; its leakage row is replaced by charplan.%s.Id' % tag)
    # ---- erase (charplan.erase): the 1 nA drain-voltage point of comb 8's curve; the same wait with the pump off (no shift);
    # one pump pulse (MODE 0, CTRL2[5] = 1) and the point again. Judged in the twin against the erase predicted from the CCLK
    # edges the netlist delivered; recorded on silicon against the corner range for the pulse length.
    ER = C.get('erase')
    if ER:
        import math

        def x1n():
            yield ('stimulus', 'ua2_V', 1.8)
            yield ('wr', A_MODE, 8)
            pts = []
            for j in range(19):
                i = yield ('smu', 'force_v_read_i', {'pin': 'ua0', 'v_V': round(0.1 * j, 1), 'sense': 'ua1', 'ua2_V': 1.8})
                pts.append((0.1 * j, i))
            yield ('wr', A_MODE, 0)
            for (v0, i0), (v1, i1) in zip(pts, pts[1:]):
                if i0 is None or i1 is None:
                    return None
                if abs(i0) >= 1e-9 > abs(i1):
                    return round(v0 + (v1 - v0) * (math.log(1e-9) - math.log(abs(i0))) / (math.log(abs(i1) + 1e-30) - math.log(abs(i0))), 4)
            return None
        ncl = int(opt.get('erase_clocks', 10240))             # 10 ms at 1.024 MHz on the board
        t_s = ncl / F_CLK
        x0 = yield from x1n()
        yield ('wr', A_CTRL2, 0)
        yield ('wait', ncl)
        x0b = yield from x1n()
        sh0 = None if x0 is None or x0b is None else round(x0b - x0, 4)
        yield row('charplan.erase.no_pump_no_shift', sh0, [-0.005, 0.005], None if sh0 is None else abs(sh0) <= 0.005, 'V', step='erase',
                  clocks=ncl, note='the same wait with CTRL2[5] = 0: the 1 nA point stays')
        e0 = yield ('peek', 'cclk_edges')
        v = yield ('wr', A_CTRL2, ctrl2(power_up=1))
        yield ('wait', ncl)
        yield ('wr', A_CTRL2, 0)
        e1 = yield ('peek', 'cclk_edges')
        yield row('charplan.erase.pulse', hexs(v), hexs(ctrl2(power_up=1)), v == ctrl2(power_up=1), 'code', step='erase', mode=0,
                  clocks=ncl, cclk_edges=None if e0 is None else e1 - e0, pins='MODE 0 (drain floats), ua[2] 1.8 V, keepers off')
        x1 = yield from x1n()
        sh = None if x0b is None or x1 is None else round(x1 - x0b, 4)
        k = ER['read_shift_V_per_V']

        def pred(c, t):
            tab = ER['by_corner'][c]['dvfg_V']
            ts = sorted((float(a), b) for a, b in tab.items())
            te = max(t - ER['rise_s'], 1e-6)
            for (t0, y0), (t1, y1) in zip(ts, ts[1:]):
                if te <= t1 or (t1, y1) == ts[-1]:
                    return y0 * math.exp((math.log(y1) - math.log(y0)) * (math.log(te) - math.log(t0)) / (math.log(t1) - math.log(t0)))
        rng = sorted([round(k * pred('ss', t_s), 4), round(k * pred('ff', t_s), 4)])
        if e0 is not None:                                      # the twin: the erase of the edges the netlist delivered
            te = (e1 - e0) / F_CLK
            want = k * pred(corner, te)
            band = sorted([round(want * 0.8, 4), round(want * 1.2, 4)])
            ok = None if sh is None else band[0] <= sh <= band[1]
        else:
            band, ok, want = rng, None, None
        yield row('charplan.erase.shift_1nA', sh, band, ok, 'V', step='erase', mode=8, pulse_s=t_s, range_ss_ff=rng,
                  predicted=None if want is None else round(want, 4),
                  plate_V=ER['by_corner'].get(corner, ER['by_corner']['tt'])['plate_V'], pins='ua2 1.8 V, ua0 force, ua1 sense',
                  note='the 1 nA drain-voltage point moves by %.2f V per V of gate rise (TCAD); recorded on silicon: the stored charge sets the rate' % k)
        yield ('stimulus', 'ua2_V', 0.0)
    # ---- island current at rest: ua[2] 1.8 V, ui[6] low
    yield ('ui', 6, 0)
    i = yield ('smu', 'force_v_read_i', {'pin': 'ua2', 'v_V': 1.8})
    b = C['island_current']['band_A']
    yield row('charplan.island.I_at_rest', i, b, None if i is None else _in(i, b), 'A', step='island', pins='ua2 1.8 V, ui[6] low',
              plan_corner_A=C['island_current']['by_corner_A'].get(corner))
    # ---- probe nodes: replica powered up, ua[3] = 1.05 V, voltmeter on ua[5]
    yield ('stimulus', 'ua3_V', 1.05)
    yield ('wr', A_CTRL2, ctrl2(power_up=1))
    yield ('wait', 64)
    for kk in sorted(C['probe_nodes'], key=int):
        P = C['probe_nodes'][kk]
        k = int(kk)
        yield ('wr', A_PROBE, k)
        pe = yield ('peek', 'probe_en')
        yield row('charplan.probe.%d.path' % k, pe, 1 << (k - 1), None if pe is None else _one_hot(pe, k - 1), 'enables', sim_only=True,
                  step='probe_nodes', probe=k)
        v = yield ('smu', 'read_v', {'pin': 'ua5'})
        judged = corner in ('tt', 'ff')
        ok = None if (v is None and pe is None) or not judged else _in(v, P['band_V'])
        yield row('charplan.probe.%d.%s' % (k, P['node']), v, P['band_V'], ok, 'V', step='probe_nodes', probe=k, pins='ua5 voltmeter',
                  note=None if judged else P['ss'])
    yield ('wr', A_PROBE, 0)
    yield ('wr', A_CTRL2, 0)


# ---------------------------------------------------------------------------------------------------------------- 11
def p11_island_sweep(E, opt):
    """Supply island subthreshold sweep on ua[2] (64-flop chain, 65-stage ring 16 with its /16 divider; no level shifters: the
    1.8 V core reads the island's outputs directly). Conditions: MODE 0 with the keepers off (MODE 7 and 8 add a floating-gate pFET,
    whose source and well are ua[2]), CTRL2 = 0 (the modulator off; E4: the erase pump off), the island's inputs driven from the
    core (ui[6] high; they go into gates only), and before any floating-gate injection or erase. Function region: from 1.8 V
    down in 50 mV steps, the chain passes a 1 and a 0 (STATUS[7]) and ring 16 is counted; the first step where either fails ends
    it, and the last good step is the read limit. At every step the source-measure unit reads the island current with the ring
    on and off with the board clock stopped (the island's own clock, clk / 2, runs whenever the island is on and below about
    0.6 V would swamp the ring 100 to 10,000 times; the ring enable is a register and stays on), each averaged over the island
    clock's two frozen phases, then with the clock running (I_clock) and with the island off (static);
    C_eff = (I_on - I_off) / (f x V). Below the read limit, down to 0.10 V, only the currents: f is inferred as
    (I_on - I_off) / (C_eff(1.8 V) x V), with the predicted change of C_eff with V as its error bar
    (expected_values.json island_sweep, REDA SPICE of the layout's island netlist)."""
    S = E['island_sweep']
    corner = opt.get('corner')
    PC = S['by_corner'].get(corner or 'tt')
    gate = opt.get('gate', 65535)
    k = E['rings']['16']['div_k']
    step = S['step_V']

    def band(key, v):
        vals = [S['by_corner'][c]['points'].get('%.2f' % v, {}).get(key) for c in ('ss', 'tt', 'ff')]
        vals = [x for x in vals if x is not None]
        return [min(vals), max(vals)] if vals else None

    def smu(v):
        return ('smu', 'force_v_read_i', {'pin': 'ua2', 'v_V': v, 'compliance_A': 1e-3, 'p11': True})

    # ---- conditions
    yield ('wr', A_MODE, 0)
    en = yield ('peek', 'dut_en')
    kp = yield ('peek', 'keeper_en')
    yield row('island_sweep.conditions.mode0_keepers_off', None if en is None else '0x%02X/keeper %s' % (en, kp), '0x00/keeper 0',
              None if en is None else (en == 0 and kp == 0), 'enables', sim_only=True,
              note='MODE 7 or 8 would add a floating-gate pFET (source and well on ua[2]) to the island current')
    yield ('wr', A_CTRL2, 0)
    c2 = yield ('rd', A_CTRL2)
    yield row('island_sweep.conditions.modulator_off', hexs(c2), '0x0000', None if c2 is None else c2 == 0, 'code',
              note='CTRL2[5] = 0: the modulator off (E4: the erase pump off)')
    yield ('ui', 6, 1)
    yield ('note', 'p11 runs before any floating-gate injection or erase; island inputs come from the 1.8 V core (gates only)')

    def frozen(v):
        # the island's clock (clk / 2, made in the core whenever the island is on) toggles the island's clock tree: below about
        # 0.6 V its current is 100 to 10,000 times ring 16's. Ring 16 needs the island on, so the board clock is STOPPED for the
        # reading (the ring enable is a register and stays on), read in both frozen phases of the island clock and averaged
        yield ('clk_stop',)
        yield ('wait', 8)
        a = yield smu(v)
        yield ('clk_step', 1)
        yield ('wait', 8)
        b = yield smu(v)
        yield ('clk_run',)
        return None if a is None or b is None else 0.5 * (a + b)

    def currents(v):
        yield ('wr', A_CTRL, ctrl(ro_sel=16, div_k=k, island_en=1))
        yield ('wait', 40)
        i_on = yield from frozen(v)
        yield ('wr', A_CTRL, ctrl(island_en=1))
        yield ('wait', 40)
        i_clk = yield smu(v)                  # the island clock running, ring off
        i_off = yield from frozen(v)
        yield ('wr', A_CTRL, ctrl())
        yield ('wait', 40)
        i_st = yield smu(v)
        return i_on, i_off, i_st, i_clk

    # ---- function region
    nf = int(round((1.8 - S['func_stop_V']) / step))
    last_ok, ceff18 = None, None
    for j in range(nf + 1):
        v = round(1.8 - step * j, 2)
        yield smu(v)
        yield ('wr', A_CTRL2, ctrl2(chain_src=1))
        yield ('wr', A_CTRL, ctrl(island_en=1))
        yield ('wait', 2 * 64 + 20)
        st1 = yield ('rd', A_STATUS)
        yield ('wr', A_CTRL2, ctrl2(chain_src=0))
        yield ('wait', 2 * 64 + 20)
        st0 = yield ('rd', A_STATUS)
        yield ('wr', A_CTRL2, 0)
        chain_ok = None if st1 is None or st0 is None else ((st1 >> 7) & 1 == 1 and (st0 >> 7) & 1 == 0)
        yield ('wr', A_CTRL, ctrl(cnt_clear=1))
        yield ('wr', A_GATE, gate)
        yield ('wr', A_CTRL, ctrl(ro_sel=16, div_k=k, island_en=1))
        yield ('wait', 40)
        yield ('wr', A_CTRL, ctrl(ro_sel=16, div_k=k, island_en=1, cnt_start=1))
        yield ('wait', gate + 8)
        c = yield ('rd', A_COUNT)
        yield ('wr', A_CTRL, ctrl())
        f = None if c is None else c * 16 * (1 << k) * F_CLK / gate
        i_on, i_off, i_st, i_clk = yield from currents(v)
        reads = None if chain_ok is None or c is None else bool(chain_ok and c > 0)
        pred = v >= PC['read_limit_V'] - 1e-9
        yield row('island_sweep.func.%.2fV' % v, None if reads is None else {'chain': chain_ok, 'ring16_count': c},
                  'reads' if pred else 'fails', None if corner is None or reads is None else reads == pred, 'flag', step='function', v_V=v,
                  predicted_read_limit_V=PC['read_limit_V'], note='chain 1 then 0 through 64 flops (STATUS[7]) and ring 16 counted')
        if reads:
            yield row('island_sweep.ring16_MHz.%.2fV' % v, round(f / 1e6, 4), [round(x / 1e6, 4) for x in band('f_Hz', v)] if band('f_Hz', v) else None,
                      None, 'MHz', step='function', v_V=v, count=c, gate=gate, note='REDA SPICE ss..ff at 27 C, wires as the 1.8 V static timing')
            ce = None if None in (i_on, i_off) or not f else (i_on - i_off) / (f * v)
            if v == 1.8:
                ceff18 = ce
            yield row('island_sweep.ceff.%.2fV' % v, ce, band('C_eff_F', v), None, 'F', step='function', v_V=v, I_on_A=i_on, I_off_A=i_off,
                      I_static_A=i_st, I_clock_running_A=i_clk, note='I_on and I_off with the board clock stopped (both island clock phases)')
            last_ok = v
        else:
            yield row('island_sweep.currents.%.2fV' % v, {'I_on_A': i_on, 'I_off_A': i_off, 'I_static_A': i_st, 'I_clock_running_A': i_clk}, None, None,
                      'A', step='function', v_V=v)
            break
    yield row('island_sweep.read_limit', last_ok, PC['read_limit_V'] if corner else [S['by_corner'][c]['read_limit_V'] for c in ('ss', 'tt', 'ff')],
              None if corner is None or last_ok is None else abs(last_ok - PC['read_limit_V']) < 1e-6, 'V', step='function',
              note='lowest ua[2] where the 1.8 V core still reads the chain and counts ring 16 (no level shifters)')
    # ---- below the read limit: currents only
    v = round((last_ok if last_ok is not None else PC['read_limit_V']) - step, 2)
    while v >= S['floor_V'] - 1e-9:
        i_on, i_off, i_st, i_clk = yield from currents(v)
        bs, bc = band('I_static_A', v), band('I_clk_A', v)
        yield row('island_sweep.I_static.%.2fV' % v, i_st, bs, None, 'A', step='currents', v_V=v,
                  note='island off: inputs low, ring stopped, chain idle (leakage)')
        idyn = None if None in (i_on, i_off) else i_on - i_off
        yield row('island_sweep.I_clock.%.2fV' % v, None if None in (i_clk, i_off) else i_clk - i_off, bc, None, 'A', step='currents', v_V=v,
                  note='the island clock (clk / 2) running, ring off, against the clock stopped: why the ring readings stop the clock')
        yield row('island_sweep.I_dyn.%.2fV' % v, idyn, band('I_dyn_A', v), None, 'A', step='currents', v_V=v)
        fi = None if idyn is None or not ceff18 else idyn / (ceff18 * v)
        rb = S['ceff_ratio_band'].get('%.2f' % v)
        fb = band('f_Hz', v)
        ok = None
        if corner and fi is not None and rb and idyn > 0:
            # the twin: its 1.8 V C_eff comes from the gate-level ring's count (the SDF's frequency, not the supply's), so the
            # inferred f is renormalised to the prediction's own C_eff(1.8 V) and must land inside f(V) x the predicted
            # C_eff(V) / C_eff(1.8 V) range: this judges the step's path and arithmetic, not the silicon
            ft = PC['points'].get('%.2f' % v, {}).get('f_Hz')
            c18 = PC['points']['1.80'].get('C_eff_F')
            fn = fi * ceff18 / c18 if c18 else None
            ok = None if not ft or fn is None else ft * rb[0] * 0.98 <= fn <= ft * rb[1] * 1.02
        yield row('island_sweep.f_inferred.%.2fV' % v, None if fi is None else round(fi, 3), fb, ok, 'Hz', step='currents', v_V=v,
                  ceff_ratio_band=rb, note='f = I_dyn / (C_eff(1.8 V) x V); C_eff(V) / C_eff(1.8 V) is predicted in ceff_ratio_band'
                  + ('' if idyn is None or idyn > 0 else '; I_dyn not above 0: below the resolution of the subtraction'))
        v = round(v - step, 2)
    yield smu(1.8)
    yield ('wr', A_CTRL, ctrl())
    yield ('ui', 6, 0)


PROGRAMS = [
    ('p1_registers', p1_registers),
    ('p2_rings', p2_rings),
    ('p3_signature', p3_signature),
    ('p4_scan', p4_scan),
    ('p5_chains_combs_antenna', p5_chains_combs_antenna),
    ('p6_island', p6_island),
    ('p7_load_probe', p7_load_probe),
    ('p8_modulator', p8_modulator),
    ('p9_floating_gate', p9_floating_gate),
    ('p10_charplan', p10_charplan),
    ('p11_island_sweep', p11_island_sweep),
]
