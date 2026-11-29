#!/usr/bin/env python3
"""run_twin.py: run the bring-up programs in the simulation twin (Icarus Verilog + cocotb 2.1, no make).

  python run_twin.py --pdk-root PDK [--corner tt|ss|ff] [--testcase p1_registers] [--out DIR]

PDK is the folder that holds sky130A/ (the timed cell models sky130_fd_sc_hd.v are used without FUNCTIONAL, so their specify
blocks carry the SDF delays; Icarus -gspecify, and -ginterconnect for the SDF's wire delays). The gate-level netlists and the SDF of each corner are in gl/. Each program
writes OUT/<program>.<corner>.json: its rows (PASS / FAIL per check) and the trace of every operation with its answer.
Exit 0 only when every selected program passed.
"""
import argparse
import os
import sys
from pathlib import Path

from cocotb_tools.check_results import get_results
from cocotb_tools.runner import get_runner

HERE = Path(__file__).resolve().parent
ap = argparse.ArgumentParser()
ap.add_argument('--pdk-root', required=True)
ap.add_argument('--corner', default='tt', choices=('tt', 'ss', 'ff'))
ap.add_argument('--testcase', default='')
ap.add_argument('--out', default=str(HERE / 'results'))
ap.add_argument('--build-dir', default='')
a = ap.parse_args()
V = Path(a.pdk_root) / 'sky130A/libs.ref/sky130_fd_sc_hd/verilog'
G = HERE / 'gl'
sources = [V / 'primitives.v', V / 'sky130_fd_sc_hd.v', G / 'dbg_core.gl.v', G / 'dbg_island.gl.v', HERE / 'tb.v']
defs = {'GL': 1, 'SDF_CORE': '"%s"' % (G / ('dbg_core.%s.sdf' % a.corner)), 'SDF_ISL': '"%s"' % (G / ('dbg_island.%s.sdf' % a.corner))}
build = a.build_dir or str(HERE / 'sim_build' / a.corner)
r = get_runner('icarus')
r.build(sources=sources, hdl_toplevel='tb', build_dir=build, build_args=['-g2012', '-gspecify', '-ginterconnect'], defines=defs, always=True,
        timescale=('1ns', '1ps'))
os.environ['TWIN_OUT'] = a.out
os.environ['CORNER'] = a.corner
res = r.test(hdl_toplevel='tb', test_module='test_twin', build_dir=build, test_dir=str(HERE), testcase=a.testcase or None,
             extra_env={'TWIN_OUT': a.out, 'CORNER': a.corner})
n, f = get_results(res)
print('programs', n, 'failed', f)
sys.exit(0 if n and not f else 1)
