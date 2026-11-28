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
    opt['gate'] sets the window (65,535 on the board; shorter in simulation, where each ring costs one event per stage)."""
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
        ok = bool(st >> 15 & 1) and not (st >> 11 & 1) and lo <= f <= hi
        yield row('ring.%d.%s' % (sel, R['name']), round(f, 2), [lo, hi], ok, 'MHz', count=c, gate=gate, div_k=k,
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
    level (STATUS[3:0] and uio[3:0]). The comb flags (STATUS[5:4], uio[4]) read 0 with no short. Antenna pair: MODE selects
    device A (long gate line) or B (short) onto the Kelvin pins with ua[3] on the gates; the source-measure unit takes the
    Id-Vg curves. In simulation the stand-ins also open one chain and short one comb, to show the flags catch them."""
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
    yield row('combs.no_short', (st >> 4) & 3, 0, (st >> 4) & 3 == 0 and (u >> 4) & 1 == 0, 'flags')
    yield ('stimulus', 'comb_short', 0b10)              # simulation only: the unfilled comb shorted to the island supply
    yield ('wait', 4)
    st = yield ('rd', A_STATUS)
    u = yield ('uio',)
    yield row('combs.short_flagged', (st >> 4) & 3, 2, None if st is None else ((st >> 4) & 3 == 2 and (u >> 4) & 1 == 1), 'flags', sim_only=True)
    yield ('stimulus', 'comb_short', 0)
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


PROGRAMS = [
    ('p1_registers', p1_registers),
    ('p2_rings', p2_rings),
    ('p3_signature', p3_signature),
    ('p4_scan', p4_scan),
    ('p5_chains_combs_antenna', p5_chains_combs_antenna),
    ('p6_island', p6_island),
    ('p7_load_probe', p7_load_probe),
    ('p8_modulator', p8_modulator),
]
