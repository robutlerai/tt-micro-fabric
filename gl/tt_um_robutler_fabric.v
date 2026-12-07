// tt_um_robutler_fabric: gate-level netlist of the tile, one flat module. The cells were placed and routed by REDA; the netlist is REDA's,
// from the routed layout. Every cell's supplies are the tile's VPWR (VDD, VNW) and VGND (VSS, VPW), the Metal1 rails and power rows.
module tt_um_robutler_fabric (VPWR,
    VGND,
    clk,
    rst_n,
    ui_in,
    uo_out);
 inout VPWR;
 inout VGND;
 input clk;
 input rst_n;
 input [7:0] ui_in;
 output [7:0] uo_out;
 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire cfg_gate;
 wire cfg_gclk;
 wire core_cfg_0;
 wire core_cfg_1;
 wire core_cfg_2;
 wire core_cfg_3;
 wire core_cfg_37;
 wire core_cfg_38;
 wire core_cfg_4;
 wire core_cfg_71;
 wire core_cfg_72;
 wire core_cfg_73;
 wire core_cfg_74;
 wire core_cfg_75;
 wire \core_gclk[0] ;
 wire core_m0_0_;
 wire core_m0_1_;
 wire core_m14_0_;
 wire core_m14_1_;
 wire core_m1_0_;
 wire core_m1_1_;
 wire core_m23_0_;
 wire core_m23_1_;
 wire core_m25_0_;
 wire core_m25_1_;
 wire core_m26_0_;
 wire core_m26_1_;
 wire core_m2_0_;
 wire core_m2_1_;
 wire core_m3_0_;
 wire core_m3_1_;
 wire t_X1Y1__cfg_0_;
 wire t_X1Y1__cfg_1_;
 wire t_X1Y1__cfg_2_;
 wire t_X1Y1__cfg_3_;
 wire t_X1Y1__cfg_4_;
 wire t_X1Y1__cfg_5_;
 wire t_X1Y1__cfg_6_;
 wire t_X1Y1__cfg_7_;
 wire t_X1Y2__cfg_0_;
 wire t_X1Y2__cfg_1_;
 wire t_X1Y2__cfg_2_;
 wire t_X1Y2__cfg_3_;
 wire t_X1Y2__cfg_4_;
 wire t_X1Y2__cfg_5_;
 wire t_X1Y2__cfg_6_;
 wire t_X1Y2__cfg_7_;
 wire t_X2Y1__cfg_0_;
 wire t_X2Y1__cfg_1_;
 wire t_X2Y1__cfg_2_;
 wire t_X2Y1__cfg_3_;
 wire t_X2Y1__cfg_4_;
 wire t_X2Y1__cfg_5_;
 wire t_X2Y1__cfg_6_;
 wire t_X2Y1__cfg_7_;
 wire t_X2Y2__cfg_0_;
 wire t_X2Y2__cfg_1_;
 wire t_X2Y2__cfg_2_;
 wire t_X2Y2__cfg_3_;
 wire t_X2Y2__cfg_4_;
 wire t_X2Y2__cfg_5_;
 wire t_X2Y2__cfg_6_;
 wire t_X2Y2__cfg_7_;
 wire t_X3Y1__cfg_0_;
 wire t_X3Y1__cfg_1_;
 wire t_X3Y1__cfg_2_;
 wire t_X3Y1__cfg_3_;
 wire t_X3Y1__cfg_4_;
 wire t_X3Y1__cfg_5_;
 wire t_X3Y1__cfg_6_;
 wire t_X3Y1__cfg_7_;
 wire t_X3Y2__cfg_0_;
 wire t_X3Y2__cfg_1_;
 wire t_X3Y2__cfg_2_;
 wire t_X3Y2__cfg_3_;
 wire t_X3Y2__cfg_4_;
 wire t_X3Y2__cfg_5_;
 wire t_X3Y2__cfg_6_;
 wire t_X3Y2__cfg_7_;
 wire t_X4Y1__cfg_0_;
 wire t_X4Y1__cfg_1_;
 wire t_X4Y1__cfg_2_;
 wire t_X4Y1__cfg_3_;
 wire t_X4Y1__cfg_4_;
 wire t_X4Y1__cfg_5_;
 wire t_X4Y1__cfg_6_;
 wire t_X4Y1__cfg_7_;
 wire t_X4Y2__cfg_0_;
 wire t_X4Y2__cfg_1_;
 wire t_X4Y2__cfg_2_;
 wire t_X4Y2__cfg_3_;
 wire t_X4Y2__cfg_4_;
 wire t_X4Y2__cfg_5_;
 wire t_X4Y2__cfg_6_;
 wire t_X4Y2__cfg_7_;
 wire core_w_X0_Y1_IO0_I;
 wire core_w_X5_Y1_IO1_I;
 wire run_gate;
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 core_g0 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_004_),
    .I(core_m1_0_));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 core_g1 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_005_),
    .A2(core_cfg_1),
    .A1(core_m1_1_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 core_g10 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_008_),
    .ZN(_009_),
    .A2(core_cfg_4),
    .B1(core_m3_0_),
    .A1(core_m3_1_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 core_g11 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_009_),
    .ZN(core_w_X5_Y1_IO1_I));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 core_g15 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_010_),
    .I(core_cfg_38));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 core_g16 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_010_),
    .ZN(_011_),
    .A2(core_cfg_38),
    .B1(core_m14_0_),
    .A1(core_m14_1_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 core_g17 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(uo_out[5]),
    .I(_011_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 core_g2 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(uo_out[2]),
    .A1(_004_),
    .B(_005_),
    .A2(core_cfg_1));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 core_g21 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_012_),
    .I(core_cfg_72));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 core_g22 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_012_),
    .ZN(_013_),
    .A2(core_cfg_72),
    .B1(core_m23_0_),
    .A1(core_m23_1_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 core_g23 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(uo_out[0]),
    .I(_013_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 core_g24 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_014_),
    .I(core_m25_0_));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 core_g25 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_015_),
    .A2(core_cfg_73),
    .A1(core_m25_1_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 core_g26 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(uo_out[1]),
    .A1(_014_),
    .B(_015_),
    .A2(core_cfg_73));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 core_g27 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_016_),
    .I(core_m26_0_));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 core_g28 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_017_),
    .A2(core_cfg_74),
    .A1(core_m26_1_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 core_g29 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(uo_out[6]),
    .A1(_016_),
    .B(_017_),
    .A2(core_cfg_74));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 core_g33 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_018_),
    .I(core_cfg_0));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 core_g34 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_018_),
    .ZN(_019_),
    .A2(core_cfg_0),
    .B1(core_m0_0_),
    .A1(core_m0_1_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 core_g35 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(uo_out[4]),
    .I(_019_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 core_g36 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .D(ui_in[5]),
    .CLK(cfg_gclk),
    .Q(core_cfg_75));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 core_g37 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(core_cfg_74),
    .D(core_cfg_75));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 core_g38 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(core_cfg_73),
    .D(core_cfg_74));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 core_g39 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(core_cfg_72),
    .D(core_cfg_73));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 core_g40 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(core_cfg_71),
    .D(core_cfg_72));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 core_g41 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(core_cfg_38),
    .D(t_X1Y2__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 core_g42 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(core_cfg_37),
    .D(core_cfg_38));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 core_g43 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(core_cfg_4),
    .D(t_X4Y1__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 core_g44 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(core_cfg_3),
    .D(core_cfg_4));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 core_g45 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(core_cfg_2),
    .D(core_cfg_3));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 core_g46 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(core_cfg_1),
    .D(core_cfg_2));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 core_g47 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(core_cfg_0),
    .D(core_cfg_1));
 gf180mcu_fd_sc_mcu7t5v0__tiel core_g48 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(core_w_X0_Y1_IO0_I));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 core_g6 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_006_),
    .I(core_cfg_3));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 core_g7 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_006_),
    .ZN(_007_),
    .A2(core_cfg_3),
    .B1(core_m3_0_),
    .A1(core_m3_1_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 core_g8 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(uo_out[3]),
    .I(_007_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 core_g9 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_008_),
    .I(core_cfg_4));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X1Y1__g0 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_020_),
    .I(t_X1Y1__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X1Y1__g1 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B1(ui_in[1]),
    .A2(_020_),
    .ZN(_021_),
    .B2(t_X1Y1__cfg_2_),
    .A1(core_w_X0_Y1_IO0_I));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X1Y1__g10 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_029_),
    .ZN(_030_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X1Y1__g11 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_027_),
    .A2(_028_),
    .ZN(_031_),
    .A1(t_X1Y1__cfg_4_),
    .B1(t_X1Y1__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X1Y1__g12 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_023_),
    .A2(_031_),
    .ZN(_032_));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 t_X1Y1__g13 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_023_),
    .A2(_030_),
    .B(_032_),
    .ZN(_033_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X1Y1__g14 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(ui_in[7]),
    .A2(_033_),
    .ZN(core_m0_0_));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 t_X1Y1__g15 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .RN(rst_n),
    .CLK(\core_gclk[0] ),
    .D(core_m0_0_),
    .Q(core_m0_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y1__g16 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y1__cfg_0_),
    .D(t_X1Y1__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y1__g17 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y1__cfg_1_),
    .D(t_X1Y1__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y1__g18 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y1__cfg_2_),
    .D(t_X1Y1__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y1__g19 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y1__cfg_3_),
    .D(t_X1Y1__cfg_4_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X1Y1__g2 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B1(_020_),
    .ZN(_022_),
    .B2(core_m14_1_),
    .A2(core_m1_0_),
    .A1(t_X1Y1__cfg_2_),
    .C(t_X1Y1__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y1__g20 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y1__cfg_4_),
    .D(t_X1Y1__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y1__g21 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y1__cfg_5_),
    .D(t_X1Y1__cfg_6_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y1__g22 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y1__cfg_6_),
    .D(t_X1Y1__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y1__g23 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .D(core_cfg_37),
    .Q(t_X1Y1__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X1Y1__g3 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_021_),
    .B(_022_),
    .ZN(_023_),
    .A1(t_X1Y1__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X1Y1__g4 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_024_),
    .I(t_X1Y1__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X1Y1__g5 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_024_),
    .ZN(_025_),
    .A2(core_m0_1_),
    .B2(core_m1_1_),
    .B1(t_X1Y1__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X1Y1__g6 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B1(ui_in[0]),
    .B2(_024_),
    .ZN(_026_),
    .A1(core_m14_0_),
    .A2(t_X1Y1__cfg_0_),
    .C(t_X1Y1__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X1Y1__g7 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_025_),
    .B(_026_),
    .ZN(_027_),
    .A1(t_X1Y1__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X1Y1__g8 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_027_),
    .ZN(_028_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X1Y1__g9 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_027_),
    .A2(_028_),
    .ZN(_029_),
    .A1(t_X1Y1__cfg_6_),
    .B1(t_X1Y1__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X1Y2__g0 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_034_),
    .I(t_X1Y2__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X1Y2__g1 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B1(ui_in[6]),
    .A2(_034_),
    .ZN(_035_),
    .B2(t_X1Y2__cfg_2_),
    .A1(core_w_X0_Y1_IO0_I));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X1Y2__g10 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_043_),
    .ZN(_044_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X1Y2__g11 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_041_),
    .A2(_042_),
    .ZN(_045_),
    .A1(t_X1Y2__cfg_4_),
    .B1(t_X1Y2__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X1Y2__g12 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_037_),
    .A2(_045_),
    .ZN(_046_));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 t_X1Y2__g13 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_037_),
    .A2(_044_),
    .B(_046_),
    .ZN(_047_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X1Y2__g14 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(ui_in[7]),
    .A2(_047_),
    .ZN(core_m14_0_));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 t_X1Y2__g15 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .RN(rst_n),
    .CLK(\core_gclk[0] ),
    .D(core_m14_0_),
    .Q(core_m14_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y2__g16 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y2__cfg_0_),
    .D(t_X1Y2__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y2__g17 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y2__cfg_1_),
    .D(t_X1Y2__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y2__g18 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y2__cfg_2_),
    .D(t_X1Y2__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y2__g19 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y2__cfg_3_),
    .D(t_X1Y2__cfg_4_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X1Y2__g2 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B1(_034_),
    .ZN(_036_),
    .B2(core_m0_1_),
    .A2(core_m26_0_),
    .A1(t_X1Y2__cfg_2_),
    .C(t_X1Y2__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y2__g20 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y2__cfg_4_),
    .D(t_X1Y2__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y2__g21 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y2__cfg_5_),
    .D(t_X1Y2__cfg_6_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y2__g22 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y2__cfg_6_),
    .D(t_X1Y2__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X1Y2__g23 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X1Y2__cfg_7_),
    .D(t_X2Y2__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X1Y2__g3 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_035_),
    .B(_036_),
    .ZN(_037_),
    .A1(t_X1Y2__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X1Y2__g4 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_038_),
    .I(t_X1Y2__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X1Y2__g5 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_038_),
    .ZN(_039_),
    .A2(core_m14_1_),
    .B2(core_m26_1_),
    .B1(t_X1Y2__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X1Y2__g6 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(ui_in[0]),
    .B2(_038_),
    .ZN(_040_),
    .B1(core_m0_0_),
    .A2(t_X1Y2__cfg_0_),
    .C(t_X1Y2__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X1Y2__g7 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_039_),
    .B(_040_),
    .ZN(_041_),
    .A1(t_X1Y2__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X1Y2__g8 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_041_),
    .ZN(_042_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X1Y2__g9 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_041_),
    .A2(_042_),
    .ZN(_043_),
    .A1(t_X1Y2__cfg_6_),
    .B1(t_X1Y2__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X2Y1__g0 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_048_),
    .I(t_X2Y1__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X2Y1__g1 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_048_),
    .ZN(_049_),
    .A1(core_m0_0_),
    .B1(core_m2_1_),
    .B2(t_X2Y1__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X2Y1__g10 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_057_),
    .ZN(_058_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X2Y1__g11 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_055_),
    .A2(_056_),
    .ZN(_059_),
    .A1(t_X2Y1__cfg_4_),
    .B1(t_X2Y1__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X2Y1__g12 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_051_),
    .A2(_059_),
    .ZN(_060_));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 t_X2Y1__g13 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_051_),
    .A2(_058_),
    .B(_060_),
    .ZN(_061_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X2Y1__g14 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(ui_in[7]),
    .A2(_061_),
    .ZN(core_m1_0_));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 t_X2Y1__g15 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .RN(rst_n),
    .CLK(\core_gclk[0] ),
    .D(core_m1_0_),
    .Q(core_m1_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y1__g16 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y1__cfg_0_),
    .D(t_X2Y1__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y1__g17 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y1__cfg_1_),
    .D(t_X2Y1__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y1__g18 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y1__cfg_2_),
    .D(t_X2Y1__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y1__g19 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y1__cfg_3_),
    .D(t_X2Y1__cfg_4_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X2Y1__g2 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(ui_in[2]),
    .B1(_048_),
    .ZN(_050_),
    .A2(core_m26_0_),
    .A1(t_X2Y1__cfg_2_),
    .C(t_X2Y1__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y1__g20 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y1__cfg_4_),
    .D(t_X2Y1__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y1__g21 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y1__cfg_5_),
    .D(t_X2Y1__cfg_6_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y1__g22 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y1__cfg_6_),
    .D(t_X2Y1__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y1__g23 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .D(t_X1Y1__cfg_0_),
    .Q(t_X2Y1__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X2Y1__g3 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_049_),
    .B(_050_),
    .ZN(_051_),
    .A1(t_X2Y1__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X2Y1__g4 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_052_),
    .I(t_X2Y1__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X2Y1__g5 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_052_),
    .ZN(_053_),
    .B2(core_m0_1_),
    .A2(core_m1_1_),
    .B1(t_X2Y1__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X2Y1__g6 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_052_),
    .ZN(_054_),
    .B1(core_m26_1_),
    .A1(core_m2_0_),
    .A2(t_X2Y1__cfg_0_),
    .C(t_X2Y1__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X2Y1__g7 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_053_),
    .B(_054_),
    .ZN(_055_),
    .A1(t_X2Y1__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X2Y1__g8 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_055_),
    .ZN(_056_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X2Y1__g9 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_055_),
    .A2(_056_),
    .ZN(_057_),
    .A1(t_X2Y1__cfg_6_),
    .B1(t_X2Y1__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X2Y2__g0 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_062_),
    .I(t_X2Y2__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X2Y2__g1 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_062_),
    .ZN(_063_),
    .A1(core_m14_0_),
    .B1(core_m25_1_),
    .B2(t_X2Y2__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X2Y2__g10 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_071_),
    .ZN(_072_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X2Y2__g11 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_069_),
    .A2(_070_),
    .ZN(_073_),
    .A1(t_X2Y2__cfg_4_),
    .B1(t_X2Y2__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X2Y2__g12 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_065_),
    .A2(_073_),
    .ZN(_074_));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 t_X2Y2__g13 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_065_),
    .A2(_072_),
    .B(_074_),
    .ZN(_075_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X2Y2__g14 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(ui_in[7]),
    .A2(_075_),
    .ZN(core_m26_0_));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 t_X2Y2__g15 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .RN(rst_n),
    .CLK(\core_gclk[0] ),
    .D(core_m26_0_),
    .Q(core_m26_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y2__g16 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y2__cfg_0_),
    .D(t_X2Y2__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y2__g17 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y2__cfg_1_),
    .D(t_X2Y2__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y2__g18 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y2__cfg_2_),
    .D(t_X2Y2__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y2__g19 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y2__cfg_3_),
    .D(t_X2Y2__cfg_4_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X2Y2__g2 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(ui_in[1]),
    .B1(_062_),
    .ZN(_064_),
    .B2(core_m1_0_),
    .A1(t_X2Y2__cfg_2_),
    .C(t_X2Y2__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y2__g20 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y2__cfg_4_),
    .D(t_X2Y2__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y2__g21 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y2__cfg_5_),
    .D(t_X2Y2__cfg_6_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y2__g22 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y2__cfg_6_),
    .D(t_X2Y2__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X2Y2__g23 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X2Y2__cfg_7_),
    .D(t_X3Y2__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X2Y2__g3 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_063_),
    .B(_064_),
    .ZN(_065_),
    .A1(t_X2Y2__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X2Y2__g4 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_066_),
    .I(t_X2Y2__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X2Y2__g5 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_066_),
    .ZN(_067_),
    .B2(core_m14_1_),
    .A2(core_m26_1_),
    .B1(t_X2Y2__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X2Y2__g6 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_066_),
    .ZN(_068_),
    .B1(core_m1_1_),
    .A1(core_m25_0_),
    .A2(t_X2Y2__cfg_0_),
    .C(t_X2Y2__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X2Y2__g7 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_067_),
    .B(_068_),
    .ZN(_069_),
    .A1(t_X2Y2__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X2Y2__g8 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_069_),
    .ZN(_070_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X2Y2__g9 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_069_),
    .A2(_070_),
    .ZN(_071_),
    .A1(t_X2Y2__cfg_6_),
    .B1(t_X2Y2__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X3Y1__g0 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_076_),
    .I(t_X3Y1__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X3Y1__g1 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_076_),
    .ZN(_077_),
    .A1(core_m1_0_),
    .B1(core_m3_1_),
    .B2(t_X3Y1__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X3Y1__g10 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_085_),
    .ZN(_086_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X3Y1__g11 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_083_),
    .A2(_084_),
    .ZN(_087_),
    .A1(t_X3Y1__cfg_4_),
    .B1(t_X3Y1__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X3Y1__g12 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_079_),
    .A2(_087_),
    .ZN(_088_));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 t_X3Y1__g13 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_079_),
    .A2(_086_),
    .B(_088_),
    .ZN(_089_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X3Y1__g14 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(ui_in[7]),
    .A2(_089_),
    .ZN(core_m2_0_));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 t_X3Y1__g15 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .RN(rst_n),
    .CLK(\core_gclk[0] ),
    .D(core_m2_0_),
    .Q(core_m2_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y1__g16 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y1__cfg_0_),
    .D(t_X3Y1__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y1__g17 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y1__cfg_1_),
    .D(t_X3Y1__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y1__g18 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y1__cfg_2_),
    .D(t_X3Y1__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y1__g19 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y1__cfg_3_),
    .D(t_X3Y1__cfg_4_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X3Y1__g2 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(ui_in[3]),
    .B1(_076_),
    .ZN(_078_),
    .A2(core_m25_0_),
    .A1(t_X3Y1__cfg_2_),
    .C(t_X3Y1__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y1__g20 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y1__cfg_4_),
    .D(t_X3Y1__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y1__g21 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y1__cfg_5_),
    .D(t_X3Y1__cfg_6_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y1__g22 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y1__cfg_6_),
    .D(t_X3Y1__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y1__g23 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .D(t_X2Y1__cfg_0_),
    .Q(t_X3Y1__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X3Y1__g3 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_077_),
    .B(_078_),
    .ZN(_079_),
    .A1(t_X3Y1__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X3Y1__g4 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_080_),
    .I(t_X3Y1__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X3Y1__g5 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_080_),
    .ZN(_081_),
    .B2(core_m1_1_),
    .A2(core_m2_1_),
    .B1(t_X3Y1__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X3Y1__g6 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_080_),
    .ZN(_082_),
    .B1(core_m25_1_),
    .A1(core_m3_0_),
    .A2(t_X3Y1__cfg_0_),
    .C(t_X3Y1__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X3Y1__g7 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_081_),
    .B(_082_),
    .ZN(_083_),
    .A1(t_X3Y1__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X3Y1__g8 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_083_),
    .ZN(_084_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X3Y1__g9 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_083_),
    .A2(_084_),
    .ZN(_085_),
    .A1(t_X3Y1__cfg_6_),
    .B1(t_X3Y1__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X3Y2__g0 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_090_),
    .I(t_X3Y2__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X3Y2__g1 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_090_),
    .ZN(_091_),
    .B1(core_m23_1_),
    .A1(core_m26_0_),
    .B2(t_X3Y2__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X3Y2__g10 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_099_),
    .ZN(_100_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X3Y2__g11 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_097_),
    .A2(_098_),
    .ZN(_101_),
    .A1(t_X3Y2__cfg_4_),
    .B1(t_X3Y2__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X3Y2__g12 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_093_),
    .A2(_101_),
    .ZN(_102_));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 t_X3Y2__g13 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_093_),
    .A2(_100_),
    .B(_102_),
    .ZN(_103_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X3Y2__g14 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(ui_in[7]),
    .A2(_103_),
    .ZN(core_m25_0_));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 t_X3Y2__g15 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .RN(rst_n),
    .CLK(\core_gclk[0] ),
    .D(core_m25_0_),
    .Q(core_m25_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y2__g16 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y2__cfg_0_),
    .D(t_X3Y2__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y2__g17 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y2__cfg_1_),
    .D(t_X3Y2__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y2__g18 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y2__cfg_2_),
    .D(t_X3Y2__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y2__g19 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y2__cfg_3_),
    .D(t_X3Y2__cfg_4_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X3Y2__g2 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(ui_in[2]),
    .B1(_090_),
    .ZN(_092_),
    .B2(core_m2_0_),
    .A1(t_X3Y2__cfg_2_),
    .C(t_X3Y2__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y2__g20 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y2__cfg_4_),
    .D(t_X3Y2__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y2__g21 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y2__cfg_5_),
    .D(t_X3Y2__cfg_6_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y2__g22 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y2__cfg_6_),
    .D(t_X3Y2__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X3Y2__g23 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X3Y2__cfg_7_),
    .D(t_X4Y2__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X3Y2__g3 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_091_),
    .B(_092_),
    .ZN(_093_),
    .A1(t_X3Y2__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X3Y2__g4 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_094_),
    .I(t_X3Y2__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X3Y2__g5 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_094_),
    .ZN(_095_),
    .A2(core_m25_1_),
    .B2(core_m26_1_),
    .B1(t_X3Y2__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X3Y2__g6 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_094_),
    .ZN(_096_),
    .A1(core_m23_0_),
    .B1(core_m2_1_),
    .A2(t_X3Y2__cfg_0_),
    .C(t_X3Y2__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X3Y2__g7 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_095_),
    .B(_096_),
    .ZN(_097_),
    .A1(t_X3Y2__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X3Y2__g8 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_097_),
    .ZN(_098_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X3Y2__g9 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_097_),
    .A2(_098_),
    .ZN(_099_),
    .A1(t_X3Y2__cfg_6_),
    .B1(t_X3Y2__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X4Y1__g0 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_104_),
    .I(t_X4Y1__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X4Y1__g1 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_104_),
    .ZN(_105_),
    .B1(core_m2_0_),
    .B2(t_X4Y1__cfg_2_),
    .A1(core_w_X0_Y1_IO0_I));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X4Y1__g10 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_113_),
    .ZN(_114_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X4Y1__g11 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_111_),
    .A2(_112_),
    .ZN(_115_),
    .A1(t_X4Y1__cfg_4_),
    .B1(t_X4Y1__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X4Y1__g12 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_107_),
    .A2(_115_),
    .ZN(_116_));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 t_X4Y1__g13 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_107_),
    .A2(_114_),
    .B(_116_),
    .ZN(_117_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X4Y1__g14 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(ui_in[7]),
    .A2(_117_),
    .ZN(core_m3_0_));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 t_X4Y1__g15 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .RN(rst_n),
    .CLK(\core_gclk[0] ),
    .D(core_m3_0_),
    .Q(core_m3_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y1__g16 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y1__cfg_0_),
    .D(t_X4Y1__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y1__g17 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y1__cfg_1_),
    .D(t_X4Y1__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y1__g18 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y1__cfg_2_),
    .D(t_X4Y1__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y1__g19 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y1__cfg_3_),
    .D(t_X4Y1__cfg_4_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X4Y1__g2 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(ui_in[5]),
    .B1(_104_),
    .ZN(_106_),
    .B2(core_m23_1_),
    .A1(t_X4Y1__cfg_2_),
    .C(t_X4Y1__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y1__g20 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y1__cfg_4_),
    .D(t_X4Y1__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y1__g21 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y1__cfg_5_),
    .D(t_X4Y1__cfg_6_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y1__g22 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y1__cfg_6_),
    .D(t_X4Y1__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y1__g23 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .D(t_X3Y1__cfg_0_),
    .Q(t_X4Y1__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X4Y1__g3 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_105_),
    .B(_106_),
    .ZN(_107_),
    .A1(t_X4Y1__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X4Y1__g4 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_108_),
    .I(t_X4Y1__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X4Y1__g5 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_108_),
    .ZN(_109_),
    .B2(core_m2_1_),
    .A2(core_m3_1_),
    .B1(t_X4Y1__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X4Y1__g6 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B1(ui_in[4]),
    .B2(_108_),
    .ZN(_110_),
    .A1(core_m23_0_),
    .A2(t_X4Y1__cfg_0_),
    .C(t_X4Y1__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X4Y1__g7 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_109_),
    .B(_110_),
    .ZN(_111_),
    .A1(t_X4Y1__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X4Y1__g8 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_111_),
    .ZN(_112_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X4Y1__g9 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_111_),
    .A2(_112_),
    .ZN(_113_),
    .A1(t_X4Y1__cfg_6_),
    .B1(t_X4Y1__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X4Y2__g0 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_118_),
    .I(t_X4Y2__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X4Y2__g1 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_118_),
    .ZN(_119_),
    .B1(core_m25_0_),
    .B2(t_X4Y2__cfg_2_),
    .A1(core_w_X0_Y1_IO0_I));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X4Y2__g10 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_127_),
    .ZN(_128_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X4Y2__g11 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_125_),
    .A2(_126_),
    .ZN(_129_),
    .A1(t_X4Y2__cfg_4_),
    .B1(t_X4Y2__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X4Y2__g12 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_121_),
    .A2(_129_),
    .ZN(_130_));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 t_X4Y2__g13 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_121_),
    .A2(_128_),
    .B(_130_),
    .ZN(_131_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 t_X4Y2__g14 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(ui_in[7]),
    .A2(_131_),
    .ZN(core_m23_0_));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 t_X4Y2__g15 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .RN(rst_n),
    .CLK(\core_gclk[0] ),
    .D(core_m23_0_),
    .Q(core_m23_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y2__g16 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y2__cfg_0_),
    .D(t_X4Y2__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y2__g17 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y2__cfg_1_),
    .D(t_X4Y2__cfg_2_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y2__g18 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y2__cfg_2_),
    .D(t_X4Y2__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y2__g19 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y2__cfg_3_),
    .D(t_X4Y2__cfg_4_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X4Y2__g2 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(clk),
    .B1(_118_),
    .ZN(_120_),
    .B2(core_m3_1_),
    .A1(t_X4Y2__cfg_2_),
    .C(t_X4Y2__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y2__g20 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y2__cfg_4_),
    .D(t_X4Y2__cfg_5_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y2__g21 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y2__cfg_5_),
    .D(t_X4Y2__cfg_6_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y2__g22 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .Q(t_X4Y2__cfg_6_),
    .D(t_X4Y2__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 t_X4Y2__g23 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .CLK(cfg_gclk),
    .D(core_cfg_71),
    .Q(t_X4Y2__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X4Y2__g3 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_119_),
    .B(_120_),
    .ZN(_121_),
    .A1(t_X4Y2__cfg_3_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X4Y2__g4 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(_122_),
    .I(t_X4Y2__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X4Y2__g5 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(_122_),
    .ZN(_123_),
    .A2(core_m23_1_),
    .B2(core_m25_1_),
    .B1(t_X4Y2__cfg_0_));
 gf180mcu_fd_sc_mcu7t5v0__oai221_1 t_X4Y2__g6 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A1(ui_in[3]),
    .B2(_122_),
    .ZN(_124_),
    .B1(core_m3_0_),
    .A2(t_X4Y2__cfg_0_),
    .C(t_X4Y2__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 t_X4Y2__g7 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(_123_),
    .B(_124_),
    .ZN(_125_),
    .A1(t_X4Y2__cfg_1_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 t_X4Y2__g8 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(_125_),
    .ZN(_126_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 t_X4Y2__g9 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .B2(_125_),
    .A2(_126_),
    .ZN(_127_),
    .A1(t_X4Y2__cfg_6_),
    .B1(t_X4Y2__cfg_7_));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 g0 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(ui_in[6]),
    .A1(cfg_gate),
    .Z(cfg_gclk));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 g1 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(clk),
    .Z(\core_gclk[0] ),
    .A1(run_gate));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 g2 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(ui_in[7]),
    .ZN(_000_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 g3 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .A2(ui_in[7]),
    .B2(_000_),
    .ZN(_003_),
    .A1(core_cfg_0),
    .B1(core_w_X5_Y1_IO1_I));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 g4 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .ZN(uo_out[7]),
    .I(_003_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 g5 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(ui_in[6]),
    .ZN(_001_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 g6 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .I(clk),
    .ZN(_002_));
 gf180mcu_fd_sc_mcu7t5v0__latq_1 g7 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .D(ui_in[7]),
    .E(_001_),
    .Q(cfg_gate));
 gf180mcu_fd_sc_mcu7t5v0__latq_1 g8 (.VDD(VPWR),
    .VNW(VPWR),
    .VPW(VGND),
    .VSS(VGND),
    .D(_000_),
    .E(_002_),
    .Q(run_gate));
endmodule
