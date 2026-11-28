"""tt_d_model.py: the bit-exact reference of the tile's registers and its LFSR + MISR, in plain Python.

The bring-up programs, the simulation twin and the board all use this one definition. It has no imports, so MicroPython
loads the same file.
"""
MASK = 0xFFFF          # every register is 16 bits
ID = 0xDB01            # 0xDB = this design, low byte = revision
MISR_ROUNDS = 1
FRAME_BITS = 24

# register addresses (docs/info.md)
A_ID, A_CTRL, A_GATE, A_COUNT, A_SEED, A_LEN, A_SIG, A_PROBE, A_MODE, A_STATUS, A_SCRATCH, A_CTRL2 = range(12)

# ring index (CTRL.ro_sel) -> (name, stages in the ring)
RINGS = {
    1: ('inv_1', 31), 2: ('inv_4', 31), 3: ('nand2_1', 31), 4: ('nor2_1', 31), 5: ('clkinv_4', 31),
    6: ('wire_ref', 15), 7: ('wire_m1', 15), 8: ('wire_m2', 15), 9: ('wire_m3', 15), 10: ('wire_m4', 15),
    11: ('path_replica_1', 16), 12: ('path_replica_2', 15), 13: ('routing_stress', 15),
    14: ('routed_inv4_a', 15), 15: ('routed_inv4_b', 15), 16: ('island_inverter_ring', 65),
}
ISLAND_RING = 16


def rotl(x, n):
    n %= 16
    return ((x << n) | (x >> (16 - n))) & MASK if n else x


def mix(x, rounds=MISR_ROUNDS):
    for r in range(rounds):
        x = x ^ rotl(x, 2) ^ (rotl(x, 1) & rotl(x, 8)) ^ rotl(0x9E37, (3 * r) % 16)
    return x & MASK


def lfsr_next(l):
    fb = ((l >> 15) ^ (l >> 13) ^ (l >> 12) ^ (l >> 10)) & 1
    return ((l << 1) | fb) & MASK


def misr_next(m, l, chain_bit=0, rounds=MISR_ROUNDS):
    fb = ((m >> 15) ^ (m >> 14) ^ (m >> 12) ^ (m >> 3)) & 1
    return (((m << 1) | fb) & MASK) ^ mix(l, rounds) ^ (chain_bit & 1)


def misr_run(seed, length, chain_bits=None, rounds=MISR_ROUNDS):
    """The signature after `length` cycles from `seed`, and the LFSR's final state. chain_bits(i) gives the chain bit the
    MISR absorbs in cycle i (CTRL2.misr_src), None for none."""
    l, m = seed & MASK, 0
    for i in range(length):
        m = misr_next(m, l, chain_bits(i) if chain_bits else 0, rounds)
        l = lfsr_next(l)
    return m, l


def ctrl(ro_sel=0, div_k=0, cnt_start=0, cnt_clear=0, island_en=0, misr_run=0):
    return (ro_sel & 31) | (div_k & 15) << 8 | cnt_start << 12 | cnt_clear << 13 | island_en << 14 | misr_run << 15


def ctrl2(load=0, dither=0, power_up=0, input_short=0, stress=0, chain_src=0, misr_src=0):
    return (load & 15) | dither << 4 | power_up << 5 | input_short << 6 | stress << 7 | (chain_src & 3) << 8 | misr_src << 10


def frame(addr, data=0, write=False):
    return ((0x80 if write else 0) | (addr & 0x7F)) << 16 | (data & MASK)


def rd_frame(addr):
    """a read frame: write bit 0, the address in bits 22..16, no data. (The address in the data bits reads address 0.)"""
    return (addr & 0x7F) << 16
