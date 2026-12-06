// tt_um_robutler_fabric_core_tile: one logic tile of tt_um_robutler_fabric_core, written by reda-gen-fabric 0.1.0 from the routing graph of
// reda.fabric.arch/1 spec sha256 4dc48c9b652b3ecbe4dfa3f54c893901e929f310d24d7a348deb0a32f55975cf. Generated: do not edit; regenerate from the spec.
// A LUT2 and its input muxes, 1 flip-flop(s), and the tile's own 8 configuration bits: cfg_in enters at
// cfg[7], each cfg_clk edge shifts one place toward cfg[0], cfg_out = cfg[0]. Input mux j selects p<j>_in[c]
// with code c on its select bits; the LUT's truth-table bit a (P0 the least significant address bit) is
// cfg[4 + a]. cfg_hold = 1 holds the LUT output at 0.
module tt_um_robutler_fabric_core_tile (
  input wire clk,
  input wire rst_n,
  input wire cfg_clk,
  input wire cfg_hold,
  input wire cfg_in,
  output wire cfg_out,
  input wire [3:0] p0_in,
  input wire [3:0] p1_in,
  output wire o,
  output wire q
);
  (* keep *) reg [7:0] cfg;
  always @(posedge cfg_clk) cfg <= {cfg_in, cfg[7:1]};
  assign cfg_out = cfg[0];
  wire p0 = p0_in[cfg[1:0]];
  wire p1 = p1_in[cfg[3:2]];
  wire [3:0] lut = cfg[7:4];
  assign o = lut[{p1, p0}] & ~cfg_hold;
  reg q0;
  always @(posedge clk or negedge rst_n) if (!rst_n) q0 <= 1'b0; else q0 <= o;
  assign q = q0;
endmodule

