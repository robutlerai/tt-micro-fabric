// tt_um_robutler_fabric: gate-level netlist of the tile. u_blk is the standard-cell block, placed and routed by REDA; its netlist below
// is REDA's, from the routed layout. The cells' supplies are the tile's VPWR and VGND (the block's Metal1 rails and power rows).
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

 tt_um_robutler_fabric_block u_blk (
    .clk(clk),
    .rst_n(rst_n),
    .\ui_in[0] (ui_in[0]),
    .\ui_in[1] (ui_in[1]),
    .\ui_in[2] (ui_in[2]),
    .\ui_in[3] (ui_in[3]),
    .\ui_in[4] (ui_in[4]),
    .\ui_in[5] (ui_in[5]),
    .\ui_in[6] (ui_in[6]),
    .\ui_in[7] (ui_in[7]),
    .\uo_out[0] (uo_out[0]),
    .\uo_out[1] (uo_out[1]),
    .\uo_out[2] (uo_out[2]),
    .\uo_out[3] (uo_out[3]),
    .\uo_out[4] (uo_out[4]),
    .\uo_out[5] (uo_out[5]),
    .\uo_out[6] (uo_out[6]),
    .\uo_out[7] (uo_out[7]));
endmodule

module tt_um_robutler_fabric_block (clk,
    rst_n,
    \ui_in[0] ,
    \ui_in[1] ,
    \ui_in[2] ,
    \ui_in[3] ,
    \ui_in[4] ,
    \ui_in[5] ,
    \ui_in[6] ,
    \ui_in[7] ,
    \uo_out[0] ,
    \uo_out[1] ,
    \uo_out[2] ,
    \uo_out[3] ,
    \uo_out[4] ,
    \uo_out[5] ,
    \uo_out[6] ,
    \uo_out[7] );
 input clk;
 input rst_n;
 input \ui_in[0] ;
 input \ui_in[1] ;
 input \ui_in[2] ;
 input \ui_in[3] ;
 input \ui_in[4] ;
 input \ui_in[5] ;
 input \ui_in[6] ;
 input \ui_in[7] ;
 output \uo_out[0] ;
 output \uo_out[1] ;
 output \uo_out[2] ;
 output \uo_out[3] ;
 output \uo_out[4] ;
 output \uo_out[5] ;
 output \uo_out[6] ;
 output \uo_out[7] ;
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
 wire _132_;
 wire _133_;
 wire _134_;
 wire _135_;
 wire _136_;
 wire _137_;
 wire _138_;
 wire _139_;
 wire _140_;
 wire _141_;
 wire cfg_gate;
 wire cfg_gclk;
 wire \core.cfg[75] ;
 wire \core.cfg[74] ;
 wire \core.cfg[73] ;
 wire \core.cfg[72] ;
 wire \core.cfg[71] ;
 wire \core.cfg[70] ;
 wire \core.cfg[69] ;
 wire \core.cfg[68] ;
 wire \core.cfg[67] ;
 wire \core.cfg[66] ;
 wire \core.cfg[65] ;
 wire \core.cfg[64] ;
 wire \core.cfg[63] ;
 wire \core.cfg[62] ;
 wire \core.cfg[61] ;
 wire \core.cfg[60] ;
 wire \core.cfg[59] ;
 wire \core.cfg[58] ;
 wire \core.cfg[57] ;
 wire \core.cfg[56] ;
 wire \core.cfg[55] ;
 wire \core.cfg[54] ;
 wire \core.cfg[53] ;
 wire \core.cfg[52] ;
 wire \core.cfg[51] ;
 wire \core.cfg[50] ;
 wire \core.cfg[49] ;
 wire \core.cfg[48] ;
 wire \core.cfg[47] ;
 wire \core.cfg[46] ;
 wire \core.cfg[45] ;
 wire \core.cfg[44] ;
 wire \core.cfg[43] ;
 wire \core.cfg[42] ;
 wire \core.cfg[41] ;
 wire \core.cfg[40] ;
 wire \core.cfg[39] ;
 wire \core.cfg[38] ;
 wire \core.cfg[37] ;
 wire \core.cfg[36] ;
 wire \core.cfg[35] ;
 wire \core.cfg[34] ;
 wire \core.cfg[33] ;
 wire \core.cfg[32] ;
 wire \core.cfg[31] ;
 wire \core.cfg[30] ;
 wire \core.cfg[29] ;
 wire \core.cfg[28] ;
 wire \core.cfg[27] ;
 wire \core.cfg[26] ;
 wire \core.cfg[25] ;
 wire \core.cfg[24] ;
 wire \core.cfg[23] ;
 wire \core.cfg[22] ;
 wire \core.cfg[21] ;
 wire \core.cfg[20] ;
 wire \core.cfg[19] ;
 wire \core.cfg[18] ;
 wire \core.cfg[17] ;
 wire \core.cfg[16] ;
 wire \core.cfg[15] ;
 wire \core.cfg[14] ;
 wire \core.cfg[13] ;
 wire \core.cfg[12] ;
 wire \core.cfg[11] ;
 wire \core.cfg[10] ;
 wire \core.cfg[9] ;
 wire \core.cfg[8] ;
 wire \core.cfg[7] ;
 wire \core.cfg[6] ;
 wire \core.cfg[5] ;
 wire \core.cfg[4] ;
 wire \core.cfg[3] ;
 wire \core.cfg[2] ;
 wire \core.cfg[1] ;
 wire \core.cfg[0] ;
 wire \core.gclk[0] ;
 wire \core.m0[1] ;
 wire \core.m0[0] ;
 wire \core.m1[1] ;
 wire \core.m1[0] ;
 wire \core.m10[2] ;
 wire \core.m10[1] ;
 wire \core.m11[2] ;
 wire \core.m12[3] ;
 wire \core.m15[1] ;
 wire \core.m17[2] ;
 wire \core.m18[1] ;
 wire \core.m19[2] ;
 wire \core.m2[0] ;
 wire \core.m20[1] ;
 wire \core.m21[3] ;
 wire \core.m22[3] ;
 wire run_gate;
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _142_ (.A2(clk),
    .Z(\core.gclk[0] ),
    .A1(run_gate));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _143_ (.I(\ui_in[7] ),
    .ZN(_000_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _144_ (.ZN(_001_),
    .I(\core.cfg[7] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _145_ (.ZN(_002_),
    .I(\core.cfg[15] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _146_ (.B1(\ui_in[3] ),
    .A1(_002_),
    .ZN(_003_),
    .B2(\core.cfg[15] ),
    .A2(\core.m17[2] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _147_ (.ZN(_004_),
    .I(\core.cfg[16] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _148_ (.A1(_002_),
    .ZN(_005_),
    .B2(\core.cfg[15] ),
    .A2(\core.m1[0] ),
    .B1(\core.m22[3] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _149_ (.A2(_003_),
    .B1(_004_),
    .B2(_005_),
    .ZN(_006_),
    .A1(\core.cfg[16] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _150_ (.ZN(_007_),
    .I(\core.cfg[13] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _151_ (.A1(_007_),
    .ZN(_008_),
    .B2(\core.cfg[13] ),
    .B1(\core.m18[1] ),
    .A2(\core.m21[3] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _152_ (.ZN(_009_),
    .I(\core.cfg[14] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _153_ (.A2(_007_),
    .ZN(_010_),
    .B2(\core.cfg[13] ),
    .B1(\core.m1[1] ),
    .A1(\core.m10[1] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _154_ (.A2(_008_),
    .B1(_009_),
    .B2(_010_),
    .ZN(_011_),
    .A1(\core.cfg[14] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _155_ (.I(_011_),
    .ZN(_012_));
 gf180mcu_fd_sc_mcu7t5v0__oai22_1 _156_ (.A2(_011_),
    .B2(_012_),
    .ZN(_013_),
    .B1(\core.cfg[20] ),
    .A1(\core.cfg[19] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _157_ (.C(_006_),
    .B2(_011_),
    .A2(_012_),
    .ZN(_014_),
    .B1(\core.cfg[18] ),
    .A1(\core.cfg[17] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _158_ (.C(\ui_in[7] ),
    .A1(_006_),
    .A2(_013_),
    .B(_014_),
    .ZN(\core.m2[0] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _159_ (.ZN(_015_),
    .I(\core.m2[0] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _160_ (.ZN(_016_),
    .I(\core.cfg[8] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _161_ (.A2(\ui_in[5] ),
    .A1(_001_),
    .ZN(_017_),
    .B2(\core.cfg[7] ),
    .B1(\core.m20[1] ));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _162_ (.A1(_001_),
    .A2(_015_),
    .B1(_016_),
    .B2(_017_),
    .ZN(_018_),
    .A3(\core.cfg[8] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _163_ (.I(_018_),
    .ZN(_019_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _164_ (.ZN(_020_),
    .I(\core.m10[1] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _165_ (.ZN(_021_),
    .I(\core.cfg[5] ));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _166_ (.A1(_020_),
    .A2(_021_),
    .ZN(_022_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _167_ (.ZN(_023_),
    .I(\core.m22[3] ));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _168_ (.A1(_023_),
    .ZN(_024_),
    .A2(\core.cfg[5] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _169_ (.ZN(_025_),
    .I(\core.cfg[6] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _170_ (.ZN(_026_),
    .I(\core.cfg[65] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _171_ (.ZN(_027_),
    .I(\core.m17[2] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _172_ (.ZN(_028_),
    .I(\core.cfg[66] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _173_ (.A1(clk),
    .A2(_026_),
    .ZN(_029_),
    .B1(\core.cfg[65] ),
    .B2(\core.m22[3] ));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _174_ (.A1(_026_),
    .A2(_027_),
    .B1(_028_),
    .B2(_029_),
    .ZN(_030_),
    .A3(\core.cfg[66] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _175_ (.ZN(_031_),
    .I(\core.cfg[63] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _176_ (.A2(\ui_in[3] ),
    .A1(_031_),
    .ZN(_032_),
    .B1(\core.cfg[63] ),
    .B2(\core.m21[3] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _177_ (.ZN(_033_),
    .I(\core.cfg[64] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _178_ (.A2(_031_),
    .ZN(_034_),
    .B2(\core.cfg[63] ),
    .B1(\core.m18[1] ),
    .A1(\core.m20[1] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _179_ (.A2(_032_),
    .B1(_033_),
    .B2(_034_),
    .ZN(_035_),
    .A1(\core.cfg[64] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _180_ (.I(_035_),
    .ZN(_036_));
 gf180mcu_fd_sc_mcu7t5v0__oai22_1 _181_ (.A2(_035_),
    .B2(_036_),
    .ZN(_037_),
    .B1(\core.cfg[70] ),
    .A1(\core.cfg[69] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _182_ (.C(_030_),
    .B2(_035_),
    .A2(_036_),
    .ZN(_038_),
    .B1(\core.cfg[68] ),
    .A1(\core.cfg[67] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _183_ (.C(\ui_in[7] ),
    .A1(_030_),
    .A2(_037_),
    .B(_038_),
    .ZN(\core.m19[2] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _184_ (.ZN(_039_),
    .I(\core.m19[2] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _185_ (.I(\ui_in[4] ),
    .ZN(_040_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _186_ (.A1(_021_),
    .A2(_039_),
    .B2(_040_),
    .ZN(_041_),
    .B1(\core.cfg[5] ));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _187_ (.A2(_022_),
    .A3(_024_),
    .B1(_025_),
    .B2(_041_),
    .ZN(_042_),
    .A1(\core.cfg[6] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _188_ (.I(_042_),
    .ZN(_043_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _189_ (.A2(_043_),
    .ZN(_044_),
    .A1(\core.cfg[11] ));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _190_ (.A2(_042_),
    .ZN(_045_),
    .A1(\core.cfg[12] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _191_ (.B2(_042_),
    .A2(_043_),
    .ZN(_046_),
    .A1(\core.cfg[10] ),
    .B1(\core.cfg[9] ));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _192_ (.B1(_018_),
    .A1(_019_),
    .A2(_044_),
    .A3(_045_),
    .B2(_046_),
    .ZN(_047_));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _193_ (.A1(_000_),
    .A2(_047_),
    .Z(\core.m21[3] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _194_ (.ZN(_048_),
    .I(\core.cfg[57] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _195_ (.ZN(_049_),
    .I(\core.m10[2] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _196_ (.ZN(_050_),
    .I(\core.m20[1] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _197_ (.A1(_048_),
    .A2(_049_),
    .B1(_050_),
    .ZN(_051_),
    .B2(\core.cfg[57] ));
 gf180mcu_fd_sc_mcu7t5v0__nand2_1 _198_ (.A2(\ui_in[2] ),
    .A1(_048_),
    .ZN(_052_));
 gf180mcu_fd_sc_mcu7t5v0__oai211_1 _199_ (.A2(_015_),
    .A1(_048_),
    .C(_052_),
    .ZN(_053_),
    .B(\core.cfg[58] ));
 gf180mcu_fd_sc_mcu7t5v0__oai21_1 _200_ (.A2(_051_),
    .B(_053_),
    .ZN(_054_),
    .A1(\core.cfg[58] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _201_ (.I(_054_),
    .ZN(_055_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _202_ (.ZN(_056_),
    .I(\core.m15[1] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _203_ (.ZN(_057_),
    .I(\core.cfg[55] ));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _204_ (.A1(_056_),
    .A2(_057_),
    .ZN(_058_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _205_ (.ZN(_059_),
    .I(\core.m18[1] ));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _206_ (.A1(_059_),
    .ZN(_060_),
    .A2(\core.cfg[55] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _207_ (.ZN(_061_),
    .I(\core.cfg[56] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _208_ (.B2(_020_),
    .A2(_039_),
    .A1(_057_),
    .ZN(_062_),
    .B1(\core.cfg[55] ));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _209_ (.A2(_058_),
    .A3(_060_),
    .B1(_061_),
    .B2(_062_),
    .ZN(_063_),
    .A1(\core.cfg[56] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _210_ (.I(_063_),
    .ZN(_064_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _211_ (.A2(_064_),
    .ZN(_065_),
    .A1(\core.cfg[59] ));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _212_ (.A2(_063_),
    .ZN(_066_),
    .A1(\core.cfg[60] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _213_ (.B2(_063_),
    .A2(_064_),
    .ZN(_067_),
    .A1(\core.cfg[62] ),
    .B1(\core.cfg[61] ));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _214_ (.B1(_054_),
    .A1(_055_),
    .A2(_065_),
    .A3(_066_),
    .B2(_067_),
    .ZN(_068_));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _215_ (.A1(_000_),
    .A2(_068_),
    .Z(\core.m17[2] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _216_ (.ZN(_069_),
    .I(\core.cfg[49] ));
 gf180mcu_fd_sc_mcu7t5v0__oai22_1 _217_ (.B2(\ui_in[1] ),
    .A1(_069_),
    .ZN(_070_),
    .B1(\core.cfg[49] ),
    .A2(\core.m1[0] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _218_ (.ZN(_071_),
    .I(\core.cfg[41] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _219_ (.ZN(_072_),
    .I(\core.m0[1] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _220_ (.A2(_049_),
    .A1(_071_),
    .B2(_072_),
    .ZN(_073_),
    .B1(\core.cfg[41] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _221_ (.ZN(_074_),
    .I(\core.cfg[42] ));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _222_ (.A2(\ui_in[6] ),
    .Z(_075_),
    .A1(\core.cfg[41] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _223_ (.A2(_073_),
    .B1(_074_),
    .B2(_075_),
    .ZN(_076_),
    .A1(\core.cfg[42] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _224_ (.ZN(_077_),
    .I(\core.cfg[39] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _225_ (.A2(\ui_in[0] ),
    .A1(_077_),
    .ZN(_078_),
    .B1(\core.cfg[39] ),
    .B2(\core.m0[0] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _226_ (.ZN(_079_),
    .I(\core.cfg[40] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _227_ (.A2(_077_),
    .ZN(_080_),
    .B2(\core.cfg[39] ),
    .A1(\core.m12[3] ),
    .B1(\core.m15[1] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _228_ (.A2(_078_),
    .B1(_079_),
    .B2(_080_),
    .ZN(_081_),
    .A1(\core.cfg[40] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _229_ (.I(_081_),
    .ZN(_082_));
 gf180mcu_fd_sc_mcu7t5v0__oai22_1 _230_ (.A2(_081_),
    .B2(_082_),
    .ZN(_083_),
    .B1(\core.cfg[44] ),
    .A1(\core.cfg[43] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _231_ (.C(_076_),
    .B2(_081_),
    .A2(_082_),
    .ZN(_084_),
    .B1(\core.cfg[46] ),
    .A1(\core.cfg[45] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _232_ (.C(\ui_in[7] ),
    .A1(_076_),
    .A2(_083_),
    .B(_084_),
    .ZN(\core.m11[2] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _233_ (.B1(_069_),
    .ZN(_085_),
    .C(\core.cfg[50] ),
    .A2(\core.cfg[49] ),
    .B2(\core.m11[2] ),
    .A1(\core.m18[1] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _234_ (.A2(_070_),
    .B(_085_),
    .ZN(_086_),
    .A1(\core.cfg[50] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _235_ (.ZN(_087_),
    .I(\core.cfg[47] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _236_ (.A1(_087_),
    .ZN(_088_),
    .B2(\core.cfg[47] ),
    .B1(\core.m1[1] ),
    .A2(\core.m17[2] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _237_ (.ZN(_089_),
    .I(\core.cfg[48] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _238_ (.A2(_087_),
    .ZN(_090_),
    .B2(\core.cfg[47] ),
    .B1(\core.m12[3] ),
    .A1(\core.m15[1] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _239_ (.A2(_088_),
    .B1(_089_),
    .B2(_090_),
    .ZN(_091_),
    .A1(\core.cfg[48] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _240_ (.I(_091_),
    .ZN(_092_));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _241_ (.B2(_091_),
    .A2(_092_),
    .ZN(_093_),
    .B1(\core.cfg[54] ),
    .A1(\core.cfg[53] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _242_ (.C(_086_),
    .A2(_091_),
    .B2(_092_),
    .ZN(_094_),
    .A1(\core.cfg[52] ),
    .B1(\core.cfg[51] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi211_1 _243_ (.B(\ui_in[7] ),
    .A1(_086_),
    .A2(_093_),
    .C(_094_),
    .ZN(\core.m10[2] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _244_ (.ZN(_095_),
    .I(\core.cfg[23] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _245_ (.B1(\ui_in[2] ),
    .A1(_095_),
    .ZN(_096_),
    .B2(\core.cfg[23] ),
    .A2(\core.m10[2] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _246_ (.ZN(_097_),
    .I(\core.cfg[24] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _247_ (.A1(_095_),
    .ZN(_098_),
    .B2(\core.cfg[23] ),
    .A2(\core.m0[0] ),
    .B1(\core.m10[1] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _248_ (.A2(_096_),
    .B1(_097_),
    .B2(_098_),
    .ZN(_099_),
    .A1(\core.cfg[24] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _249_ (.I(_099_),
    .ZN(_100_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _250_ (.ZN(_101_),
    .I(\core.cfg[21] ));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _251_ (.A1(_072_),
    .A2(_101_),
    .ZN(_102_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _252_ (.ZN(_103_),
    .I(\core.m1[1] ));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _253_ (.A1(_103_),
    .ZN(_104_),
    .A2(\core.cfg[21] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _254_ (.ZN(_105_),
    .I(\core.cfg[22] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _255_ (.A2(_015_),
    .B1(_056_),
    .A1(_101_),
    .ZN(_106_),
    .B2(\core.cfg[21] ));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _256_ (.A2(_102_),
    .A3(_104_),
    .B1(_105_),
    .B2(_106_),
    .ZN(_107_),
    .A1(\core.cfg[22] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _257_ (.I(_107_),
    .ZN(_108_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _258_ (.A2(_108_),
    .ZN(_109_),
    .A1(\core.cfg[27] ));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _259_ (.A2(_107_),
    .ZN(_110_),
    .A1(\core.cfg[28] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _260_ (.B2(_107_),
    .A2(_108_),
    .ZN(_111_),
    .A1(\core.cfg[26] ),
    .B1(\core.cfg[25] ));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _261_ (.B1(_099_),
    .A1(_100_),
    .A2(_109_),
    .A3(_110_),
    .B2(_111_),
    .ZN(_112_));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _262_ (.A1(_000_),
    .A2(_112_),
    .Z(\core.m1[0] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _263_ (.ZN(_113_),
    .I(\core.cfg[31] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _264_ (.ZN(_114_),
    .I(\core.m1[0] ));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _265_ (.A2(_113_),
    .ZN(_115_),
    .A1(\core.m12[3] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _266_ (.A1(\ui_in[1] ),
    .ZN(_116_),
    .B(\core.cfg[32] ),
    .A2(\core.cfg[31] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _267_ (.A1(_113_),
    .A2(_114_),
    .B2(_115_),
    .C(_116_),
    .ZN(_117_),
    .B1(\core.cfg[32] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _268_ (.I(_117_),
    .ZN(_118_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _269_ (.ZN(_119_),
    .I(\core.cfg[29] ));
 gf180mcu_fd_sc_mcu7t5v0__oai22_1 _270_ (.B1(\ui_in[0] ),
    .B2(_119_),
    .ZN(_120_),
    .A1(\core.cfg[29] ),
    .A2(\core.m11[2] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi221_1 _271_ (.A2(_119_),
    .ZN(_121_),
    .C(\core.cfg[30] ),
    .B2(\core.cfg[29] ),
    .A1(\core.m0[1] ),
    .B1(\core.m1[1] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi21_1 _272_ (.A2(_120_),
    .B(_121_),
    .ZN(_122_),
    .A1(\core.cfg[30] ));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _273_ (.A2(_122_),
    .ZN(_123_),
    .A1(\core.cfg[35] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _274_ (.I(_122_),
    .ZN(_124_));
 gf180mcu_fd_sc_mcu7t5v0__nor2_1 _275_ (.A2(_124_),
    .ZN(_125_),
    .A1(\core.cfg[36] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _276_ (.A2(_122_),
    .B2(_124_),
    .ZN(_126_),
    .A1(\core.cfg[34] ),
    .B1(\core.cfg[33] ));
 gf180mcu_fd_sc_mcu7t5v0__oai32_1 _277_ (.B1(_117_),
    .A1(_118_),
    .A2(_123_),
    .A3(_125_),
    .B2(_126_),
    .ZN(_127_));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _278_ (.A1(_000_),
    .A2(_127_),
    .Z(\core.m0[0] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _279_ (.ZN(_128_),
    .I(\core.cfg[4] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _280_ (.A1(_128_),
    .ZN(_129_),
    .B2(\core.cfg[4] ),
    .A2(\core.m21[3] ),
    .B1(\core.m22[3] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _281_ (.ZN(_130_),
    .I(\core.cfg[0] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _282_ (.B1(\ui_in[7] ),
    .ZN(\uo_out[7] ),
    .A1(_000_),
    .A2(_129_),
    .B2(_130_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _283_ (.ZN(_131_),
    .I(\core.cfg[74] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _284_ (.ZN(\uo_out[6] ),
    .A2(_049_),
    .B1(_056_),
    .A1(_131_),
    .B2(\core.cfg[74] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _285_ (.ZN(_132_),
    .I(\core.cfg[73] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _286_ (.ZN(\uo_out[1] ),
    .A2(_027_),
    .B1(_059_),
    .A1(_132_),
    .B2(\core.cfg[73] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _287_ (.ZN(_133_),
    .I(\core.cfg[72] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _288_ (.ZN(\uo_out[0] ),
    .A2(_039_),
    .B1(_050_),
    .A1(_133_),
    .B2(\core.cfg[72] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _289_ (.ZN(_134_),
    .I(\core.cfg[38] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _290_ (.B1(_134_),
    .ZN(_135_),
    .A2(\core.cfg[38] ),
    .B2(\core.m11[2] ),
    .A1(\core.m12[3] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _291_ (.ZN(\uo_out[5] ),
    .I(_135_));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _292_ (.ZN(_136_),
    .I(\core.cfg[3] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _293_ (.ZN(_137_),
    .I(\core.m21[3] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _294_ (.ZN(\uo_out[3] ),
    .B1(_023_),
    .A1(_136_),
    .A2(_137_),
    .B2(\core.cfg[3] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _295_ (.ZN(_138_),
    .I(\core.cfg[1] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _296_ (.ZN(\uo_out[2] ),
    .B1(_103_),
    .A2(_114_),
    .A1(_138_),
    .B2(\core.cfg[1] ));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _297_ (.ZN(_139_),
    .I(\core.m0[0] ));
 gf180mcu_fd_sc_mcu7t5v0__aoi22_1 _298_ (.ZN(\uo_out[4] ),
    .B1(_072_),
    .A1(_130_),
    .A2(_139_),
    .B2(\core.cfg[0] ));
 gf180mcu_fd_sc_mcu7t5v0__and2_1 _299_ (.A1(\ui_in[6] ),
    .A2(cfg_gate),
    .Z(cfg_gclk));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _300_ (.I(\ui_in[6] ),
    .ZN(_140_));
 gf180mcu_fd_sc_mcu7t5v0__latq_1 _301_ (.D(\ui_in[7] ),
    .E(_140_),
    .Q(cfg_gate));
 gf180mcu_fd_sc_mcu7t5v0__clkinv_1 _302_ (.I(clk),
    .ZN(_141_));
 gf180mcu_fd_sc_mcu7t5v0__latq_1 _303_ (.D(_000_),
    .E(_141_),
    .Q(run_gate));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _304_ (.CLK(cfg_gclk),
    .D(\core.cfg[1] ),
    .Q(\core.cfg[0] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _305_ (.CLK(cfg_gclk),
    .D(\core.cfg[2] ),
    .Q(\core.cfg[1] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _306_ (.CLK(cfg_gclk),
    .D(\core.cfg[3] ),
    .Q(\core.cfg[2] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _307_ (.CLK(cfg_gclk),
    .D(\core.cfg[4] ),
    .Q(\core.cfg[3] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _308_ (.CLK(cfg_gclk),
    .D(\core.cfg[5] ),
    .Q(\core.cfg[4] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _309_ (.CLK(cfg_gclk),
    .D(\core.cfg[6] ),
    .Q(\core.cfg[5] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _310_ (.CLK(cfg_gclk),
    .D(\core.cfg[7] ),
    .Q(\core.cfg[6] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _311_ (.CLK(cfg_gclk),
    .D(\core.cfg[8] ),
    .Q(\core.cfg[7] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _312_ (.CLK(cfg_gclk),
    .D(\core.cfg[9] ),
    .Q(\core.cfg[8] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _313_ (.CLK(cfg_gclk),
    .D(\core.cfg[10] ),
    .Q(\core.cfg[9] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _314_ (.CLK(cfg_gclk),
    .D(\core.cfg[11] ),
    .Q(\core.cfg[10] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _315_ (.CLK(cfg_gclk),
    .D(\core.cfg[12] ),
    .Q(\core.cfg[11] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _316_ (.CLK(cfg_gclk),
    .D(\core.cfg[13] ),
    .Q(\core.cfg[12] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _317_ (.CLK(cfg_gclk),
    .D(\core.cfg[14] ),
    .Q(\core.cfg[13] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _318_ (.CLK(cfg_gclk),
    .D(\core.cfg[15] ),
    .Q(\core.cfg[14] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _319_ (.CLK(cfg_gclk),
    .D(\core.cfg[16] ),
    .Q(\core.cfg[15] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _320_ (.CLK(cfg_gclk),
    .D(\core.cfg[17] ),
    .Q(\core.cfg[16] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _321_ (.CLK(cfg_gclk),
    .D(\core.cfg[18] ),
    .Q(\core.cfg[17] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _322_ (.CLK(cfg_gclk),
    .D(\core.cfg[19] ),
    .Q(\core.cfg[18] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _323_ (.CLK(cfg_gclk),
    .D(\core.cfg[20] ),
    .Q(\core.cfg[19] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _324_ (.CLK(cfg_gclk),
    .D(\core.cfg[21] ),
    .Q(\core.cfg[20] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _325_ (.CLK(cfg_gclk),
    .D(\core.cfg[22] ),
    .Q(\core.cfg[21] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _326_ (.CLK(cfg_gclk),
    .D(\core.cfg[23] ),
    .Q(\core.cfg[22] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _327_ (.CLK(cfg_gclk),
    .D(\core.cfg[24] ),
    .Q(\core.cfg[23] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _328_ (.CLK(cfg_gclk),
    .D(\core.cfg[25] ),
    .Q(\core.cfg[24] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _329_ (.CLK(cfg_gclk),
    .D(\core.cfg[26] ),
    .Q(\core.cfg[25] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _330_ (.CLK(cfg_gclk),
    .D(\core.cfg[27] ),
    .Q(\core.cfg[26] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _331_ (.CLK(cfg_gclk),
    .D(\core.cfg[28] ),
    .Q(\core.cfg[27] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _332_ (.CLK(cfg_gclk),
    .D(\core.cfg[29] ),
    .Q(\core.cfg[28] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _333_ (.CLK(cfg_gclk),
    .D(\core.cfg[30] ),
    .Q(\core.cfg[29] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _334_ (.CLK(cfg_gclk),
    .D(\core.cfg[31] ),
    .Q(\core.cfg[30] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _335_ (.CLK(cfg_gclk),
    .D(\core.cfg[32] ),
    .Q(\core.cfg[31] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _336_ (.CLK(cfg_gclk),
    .D(\core.cfg[33] ),
    .Q(\core.cfg[32] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _337_ (.CLK(cfg_gclk),
    .D(\core.cfg[34] ),
    .Q(\core.cfg[33] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _338_ (.CLK(cfg_gclk),
    .D(\core.cfg[35] ),
    .Q(\core.cfg[34] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _339_ (.CLK(cfg_gclk),
    .D(\core.cfg[36] ),
    .Q(\core.cfg[35] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _340_ (.CLK(cfg_gclk),
    .D(\core.cfg[37] ),
    .Q(\core.cfg[36] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _341_ (.CLK(cfg_gclk),
    .D(\core.cfg[38] ),
    .Q(\core.cfg[37] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _342_ (.CLK(cfg_gclk),
    .D(\core.cfg[39] ),
    .Q(\core.cfg[38] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _343_ (.CLK(cfg_gclk),
    .D(\core.cfg[40] ),
    .Q(\core.cfg[39] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _344_ (.CLK(cfg_gclk),
    .D(\core.cfg[41] ),
    .Q(\core.cfg[40] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _345_ (.CLK(cfg_gclk),
    .D(\core.cfg[42] ),
    .Q(\core.cfg[41] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _346_ (.CLK(cfg_gclk),
    .D(\core.cfg[43] ),
    .Q(\core.cfg[42] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _347_ (.CLK(cfg_gclk),
    .D(\core.cfg[44] ),
    .Q(\core.cfg[43] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _348_ (.CLK(cfg_gclk),
    .D(\core.cfg[45] ),
    .Q(\core.cfg[44] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _349_ (.CLK(cfg_gclk),
    .D(\core.cfg[46] ),
    .Q(\core.cfg[45] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _350_ (.CLK(cfg_gclk),
    .D(\core.cfg[47] ),
    .Q(\core.cfg[46] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _351_ (.CLK(cfg_gclk),
    .D(\core.cfg[48] ),
    .Q(\core.cfg[47] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _352_ (.CLK(cfg_gclk),
    .D(\core.cfg[49] ),
    .Q(\core.cfg[48] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _353_ (.CLK(cfg_gclk),
    .D(\core.cfg[50] ),
    .Q(\core.cfg[49] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _354_ (.CLK(cfg_gclk),
    .D(\core.cfg[51] ),
    .Q(\core.cfg[50] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _355_ (.CLK(cfg_gclk),
    .D(\core.cfg[52] ),
    .Q(\core.cfg[51] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _356_ (.CLK(cfg_gclk),
    .D(\core.cfg[53] ),
    .Q(\core.cfg[52] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _357_ (.CLK(cfg_gclk),
    .D(\core.cfg[54] ),
    .Q(\core.cfg[53] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _358_ (.CLK(cfg_gclk),
    .D(\core.cfg[55] ),
    .Q(\core.cfg[54] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _359_ (.CLK(cfg_gclk),
    .D(\core.cfg[56] ),
    .Q(\core.cfg[55] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _360_ (.CLK(cfg_gclk),
    .D(\core.cfg[57] ),
    .Q(\core.cfg[56] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _361_ (.CLK(cfg_gclk),
    .D(\core.cfg[58] ),
    .Q(\core.cfg[57] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _362_ (.CLK(cfg_gclk),
    .D(\core.cfg[59] ),
    .Q(\core.cfg[58] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _363_ (.CLK(cfg_gclk),
    .D(\core.cfg[60] ),
    .Q(\core.cfg[59] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _364_ (.CLK(cfg_gclk),
    .D(\core.cfg[61] ),
    .Q(\core.cfg[60] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _365_ (.CLK(cfg_gclk),
    .D(\core.cfg[62] ),
    .Q(\core.cfg[61] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _366_ (.CLK(cfg_gclk),
    .D(\core.cfg[63] ),
    .Q(\core.cfg[62] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _367_ (.CLK(cfg_gclk),
    .D(\core.cfg[64] ),
    .Q(\core.cfg[63] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _368_ (.CLK(cfg_gclk),
    .D(\core.cfg[65] ),
    .Q(\core.cfg[64] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _369_ (.CLK(cfg_gclk),
    .D(\core.cfg[66] ),
    .Q(\core.cfg[65] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _370_ (.CLK(cfg_gclk),
    .D(\core.cfg[67] ),
    .Q(\core.cfg[66] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _371_ (.CLK(cfg_gclk),
    .D(\core.cfg[68] ),
    .Q(\core.cfg[67] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _372_ (.CLK(cfg_gclk),
    .D(\core.cfg[69] ),
    .Q(\core.cfg[68] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _373_ (.CLK(cfg_gclk),
    .D(\core.cfg[70] ),
    .Q(\core.cfg[69] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _374_ (.CLK(cfg_gclk),
    .D(\core.cfg[71] ),
    .Q(\core.cfg[70] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _375_ (.CLK(cfg_gclk),
    .D(\core.cfg[72] ),
    .Q(\core.cfg[71] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _376_ (.CLK(cfg_gclk),
    .D(\core.cfg[73] ),
    .Q(\core.cfg[72] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _377_ (.CLK(cfg_gclk),
    .D(\core.cfg[74] ),
    .Q(\core.cfg[73] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _378_ (.CLK(cfg_gclk),
    .D(\core.cfg[75] ),
    .Q(\core.cfg[74] ));
 gf180mcu_fd_sc_mcu7t5v0__dffq_1 _379_ (.D(\ui_in[5] ),
    .CLK(cfg_gclk),
    .Q(\core.cfg[75] ));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _380_ (.RN(rst_n),
    .CLK(\core.gclk[0] ),
    .D(\core.m21[3] ),
    .Q(\core.m22[3] ));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _381_ (.RN(rst_n),
    .CLK(\core.gclk[0] ),
    .D(\core.m11[2] ),
    .Q(\core.m12[3] ));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _382_ (.RN(rst_n),
    .CLK(\core.gclk[0] ),
    .Q(\core.m1[1] ),
    .D(\core.m1[0] ));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _383_ (.RN(rst_n),
    .CLK(\core.gclk[0] ),
    .D(\core.m10[2] ),
    .Q(\core.m15[1] ));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _384_ (.RN(rst_n),
    .CLK(\core.gclk[0] ),
    .Q(\core.m0[1] ),
    .D(\core.m0[0] ));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _385_ (.RN(rst_n),
    .CLK(\core.gclk[0] ),
    .D(\core.m17[2] ),
    .Q(\core.m18[1] ));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _386_ (.RN(rst_n),
    .CLK(\core.gclk[0] ),
    .D(\core.m19[2] ),
    .Q(\core.m20[1] ));
 gf180mcu_fd_sc_mcu7t5v0__dffrnq_1 _387_ (.RN(rst_n),
    .CLK(\core.gclk[0] ),
    .Q(\core.m10[1] ),
    .D(\core.m2[0] ));
endmodule
