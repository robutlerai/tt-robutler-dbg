# Bring-up programs in simulation

The eight programs of `test/bringup/programs.py`, run in the simulation twin (`test/bringup/twin/`) at three corners.

Conditions: Gate-level netlists of the two digital blocks of the layout with the SDF of each corner (cell delays from static timing of the extracted layout; interconnect delays of at most 23 ps left out, which Icarus cannot read), Icarus Verilog 13, cocotb 2.1, clk 1.024 MHz, SPI at clk / 8. Analog blocks are behavioural stand-ins; the modulator replays the recorded post-layout transient simulation (sky130 tt, 27 C, 1.80 V).

| Program | tt 25 C 1.80 V | ss 100 C 1.60 V | ff -40 C 1.95 V |
|---|---|---|---|
| `p1_registers` | PASS (49 of 49 checks) | PASS (49 of 49 checks) | PASS (49 of 49 checks) |
| `p2_rings` | PASS (17 of 17 checks) | PASS (17 of 17 checks) | FAIL (1 of 17 checks) |
| `p3_signature` | PASS (7 of 7 checks) | PASS (7 of 7 checks) | PASS (7 of 7 checks) |
| `p4_scan` | PASS (3 of 3 checks) | PASS (3 of 3 checks) | PASS (3 of 3 checks) |
| `p5_chains_combs_antenna` | PASS (7 of 7 checks) | PASS (7 of 7 checks) | PASS (7 of 7 checks) |
| `p6_island` | PASS (5 of 5 checks) | PASS (5 of 5 checks) | PASS (5 of 5 checks) |
| `p7_load_probe` | PASS (37 of 37 checks) | PASS (37 of 37 checks) | PASS (37 of 37 checks) |
| `p8_modulator_1.05V` | PASS (2 of 2 checks) | PASS (2 of 2 checks) | PASS (2 of 2 checks) |
| `p8_modulator_0.75V` | PASS (2 of 2 checks) | PASS (2 of 2 checks) | PASS (2 of 2 checks) |

A check is one judged row (for example one register read back, one ring, one signature). The full rows and the trace of
every SPI operation with its answer are in `test/bringup/twin/results/<program>.<corner>.json`; the tt traces are also in
`test/bringup/traces/`, which the board runner compares against.

## Rings

f = COUNT x 16 x 2^div_k x f_clk / GATE with GATE = 1,024 clocks in the twin (65,535 on the board), so the twin's
resolution is about 1 %. The band is ss 100 C 1.60 V .. ff -40 C 1.95 V of static timing on the extracted layout.

| Ring | div_k | Static timing, tt (MHz) | Band ss .. ff (MHz) | Twin tt | Twin ss | Twin ff |
|---|---|---|---|---|---|---|
| 1 inv_1 | 8 | 443 | 252 .. 656 | 471 | 266 | 700 (above) |
| 2 inv_4 | 8 | 435 | 245 .. 635 | 475 | 266 | 692 (above) |
| 3 nand2_1 | 7 | 329 | 163 .. 515 | 346 | 172 | 543 (above) |
| 4 nor2_1 | 7 | 221 | 119 .. 341 | 229 | 123 | 352 (above) |
| 5 clkinv_4 | 8 | 380 | 212 .. 554 | 410 | 229 | 602 (above) |
| 6 wire_ref | 9 | 865 | 483 .. 1266 | 1008 | 557 | 1483 (above) |
| 7 wire_m1 | 8 | 571 | 324 .. 837 | 680 | 389 | 1024 (above) |
| 8 wire_m2 | 9 | 845 | 472 .. 1238 | 991 | 549 | 1458 (above) |
| 9 wire_m3 | 8 | 538 | 302 .. 781 | 631 | 352 | 922 (above) |
| 10 wire_m4 | 8 | 431 | 237 .. 631 | 545 | 299 | 803 (above) |
| 11 path_replica_1 | 7 | 229 | 114 .. 368 | 236 | 119 | 381 (above) |
| 12 path_replica_2 | 7 | 296 | 149 .. 492 | 309 | 156 | 516 (above) |
| 13 routing_stress | 9 | 732 | 399 .. 1083 | 901 | 483 | 1335 (above) |
| 14 routed_inv4_a | 9 | 863 | 483 .. 1261 | 999 | 557 | 1475 (above) |
| 15 routed_inv4_b | 9 | 860 | 481 .. 1258 | 999 | 557 | 1458 (above) |
| 16 island_inverter_ring | 7 | 216 | 124 .. 320 | 223 | 127 | 332 (above) |

The ring frequencies in the twin come from the SDF cell delays without the interconnect delays, so they run fast: at tt, 3 to 9 % above the static-timing value for the 31-stage rings, the path replicas and the island ring, and 16 to 26 % for the 15-stage rings (6 to 10 and 13 to 15), whose stages are fastest so the missing wire delay is a larger share (ring 10, met4, is the largest). At ff that puts every ring above the band, whose upper edge is the ff static-timing value with the interconnect delays: the FAIL at ff is the twin's missing wire delay, not a prediction for silicon. Every ring oscillates at every corner, and with no ring selected COUNT stays 0. On the board the programs judge silicon against the static-timing band.

## Modulator

Density of ones on `uo[3]` taken at the rising edges of `uo[4]` through the gate-level path, from clock 12, over the 47 bits
of the recorded post-layout transient simulation (sky130 tt, 27 C, 1.80 V): 0.6596 at `ua[3]` = 1.05 V (band 0.617 to
0.717) and 0.3404 at 0.75 V (band 0.283 to 0.383), the same at all three corners of the digital path. These are simulation
numbers of the analog loop, not silicon.

## SPI read frame

`frame_shape_regression` (tt and every corner): a read frame carries the address in bits 22..16. Reading SCRATCH after
writing 0x5A returns `0A005A`; a frame with the address in the data bits returns `00DB01` (address 0, the ID). The test fails
if a runner ever builds the second shape.
