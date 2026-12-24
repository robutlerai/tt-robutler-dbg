# Bring-up programs in simulation

The ten programs of `test/bringup/programs.py`, run in the simulation twin (`test/bringup/twin/`) at three corners.

Conditions: Gate-level netlists of the two digital blocks of the layout with the SDF of each corner (cell and wire delays from static timing of the extracted layout; each ring's arcs as the ring prediction takes them), Icarus Verilog 13, cocotb 2.1, clk 1.024 MHz, SPI at clk / 8. Analog blocks are behavioural stand-ins; the modulator replays the recorded post-layout transient simulation (sky130 tt, 27 C, 1.80 V).

| Program | tt 25 C 1.80 V | ss 100 C 1.60 V | ff -40 C 1.95 V |
|---|---|---|---|
| `p1_registers` | PASS (49 of 49 checks) | PASS (49 of 49 checks) | PASS (49 of 49 checks) |
| `p2_rings` | PASS (17 of 17 checks) | PASS (17 of 17 checks) | PASS (17 of 17 checks) |
| `p3_signature` | PASS (7 of 7 checks) | PASS (7 of 7 checks) | PASS (7 of 7 checks) |
| `p4_scan` | PASS (3 of 3 checks) | PASS (3 of 3 checks) | PASS (3 of 3 checks) |
| `p5_chains_combs_antenna` | PASS (5 of 5 checks, 2 recorded) | PASS (5 of 5 checks, 2 recorded) | PASS (5 of 5 checks, 2 recorded) |
| `p6_island` | PASS (5 of 5 checks) | PASS (5 of 5 checks) | PASS (5 of 5 checks) |
| `p7_load_probe` | PASS (37 of 37 checks) | PASS (37 of 37 checks) | PASS (37 of 37 checks) |
| `p8_modulator_1.05V` | PASS (2 of 2 checks) | PASS (2 of 2 checks) | PASS (2 of 2 checks) |
| `p8_modulator_0.75V` | PASS (2 of 2 checks) | PASS (2 of 2 checks) | PASS (2 of 2 checks) |
| `p9_floating_gate` | PASS (5 of 5 checks) | PASS (5 of 5 checks) | PASS (5 of 5 checks) |
| `p10_charplan` | PASS (94 of 94 checks, 31 recorded) | PASS (85 of 85 checks, 40 recorded) | PASS (94 of 94 checks, 31 recorded) |
| `p11_island_sweep` | PASS (37 of 37 checks, 89 recorded) | PASS (34 of 34 checks, 92 recorded) | PASS (39 of 39 checks, 87 recorded) |

A check is one judged row (for example one register read back, one ring, one signature). The full rows and the trace of
every SPI operation with its answer are in `test/bringup/twin/results/<program>.<corner>.json`; the tt traces are also in
`test/bringup/traces/`, which the board runner compares against.

## Rings

f = COUNT x 16 x 2^div_k x f_clk / GATE with GATE = 1,024 clocks in the twin (65,535 on the board), so the twin's
resolution is about 1 %. The band is ss 100 C 1.60 V .. ff -40 C 1.95 V of static timing on the extracted layout; the twin
judges each corner against that corner's own static-timing value within two count steps.

| Ring | div_k | Static timing, tt (MHz) | Band ss .. ff (MHz) | Twin tt | Twin ss | Twin ff |
|---|---|---|---|---|---|---|
| 1 inv_1 | 8 | 443 | 252 .. 656 | 442 | 254 | 659 |
| 2 inv_4 | 8 | 435 | 245 .. 635 | 438 | 246 | 639 |
| 3 nand2_1 | 7 | 329 | 163 .. 515 | 330 | 164 | 516 |
| 4 nor2_1 | 7 | 221 | 119 .. 341 | 221 | 119 | 342 |
| 5 clkinv_4 | 8 | 380 | 212 .. 554 | 385 | 213 | 557 |
| 6 wire_ref | 9 | 865 | 483 .. 1266 | 868 | 483 | 1278 |
| 7 wire_m1 | 8 | 571 | 324 .. 837 | 573 | 324 | 844 |
| 8 wire_m2 | 9 | 845 | 472 .. 1238 | 844 | 475 | 1245 |
| 9 wire_m3 | 8 | 538 | 302 .. 781 | 537 | 303 | 778 |
| 10 wire_m4 | 8 | 431 | 237 .. 631 | 430 | 238 | 631 |
| 11 path_replica_1 | 7 | 229 | 114 .. 368 | 231 | 115 | 369 |
| 12 path_replica_2 | 7 | 296 | 149 .. 492 | 295 | 147 | 492 |
| 13 routing_stress | 9 | 732 | 399 .. 1083 | 737 | 401 | 1098 |
| 14 routed_inv4_a | 9 | 863 | 483 .. 1261 | 868 | 483 | 1270 |
| 15 routed_inv4_b | 9 | 860 | 481 .. 1258 | 868 | 483 | 1262 |
| 16 island_inverter_ring | 7 | 216 | 124 .. 320 | 217 | 125 | 322 |

The twin uses the SDF of each corner with its wire delays and with each ring's arcs as the ring prediction takes them (two cut timing runs; the plain SDF lacks the ring enable gate's feedback arc, which the timing constraints disable to break the loop). Every ring then runs within 1.3 % of its static-timing value at tt, and at ss and ff on that corner's band edge within two counts of the 1,024-clock window, so the twin judges each ring against its own corner's static-timing value within two count steps; on the board, with no corner, the band is the verdict. Every ring oscillates at every corner, and with no ring selected COUNT stays 0.

## Modulator

Density of ones on `uo[3]` taken at the rising edges of `uo[4]` through the gate-level path, from clock 12, over the 47 bits
of the recorded post-layout transient simulation (sky130 tt, 27 C, 1.80 V): 0.6596 at `ua[3]` = 1.05 V (band 0.617 to
0.717) and 0.3404 at 0.75 V (band 0.283 to 0.383), the same at all three corners of the digital path. These are simulation
numbers of the analog loop, not silicon.

## SPI read frame

`frame_shape_regression` (tt and every corner): a read frame carries the address in bits 22..16. Reading SCRATCH after
writing 0x5A returns `0A005A`; a frame with the address in the data bits returns `00DB01` (address 0, the ID). The test fails
if a runner ever builds the second shape.
