/*
 * Copyright (c) 2026 Robutler
 * SPDX-License-Identifier: Apache-2.0
 *
 * tt_um_robutler_fabric: a small programmable logic fabric (an FPGA) on a Tiny Tapeout micro tile.
 *
 * The fabric (fabric.v, module tt_um_robutler_fabric_core) is written by REDA's fabric generator from the spec
 * tt-gf-micro8: 8 logic cells on a 4 x 2 grid, each a 2-input lookup table (LUT2) and a flip-flop, joined by direct
 * links: every LUT input is a 4-way multiplexer over the cell's own flip-flop, the outputs of the cells beside it and
 * the input pads beside it, and every output pad chooses the LUT or the flip-flop of the cell beside it. Its
 * configuration is 76 bits in one scan chain of flip-flops. A design is synthesised for it by Yosys and placed and
 * routed by REDA's placer and router on REDA's chip database of the fabric, and REDA's bitstream writer turns the
 * routes into the 76 bits (src/demo holds the demo's bitstream, its routes, its routed netlist and the configuration
 * map).
 *
 * Pins (micro tile: clk, rst_n, ui_in, uo_out only). The host changes ui_in only while the clock it acts on is low.
 *   ui_in[7]  cfg_en: 1 = configure. The fabric's clock stops, cfg_clk shifts the chain, uo_out[7] shows its tail.
 *   ui_in[6]  cfg_clk: each rising edge while cfg_en is 1 shifts cfg_data into the chain (bit 0 of the bitstream
 *             first; after 76 edges bit i sits in chain place i).
 *   ui_in[5]  cfg_data.
 *   uo_out[7] while cfg_en is 1: the chain's tail (read-back: shifting again brings the loaded bits out, bit 0 first).
 * When cfg_en is 0 the fabric runs on clk and its pads are:
 *   inputs  ui_in[0] (two sites), ui_in[1] (two sites), ui_in[2] (two sites), ui_in[3] (two sites), ui_in[4],
 *           ui_in[5], ui_in[6], and clk (also the fabric's global clock);
 *   outputs uo_out[7:0], each the output pad of one cell (the map is below and in docs/info.md).
 * rst_n low clears the fabric's flip-flops (not the configuration). While cfg_en is 1 every LUT output is held at 0
 * (cfg_hold), so no configuration the chain passes through while shifting can close a loop and oscillate.
 *
 * Clock gates: each is a latch that follows its enable while its clock is low, and an AND: the fabric clock runs
 * while cfg_en is 0, the chain clock while cfg_en is 1, and neither can be cut into a glitch by cfg_en changing.
 */
`default_nettype none

module tt_um_robutler_fabric (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire       clk,
    input  wire       rst_n
);

  wire cfg_en   = ui_in[7];
  wire cfg_clk  = ui_in[6];
  wire cfg_data = ui_in[5];

  // Chain clock: cfg_clk while cfg_en is 1.
  reg cfg_gate;
  always @(*) if (!cfg_clk) cfg_gate = cfg_en;
  wire cfg_gclk = cfg_clk & cfg_gate;

  // Fabric clock: clk while cfg_en is 0.
  reg run_gate;
  always @(*) if (!clk) run_gate = ~cfg_en;
  wire fclk = clk & run_gate;

  // The fabric's 24 IO sites (site order of the generator: rows of IO tiles bottom to top, left to right; per tile
  // site 0 is an input pad and site 1 an output pad). Index: tile, pad.
  //   0/1  X1Y0   2/3  X2Y0   4/5  X3Y0   6/7  X4Y0     (bottom row)
  //   8/9  X0Y1  10/11 X5Y1  12/13 X0Y2  14/15 X5Y2     (left and right)
  //  16/17 X1Y3  18/19 X2Y3  20/21 X3Y3  22/23 X4Y3     (top row)
  wire [23:0] io_in;
  wire [23:0] io_out;
  assign io_in = {
      1'b0, ui_in[3],   // 23 22  X4Y3
      1'b0, ui_in[2],   // 21 20  X3Y3
      1'b0, ui_in[1],   // 19 18  X2Y3
      1'b0, ui_in[0],   // 17 16  X1Y3
      1'b0, clk,        // 15 14  X5Y2
      1'b0, ui_in[6],   // 13 12  X0Y2
      1'b0, ui_in[5],   // 11 10  X5Y1
      1'b0, ui_in[1],   //  9  8  X0Y1
      1'b0, ui_in[4],   //  7  6  X4Y0
      1'b0, ui_in[3],   //  5  4  X3Y0
      1'b0, ui_in[2],   //  3  2  X2Y0
      1'b0, ui_in[0]    //  1  0  X1Y0
  };

  wire cfg_out;

  tt_um_robutler_fabric_core core (
      .gclk   (fclk),
      .rst_n  (rst_n),
      .cfg_clk(cfg_gclk),
      .cfg_hold(cfg_en),
      .cfg_in (cfg_data),
      .cfg_out(cfg_out),
      .io_in  (io_in),
      .io_out (io_out)
  );

  // Output pads: uo_out[0] X4Y3, [1] X3Y3, [2] X2Y0, [3] X4Y0, [4] X1Y0, [5] X0Y2, [6] X2Y3, [7] X5Y1.
  assign uo_out = {cfg_en ? cfg_out : io_out[11], io_out[19], io_out[13], io_out[1], io_out[7], io_out[3],
                   io_out[21], io_out[23]};

endmodule
