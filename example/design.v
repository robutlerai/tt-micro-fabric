// SPDX-FileCopyrightText: 2026 Robutler
// SPDX-License-Identifier: Apache-2.0
//
// The example design of docs/info.md ("A first design"): what the bitstream example.bit makes the fabric do. This file
// describes the behaviour for a reader and for comparison; it is not part of the tile. example.cfg is the same design
// mapped by hand onto three logic cells, and make_bit.py turns that listing into example.bit.
//
//   uo_out[1:0]  a 2-bit counter on clk, cleared by rst_n (count[0] on uo_out[0])
//   uo_out[4]    ui_in[0] AND ui_in[1]
//   every other uo_out pin stays 0
module example (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       a,      // ui_in[0]
    input  wire       b,      // ui_in[1]
    output reg  [1:0] count,  // uo_out[1:0]
    output wire       y       // uo_out[4]
);
  always @(posedge clk or negedge rst_n)
    if (!rst_n) count <= 2'd0;
    else count <= count + 2'd1;
  assign y = a & b;
endmodule
