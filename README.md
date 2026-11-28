![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg)

# REDA test structures (tt_um_robutler_dbg)

A 2x2 analog Tiny Tapeout tile for SKY 26e with test structures for the REDA chip design flow: ring oscillators per cell
type, wire layer and via stack, a 16-bit LFSR and MISR, a scan chain, via chains, an antenna pair, leakage combs, a separate
supply island, supply taps with a load bank, and a first-order delta-sigma modulator. Everything is read over SPI.

Designed with REDA on Robutler (https://robutler.ai).

- Datasheet and results: [docs/info.md](docs/info.md)
- Layout: `gds/`, abstract: `lef/`, netlist: `src/`

## What is Tiny Tapeout?

Tiny Tapeout is an educational project that aims to make it easier and cheaper than ever to get your digital designs
manufactured on a real chip. To learn more, visit https://tinytapeout.com. Analog specifications:
https://tinytapeout.com/specs/analog/.
