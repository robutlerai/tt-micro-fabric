<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This tile is a small FPGA (field-programmable gate array): eight logic cells whose functions and connections are set
by a 76-bit configuration. The host shifts the configuration in through three input pins and can read it back on one
output pin. Once configured, the fabric runs on `clk`, with the other input pins as its inputs and all eight output
pins as its outputs.

![Block diagram of the tile: the configuration port on ui_in, the two clock gates, the fabric core with its scan chain and logic cells, and the output pins](tile-block-diagram.png)

The tile has three parts:

- **The configuration port.** `ui_in[7]` is `cfg_en`, `ui_in[6]` is `cfg_clk` and `ui_in[5]` is `cfg_data`. While
  `cfg_en` is 1, each rising edge of `cfg_clk` shifts `cfg_data` into a scan chain of 76 flip-flops, and `uo_out[7]`
  shows the chain's last place, so the host can read the configuration back.
- **Two clock gates**, each a latch and an AND gate. The chain clock runs only while `cfg_en` is 1 and the fabric
  clock only while `cfg_en` is 0. Each latch passes its enable only while its clock is low, so a change of `cfg_en`
  never cuts a clock pulse short.
- **The fabric core**: the 8 logic cells, a ring of 12 IO tiles, and the scan chain that configures them. While
  `cfg_en` is 1 every LUT output is held at 0 (`cfg_hold`), so no configuration the chain passes through while
  shifting can close a combinational loop and oscillate.

### The fabric

![The fabric: 8 logic cells on a 4 by 2 grid, the 12 IO tiles around them, the neighbour links and the tile pin on every pad](fabric-block-diagram.png)

- **8 logic cells on a 4 x 2 grid** (columns X1 to X4, rows Y1 and Y2), inside a ring of 12 IO tiles. Each IO tile
  has one input pad and one output pad. The diagram names the tile pin wired to every pad: `ui_in[0]` to
  `ui_in[3]` each drive two input pads, on opposite sides of the grid.
- **Each LUT input** is a 4-way multiplexer that picks one of: the cell's own flip-flop, the outputs of the cells next
  to it, or the input pad next to it. Four of the 16 LUT-input multiplexers offer a constant 0 as one of their four
  choices.
- **Each output pad** picks the LUT output or the flip-flop output of the cell next to it.
- There is no switch box: a signal reaches only a neighbouring cell or pad. A longer path goes through LUTs that pass
  their input on (table 10 passes `I0`, table 12 passes `I1`).

The configuration is 76 bits: 16 LUT-input selects of 2 bits (32), 12 output-pad selects of 1 bit (12) and 8 truth
tables of 4 bits (32). `src/demo/config_map.json` gives the meaning of every bit: for each multiplexer, its
configuration bits and its inputs in select order; for each LUT, the bits of its truth table.

### The logic cell

![One logic cell: two 4-way input selects, the LUT2 and its truth table, the hold gate, and the flip-flop](logic-cell.png)

Each cell is a LUT2 (a 2-input lookup table) and a D flip-flop:

- The two input selects pick `I0` and `I1`. Each takes 2 configuration bits.
- The LUT is a 4-bit truth table T. Its output is T[I1 * 2 + I0], so bit a of the table is the output for address a.
  Examples: 8 is `I0 AND I1`, 14 is `I0 OR I1`, 6 is `I0 XOR I1`, 5 is `NOT I0`.
- The flip-flop stores the LUT output on every rising edge of the fabric clock and is cleared while `rst_n` is low.
  Both the LUT output (O) and the flip-flop output (Q) go to the neighbouring cells' input selects and to the output
  pads, so a design uses a cell as logic, as a register, or both.

### Layout

![Layout of the tile from the submitted GDS: the eight logic-cell tiles on a 4 by 2 grid, the strip of global logic along the bottom and east edges, power rows and pins](layout-annotated.png)

The tile as drawn, 151.20 x 66.64 um, rendered from the submitted GDS. The fabric is laid out as an array of eight
identical tiles, one per logic cell, on a regular 4 x 2 grid of 34.16 x 27.44 um each, in the same positions as the
cells in the fabric diagram. Each tile holds everything its cell is made of: its 8 configuration bits of the scan
chain, the two input selects, the LUT, the hold gate and the cell flip-flop, 24 standard cells placed the same way in
all eight tiles. In shift order the chain passes the top row from X4Y2 to X1Y2, then the bottom row from X1Y1 to X4Y1,
8 bits in each tile. The strip along the bottom and east edges (dashed) holds the logic that belongs to no cell: the
12 configuration bits and output selects of the IO tiles and the two clock gates. Each standard cell is traced in the
colour of its tile. The four Metal3 rows carry VPWR and VGND; the 18 pins are on the east edge.

The tile uses 238 logic cells of the GF180MCU 7-track 3.3 V standard-cell library (7,887 um2 of logic, 87.0 % of the
core rows: 830 um2 in each logic-cell tile and 1,249 um2 in the strip) plus well taps and fill, routed on Metal1 to
Metal3.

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
def load(bits):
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

