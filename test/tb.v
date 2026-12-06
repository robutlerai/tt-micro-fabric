`default_nettype none
`timescale 1ns / 1ps

/* The testbench instantiates the tile and gives test.py its pins. A micro tile has only clk, rst_n, ui_in, uo_out. */
module tb ();

  initial begin
    $dumpfile("tb.fst");
    $dumpvars(0, tb);
    #1;
  end

  reg clk;
  reg rst_n;
  reg [7:0] ui_in;
  wire [7:0] uo_out;
`ifdef GL_TEST
  wire VPWR = 1'b1;
  wire VGND = 1'b0;
`endif

  tt_um_robutler_fabric user_project (
`ifdef GL_TEST
      .VPWR(VPWR),
      .VGND(VGND),
`endif
      .ui_in (ui_in),
      .uo_out(uo_out),
      .clk   (clk),
      .rst_n (rst_n)
  );

`ifdef SDF
  // Gate level with delays (not used by the Tiny Tapeout CI run, which is functional): reda-time's SDF of the hardened block
  // at one corner. The cfg-mode file first, then the run-mode file over it: each mode's file leaves out the arcs its
  // constants disable, so the union carries every arc either mode can exercise (an arc both modes disable keeps the
  // library model's 1 ns default and cannot change an output in either mode).
  initial begin
    $sdf_annotate(`SDF_CFG, user_project.u_blk);
    $sdf_annotate(`SDF_RUN, user_project.u_blk);
  end
`endif

endmodule