// tt_um_robutler_fabric_core: a 4 x 2 FPGA fabric (FG-TTMICRO8 direct links, 4 choices per LUT input), written by reda-gen-fabric 0.1.0 from the routing graph of
// reda.fabric.arch/1 spec sha256 4dc48c9b652b3ecbe4dfa3f54c893901e929f310d24d7a348deb0a32f55975cf. Generated: do not edit; regenerate from the spec.
// 8 instances of tt_um_robutler_fabric_core_tile, 24 IO sites, 76 configuration bits in one scan chain that runs through the tiles in
// chain order. Bit i of a bitstream shifted in bit 0 first lands where it would in the flat netlist:
// config_map.json says what every bit is. Tile bits live in the tiles; cfg_<i> here are the bits of the IO
// sites and the extra bits. The all-zero configuration closes no combinational loop; cfg_hold = 1 holds every
// LUT output at 0.
module tt_um_robutler_fabric_core (
  input wire [0:0] gclk,
  input wire rst_n,
  input wire cfg_clk,
  input wire cfg_hold,
  input wire cfg_in,
  output wire cfg_out,
  input wire [23:0] io_in,
  output wire [23:0] io_out
);
  wire ch0;
  wire ch1;
  wire ch2;
  wire ch3;
  wire ch4;
  wire ch5;
  wire ch13;
  wire ch21;
  wire ch29;
  wire ch37;
  wire ch38;
  wire ch39;
  wire ch47;
  wire ch55;
  wire ch63;
  wire ch71;
  wire ch72;
  wire ch73;
  wire ch74;
  wire ch75;
  assign cfg_out = ch0;
  (* keep *) reg cfg_0;
  always @(posedge cfg_clk) cfg_0 <= ch1;
  assign ch0 = cfg_0;
  (* keep *) reg cfg_1;
  always @(posedge cfg_clk) cfg_1 <= ch2;
  assign ch1 = cfg_1;
  (* keep *) reg cfg_2;
  always @(posedge cfg_clk) cfg_2 <= ch3;
  assign ch2 = cfg_2;
  (* keep *) reg cfg_3;
  always @(posedge cfg_clk) cfg_3 <= ch4;
  assign ch3 = cfg_3;
  (* keep *) reg cfg_4;
  always @(posedge cfg_clk) cfg_4 <= ch5;
  assign ch4 = cfg_4;
  (* keep *) reg cfg_37;
  always @(posedge cfg_clk) cfg_37 <= ch38;
  assign ch37 = cfg_37;
  (* keep *) reg cfg_38;
  always @(posedge cfg_clk) cfg_38 <= ch39;
  assign ch38 = cfg_38;
  (* keep *) reg cfg_71;
  always @(posedge cfg_clk) cfg_71 <= ch72;
  assign ch71 = cfg_71;
  (* keep *) reg cfg_72;
  always @(posedge cfg_clk) cfg_72 <= ch73;
  assign ch72 = cfg_72;
  (* keep *) reg cfg_73;
  always @(posedge cfg_clk) cfg_73 <= ch74;
  assign ch73 = cfg_73;
  (* keep *) reg cfg_74;
  always @(posedge cfg_clk) cfg_74 <= ch75;
  assign ch74 = cfg_74;
  (* keep *) reg cfg_75;
  always @(posedge cfg_clk) cfg_75 <= cfg_in;
  assign ch75 = cfg_75;
  wire w_X0_Y0_GCLK0;
  wire w_X1_Y1_B0_O;
  wire w_X1_Y1_B0_Q0;
  wire w_X1_Y0_IO0_O;
  wire w_X1_Y0_IO0_I;
  wire w_X1_Y0_IO1_O;
  wire w_X1_Y0_IO1_I;
  wire w_X2_Y1_B0_O;
  wire w_X2_Y1_B0_Q0;
  wire w_X2_Y0_IO0_O;
  wire w_X2_Y0_IO0_I;
  wire w_X2_Y0_IO1_O;
  wire w_X2_Y0_IO1_I;
  wire w_X3_Y1_B0_O;
  wire w_X3_Y1_B0_Q0;
  wire w_X3_Y0_IO0_O;
  wire w_X3_Y0_IO0_I;
  wire w_X3_Y0_IO1_O;
  wire w_X3_Y0_IO1_I;
  wire w_X4_Y1_B0_O;
  wire w_X4_Y1_B0_Q0;
  wire w_X4_Y0_IO0_O;
  wire w_X4_Y0_IO0_I;
  wire w_X4_Y0_IO1_O;
  wire w_X4_Y0_IO1_I;
  wire w_X0_Y1_IO0_O;
  wire w_X0_Y1_IO0_I;
  wire w_X0_Y1_IO1_O;
  wire w_X0_Y1_IO1_I;
  wire w_X1_Y1_CLK;
  wire w_X1_Y2_B0_O;
  wire w_X1_Y2_B0_Q0;
  wire w_X1_Y1_B0_C0;
  wire w_X2_Y1_CLK;
  wire w_X2_Y2_B0_O;
  wire w_X2_Y2_B0_Q0;
  wire w_X2_Y1_B0_C0;
  wire w_X3_Y1_CLK;
  wire w_X3_Y2_B0_O;
  wire w_X3_Y2_B0_Q0;
  wire w_X3_Y1_B0_C0;
  wire w_X4_Y1_CLK;
  wire w_X5_Y1_IO0_O;
  wire w_X4_Y2_B0_O;
  wire w_X4_Y2_B0_Q0;
  wire w_X4_Y1_B0_C0;
  wire w_X5_Y1_IO0_I;
  wire w_X5_Y1_IO1_O;
  wire w_X5_Y1_IO1_I;
  wire w_X0_Y2_IO0_O;
  wire w_X0_Y2_IO0_I;
  wire w_X0_Y2_IO1_O;
  wire w_X0_Y2_IO1_I;
  wire w_X1_Y2_CLK;
  wire w_X1_Y3_IO0_O;
  wire w_X1_Y2_B0_C0;
  wire w_X2_Y2_CLK;
  wire w_X2_Y3_IO0_O;
  wire w_X2_Y2_B0_C0;
  wire w_X3_Y2_CLK;
  wire w_X3_Y3_IO0_O;
  wire w_X3_Y2_B0_C0;
  wire w_X4_Y2_CLK;
  wire w_X5_Y2_IO0_O;
  wire w_X4_Y3_IO0_O;
  wire w_X4_Y2_B0_C0;
  wire w_X5_Y2_IO0_I;
  wire w_X5_Y2_IO1_O;
  wire w_X5_Y2_IO1_I;
  wire w_X1_Y3_IO0_I;
  wire w_X1_Y3_IO1_O;
  wire w_X1_Y3_IO1_I;
  wire w_X2_Y3_IO0_I;
  wire w_X2_Y3_IO1_O;
  wire w_X2_Y3_IO1_I;
  wire w_X3_Y3_IO0_I;
  wire w_X3_Y3_IO1_O;
  wire w_X3_Y3_IO1_I;
  wire w_X4_Y3_IO0_I;
  wire w_X4_Y3_IO1_O;
  wire w_X4_Y3_IO1_I;
  assign w_X0_Y0_GCLK0 = gclk[0];
  assign w_X1_Y0_IO0_O = io_in[0];
  assign w_X1_Y0_IO0_I = 1'b0;
  assign w_X1_Y0_IO1_O = io_in[1];
  assign w_X2_Y0_IO0_O = io_in[2];
  assign w_X2_Y0_IO0_I = 1'b0;
  assign w_X2_Y0_IO1_O = io_in[3];
  assign w_X3_Y0_IO0_O = io_in[4];
  assign w_X3_Y0_IO0_I = 1'b0;
  assign w_X3_Y0_IO1_O = io_in[5];
  assign w_X4_Y0_IO0_O = io_in[6];
  assign w_X4_Y0_IO0_I = 1'b0;
  assign w_X4_Y0_IO1_O = io_in[7];
  assign w_X0_Y1_IO0_O = io_in[8];
  assign w_X0_Y1_IO0_I = 1'b0;
  assign w_X0_Y1_IO1_O = io_in[9];
  assign w_X1_Y1_CLK = w_X0_Y0_GCLK0;
  assign w_X1_Y1_B0_C0 = w_X1_Y1_CLK;
  assign w_X2_Y1_CLK = w_X0_Y0_GCLK0;
  assign w_X2_Y1_B0_C0 = w_X2_Y1_CLK;
  assign w_X3_Y1_CLK = w_X0_Y0_GCLK0;
  assign w_X3_Y1_B0_C0 = w_X3_Y1_CLK;
  assign w_X4_Y1_CLK = w_X0_Y0_GCLK0;
  assign w_X5_Y1_IO0_O = io_in[10];
  assign w_X4_Y1_B0_C0 = w_X4_Y1_CLK;
  assign w_X5_Y1_IO0_I = 1'b0;
  assign w_X5_Y1_IO1_O = io_in[11];
  assign w_X0_Y2_IO0_O = io_in[12];
  assign w_X0_Y2_IO0_I = 1'b0;
  assign w_X0_Y2_IO1_O = io_in[13];
  assign w_X1_Y2_CLK = w_X0_Y0_GCLK0;
  assign w_X1_Y3_IO0_O = io_in[16];
  assign w_X1_Y2_B0_C0 = w_X1_Y2_CLK;
  assign w_X2_Y2_CLK = w_X0_Y0_GCLK0;
  assign w_X2_Y3_IO0_O = io_in[18];
  assign w_X2_Y2_B0_C0 = w_X2_Y2_CLK;
  assign w_X3_Y2_CLK = w_X0_Y0_GCLK0;
  assign w_X3_Y3_IO0_O = io_in[20];
  assign w_X3_Y2_B0_C0 = w_X3_Y2_CLK;
  assign w_X4_Y2_CLK = w_X0_Y0_GCLK0;
  assign w_X5_Y2_IO0_O = io_in[14];
  assign w_X4_Y3_IO0_O = io_in[22];
  assign w_X4_Y2_B0_C0 = w_X4_Y2_CLK;
  assign w_X5_Y2_IO0_I = 1'b0;
  assign w_X5_Y2_IO1_O = io_in[15];
  assign w_X1_Y3_IO0_I = 1'b0;
  assign w_X1_Y3_IO1_O = io_in[17];
  assign w_X2_Y3_IO0_I = 1'b0;
  assign w_X2_Y3_IO1_O = io_in[19];
  assign w_X3_Y3_IO0_I = 1'b0;
  assign w_X3_Y3_IO1_O = io_in[21];
  assign w_X4_Y3_IO0_I = 1'b0;
  assign w_X4_Y3_IO1_O = io_in[23];
  wire [1:0] m0 = {w_X1_Y1_B0_Q0, w_X1_Y1_B0_O};
  assign w_X1_Y0_IO1_I = m0[{cfg_0}];
  wire [1:0] m1 = {w_X2_Y1_B0_Q0, w_X2_Y1_B0_O};
  assign w_X2_Y0_IO1_I = m1[{cfg_1}];
  wire [1:0] m2 = {w_X3_Y1_B0_Q0, w_X3_Y1_B0_O};
  assign w_X3_Y0_IO1_I = m2[{cfg_2}];
  wire [1:0] m3 = {w_X4_Y1_B0_Q0, w_X4_Y1_B0_O};
  assign w_X4_Y0_IO1_I = m3[{cfg_3}];
  wire [1:0] m4 = {w_X4_Y1_B0_Q0, w_X4_Y1_B0_O};
  assign w_X5_Y1_IO1_I = m4[{cfg_4}];
  wire [1:0] m13 = {w_X1_Y1_B0_Q0, w_X1_Y1_B0_O};
  assign w_X0_Y1_IO1_I = m13[{cfg_37}];
  wire [1:0] m14 = {w_X1_Y2_B0_Q0, w_X1_Y2_B0_O};
  assign w_X0_Y2_IO1_I = m14[{cfg_38}];
  wire [1:0] m23 = {w_X4_Y2_B0_Q0, w_X4_Y2_B0_O};
  assign w_X5_Y2_IO1_I = m23[{cfg_71}];
  wire [1:0] m24 = {w_X4_Y2_B0_Q0, w_X4_Y2_B0_O};
  assign w_X4_Y3_IO1_I = m24[{cfg_72}];
  wire [1:0] m25 = {w_X3_Y2_B0_Q0, w_X3_Y2_B0_O};
  assign w_X3_Y3_IO1_I = m25[{cfg_73}];
  wire [1:0] m26 = {w_X2_Y2_B0_Q0, w_X2_Y2_B0_O};
  assign w_X2_Y3_IO1_I = m26[{cfg_74}];
  wire [1:0] m27 = {w_X1_Y2_B0_Q0, w_X1_Y2_B0_O};
  assign w_X1_Y3_IO1_I = m27[{cfg_75}];
  tt_um_robutler_fabric_core_tile t_X4Y1 (
    .clk(w_X4_Y1_B0_C0),
    .rst_n(rst_n),
    .cfg_clk(cfg_clk),
    .cfg_hold(cfg_hold),
    .cfg_in(ch13),
    .cfg_out(ch5),
    .p0_in({w_X4_Y0_IO0_O, w_X4_Y2_B0_O, w_X3_Y1_B0_Q0, w_X4_Y1_B0_Q0}),
    .p1_in({w_X4_Y2_B0_Q0, w_X5_Y1_IO0_O, w_X3_Y1_B0_O, 1'b0}),
    .o(w_X4_Y1_B0_O),
    .q(w_X4_Y1_B0_Q0)
  );
  tt_um_robutler_fabric_core_tile t_X3Y1 (
    .clk(w_X3_Y1_B0_C0),
    .rst_n(rst_n),
    .cfg_clk(cfg_clk),
    .cfg_hold(cfg_hold),
    .cfg_in(ch21),
    .cfg_out(ch13),
    .p0_in({w_X3_Y2_B0_Q0, w_X4_Y1_B0_O, w_X2_Y1_B0_Q0, w_X3_Y1_B0_Q0}),
    .p1_in({w_X3_Y0_IO0_O, w_X3_Y2_B0_O, w_X4_Y1_B0_Q0, w_X2_Y1_B0_O}),
    .o(w_X3_Y1_B0_O),
    .q(w_X3_Y1_B0_Q0)
  );
  tt_um_robutler_fabric_core_tile t_X2Y1 (
    .clk(w_X2_Y1_B0_C0),
    .rst_n(rst_n),
    .cfg_clk(cfg_clk),
    .cfg_hold(cfg_hold),
    .cfg_in(ch29),
    .cfg_out(ch21),
    .p0_in({w_X2_Y2_B0_Q0, w_X3_Y1_B0_O, w_X1_Y1_B0_Q0, w_X2_Y1_B0_Q0}),
    .p1_in({w_X2_Y0_IO0_O, w_X2_Y2_B0_O, w_X3_Y1_B0_Q0, w_X1_Y1_B0_O}),
    .o(w_X2_Y1_B0_O),
    .q(w_X2_Y1_B0_Q0)
  );
  tt_um_robutler_fabric_core_tile t_X1Y1 (
    .clk(w_X1_Y1_B0_C0),
    .rst_n(rst_n),
    .cfg_clk(cfg_clk),
    .cfg_hold(cfg_hold),
    .cfg_in(ch37),
    .cfg_out(ch29),
    .p0_in({w_X1_Y0_IO0_O, w_X1_Y2_B0_O, w_X2_Y1_B0_Q0, w_X1_Y1_B0_Q0}),
    .p1_in({w_X1_Y2_B0_Q0, w_X2_Y1_B0_O, w_X0_Y1_IO0_O, 1'b0}),
    .o(w_X1_Y1_B0_O),
    .q(w_X1_Y1_B0_Q0)
  );
  tt_um_robutler_fabric_core_tile t_X1Y2 (
    .clk(w_X1_Y2_B0_C0),
    .rst_n(rst_n),
    .cfg_clk(cfg_clk),
    .cfg_hold(cfg_hold),
    .cfg_in(ch47),
    .cfg_out(ch39),
    .p0_in({w_X1_Y1_B0_O, w_X1_Y3_IO0_O, w_X2_Y2_B0_Q0, w_X1_Y2_B0_Q0}),
    .p1_in({w_X1_Y1_B0_Q0, w_X2_Y2_B0_O, w_X0_Y2_IO0_O, 1'b0}),
    .o(w_X1_Y2_B0_O),
    .q(w_X1_Y2_B0_Q0)
  );
  tt_um_robutler_fabric_core_tile t_X2Y2 (
    .clk(w_X2_Y2_B0_C0),
    .rst_n(rst_n),
    .cfg_clk(cfg_clk),
    .cfg_hold(cfg_hold),
    .cfg_in(ch55),
    .cfg_out(ch47),
    .p0_in({w_X2_Y1_B0_Q0, w_X3_Y2_B0_O, w_X1_Y2_B0_Q0, w_X2_Y2_B0_Q0}),
    .p1_in({w_X2_Y1_B0_O, w_X2_Y3_IO0_O, w_X3_Y2_B0_Q0, w_X1_Y2_B0_O}),
    .o(w_X2_Y2_B0_O),
    .q(w_X2_Y2_B0_Q0)
  );
  tt_um_robutler_fabric_core_tile t_X3Y2 (
    .clk(w_X3_Y2_B0_C0),
    .rst_n(rst_n),
    .cfg_clk(cfg_clk),
    .cfg_hold(cfg_hold),
    .cfg_in(ch63),
    .cfg_out(ch55),
    .p0_in({w_X3_Y1_B0_Q0, w_X4_Y2_B0_O, w_X2_Y2_B0_Q0, w_X3_Y2_B0_Q0}),
    .p1_in({w_X3_Y1_B0_O, w_X3_Y3_IO0_O, w_X4_Y2_B0_Q0, w_X2_Y2_B0_O}),
    .o(w_X3_Y2_B0_O),
    .q(w_X3_Y2_B0_Q0)
  );
  tt_um_robutler_fabric_core_tile t_X4Y2 (
    .clk(w_X4_Y2_B0_C0),
    .rst_n(rst_n),
    .cfg_clk(cfg_clk),
    .cfg_hold(cfg_hold),
    .cfg_in(ch71),
    .cfg_out(ch63),
    .p0_in({w_X4_Y1_B0_O, w_X4_Y3_IO0_O, w_X3_Y2_B0_Q0, w_X4_Y2_B0_Q0}),
    .p1_in({w_X4_Y1_B0_Q0, w_X5_Y2_IO0_O, w_X3_Y2_B0_O, 1'b0}),
    .o(w_X4_Y2_B0_O),
    .q(w_X4_Y2_B0_Q0)
  );
  assign io_out[0] = w_X1_Y0_IO0_I;
  assign io_out[1] = w_X1_Y0_IO1_I;
  assign io_out[2] = w_X2_Y0_IO0_I;
  assign io_out[3] = w_X2_Y0_IO1_I;
  assign io_out[4] = w_X3_Y0_IO0_I;
  assign io_out[5] = w_X3_Y0_IO1_I;
  assign io_out[6] = w_X4_Y0_IO0_I;
  assign io_out[7] = w_X4_Y0_IO1_I;
  assign io_out[8] = w_X0_Y1_IO0_I;
  assign io_out[9] = w_X0_Y1_IO1_I;
  assign io_out[10] = w_X5_Y1_IO0_I;
  assign io_out[11] = w_X5_Y1_IO1_I;
  assign io_out[12] = w_X0_Y2_IO0_I;
  assign io_out[13] = w_X0_Y2_IO1_I;
  assign io_out[14] = w_X5_Y2_IO0_I;
  assign io_out[15] = w_X5_Y2_IO1_I;
  assign io_out[16] = w_X1_Y3_IO0_I;
  assign io_out[17] = w_X1_Y3_IO1_I;
  assign io_out[18] = w_X2_Y3_IO0_I;
  assign io_out[19] = w_X2_Y3_IO1_I;
  assign io_out[20] = w_X3_Y3_IO0_I;
  assign io_out[21] = w_X3_Y3_IO1_I;
  assign io_out[22] = w_X4_Y3_IO0_I;
  assign io_out[23] = w_X4_Y3_IO1_I;
endmodule
