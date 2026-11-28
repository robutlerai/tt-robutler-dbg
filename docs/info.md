## How it works

This tile holds test structures for the REDA chip design flow. Each structure is built by one step of the flow, so a measured
fault points at the step that made it. Everything is read through a small SPI register file clocked by `clk`.

- Ring oscillators: five rings of one cell type each (inv_1, inv_4, nand2_1, nor2_1, clkinv_4, 31 stages), four rings with
  60 um of wire per stage on met1, met2, met3 and met4 plus an unloaded reference, two rings that copy the two slowest
  register paths of a REDA-built digital design, a ring whose wires are forced through stacked vias on every metal, and a
  65-stage ring on the separate island supply. One ring at a time drives a divider (16 x 2^k) to `uo[1]` and to a counter
  that counts its edges over a window of `clk` cycles.
- A 16-bit LFSR and signature register (MISR) for an at-speed check of the synthesised logic.
- A scan chain through all of the control logic (`ui[3]`, `ui[4]`, `uo[2]`, with `ui[5]` high), on a REDA-built clock tree.
- Via chains of 200 cuts each (licon on poly with mcon, via, via2, via3) with digital continuity flags on `uio[0..3]` and
  four-wire (Kelvin) access through `ua[0]` and `ua[1]`.
- An antenna pair: two identical nfets, one with its gate on a long met3 line close to the antenna limit, one on a short line.
- Two minimum-space met1/met2 combs with a short flag and Kelvin leakage access.
- A supply island on `ua[2]` with a 64-flop chain and an inverter chain at full placement density.
- Supply taps at the tile centre and edge, and a 4-step load bank, for IR drop through the probe pin `ua[5]`.
- A first-order delta-sigma modulator built from copies of the blocks of the modulator in tt_um_robutler_dsm on this
  shuttle (clock generator, bias, references, decoder, comparator, input selector) and an integrator replica.
  The integrator replica uses the same circuit, capacitor ratios, layout generator, device cells, router and extraction as
  the modulator in tt_um_robutler_dsm on this shuttle, so it shares their systematic errors; it is a separate layout with
  half-size capacitors.
  Its bitstream is on `uo[3]`, its sampling phase on `uo[4]` and the comparator's latch output on `uo[5]`.
- `uo[7]` toggles at `clk` / 256 with no other dependency, and `uo[6]` echoes `ui[7]` through one buffer.

SPI: mode 0, 24-bit frames (write bit, 7 address bits, 16 data bits), SCK at most `clk` / 8, reply in the next frame.
The first read after reset returns the ID 0xDB01.

Expected values for the test structures: expected.json, sha256 `527fc5deae4dab6550b1041ae0687444a1804d48538d8bb63ee182c7c1d9a7c6`.

## How to test

Drive `clk` at 1.024 MHz and hold `rst_n` low for 3 cycles. Check `uo[7]` (`clk` / 256) and that `uo[6]` follows `ui[7]`.
Read the ID over SPI, write and read back the scratch register (0x0A). For a ring: write its index and divider to CTRL
(0x01), write a window to GATE (0x02), set the start bit, wait for done in STATUS (0x09) and read COUNT (0x03);
f = COUNT x 16 x 2^k x f_clk / GATE. For a signature: write MISR_SEED (0x04) and MISR_LEN (0x05), set the run bit in CTRL,
read MISR_SIG (0x06). For a Kelvin measurement: select the structure in MODE (0x08), force current on `ua[0]`, sense on
`ua[1]` and on `ua[5]` with PROBE (0x07) set to the low node. For the island: source 1.8 V on `ua[2]` with a 4 mA limit
before setting `ui[6]` and the island enable bit. For the modulator: set power up in CTRL2 (0x0B), apply 0.75 V to 1.05 V on
`ua[3]` and record `uo[3]` on the edges of `uo[4]`.

## External hardware

A source-measure unit with two channels (Kelvin force and sense, and the island supply), and the demo board's
microcontroller for SPI and the counters.

## Results

Designed with REDA on Robutler (https://robutler.ai). Layout, routing, extraction and sign-off below are REDA's, on sky130A,
except the Tiny Tapeout precheck, which is Tiny Tapeout's own.

| Check | Result |
|---|---|
| Tiny Tapeout precheck (tt-support-tools 21568ef7, and the GitHub action) | pass: 17 checks, 0 failures, 0 errors; Magic full DRC count 0 |
| DRC | 0 findings, with certificate replay accepted (445 of 456 rules judged) |
| LVS | match, certificate accepted: 18,796 layout devices, 9,617 nets, including the island supply |
| Antenna | 0 violations; the antenna-pair witness sits at about 92 % of the limit by design |
| Static timing of the two digital blocks (core and supply island), with signal integrity | met at ss, tt and ff; worst hold +16.3 ps (core) and +12.1 ps (island), both at ff |
| Gate-level simulation of the digital blocks with extracted delays (SDF) | cocotb 8 of 8 tests pass at tt, ss and ff |
| RTL simulation | cocotb 9 of 9 tests pass |
| Delta-sigma modulator, post-layout (tt, capacitance extraction) | bit density 0.660 at 1.05 V and 0.340 at 0.75 V input, equal to the schematic; clean start on the supply ramp |

The analog top is checked by LVS and the post-layout modulator simulation, not by gate-level simulation. Extraction is
capacitance only, so timing and modulator results do not include wire resistance. The ss side of the probe-voltage bands is
not judged, and the supply taps (PROBE 10 to 13) have no expected value. The expected values for the other structures are in
expected.json (sha256 above).

## Figures

![block diagram](images/block-diagram.svg)

*Block diagram of the tile, drawn from this datasheet.*

![modulator loop](images/modulator-loop.svg)

*The first-order delta-sigma modulator as wired on the tile: comparator input INP on O1N and INN on O1P.*

![sch integrator](images/sch-integrator.svg)

*Switched-capacitor integrator, positive half, drawn from the integrator's SPICE netlist (device sizes and capacitor units as in the netlist).*

![sch kelvin](images/sch-kelvin.svg)

*One Kelvin-switched structure (a 200-cut via chain), drawn from the Kelvin switch netlist. The antenna pair and the combs use the same switch cell.*

![sch probe mux](images/sch-probe-mux.svg)

*One channel of the 15-channel probe multiplexer, from its netlist.*

![sch load bank](images/sch-load-bank.svg)

*Load bank for the IR-drop probes, from its netlist.*

![island](images/island.svg)

*Supply island: a digital block on its own supply, ua[2].*

![modulator bitstreams](images/modulator-bitstreams.svg)

*Modulator bitstreams from SPICE (ngspice 45), sky130 tt models, 27 C, 1.8 V, 1.024 MHz clock. Post-layout runs use the extracted netlist (capacitance only, no wire resistance); schematic runs are shown for comparison. Bit density from clock 12: 0.660 at 1.05 V and 0.340 at 0.75 V in both; 0.655 with the supply ramp at start-up.*

![modulator density](images/modulator-density.svg)

*Bit density against the ua[3] input, same runs and conditions, with the first-order line for a full scale of plus or minus VDD/4 around VCM = 0.9 V.*

![layout](images/layout.png)

*Layout of the 2x2 tile (334.88 x 225.76 um), all layers, rendered with KLayout from gds/tt_um_robutler_dbg.gds.*
