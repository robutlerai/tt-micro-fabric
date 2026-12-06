![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg)

# Programmable logic fabric (8 LUT2 cells)

A Tiny Tapeout GF 26e (GF180MCU) micro tile by Robutler: a small FPGA of 8 logic cells (each a 2-input lookup table
and a flip-flop) joined by direct neighbour links, configured by a 76-bit scan chain loaded through `ui_in[7:5]` and
read back on `uo_out[7]`. A demo bitstream (a 4-bit counter and an XOR) is included. See [docs/info.md](docs/info.md).

## What is in this repository

| Path | What it is |
|---|---|
| `gds/tt_um_robutler_fabric.gds` | The tile layout: one standard-cell block and the power rows, Metal1 to Metal3 only. |
| `lef/tt_um_robutler_fabric.lef` | The tile abstract: 18 pins on the east edge and the four Metal3 power rows. |
| `gl/tt_um_robutler_fabric.v` | The gate-level netlist of the routed block. |
| `src/project.v` | The tile wrapper: configuration port on `ui_in`, clock gates, pad map. |
| `src/fabric.v` | The fabric, written by REDA's fabric generator. |
| `src/demo/` | The demo design, its routed netlist, the configuration map, the bitstream and their checksums. |
| `test/` | cocotb tests for the RTL and the gate-level netlist. `test/sdf/` holds the cell delays at the tt, ss and ff corners from REDA's timing analysis, used when the gate-level test is built with `SDF` defined. |

The layout, the abstract and the netlist were made with REDA (synthesis, placement, routing, DRC and LVS) on
gf180mcuD, and are published by the `custom_gds` workflow as they are. Checks on the published layout: REDA LVS
against the gate-level netlist (match) and Tiny Tapeout's precheck (13 of 13).
