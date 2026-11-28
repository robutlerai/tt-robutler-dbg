// gate-level netlist of dbg_island: bus ports, supply pins under USE_POWER_PINS
module dbg_island (
`ifdef USE_POWER_PINS
    VPWR, VGND,
`endif
    isl_clk, isl_d, isl_ro_en, isl_q, isl_ro16);
`ifdef USE_POWER_PINS
  inout VPWR;
  inout VGND;
`endif
  input isl_clk;
  input isl_d;
  input isl_ro_en;
  output isl_q;
  output isl_ro16;
 wire e_d_3_ ;
 wire e_d_2_ ;
 wire e_d_1_ ;
 wire e_d_0_ ;
 wire e_db_3_ ;
 wire e_db_2_ ;
 wire e_db_1_ ;
 wire e_db_0_ ;
 wire e_dv_0__c ;
 wire e_dv_1__c ;
 wire e_dv_2__c ;
 wire e_dv_3__c ;
 wire e_n_64_ ;
 wire e_n_63_ ;
 wire e_n_62_ ;
 wire e_n_61_ ;
 wire e_n_60_ ;
 wire e_n_59_ ;
 wire e_n_58_ ;
 wire e_n_57_ ;
 wire e_n_56_ ;
 wire e_n_55_ ;
 wire e_n_54_ ;
 wire e_n_53_ ;
 wire e_n_52_ ;
 wire e_n_51_ ;
 wire e_n_50_ ;
 wire e_n_49_ ;
 wire e_n_48_ ;
 wire e_n_47_ ;
 wire e_n_46_ ;
 wire e_n_45_ ;
 wire e_n_44_ ;
 wire e_n_43_ ;
 wire e_n_42_ ;
 wire e_n_41_ ;
 wire e_n_40_ ;
 wire e_n_39_ ;
 wire e_n_38_ ;
 wire e_n_37_ ;
 wire e_n_36_ ;
 wire e_n_35_ ;
 wire e_n_34_ ;
 wire e_n_33_ ;
 wire e_n_32_ ;
 wire e_n_31_ ;
 wire e_n_30_ ;
 wire e_n_29_ ;
 wire e_n_28_ ;
 wire e_n_27_ ;
 wire e_n_26_ ;
 wire e_n_25_ ;
 wire e_n_24_ ;
 wire e_n_23_ ;
 wire e_n_22_ ;
 wire e_n_21_ ;
 wire e_n_20_ ;
 wire e_n_19_ ;
 wire e_n_18_ ;
 wire e_n_17_ ;
 wire e_n_16_ ;
 wire e_n_15_ ;
 wire e_n_14_ ;
 wire e_n_13_ ;
 wire e_n_12_ ;
 wire e_n_11_ ;
 wire e_n_10_ ;
 wire e_n_9_ ;
 wire e_n_8_ ;
 wire e_n_7_ ;
 wire e_n_6_ ;
 wire e_n_5_ ;
 wire e_n_4_ ;
 wire e_n_3_ ;
 wire e_n_2_ ;
 wire e_n_1_ ;
 wire e_n_0_ ;
 wire e_q_64_ ;
 wire e_q_63_ ;
 wire e_q_62_ ;
 wire e_q_61_ ;
 wire e_q_60_ ;
 wire e_q_59_ ;
 wire e_q_58_ ;
 wire e_q_57_ ;
 wire e_q_56_ ;
 wire e_q_55_ ;
 wire e_q_54_ ;
 wire e_q_53_ ;
 wire e_q_52_ ;
 wire e_q_51_ ;
 wire e_q_50_ ;
 wire e_q_49_ ;
 wire e_q_48_ ;
 wire e_q_47_ ;
 wire e_q_46_ ;
 wire e_q_45_ ;
 wire e_q_44_ ;
 wire e_q_43_ ;
 wire e_q_42_ ;
 wire e_q_41_ ;
 wire e_q_40_ ;
 wire e_q_39_ ;
 wire e_q_38_ ;
 wire e_q_37_ ;
 wire e_q_36_ ;
 wire e_q_35_ ;
 wire e_q_34_ ;
 wire e_q_33_ ;
 wire e_q_32_ ;
 wire e_q_31_ ;
 wire e_q_30_ ;
 wire e_q_29_ ;
 wire e_q_28_ ;
 wire e_q_27_ ;
 wire e_q_26_ ;
 wire e_q_25_ ;
 wire e_q_24_ ;
 wire e_q_23_ ;
 wire e_q_22_ ;
 wire e_q_21_ ;
 wire e_q_20_ ;
 wire e_q_19_ ;
 wire e_q_18_ ;
 wire e_q_17_ ;
 wire e_q_16_ ;
 wire e_q_15_ ;
 wire e_q_14_ ;
 wire e_q_13_ ;
 wire e_q_12_ ;
 wire e_q_11_ ;
 wire e_q_10_ ;
 wire e_q_9_ ;
 wire e_q_8_ ;
 wire e_q_7_ ;
 wire e_q_6_ ;
 wire e_q_5_ ;
 wire e_q_4_ ;
 wire e_q_3_ ;
 wire e_q_2_ ;
 wire e_q_1_ ;
 wire e_q_0_ ;
 wire cts_clk_net_0;
 wire cts_clk_net_1;
 wire cts_clk_net_2;
 wire cts_clk_net_3;
 wire cts_clk_net_4;
 wire cts_clk_net_5;
 wire opt_rhold_0_fc_10__u_D_net_0;
 wire opt_rhold_0_fc_10__u_D_net_1;
 wire opt_rhold_0_fc_11__u_D_net_0;
 wire opt_rhold_0_fc_11__u_D_net_1;
 wire opt_rhold_0_fc_12__u_D_net_0;
 wire opt_rhold_0_fc_12__u_D_net_1;
 wire opt_rhold_0_fc_13__u_D_net_0;
 wire opt_rhold_0_fc_13__u_D_net_1;
 wire opt_rhold_0_fc_14__u_D_net_0;
 wire opt_rhold_0_fc_14__u_D_net_1;
 wire opt_rhold_0_fc_15__u_D_net_0;
 wire opt_rhold_0_fc_15__u_D_net_1;
 wire opt_rhold_0_fc_16__u_D_net_0;
 wire opt_rhold_0_fc_16__u_D_net_1;
 wire opt_rhold_0_fc_17__u_D_net_0;
 wire opt_rhold_0_fc_17__u_D_net_1;
 wire opt_rhold_0_fc_18__u_D_net_0;
 wire opt_rhold_0_fc_18__u_D_net_1;
 wire opt_rhold_0_fc_19__u_D_net_0;
 wire opt_rhold_0_fc_19__u_D_net_1;
 wire opt_rhold_0_fc_1__u_D_net_0;
 wire opt_rhold_0_fc_1__u_D_net_1;
 wire opt_rhold_0_fc_20__u_D_net_0;
 wire opt_rhold_0_fc_20__u_D_net_1;
 wire opt_rhold_0_fc_21__u_D_net_0;
 wire opt_rhold_0_fc_21__u_D_net_1;
 wire opt_rhold_0_fc_22__u_D_net_0;
 wire opt_rhold_0_fc_22__u_D_net_1;
 wire opt_rhold_0_fc_23__u_D_net_0;
 wire opt_rhold_0_fc_23__u_D_net_1;
 wire opt_rhold_0_fc_24__u_D_net_0;
 wire opt_rhold_0_fc_24__u_D_net_1;
 wire opt_rhold_0_fc_25__u_D_net_0;
 wire opt_rhold_0_fc_25__u_D_net_1;
 wire opt_rhold_0_fc_26__u_D_net_0;
 wire opt_rhold_0_fc_26__u_D_net_1;
 wire opt_rhold_0_fc_27__u_D_net_0;
 wire opt_rhold_0_fc_27__u_D_net_1;
 wire opt_rhold_0_fc_28__u_D_net_0;
 wire opt_rhold_0_fc_28__u_D_net_1;
 wire opt_rhold_0_fc_29__u_D_net_0;
 wire opt_rhold_0_fc_29__u_D_net_1;
 wire opt_rhold_0_fc_2__u_D_net_0;
 wire opt_rhold_0_fc_2__u_D_net_1;
 wire opt_rhold_0_fc_30__u_D_net_0;
 wire opt_rhold_0_fc_30__u_D_net_1;
 wire opt_rhold_0_fc_31__u_D_net_0;
 wire opt_rhold_0_fc_31__u_D_net_1;
 wire opt_rhold_0_fc_32__u_D_net_0;
 wire opt_rhold_0_fc_33__u_D_net_0;
 wire opt_rhold_0_fc_34__u_D_net_0;
 wire opt_rhold_0_fc_34__u_D_net_1;
 wire opt_rhold_0_fc_35__u_D_net_0;
 wire opt_rhold_0_fc_35__u_D_net_1;
 wire opt_rhold_0_fc_36__u_D_net_0;
 wire opt_rhold_0_fc_36__u_D_net_1;
 wire opt_rhold_0_fc_37__u_D_net_0;
 wire opt_rhold_0_fc_37__u_D_net_1;
 wire opt_rhold_0_fc_38__u_D_net_0;
 wire opt_rhold_0_fc_38__u_D_net_1;
 wire opt_rhold_0_fc_39__u_D_net_0;
 wire opt_rhold_0_fc_39__u_D_net_1;
 wire opt_rhold_0_fc_3__u_D_net_0;
 wire opt_rhold_0_fc_3__u_D_net_1;
 wire opt_rhold_0_fc_40__u_D_net_0;
 wire opt_rhold_0_fc_40__u_D_net_1;
 wire opt_rhold_0_fc_41__u_D_net_0;
 wire opt_rhold_0_fc_41__u_D_net_1;
 wire opt_rhold_0_fc_42__u_D_net_0;
 wire opt_rhold_0_fc_43__u_D_net_0;
 wire opt_rhold_0_fc_44__u_D_net_0;
 wire opt_rhold_0_fc_44__u_D_net_1;
 wire opt_rhold_0_fc_45__u_D_net_0;
 wire opt_rhold_0_fc_45__u_D_net_1;
 wire opt_rhold_0_fc_46__u_D_net_0;
 wire opt_rhold_0_fc_46__u_D_net_1;
 wire opt_rhold_0_fc_47__u_D_net_0;
 wire opt_rhold_0_fc_47__u_D_net_1;
 wire opt_rhold_0_fc_48__u_D_net_0;
 wire opt_rhold_0_fc_49__u_D_net_0;
 wire opt_rhold_0_fc_49__u_D_net_1;
 wire opt_rhold_0_fc_4__u_D_net_0;
 wire opt_rhold_0_fc_4__u_D_net_1;
 wire opt_rhold_0_fc_50__u_D_net_0;
 wire opt_rhold_0_fc_50__u_D_net_1;
 wire opt_rhold_0_fc_51__u_D_net_0;
 wire opt_rhold_0_fc_51__u_D_net_1;
 wire opt_rhold_0_fc_52__u_D_net_0;
 wire opt_rhold_0_fc_52__u_D_net_1;
 wire opt_rhold_0_fc_53__u_D_net_0;
 wire opt_rhold_0_fc_53__u_D_net_1;
 wire opt_rhold_0_fc_54__u_D_net_0;
 wire opt_rhold_0_fc_55__u_D_net_0;
 wire opt_rhold_0_fc_56__u_D_net_0;
 wire opt_rhold_0_fc_56__u_D_net_1;
 wire opt_rhold_0_fc_57__u_D_net_0;
 wire opt_rhold_0_fc_57__u_D_net_1;
 wire opt_rhold_0_fc_58__u_D_net_0;
 wire opt_rhold_0_fc_58__u_D_net_1;
 wire opt_rhold_0_fc_59__u_D_net_0;
 wire opt_rhold_0_fc_59__u_D_net_1;
 wire opt_rhold_0_fc_5__u_D_net_0;
 wire opt_rhold_0_fc_5__u_D_net_1;
 wire opt_rhold_0_fc_60__u_D_net_0;
 wire opt_rhold_0_fc_60__u_D_net_1;
 wire opt_rhold_0_fc_61__u_D_net_0;
 wire opt_rhold_0_fc_61__u_D_net_1;
 wire opt_rhold_0_fc_62__u_D_net_0;
 wire opt_rhold_0_fc_62__u_D_net_1;
 wire opt_rhold_0_fc_63__u_D_net_0;
 wire opt_rhold_0_fc_63__u_D_net_1;
 wire opt_rhold_0_fc_6__u_D_net_0;
 wire opt_rhold_0_fc_6__u_D_net_1;
 wire opt_rhold_0_fc_7__u_D_net_0;
 wire opt_rhold_0_fc_7__u_D_net_1;
 wire opt_rhold_0_fc_8__u_D_net_0;
 wire opt_rhold_0_fc_8__u_D_net_1;
 wire opt_rhold_0_fc_9__u_D_net_0;
 wire opt_rhold_0_fc_9__u_D_net_1;
 sky130_fd_sc_hd__buf_1 _0_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_db_0_ ),
    .A(e_dv_1__c ));
 sky130_fd_sc_hd__buf_1 _1_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_db_1_ ),
    .A(e_dv_2__c ));
 sky130_fd_sc_hd__buf_1 _2_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(e_db_2_ ),
    .A(e_dv_3__c ));
 sky130_fd_sc_hd__buf_1 _3_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_dv_0__c ),
    .X(e_n_0_ ));
 sky130_fd_sc_hd__buf_1 _4_ (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(isl_d),
    .X(e_q_0_ ));
 sky130_fd_sc_hd__dfxtp_1 e_dv_0__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_d_0_ ),
    .CLK(e_dv_0__c ),
    .D(e_dv_1__c ));
 sky130_fd_sc_hd__inv_1 e_dv_0__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_d_0_ ),
    .Y(e_dv_1__c ));
 sky130_fd_sc_hd__dfxtp_1 e_dv_1__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_d_1_ ),
    .CLK(e_dv_1__c ),
    .D(e_dv_2__c ));
 sky130_fd_sc_hd__inv_1 e_dv_1__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_d_1_ ),
    .Y(e_dv_2__c ));
 sky130_fd_sc_hd__dfxtp_1 e_dv_2__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_d_2_ ),
    .CLK(e_dv_2__c ),
    .D(e_dv_3__c ));
 sky130_fd_sc_hd__inv_1 e_dv_2__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_d_2_ ),
    .Y(e_dv_3__c ));
 sky130_fd_sc_hd__dfxtp_1 e_dv_3__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_d_3_ ),
    .D(e_db_3_ ),
    .CLK(e_dv_3__c ));
 sky130_fd_sc_hd__inv_1 e_dv_3__ui  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_d_3_ ),
    .Y(e_db_3_ ));
 sky130_fd_sc_hd__dfxtp_1 e_fc_0__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .D(isl_d),
    .Q(e_q_1_ ),
    .CLK(cts_clk_net_0));
 sky130_fd_sc_hd__dfxtp_1 e_fc_10__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_11_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_10__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_11__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_12_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_11__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_12__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_13_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_12__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_13__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_14_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_13__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_14__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_15_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_14__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_15__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_16_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_15__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_16__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_17_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_16__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_17__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_18_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_17__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_18__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_19_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_18__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_19__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_20_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_19__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_1__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_2_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_1__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_20__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_21_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_20__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_21__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_22_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_21__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_22__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_23_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_22__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_23__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_24_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_23__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_24__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_25_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_24__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_25__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_26_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_25__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_26__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_27_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_26__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_27__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_28_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_27__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_28__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_29_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_28__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_29__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_30_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_29__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_2__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_3_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_2__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_30__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_31_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_30__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_31__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_32_ ),
    .CLK(cts_clk_net_4),
    .D(opt_rhold_0_fc_31__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_32__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_33_ ),
    .CLK(cts_clk_net_4),
    .D(opt_rhold_0_fc_32__u_D_net_0));
 sky130_fd_sc_hd__dfxtp_1 e_fc_33__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_34_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_33__u_D_net_0));
 sky130_fd_sc_hd__dfxtp_1 e_fc_34__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_35_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_34__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_35__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_36_ ),
    .CLK(cts_clk_net_3),
    .D(opt_rhold_0_fc_35__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_36__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_37_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_36__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_37__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_38_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_37__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_38__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_39_ ),
    .CLK(cts_clk_net_3),
    .D(opt_rhold_0_fc_38__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_39__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_40_ ),
    .CLK(cts_clk_net_3),
    .D(opt_rhold_0_fc_39__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_3__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_4_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_3__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_40__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_41_ ),
    .CLK(cts_clk_net_4),
    .D(opt_rhold_0_fc_40__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_41__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_42_ ),
    .CLK(cts_clk_net_4),
    .D(opt_rhold_0_fc_41__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_42__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_43_ ),
    .CLK(cts_clk_net_4),
    .D(opt_rhold_0_fc_42__u_D_net_0));
 sky130_fd_sc_hd__dfxtp_1 e_fc_43__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_44_ ),
    .CLK(cts_clk_net_3),
    .D(opt_rhold_0_fc_43__u_D_net_0));
 sky130_fd_sc_hd__dfxtp_1 e_fc_44__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_45_ ),
    .CLK(cts_clk_net_3),
    .D(opt_rhold_0_fc_44__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_45__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_46_ ),
    .CLK(cts_clk_net_4),
    .D(opt_rhold_0_fc_45__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_46__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_47_ ),
    .CLK(cts_clk_net_4),
    .D(opt_rhold_0_fc_46__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_47__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_48_ ),
    .CLK(cts_clk_net_4),
    .D(opt_rhold_0_fc_47__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_48__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_49_ ),
    .CLK(cts_clk_net_3),
    .D(opt_rhold_0_fc_48__u_D_net_0));
 sky130_fd_sc_hd__dfxtp_1 e_fc_49__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_50_ ),
    .CLK(cts_clk_net_3),
    .D(opt_rhold_0_fc_49__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_4__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_5_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_4__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_50__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_51_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_50__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_51__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_52_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_51__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_52__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_53_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_52__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_53__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_54_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_53__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_54__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_55_ ),
    .CLK(cts_clk_net_4),
    .D(opt_rhold_0_fc_54__u_D_net_0));
 sky130_fd_sc_hd__dfxtp_1 e_fc_55__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_56_ ),
    .CLK(cts_clk_net_3),
    .D(opt_rhold_0_fc_55__u_D_net_0));
 sky130_fd_sc_hd__dfxtp_1 e_fc_56__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_57_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_56__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_57__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_58_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_57__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_58__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_59_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_58__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_59__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_60_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_59__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_5__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_6_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_5__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_60__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_61_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_60__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_61__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_62_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_61__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_62__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_63_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_62__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_63__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_64_ ),
    .CLK(cts_clk_net_1),
    .D(opt_rhold_0_fc_63__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_6__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_7_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_6__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_7__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_8_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_7__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_8__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_9_ ),
    .CLK(cts_clk_net_2),
    .D(opt_rhold_0_fc_8__u_D_net_1));
 sky130_fd_sc_hd__dfxtp_1 e_fc_9__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Q(e_q_10_ ),
    .CLK(cts_clk_net_0),
    .D(opt_rhold_0_fc_9__u_D_net_1));
 sky130_fd_sc_hd__inv_1 e_ic_10__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_10_ ),
    .A(e_n_9_ ));
 sky130_fd_sc_hd__inv_1 e_ic_11__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_11_ ),
    .A(e_n_10_ ));
 sky130_fd_sc_hd__inv_1 e_ic_12__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_12_ ),
    .A(e_n_11_ ));
 sky130_fd_sc_hd__inv_1 e_ic_13__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_13_ ),
    .A(e_n_12_ ));
 sky130_fd_sc_hd__inv_1 e_ic_14__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_14_ ),
    .A(e_n_13_ ));
 sky130_fd_sc_hd__inv_1 e_ic_15__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_15_ ),
    .A(e_n_14_ ));
 sky130_fd_sc_hd__inv_1 e_ic_16__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_16_ ),
    .A(e_n_15_ ));
 sky130_fd_sc_hd__inv_1 e_ic_17__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_17_ ),
    .A(e_n_16_ ));
 sky130_fd_sc_hd__inv_1 e_ic_18__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_18_ ),
    .A(e_n_17_ ));
 sky130_fd_sc_hd__inv_1 e_ic_19__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_19_ ),
    .A(e_n_18_ ));
 sky130_fd_sc_hd__inv_1 e_ic_1__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_dv_0__c ),
    .Y(e_n_1_ ));
 sky130_fd_sc_hd__inv_1 e_ic_20__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_20_ ),
    .A(e_n_19_ ));
 sky130_fd_sc_hd__inv_1 e_ic_21__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_21_ ),
    .A(e_n_20_ ));
 sky130_fd_sc_hd__inv_1 e_ic_22__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_22_ ),
    .A(e_n_21_ ));
 sky130_fd_sc_hd__inv_1 e_ic_23__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_23_ ),
    .A(e_n_22_ ));
 sky130_fd_sc_hd__inv_1 e_ic_24__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_24_ ),
    .A(e_n_23_ ));
 sky130_fd_sc_hd__inv_1 e_ic_25__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_25_ ),
    .A(e_n_24_ ));
 sky130_fd_sc_hd__inv_1 e_ic_26__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_26_ ),
    .A(e_n_25_ ));
 sky130_fd_sc_hd__inv_1 e_ic_27__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_27_ ),
    .A(e_n_26_ ));
 sky130_fd_sc_hd__inv_1 e_ic_28__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_28_ ),
    .A(e_n_27_ ));
 sky130_fd_sc_hd__inv_1 e_ic_29__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_29_ ),
    .A(e_n_28_ ));
 sky130_fd_sc_hd__inv_1 e_ic_2__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_2_ ),
    .A(e_n_1_ ));
 sky130_fd_sc_hd__inv_1 e_ic_30__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_30_ ),
    .A(e_n_29_ ));
 sky130_fd_sc_hd__inv_1 e_ic_31__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_31_ ),
    .A(e_n_30_ ));
 sky130_fd_sc_hd__inv_1 e_ic_32__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_32_ ),
    .A(e_n_31_ ));
 sky130_fd_sc_hd__inv_1 e_ic_33__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_33_ ),
    .A(e_n_32_ ));
 sky130_fd_sc_hd__inv_1 e_ic_34__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_34_ ),
    .A(e_n_33_ ));
 sky130_fd_sc_hd__inv_1 e_ic_35__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_35_ ),
    .A(e_n_34_ ));
 sky130_fd_sc_hd__inv_1 e_ic_36__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_36_ ),
    .A(e_n_35_ ));
 sky130_fd_sc_hd__inv_1 e_ic_37__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_37_ ),
    .A(e_n_36_ ));
 sky130_fd_sc_hd__inv_1 e_ic_38__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_38_ ),
    .A(e_n_37_ ));
 sky130_fd_sc_hd__inv_1 e_ic_39__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_39_ ),
    .A(e_n_38_ ));
 sky130_fd_sc_hd__inv_1 e_ic_3__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_3_ ),
    .A(e_n_2_ ));
 sky130_fd_sc_hd__inv_1 e_ic_40__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_40_ ),
    .A(e_n_39_ ));
 sky130_fd_sc_hd__inv_1 e_ic_41__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_41_ ),
    .A(e_n_40_ ));
 sky130_fd_sc_hd__inv_1 e_ic_42__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_42_ ),
    .A(e_n_41_ ));
 sky130_fd_sc_hd__inv_1 e_ic_43__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_43_ ),
    .A(e_n_42_ ));
 sky130_fd_sc_hd__inv_1 e_ic_44__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_44_ ),
    .A(e_n_43_ ));
 sky130_fd_sc_hd__inv_1 e_ic_45__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_45_ ),
    .A(e_n_44_ ));
 sky130_fd_sc_hd__inv_1 e_ic_46__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_46_ ),
    .A(e_n_45_ ));
 sky130_fd_sc_hd__inv_1 e_ic_47__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_47_ ),
    .A(e_n_46_ ));
 sky130_fd_sc_hd__inv_1 e_ic_48__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_48_ ),
    .A(e_n_47_ ));
 sky130_fd_sc_hd__inv_1 e_ic_49__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_49_ ),
    .A(e_n_48_ ));
 sky130_fd_sc_hd__inv_1 e_ic_4__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_4_ ),
    .A(e_n_3_ ));
 sky130_fd_sc_hd__inv_1 e_ic_50__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_50_ ),
    .A(e_n_49_ ));
 sky130_fd_sc_hd__inv_1 e_ic_51__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_51_ ),
    .A(e_n_50_ ));
 sky130_fd_sc_hd__inv_1 e_ic_52__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_52_ ),
    .A(e_n_51_ ));
 sky130_fd_sc_hd__inv_1 e_ic_53__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_53_ ),
    .A(e_n_52_ ));
 sky130_fd_sc_hd__inv_1 e_ic_54__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_54_ ),
    .A(e_n_53_ ));
 sky130_fd_sc_hd__inv_1 e_ic_55__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_55_ ),
    .A(e_n_54_ ));
 sky130_fd_sc_hd__inv_1 e_ic_56__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_56_ ),
    .A(e_n_55_ ));
 sky130_fd_sc_hd__inv_1 e_ic_57__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_57_ ),
    .A(e_n_56_ ));
 sky130_fd_sc_hd__inv_1 e_ic_58__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_58_ ),
    .A(e_n_57_ ));
 sky130_fd_sc_hd__inv_1 e_ic_59__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_59_ ),
    .A(e_n_58_ ));
 sky130_fd_sc_hd__inv_1 e_ic_5__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_5_ ),
    .A(e_n_4_ ));
 sky130_fd_sc_hd__inv_1 e_ic_60__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_60_ ),
    .A(e_n_59_ ));
 sky130_fd_sc_hd__inv_1 e_ic_61__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_61_ ),
    .A(e_n_60_ ));
 sky130_fd_sc_hd__inv_1 e_ic_62__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_62_ ),
    .A(e_n_61_ ));
 sky130_fd_sc_hd__inv_1 e_ic_63__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_63_ ),
    .A(e_n_62_ ));
 sky130_fd_sc_hd__inv_1 e_ic_64__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_64_ ),
    .A(e_n_63_ ));
 sky130_fd_sc_hd__inv_1 e_ic_6__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_6_ ),
    .A(e_n_5_ ));
 sky130_fd_sc_hd__inv_1 e_ic_7__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_7_ ),
    .A(e_n_6_ ));
 sky130_fd_sc_hd__inv_1 e_ic_8__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_8_ ),
    .A(e_n_7_ ));
 sky130_fd_sc_hd__inv_1 e_ic_9__u  (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .Y(e_n_9_ ),
    .A(e_n_8_ ));
 sky130_fd_sc_hd__nand2_2 u_en (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(isl_ro_en),
    .Y(e_dv_0__c ),
    .B(e_n_64_ ));
 sky130_fd_sc_hd__buf_2 u_qb (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(isl_q),
    .A(e_q_64_ ));
 sky130_fd_sc_hd__buf_2 u_rb (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(isl_ro16),
    .A(e_d_3_ ));
 sky130_fd_sc_hd__diode_2 tt_ant_isl_clk (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(cts_clk_net_1));
 sky130_fd_sc_hd__diode_2 tt_ant_isl_d (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(isl_d));
 sky130_fd_sc_hd__diode_2 tt_ant_isl_ro_en (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .DIODE(isl_ro_en));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_0),
    .A(cts_clk_net_5));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_1),
    .A(cts_clk_net_5));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_2 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_2),
    .A(cts_clk_net_5));
 sky130_fd_sc_hd__clkbuf_2 cts_clk_0_3 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_3),
    .A(cts_clk_net_5));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_0_4 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .X(cts_clk_net_4),
    .A(cts_clk_net_5));
 sky130_fd_sc_hd__clkbuf_8 cts_clk_1_5 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(isl_clk),
    .X(cts_clk_net_5));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_10__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_10_ ),
    .X(opt_rhold_0_fc_10__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_10__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_10__u_D_net_0),
    .X(opt_rhold_0_fc_10__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_11__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_11_ ),
    .X(opt_rhold_0_fc_11__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_11__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_11__u_D_net_0),
    .X(opt_rhold_0_fc_11__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_12__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_12_ ),
    .X(opt_rhold_0_fc_12__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_12__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_12__u_D_net_0),
    .X(opt_rhold_0_fc_12__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_13__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_13_ ),
    .X(opt_rhold_0_fc_13__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_13__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_13__u_D_net_0),
    .X(opt_rhold_0_fc_13__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_14__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_14_ ),
    .X(opt_rhold_0_fc_14__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_14__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_14__u_D_net_0),
    .X(opt_rhold_0_fc_14__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_15__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_15_ ),
    .X(opt_rhold_0_fc_15__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_15__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_15__u_D_net_0),
    .X(opt_rhold_0_fc_15__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_16__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_16_ ),
    .X(opt_rhold_0_fc_16__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_16__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_16__u_D_net_0),
    .X(opt_rhold_0_fc_16__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_17__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_17_ ),
    .X(opt_rhold_0_fc_17__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_17__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_17__u_D_net_0),
    .X(opt_rhold_0_fc_17__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_18__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_18_ ),
    .X(opt_rhold_0_fc_18__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_18__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_18__u_D_net_0),
    .X(opt_rhold_0_fc_18__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_19__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_19_ ),
    .X(opt_rhold_0_fc_19__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_19__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_19__u_D_net_0),
    .X(opt_rhold_0_fc_19__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_1__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_1_ ),
    .X(opt_rhold_0_fc_1__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_1__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_1__u_D_net_0),
    .X(opt_rhold_0_fc_1__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_20__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_20_ ),
    .X(opt_rhold_0_fc_20__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_20__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_20__u_D_net_0),
    .X(opt_rhold_0_fc_20__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_21__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_21_ ),
    .X(opt_rhold_0_fc_21__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_21__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_21__u_D_net_0),
    .X(opt_rhold_0_fc_21__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_22__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_22_ ),
    .X(opt_rhold_0_fc_22__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_22__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_22__u_D_net_0),
    .X(opt_rhold_0_fc_22__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_23__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_23_ ),
    .X(opt_rhold_0_fc_23__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_23__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_23__u_D_net_0),
    .X(opt_rhold_0_fc_23__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_24__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_24_ ),
    .X(opt_rhold_0_fc_24__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_24__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_24__u_D_net_0),
    .X(opt_rhold_0_fc_24__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_25__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_25_ ),
    .X(opt_rhold_0_fc_25__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_25__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_25__u_D_net_0),
    .X(opt_rhold_0_fc_25__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_26__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_26_ ),
    .X(opt_rhold_0_fc_26__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_26__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_26__u_D_net_0),
    .X(opt_rhold_0_fc_26__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_27__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_27_ ),
    .X(opt_rhold_0_fc_27__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_27__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_27__u_D_net_0),
    .X(opt_rhold_0_fc_27__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_28__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_28_ ),
    .X(opt_rhold_0_fc_28__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_28__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_28__u_D_net_0),
    .X(opt_rhold_0_fc_28__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_29__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_29_ ),
    .X(opt_rhold_0_fc_29__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_29__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_29__u_D_net_0),
    .X(opt_rhold_0_fc_29__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_2__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_2_ ),
    .X(opt_rhold_0_fc_2__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_2__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_2__u_D_net_0),
    .X(opt_rhold_0_fc_2__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_30__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_30_ ),
    .X(opt_rhold_0_fc_30__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_30__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_30__u_D_net_0),
    .X(opt_rhold_0_fc_30__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_31__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_31_ ),
    .X(opt_rhold_0_fc_31__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_31__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_31__u_D_net_0),
    .X(opt_rhold_0_fc_31__u_D_net_1));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_fc_32__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_32_ ),
    .X(opt_rhold_0_fc_32__u_D_net_0));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_fc_33__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_33_ ),
    .X(opt_rhold_0_fc_33__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_34__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_34_ ),
    .X(opt_rhold_0_fc_34__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_34__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_34__u_D_net_0),
    .X(opt_rhold_0_fc_34__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_35__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_35_ ),
    .X(opt_rhold_0_fc_35__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_35__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_35__u_D_net_0),
    .X(opt_rhold_0_fc_35__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_36__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_36_ ),
    .X(opt_rhold_0_fc_36__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_36__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_36__u_D_net_0),
    .X(opt_rhold_0_fc_36__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_37__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_37_ ),
    .X(opt_rhold_0_fc_37__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_37__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_37__u_D_net_0),
    .X(opt_rhold_0_fc_37__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_38__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_38_ ),
    .X(opt_rhold_0_fc_38__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_38__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_38__u_D_net_0),
    .X(opt_rhold_0_fc_38__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_39__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_39_ ),
    .X(opt_rhold_0_fc_39__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_39__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_39__u_D_net_0),
    .X(opt_rhold_0_fc_39__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_3__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_3_ ),
    .X(opt_rhold_0_fc_3__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_3__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_3__u_D_net_0),
    .X(opt_rhold_0_fc_3__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_40__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_40_ ),
    .X(opt_rhold_0_fc_40__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_40__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_40__u_D_net_0),
    .X(opt_rhold_0_fc_40__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_41__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_41_ ),
    .X(opt_rhold_0_fc_41__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_41__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_41__u_D_net_0),
    .X(opt_rhold_0_fc_41__u_D_net_1));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_fc_42__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_42_ ),
    .X(opt_rhold_0_fc_42__u_D_net_0));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_fc_43__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_43_ ),
    .X(opt_rhold_0_fc_43__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_44__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_44_ ),
    .X(opt_rhold_0_fc_44__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_44__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_44__u_D_net_0),
    .X(opt_rhold_0_fc_44__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_45__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_45_ ),
    .X(opt_rhold_0_fc_45__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_45__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_45__u_D_net_0),
    .X(opt_rhold_0_fc_45__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_46__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_46_ ),
    .X(opt_rhold_0_fc_46__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_46__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_46__u_D_net_0),
    .X(opt_rhold_0_fc_46__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_47__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_47_ ),
    .X(opt_rhold_0_fc_47__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_47__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_47__u_D_net_0),
    .X(opt_rhold_0_fc_47__u_D_net_1));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_fc_48__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_48_ ),
    .X(opt_rhold_0_fc_48__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_49__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_49_ ),
    .X(opt_rhold_0_fc_49__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_49__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_49__u_D_net_0),
    .X(opt_rhold_0_fc_49__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_4__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_4_ ),
    .X(opt_rhold_0_fc_4__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_4__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_4__u_D_net_0),
    .X(opt_rhold_0_fc_4__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_50__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_50_ ),
    .X(opt_rhold_0_fc_50__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_50__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_50__u_D_net_0),
    .X(opt_rhold_0_fc_50__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_51__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_51_ ),
    .X(opt_rhold_0_fc_51__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_51__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_51__u_D_net_0),
    .X(opt_rhold_0_fc_51__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_52__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_52_ ),
    .X(opt_rhold_0_fc_52__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_52__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_52__u_D_net_0),
    .X(opt_rhold_0_fc_52__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_53__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_53_ ),
    .X(opt_rhold_0_fc_53__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_53__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_53__u_D_net_0),
    .X(opt_rhold_0_fc_53__u_D_net_1));
 sky130_fd_sc_hd__clkbuf_4 opt_rhold_0_fc_54__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_54_ ),
    .X(opt_rhold_0_fc_54__u_D_net_0));
 sky130_fd_sc_hd__dlygate4sd1_1 opt_rhold_0_fc_55__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_55_ ),
    .X(opt_rhold_0_fc_55__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_56__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_56_ ),
    .X(opt_rhold_0_fc_56__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_56__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_56__u_D_net_0),
    .X(opt_rhold_0_fc_56__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_57__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_57_ ),
    .X(opt_rhold_0_fc_57__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_57__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_57__u_D_net_0),
    .X(opt_rhold_0_fc_57__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_58__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_58_ ),
    .X(opt_rhold_0_fc_58__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_58__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_58__u_D_net_0),
    .X(opt_rhold_0_fc_58__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_59__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_59_ ),
    .X(opt_rhold_0_fc_59__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_59__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_59__u_D_net_0),
    .X(opt_rhold_0_fc_59__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_5__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_5_ ),
    .X(opt_rhold_0_fc_5__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_5__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_5__u_D_net_0),
    .X(opt_rhold_0_fc_5__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_60__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_60_ ),
    .X(opt_rhold_0_fc_60__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_60__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_60__u_D_net_0),
    .X(opt_rhold_0_fc_60__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_61__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_61_ ),
    .X(opt_rhold_0_fc_61__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_61__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_61__u_D_net_0),
    .X(opt_rhold_0_fc_61__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_62__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_62_ ),
    .X(opt_rhold_0_fc_62__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_62__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_62__u_D_net_0),
    .X(opt_rhold_0_fc_62__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_63__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_63_ ),
    .X(opt_rhold_0_fc_63__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_63__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_63__u_D_net_0),
    .X(opt_rhold_0_fc_63__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_6__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_6_ ),
    .X(opt_rhold_0_fc_6__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_6__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_6__u_D_net_0),
    .X(opt_rhold_0_fc_6__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_7__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_7_ ),
    .X(opt_rhold_0_fc_7__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_7__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_7__u_D_net_0),
    .X(opt_rhold_0_fc_7__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_8__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_8_ ),
    .X(opt_rhold_0_fc_8__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_8__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_8__u_D_net_0),
    .X(opt_rhold_0_fc_8__u_D_net_1));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_9__u_D_0 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(e_q_9_ ),
    .X(opt_rhold_0_fc_9__u_D_net_0));
 sky130_fd_sc_hd__buf_1 opt_rhold_0_fc_9__u_D_1 (
`ifdef USE_POWER_PINS
    .VPWR(VPWR), .VGND(VGND), .VPB(VPWR), .VNB(VGND),
`endif
    .A(opt_rhold_0_fc_9__u_D_net_0),
    .X(opt_rhold_0_fc_9__u_D_net_1));
endmodule
