![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg)

# Programmable logic fabric (8 LUT2 cells)

A Tiny Tapeout GF 26e (GF180MCU) micro tile by Robutler: a small FPGA (field-programmable gate array) of 8 logic
cells (each a 2-input lookup table and a flip-flop) joined by direct neighbour links, configured by a 76-bit scan chain
loaded through `ui_in[7:5]` and read back on `uo_out[7]`. A demo bitstream (a 4-bit counter and an XOR) is included.
See [docs/info.md](docs/info.md).

## Made with the REDA FPGA flow

The fabric, the tile and the demo bitstream all come from one flow, starting from one spec:

1. **Spec.** The fabric is described in the spec `tt-gf-micro8`: a 4 x 2 grid of cells, each a LUT (lookup table)
   with 2 inputs and one flip-flop, direct links between neighbours with 4 choices per LUT input, and an IO ring with
   one input pad and one output pad per tile.
2. **Fabric RTL.** REDA's fabric generator (`reda-gen-fabric`) writes the fabric RTL (`src/fabric.v`) and the
   configuration map (`src/demo/config_map.json`) from the spec.
3. **Layout.** REDA synthesises, places and routes the fabric on gf180mcuD and checks the layout with DRC (design
   rule check) and LVS (layout versus schematic).
4. **User design.** Yosys synthesises the user design (REDA has no synthesis engine of its own). The demo's cells are
   placed by hand in `src/demo/demo.v`, because its counter carry fits this neighbour-only grid only along one path of
   cells. REDA's router (`reda-froute`) routes the design on the chip database REDA's fabric generator writes from the
   same spec.
5. **Bitstream.** REDA's bitstream writer turns the routed design into the 76 configuration bits. REDA's reader turns
   a bitstream back into the configuration, and writing that configuration again gives the same bytes.
6. **Timing.** REDA's static timing analysis (reda-time) checks the tile at the tt, ss and ff corners.

## What is in this repository

| Path | What it is |
|---|---|
| `gds/tt_um_robutler_fabric.gds` | The tile layout: one standard-cell block and the power rows, Metal1 to Metal3 only. |
| `lef/tt_um_robutler_fabric.lef` | The tile abstract: 18 pins on the east edge and the four Metal3 power rows. |
| `gl/tt_um_robutler_fabric.v` | The gate-level netlist of the routed block. |
| `src/project.v` | The tile wrapper: configuration port on `ui_in`, clock gates, pad map. |
| `src/fabric.v` | The fabric, written by REDA's fabric generator. |
| `src/demo/` | The demo design, REDA's routes and the routed netlist, the configuration map, the bitstream and their checksums. |
| `test/` | cocotb tests for the RTL and the gate-level netlist. `test/sdf/` holds the cell delays at the tt, ss and ff corners from REDA's timing analysis, used when the gate-level test is built with `SDF` defined. |

The layout, the abstract and the netlist were made with REDA (synthesis, placement, routing, DRC and LVS) on
gf180mcuD, and are published by the `custom_gds` workflow as they are. Checks on the published layout: REDA LVS
against the gate-level netlist (match) and Tiny Tapeout's precheck (13 of 13).
