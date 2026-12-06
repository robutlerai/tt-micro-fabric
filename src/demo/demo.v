/*
 * Copyright (c) 2026 Robutler
 * SPDX-License-Identifier: Apache-2.0
 *
 * The demo design compiled for the fabric: a 4-bit counter on clk (count on uo_out[3:0]: bit 0 on uo_out[0]) and
 * y = ui_in[0] XOR ui_in[1] on uo_out[4]. Yosys reads it, REDA's router (reda-froute) routes it on the chip database
 * REDA's fabric generator writes for this fabric, and REDA's bitstream writer makes demo.bit from REDA's routes.
 *
 * Every cell is written as one of the fabric's own cells, a LUT2 (LUT, its INIT the truth table, I0 the low address
 * bit) or a flip-flop (DFF), and placed by hand on a site (BEL). WHY: on a grid joined only to its four neighbours, a
 * LUT2 cannot read two signals from two cells that are themselves neighbours (no cell is beside both), so the textbook
 * carry c2 = q1 & q0 has no place. The carry is taken from ONE cell instead: with n1 = q1 ^ q0 (that cell's LUT) and q1
 * (its flip-flop), c2 = q1 & ~n1, and likewise c3 = q2 & ~n2. The six cells form a path on the grid, each reading its
 * own state and the cell before it. The pads are pinned to the sites the tile wires them to (pins.tsv).
 */
`default_nettype none

module demo (
    (* BEL = "X1Y0/IO0" *) input  wire a0,   // ui_in[0]
    (* BEL = "X0Y1/IO0" *) input  wire a1,   // ui_in[1]
    (* BEL = "X5Y2/IO0" *) input  wire clk,
    (* BEL = "X4Y3/IO1" *) output wire q0,   // uo_out[0]
    (* BEL = "X3Y3/IO1" *) output wire q1,   // uo_out[1]
    (* BEL = "X2Y0/IO1" *) output wire q2,   // uo_out[2]
    (* BEL = "X4Y0/IO1" *) output wire q3,   // uo_out[3]
    (* BEL = "X1Y0/IO1" *) output wire y     // uo_out[4]
);
  wire n0, n1, n2, n3, c2, c3;

  // bit 0 at X4Y2: n0 = ~q0
  (* BEL = "X4Y2/B0.LUT" *) LUT #(.INIT(4'b0101)) l0 (.I0(q0), .O(n0));
  (* BEL = "X4Y2/B0.FF0" *) DFF f0 (.D(n0), .C(clk), .Q(q0));
  // bit 1 at X3Y2: n1 = q1 ^ q0
  (* BEL = "X3Y2/B0.LUT" *) LUT #(.INIT(4'b0110)) l1 (.I0(q1), .I1(q0), .O(n1));
  (* BEL = "X3Y2/B0.FF0" *) DFF f1 (.D(n1), .C(clk), .Q(q1));
  // carry into bit 2 at X2Y2: c2 = q1 & ~n1 (= q1 & q0)
  (* BEL = "X2Y2/B0.LUT" *) LUT #(.INIT(4'b0010)) k2 (.I0(q1), .I1(n1), .O(c2));
  // bit 2 at X2Y1: n2 = q2 ^ c2
  (* BEL = "X2Y1/B0.LUT" *) LUT #(.INIT(4'b0110)) l2 (.I0(q2), .I1(c2), .O(n2));
  (* BEL = "X2Y1/B0.FF0" *) DFF f2 (.D(n2), .C(clk), .Q(q2));
  // carry into bit 3 at X3Y1: c3 = q2 & ~n2 (= q2 & q1 & q0)
  (* BEL = "X3Y1/B0.LUT" *) LUT #(.INIT(4'b0010)) k3 (.I0(q2), .I1(n2), .O(c3));
  // bit 3 at X4Y1: n3 = q3 ^ c3
  (* BEL = "X4Y1/B0.LUT" *) LUT #(.INIT(4'b0110)) l3 (.I0(q3), .I1(c3), .O(n3));
  (* BEL = "X4Y1/B0.FF0" *) DFF f3 (.D(n3), .C(clk), .Q(q3));

  // y = a0 ^ a1 at X1Y1, the cell beside both pads
  (* BEL = "X1Y1/B0.LUT" *) LUT #(.INIT(4'b0110)) lx (.I0(a0), .I1(a1), .O(y));
endmodule