`src/demo/demo.bit` programs:

- a 4-bit counter on `clk`, on `uo_out[3:0]` (bit 0 on `uo_out[0]`), cleared by `rst_n`;
- `uo_out[4]` = `ui_in[0]` XOR `ui_in[1]`, combinational.

Its SHA-256 is:

`a2c10278762a68271a1efcd8c6c3acb6b998bb81d0b1e33b75948ad29dc357d1`

It uses 7 of the 8 LUTs and 4 of the 8 flip-flops. The carries into bits 2 and 3 take one LUT each: a cell reads only
its neighbours, and no cell is next to both of the cells that hold bits 0 and 1, so the carry is computed from one
cell's two outputs (q1 AND NOT (q1 XOR q0), which equals q1 AND q0). In `src/demo/`, `demo.v` is the Verilog source,
`routes.txt` the routing (which multiplexer input every connection uses), `routed.json` the placed and routed
netlist, `demo.cfg` a readable listing of the configuration (the same format as in the next section) and
`SHA256SUMS` the checksums of these files.

To check the demo: load `demo.bit`, release `cfg_en`, pulse `rst_n`, then give `clk` edges. The count on
`uo_out[3:0]` goes up by one on every rising edge and wraps after 15. Toggle `ui_in[0]` and `ui_in[1]` and watch
`uo_out[4]`.

### A first design

This walkthrough maps a small design onto the fabric by hand, so every one of the 76 bits is visible. The files are
in `example/`, and the result is `example/example.bit`.

**1. What it should do.** A 2-bit counter on `uo_out[1:0]`, and `uo_out[4]` = `ui_in[0]` AND `ui_in[1]`
(`example/design.v`):

```verilog
always @(posedge clk or negedge rst_n)
  if (!rst_n) count <= 2'd0;
  else count <= count + 2'd1;
assign y = a & b;   // a = ui_in[0], b = ui_in[1]
```

**2. Pick cells next to the pins.** From the pin table and the fabric diagram:

- `uo_out[0]` is the output pad of IO tile X4Y3, which shows cell X4Y2. Cell X4Y2 holds count bit 0.
- `uo_out[1]` is the output pad of X3Y3, which shows cell X3Y2. Cell X3Y2 holds count bit 1, and X4Y2 is its
  neighbour, so it can read bit 0.
- `uo_out[4]` is the output pad of X1Y0, which shows cell X1Y1. Cell X1Y1 computes the AND. `ui_in[0]` reaches it
  through input pad X1Y0 and `ui_in[1]` through input pad X0Y1.

**3. Find each select's code.** `src/demo/config_map.json` lists every multiplexer's inputs in select order. For
example, the `I0` select of X1Y1 (`X1/Y1/B0_P0`) has the inputs X1Y1's flip-flop, X2Y1's flip-flop, X1Y2's LUT and
input pad X1Y0, so input pad X1Y0 is code 3.

| Cell | `I0` | `I1` | Truth table | Output pad |
|---|---|---|---|---|
| X4Y2 (count bit 0) | code 0: own flip-flop | not used | 5 = `NOT I0` | X4Y3 shows Q (`uo_out[0]`) |
| X3Y2 (count bit 1) | code 0: own flip-flop | code 1: X4Y2's flip-flop | 6 = `I0 XOR I1` | X3Y3 shows Q (`uo_out[1]`) |
| X1Y1 (AND) | code 3: input pad X1Y0 | code 1: input pad X0Y1 | 8 = `I0 AND I1` | X1Y0 shows O (`uo_out[4]`) |

A truth table's bit a is the output for a = I1 * 2 + I0. `NOT I0` is 1 for a = 0 and a = 2, which is 0b0101 = 5.

**4. Write the listing.** `example/example.cfg` holds one line per setting. Everything it does not name stays 0, so
the other five cells output 0 and the other output pins stay 0:

```text
mux  X4/Y2/B0_P0  0  X4/Y2/B0_Q0
lut  X4/Y2/B0.LUT 5
mux  X3/Y2/B0_P0  0  X3/Y2/B0_Q0
mux  X3/Y2/B0_P1  1  X4/Y2/B0_Q0
lut  X3/Y2/B0.LUT 6
mux  X1/Y1/B0_P0  3  X1/Y0/IO0_O
mux  X1/Y1/B0_P1  1  X0/Y1/IO0_O
lut  X1/Y1/B0.LUT 8
mux  X4/Y3/IO1_I  1  X4/Y2/B0_Q0
mux  X3/Y3/IO1_I  1  X3/Y2/B0_Q0
mux  X1/Y0/IO1_I  0  X1/Y1/B0_O
```

The last column names the source that the code selects. The script checks it against the configuration map, so a
wrong code stops with an error. Avoid a combinational loop: a LUT must not read, through its selects, a LUT that
reads it back. A flip-flop output (Q) is always a safe source.

**5. Make the bitstream.**

```sh
python3 example/make_bit.py example/example.cfg example/example.bit
```

