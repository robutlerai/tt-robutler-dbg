# Bring-up programs and their simulation twin

Eight programs, one per structure of the tile. Each is a Python generator in `programs.py` that yields bus operations (SPI
write and read, pins, clock steps, waits) and receives their results. Two runners answer those operations:

- `board.py` runs them on Tiny Tapeout's demo board (MicroPython with the board's SDK, `ttboard`);
- `twin/test_twin.py` runs them in simulation: cocotb drives the gate-level netlists of the tile's two digital blocks
  (`twin/gl/`) with the SDF of one corner annotated, through the same pins.

So the register sequences on the board and in the twin are the same code. Each twin run writes the trace of every operation
with its answer (`twin/results/<program>.<corner>.json`); `board.py` compares its SPI answers with the tt trace when the
`traces/` folder is on the board, and judges every row against `expected_values.json`.

| Program | Structure | What it checks |
|---|---|---|
| `p1_registers` | SPI and registers | first reply is the ID 0xDB01; every register reads its reset value; every writable register reads back what was written; read-only and unused addresses ignore writes; a 23-bit frame changes nothing and the next reply starts 0xEE; `uo[6]` follows `ui[7]`; `uo[7]` rises every 256 clocks |
| `p2_rings` | PASS (17 of 17 checks) | PASS (17 of 17 checks) | PASS (17 of 17 checks) |
| `p3_signature` | LFSR and MISR | seven (seed, length) runs: signature and final LFSR state equal the model (`tt_d_model.py`); STATUS shows done; `uio[5]` is high |
| `p4_scan` | scan chain | test mode and scan enable; a 192-bit known pattern shifted in through `ui[4]` comes out of `uo[2]` in order, followed by zeros; SPI works after the reset |
| `p5_chains_combs_antenna` | via chains, antenna pair | with the chain driver and keepers on, the four chain ends follow the driven level (STATUS[3:0], `uio[3:0]`); the floating-gate bits STATUS[5:4] are recorded; MODE selects antenna device A and B with `ua[3]` on the gates |
| `p6_island` | supply island | nothing drives the island until `ui[6]` and the enable bit; a 1 and then a 0 pass through its 64-flop chain (STATUS[7], `uio[6]`); with the chain folded into the MISR the signature equals the model |
| `p7_load_probe` | probe mux and load bank | PROBE 0 to 15 select one node each; for PROBE 10 to 13, 0 to 4 load steps (the IR-drop points read on `ua[5]`) |
| `p8_modulator` | delta-sigma modulator | power up, capture `uo[3]` on the rising edges of `uo[4]`, density of ones inside the band for the `ua[3]` voltage applied |
| `p9_floating_gate` | thin and thick floating-gate pFETs, and the thin one's erase | MODE 8 (thin) and MODE 7 (thick) select them on the Kelvin pins (decode checked); the curves, injection and retention are bench steps on the source-measure unit; erase is CTRL2[5] high for a timed pulse (the pump runs only while the modulator is powered) |
| `p10_charplan` | characterisation plan | every bench row of expected.json (via chains, antenna Id-Vg, island current, probe nodes 1 to 9) the read sweep of both floating-gate pFETs and the thin one's erase step (control wait, pump pulse, read again), each with its switch path and its band; the source-measure steps are printed as bench steps on the board |
| `p11_island_sweep` | supply island below 1.8 V | `ua[2]` stepped down in 50 mV: the island chain and ring 16 read by the core down to the read limit (predicted 0.90 V), then only the island current on `ua[2]` (ring on and off with the board clock stopped, clock running, island off), with ring 16's frequency inferred from its current down to 0.10 V; before any floating-gate programming or erase |

## On the board

Copy `tt_d_model.py`, `programs.py`, `board.py`, `expected_values.json` and the `traces/` folder (the twin's tt traces, which
the runner compares its SPI answers against) to the board. Then on the REPL:

```python
import board
board.run_all()                 # programs 1 to 7
board.run('p8_modulator', ua3_V=1.05)   # with ua[3] set to 1.05 V on the source-measure unit
```

Each result is one JSON line. Lines with `"operator"` are steps for the bench instruments (the source-measure unit on
`ua[0]`, `ua[1]`, `ua[2]`, `ua[3]`, `ua[5]`); set `board.PAUSE = True` to stop at each one. The modulator capture uses a
PIO state machine on the GPIOs of `uo[3]` and `uo[4]`; the runner reads them from the SDK's pin objects, or set
`board.UO3_GPIO` and `board.UO4_GPIO`. The board runner has not been run on hardware yet.

## In simulation

Icarus Verilog 13 and cocotb 2.1 (`twin/requirements.txt`), with the sky130A PDK's timed cell models:

```bash
cd test/bringup/twin
python run_twin.py --pdk-root $PDK_ROOT --corner tt            # also ss, ff
python run_twin.py --pdk-root $PDK_ROOT --corner tt --testcase p3_signature
```

What the twin stands in for, said plainly: the analog blocks are behavioural (`twin/tb.v`): a via chain is a wire with a
breakable link, a comb short is a switch to the island supply, and the modulator's outputs replay the bitstream of the
post-layout transient simulation (`twin/replica_bits.json`). The rings oscillate on the SDF's cell and wire delays (each ring's arcs as the ring prediction
takes them), so their frequencies are a simulation, not silicon. The
reset-less ripple flops of the heartbeat and island dividers get a start value in simulation only.
