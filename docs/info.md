<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This tile is a small FPGA (field-programmable gate array): eight logic cells whose functions and connections are set
by a 76-bit configuration that the host shifts in through three input pins and can read back on one output pin. The
fabric, its configuration map, the demo design and the demo bitstream come from REDA's fabric generator and
toolchain, and the tile was designed and laid out in REDA (synthesis, placement, routing, DRC (design rule check) and
LVS (layout versus schematic)).

### Made with the REDA FPGA flow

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

### The fabric

- **8 logic cells on a 4 x 2 grid** (columns X1 to X4, rows Y1 and Y2), inside a ring of 12 IO tiles. Each IO tile
  has one input pad and one output pad.
- **Each cell** is a LUT2 (a 2-input lookup table: a 4-bit truth table) and a D flip-flop. The flip-flop stores the
  LUT output on the rising edge of the fabric clock and is cleared by `rst_n`.
- **Each LUT input** is a 4-way multiplexer that picks one of: the cell's own flip-flop, the outputs of the cells next
  to it, or the input pads next to it.
- **Each output pad** picks the LUT output or the flip-flop output of the cell next to it.
- There is no switch box: a signal reaches only a neighbouring cell or pad. Longer paths go through LUTs.

The configuration is 76 bits: 16 LUT-input selects of 2 bits (32), 12 output-pad selects of 1 bit (12) and 8 truth
tables of 4 bits (32). It is held in one scan chain of 76 flip-flops. `src/demo/config_map.json` gives the meaning of
every bit (which multiplexer or truth table, and which of its inputs or entries).

Two clock gates, each a latch and an AND gate, separate the two modes. While `cfg_en` is 0 the fabric runs on `clk`
and the chain is frozen. While `cfg_en` is 1 the fabric clock is stopped, `cfg_clk` shifts the chain, and every LUT
output is held at 0, so no configuration the chain passes through while shifting can close a combinational loop and
oscillate.

### Pins

The host changes a pin only while the clock that acts on it is low: `ui_in[5]` while `cfg_clk` is low, and `ui_in[7]`
while both `clk` and `cfg_clk` are low.

| Pin | While `cfg_en` = 1 (configuring) | While `cfg_en` = 0 (running) |
|---|---|---|
| `ui_in[0]` | | fabric input, pads X1Y0 and X1Y3 (demo: a) |
| `ui_in[1]` | | fabric input, pads X0Y1 and X2Y3 (demo: b) |
| `ui_in[2]` | | fabric input, pads X2Y0 and X3Y3 |
| `ui_in[3]` | | fabric input, pads X3Y0 and X4Y3 |
| `ui_in[4]` | | fabric input, pad X4Y0 |
| `ui_in[5]` | `cfg_data` | fabric input, pad X5Y1 |
| `ui_in[6]` | `cfg_clk` (rising edge shifts) | fabric input, pad X0Y2 |
| `ui_in[7]` | `cfg_en` = 1 | `cfg_en` = 0 |
| `clk` | (stopped inside the fabric) | fabric clock; also a fabric input at pad X5Y2 |
| `rst_n` | | low clears the 8 cell flip-flops (not the configuration) |
| `uo_out[0]` | | output pad X4Y3 (demo: count bit 0) |
| `uo_out[1]` | | output pad X3Y3 (demo: count bit 1) |
| `uo_out[2]` | | output pad X2Y0 (demo: count bit 2) |
| `uo_out[3]` | | output pad X4Y0 (demo: count bit 3) |
| `uo_out[4]` | | output pad X1Y0 (demo: a XOR b) |
| `uo_out[5]` | | output pad X0Y2 |
| `uo_out[6]` | | output pad X2Y3 |
| `uo_out[7]` | chain tail (read-back) | output pad X5Y1 |

## How to test

### Loading a bitstream

A bitstream file (`.bit`) is 44 bytes of header followed by the bits: 8 bytes `REDAFB01`, the number of bits as a
little-endian 32-bit integer (76), and the 32-byte SHA-256 of the fabric spec. Bit i of the configuration is bit
(i mod 8) of byte 44 + i / 8, least significant bit first.

1. Hold `clk` low. Set `ui_in` = `0x80` (`cfg_en` = 1, `cfg_clk` = 0).
2. For i = 0 to 75: set `ui_in[5]` to bit i with `ui_in[6]` = 0, then raise `ui_in[6]` to 1. Bit 0 goes in first.
   After 76 rising edges bit i is in chain place i.
3. Read-back (optional): keep `cfg_en` = 1. `uo_out[7]` shows chain place 0. Shift the same 76 bits in again as in
   step 2 and read `uo_out[7]` before each rising edge: it gives bits 0, 1, ..., 75 of what was loaded, and the chain
   ends up holding the same configuration.
4. Set `ui_in[6]` = 0, then `ui_in` = `0x00` while `clk` is low (`cfg_en` = 0).
5. Pulse `rst_n` low to clear the cell flip-flops. The fabric now runs on `clk`.

