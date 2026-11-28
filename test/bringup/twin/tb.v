// tb.v: the tile's digital part as the tile wires it (dbg_core + dbg_island, the gate-level netlists of the layout with their
// SDF annotated under -DGL) and behavioural stand-ins for the analog side. Stand-ins: a via chain is a wire from the chain
// driver's switch to the sense input with a breakable link (chain_open[k]) and the weak keeper to ground; comb_short[k] shorts
// a comb to the island supply; rep_uo carries the modulator's three outputs (bit, sampling phase, raw comparator). They exist
// so the digital logic and the pins are exercised; they are not a model of the analog blocks.
`default_nettype none
`timescale 1ns/1ps
module tb;
  reg clk = 0, rst_n = 0; reg [7:0] ui_in = 8'h04;   // CS_N high
  wire [7:0] uo_out, uio_out, uio_oe;
  wire [14:0] probe_en; wire [7:0] dut_en; wire ant_gate_en, keeper_en, chain_drv_en, chain_d;
  wire [3:0] load_en; wire [2:0] rep_ui; wire isl_clk, isl_d, isl_ro_en, isl_q, isl_ro16;
  reg ena = 1'b1; reg [2:0] rep_uo = 3'd0; wire rep_clk, rep_rst_n, rep_ena;
  reg [3:0] chain_open = 4'd0; reg [1:0] comb_short = 2'd0; reg isl_powered = 1'b1;
  wire [3:0] chain_sense; wire [1:0] comb_sense = comb_short;
  genvar k;
  generate for (k = 0; k < 4; k = k + 1) begin : ch
    assign chain_sense[k] = (chain_drv_en & ~chain_open[k]) ? chain_d : keeper_en ? 1'b0 : 1'bz;
    pulldown (chain_sense[k]);   // an undriven chain end with the keeper off floats on silicon; the bench lets it leak low so reads are defined
  end endgenerate
  wire isl_q_i, isl_ro16_i;
  assign isl_q = isl_powered ? isl_q_i : 1'b0; assign isl_ro16 = isl_powered ? isl_ro16_i : 1'b0;
  dbg_core u_core (.clk(clk), .rst_n(rst_n), .ui_in(ui_in),
    .uo_sdo(uo_out[0]), .uo_ro(uo_out[1]), .uo_so(uo_out[2]), .uo_echo(uo_out[6]), .uo_hb(uo_out[7]),
    .uio_out(uio_out), .uio_oe(uio_oe), .probe_en(probe_en), .dut_en(dut_en), .ant_gate_en(ant_gate_en),
    .keeper_en(keeper_en), .chain_drv_en(chain_drv_en), .chain_d(chain_d), .chain_sense(chain_sense), .comb_sense(comb_sense),
    .load_en(load_en), .rep_ui(rep_ui), .isl_clk(isl_clk), .isl_d(isl_d), .isl_ro_en(isl_ro_en), .isl_q(isl_q), .isl_ro16(isl_ro16),
    .rep_clk(rep_clk), .rep_rst_n(rep_rst_n), .rep_ena(rep_ena), .ena(ena), .rep_uo(rep_uo), .uo_rep(uo_out[5:3]));
  dbg_island u_isl (.isl_clk(isl_clk), .isl_d(isl_d), .isl_ro_en(isl_ro_en), .isl_q(isl_q_i), .isl_ro16(isl_ro16_i));
`ifdef GL
  initial begin $sdf_annotate(`SDF_CORE, u_core); $sdf_annotate(`SDF_ISL, u_isl); end
`endif
`ifdef WAVES
  initial begin $dumpfile("tb.fst"); $dumpvars(0, tb); end
`endif
endmodule
`default_nettype wire
