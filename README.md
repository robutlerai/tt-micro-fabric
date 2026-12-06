![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg)

# Programmable logic fabric (8 LUT2 cells)

A Tiny Tapeout GF 26e (GF180MCU) micro tile by Robutler: a small FPGA (field-programmable gate array) of 8 logic
cells, each a 2-input lookup table and a flip-flop, joined by direct neighbour links and configured by a 76-bit scan
chain that is loaded through `ui_in[7:5]` and read back on `uo_out[7]`. See [docs/info.md](docs/info.md).

## What is in this repository

| Path | What it is |
|---|---|
| `gds/tt_um_robutler_fabric.gds` | The tile layout: one standard-cell block and the power rows, Metal1 to Metal3 only. |
| `lef/tt_um_robutler_fabric.lef` | The tile abstract: 18 pins on the east edge and the four Metal3 power rows. |
| `gl/tt_um_robutler_fabric.v` | The gate-level netlist of the routed block. |
| `src/project.v` | The tile wrapper: configuration port on `ui_in`, clock gates, pad map. |
| `src/fabric.v` | The fabric: one logic-cell tile module placed 8 times, 24 IO sites and the 76-bit configuration chain that runs through the tiles. |
| `src/demo/` | The demo design (a 4-bit counter and an XOR), its routing and routed netlist, the configuration map, the bitstream and their checksums. |
| `example/` | The first design of the docs: its source, its configuration listing, its bitstream, and `make_bit.py`, which turns a listing into a bitstream. |
| `test/` | cocotb tests for the RTL and the gate-level netlist. `test/sdf/` holds the cell delays at the tt, ss and ff corners, used when the gate-level test is built with `SDF` defined. |
| `docs/` | The datasheet page and its figures (the block diagrams also as SVG). |

The fabric, the layout, the abstract, the netlist and the demo bitstream were made with REDA on gf180mcuD, and the
layout is published by the `custom_gds` workflow as it is. Checks on the published layout: LVS against the
gate-level netlist (match) and Tiny Tapeout's precheck (13 of 13). The cocotb tests pass in RTL and at gate level,
with unit delays and with the SDF delays of the tt, ss and ff corners.