In Python, with `set_ui(value)` and `get_uo()` driving the pins:

```python
def load(bits, read_back=False):
    set_ui(0x80)
    seen = []
    for b in bits:
        seen.append((get_uo() >> 7) & 1)
        set_ui(0x80 | (b << 5))
        set_ui(0x80 | (b << 5) | 0x40)
    set_ui(0x80)
    return seen  # equal to bits when the chain already held bits

raw = open("demo.bit", "rb").read()
n = int.from_bytes(raw[8:12], "little")
bits = [(raw[44 + i // 8] >> (i % 8)) & 1 for i in range(n)]
load(bits)
assert load(bits) == bits
set_ui(0x00)
```

Our tests run every pin step at 50 ns (a 10 MHz `cfg_clk`). Any slower rate works.

### The demo

`src/demo/demo.bit` (SHA-256 `a2c10278762a68271a1efcd8c6c3acb6b998bb81d0b1e33b75948ad29dc357d1`) programs:

- a 4-bit counter on `clk`, on `uo_out[3:0]` (bit 0 on `uo_out[0]`), cleared by `rst_n`;
- `uo_out[4]` = `ui_in[0]` XOR `ui_in[1]`, combinational.

It uses 7 of the 8 LUTs and 4 of the 8 flip-flops. `src/demo/demo.v` is the source, with every cell placed on its
site by hand. Yosys synthesises it, REDA's router routes it on REDA's chip database of this fabric, and REDA's
bitstream writer turns REDA's routes into the 76 bits; REDA's reader turns the bitstream back into the same
configuration. `src/demo/routes.txt` is REDA's routing, `routed.json` the routed netlist, `demo.cfg` a readable
listing of the configuration, and `SHA256SUMS` the checksums of these files.

To check the demo: load `demo.bit`, release `cfg_en`, pulse `rst_n`, then give `clk` edges. The count on
`uo_out[3:0]` goes up by one on every rising edge and wraps after 15. Toggle `ui_in[0]` and `ui_in[1]` and watch
`uo_out[4]`.

### Results from our own simulation and timing analysis

All numbers below come from our simulations of this tile and from REDA's static timing analysis (reda-time) of the
REDA-routed netlist. The tile has not been measured on silicon. Corners: tt is 25 C, 3.3 V; ss is 125 C, 3.0 V; ff
is -40 C, 3.6 V.

Simulation (cocotb with Icarus Verilog). RTL is the source; GL is the gate-level netlist from the routed layout;
GL + SDF adds the cell delays reda-time computed for that corner.

| Check | RTL | GL | GL + SDF tt | GL + SDF ss | GL + SDF ff |
|---|---|---|---|---|---|
| Load and read back the demo bitstream | 76 of 76 bits | 76 of 76 | 76 of 76 | 76 of 76 | 76 of 76 |
| Demo, 40 clock cycles with random inputs, against a model | 0 differ | 0 differ | 0 differ | 0 differ | 0 differ |
| One configuration bit flipped (3 bits tried, one at a time) | 3 of 3 seen | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 |
| Load stopped half way at a configuration that would loop | 0 nets toggle | 0 | 0 | 0 | 0 |
| `clk` rising edge to `uo_out[0]` | | | 2.8 ns | 5.7 ns | 1.6 ns |

In RTL every one of the 76 bits was also flipped in turn: 4 flips close a LUT loop and are caught before simulation,
53 of the other 72 change the demo's outputs, and the 19 that do not all belong to resources the demo does not use.

Timing (reda-time), with the demo configuration loaded, `clk` at 10 MHz, inputs changing half a period after the
rising edge, outputs read at the next rising edge. Worst slack in ns:

| Mode | Check | tt | ss | ff |
|---|---|---|---|---|
| Running (`clk` 100 ns) | setup | 46.89 | 43.71 | 48.24 |
| Running | hold | 2.31 | 4.57 | 1.32 |
| Configuring (`cfg_clk` 1000 ns) | setup | 503.45 | 506.41 | 502.14 |
| Configuring | hold | 0.91 | 1.87 | 0.50 |

The longest path of the demo, from `ui_in[0]` through the programmed LUTs to `uo_out[4]`, is 3.1 ns (tt), 6.3 ns
(ss) and 1.8 ns (ff). These delays use the cells' input pin loads only: **no wire resistance or capacitance was
extracted**, so real paths are somewhat slower. They hold for the demo configuration; another bitstream uses
different paths.

### Layout

The tile is a micro tile, 151.20 x 66.64 um, with 246 logic cells of the GF180MCU 7-track 3.3 V standard-cell
library (76 of them the configuration chain; 7,929 um2 of logic, 87.5 % of the core rows) plus well taps and fill,
routed on Metal1 to Metal3. It passes the Tiny Tapeout precheck
(13 of 13 checks, antenna included) and REDA's LVS against the gate-level netlist.

## External hardware

None. Any controller that can drive `ui_in` and read `uo_out` loads a bitstream.