It prints the 76 bits, 11 of them set. The same script turns `src/demo/demo.cfg` into a file byte-equal to
`src/demo/demo.bit`.

**6. Load it and check it.** Load `example.bit` as in "Loading a bitstream", set `ui_in` = `0x00` and pulse `rst_n`.
Each rising `clk` edge steps `uo_out[1:0]` through 0, 1, 2, 3, 0. With `ui_in[1:0]` = 3, `uo_out[4]` is 1, and with
any other value it is 0. `uo_out[7:5]` and `uo_out[3:2]` stay 0. The cocotb test `test_example_bitstream` in
`test/test.py` does exactly this and passes in RTL and gate-level simulation.

![The first design running at gate level with SDF delays: the 2-bit count, the AND output, and the idle pins at 0](sim-first-design.png)

### Results from our own simulation and timing analysis

All numbers below come from our simulations of this tile and from static timing analysis of the routed netlist.
**The tile has not been measured on silicon.** Corners: tt is 25 C, 3.3 V; ss is 125 C, 3.0 V; ff is -40 C, 3.6 V.

![RTL simulation of the demo: the 76-bit load, the read-back and 40 cycles of the counter and XOR running](sim-demo-rtl.png)

The demo test in RTL simulation. Top: the whole test, which is the load (76 rising edges of `cfg_clk` with `cfg_en`
= 1), the read-back (the same bits shifted in again while `uo_out[7]` shows each loaded bit), then 40 `clk` cycles
with random inputs. Bottom: the start of the run.

![One rising clk edge of the demo, RTL against gate level with SDF delays at the tt corner](sim-clock-edge-gl-sdf.png)

One rising `clk` edge of the demo, count 4 to 5. In RTL the outputs change at the edge. At gate level with the tt
corner's cell delays, `uo_out[0]` follows 2.6 ns after the edge.

Simulation (cocotb). RTL is the source; GL is the gate-level netlist from the routed layout; SDF (standard delay
format) columns are the gate-level netlist with the cell delays from timing analysis at that corner. The demo runs
40 cycles with random inputs against a model; the bit-flip check loads the demo with one configuration bit flipped,
one at a time, and requires the outputs to differ; the half load stops a load half way at a configuration that would
close a LUT loop; the first design (`example.bit`) checks all 8 outputs.

| Check | RTL | GL | SDF tt | SDF ss | SDF ff |
|---|---|---|---|---|---|
| Demo load and read-back | 76 of 76 bits | 76 of 76 | 76 of 76 | 76 of 76 | 76 of 76 |
| Demo, 40 cycles against a model | 0 differ | 0 differ | 0 differ | 0 differ | 0 differ |
| 1 bit flipped (3 tried) | 3 of 3 seen | 3 of 3 | 3 of 3 | 3 of 3 | 3 of 3 |
| Half load at a looping configuration | 0 nets toggle | 0 | 0 | 0 | 0 |
| First design, 24 cycles | 0 differ | 0 differ | 0 differ | 0 differ | 0 differ |
| `clk` to `uo_out[0]` | | | 2.6 ns | 5.3 ns | 1.5 ns |

In RTL every one of the 76 bits was also flipped in turn: 4 flips close a LUT loop and are caught before simulation,
53 of the other 72 change the demo's outputs, and the 19 that do not all belong to resources the demo does not use.

Timing, with the demo configuration loaded, `clk` at 10 MHz, inputs changing half a period after the rising edge,
outputs read at the next rising edge. Worst slack in ns:

| Mode | Check | tt | ss | ff |
|---|---|---|---|---|
| Running (`clk` 100 ns) | setup | 46.89 | 43.70 | 48.24 |
| Running | hold | 2.29 | 4.54 | 1.34 |
| Configuring (`cfg_clk` 1000 ns) | setup | 503.46 | 506.44 | 502.15 |
| Configuring | hold | 0.91 | 1.86 | 0.50 |

The longest path of the demo, from `ui_in[0]` through the programmed LUTs to `uo_out[4]`, is 3.1 ns (tt), 6.3 ns
(ss) and 1.8 ns (ff). These delays use the cells' input pin loads only: **no wire resistance or capacitance was
extracted**, so real paths are somewhat slower. The slacks are therefore also without crosstalk; with crosstalk,
setup and hold aren't judged. The delays hold for the demo configuration; another bitstream uses different paths.

The layout passes the Tiny Tapeout precheck (13 of 13 checks, antenna included) and LVS (layout versus schematic)
against the gate-level netlist.

`src/fabric.v` describes the fabric as one logic-cell tile placed 8 times. An equivalence check with Yosys 0.62
(2026-12-23; every configuration bit and cell flip-flop paired by name) proves it is the same logic as the flat
description without tiles, `src/fabric.v` at commit `87977e53`: 146 of 146 points proven. Seven faults planted for
the test were all caught, one of them by a separate count of clocks. The check doesn't cover timing or the layout.

## External hardware

None. Any controller that can drive `ui_in` and read `uo_out` loads a bitstream.
