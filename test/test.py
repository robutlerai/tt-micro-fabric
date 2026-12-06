# SPDX-FileCopyrightText: 2026 Robutler
# SPDX-License-Identifier: Apache-2.0
"""The fabric tile programmed with the demo bitstream (src/demo/demo.bit, written by REDA's bitstream writer from the
design REDA's placer and router placed and routed on the fabric's chip database).

test_demo_bitstream: shift the 76 configuration bits in on ui_in[7:5], read them back on uo_out[7] (shifting the same
bits in again, so reading leaves the configuration as it was) and require them equal, then run the fabric and check a
4-bit counter on uo_out[3:0] and y = ui_in[0] XOR ui_in[1] on uo_out[4] against a model, every cycle, with random
inputs. test_flipped_bit: the same with one configuration bit flipped (a bit of the XOR's table, of the counter's
first table and the select of the q0 output pad): the read-back shows the flipped bitstream and the check fails.
test_flip_sweep (RTL only): all 76 bits flipped in turn (see its docstring for the flips that close a loop).
test_clock_to_output: the clk to uo_out[0] delay, logged (the SDF delay at gate level with SDF) and required under the
half step. test_half_shifted_chain_is_quiet: a load stopped half way, at a configuration that would close a LUT loop,
leaves every net of the tile still (the LUT outputs are held at 0 while cfg_en is 1). test_example_bitstream: the
first-design example of docs/info.md (example/example.bit): a 2-bit counter on uo_out[1:0] and ui_in[0] AND ui_in[1] on
uo_out[4], every other output 0.
"""
import json
import os
import random

import cocotb
from cocotb.handle import HierarchyArrayObject, HierarchyObject
from cocotb.triggers import Timer

HERE = os.path.dirname(os.path.abspath(__file__))
DEMO = os.path.join(HERE, "..", "src", "demo")
EXAMPLE = os.path.join(HERE, "..", "example")
STEP = 50  # ns per half step of any clock the host drives
GL = os.environ.get("GATES") == "yes"


def read_bitstream(path):
    b = open(path, "rb").read()
    assert b[:8] == b"REDAFB01", "not a fabric bitstream"
    n = int.from_bytes(b[8:12], "little")
    body = b[44:]
    assert len(body) == (n + 7) // 8
    return [(body[i // 8] >> (i % 8)) & 1 for i in range(n)]


def config_map():
    return json.load(open(os.path.join(DEMO, "config_map.json")))


def pins(value, lo, n):
    """Bits lo..lo+n-1 of a bus as an int; raises if any of THEM is not 0/1 (other bits may be X while unconfigured)."""
    text = str(value)[::-1][lo:lo + n][::-1]
    assert set(text) <= {"0", "1"}, f"pins {lo + n - 1}:{lo} are {text}"
    return int(text, 2)


async def half():
    await Timer(STEP, unit="ns")


async def configure(dut, bits):
    """Load bits (bit 0 first) and return what the chain shows on uo_out[7] while the same bits are shifted in again."""
    dut.clk.value = 0
    dut.ui_in.value = 0x80
    await half()
    for v in bits:
        dut.ui_in.value = 0x80 | (v << 5)
        await half()
        dut.ui_in.value = 0x80 | (v << 5) | 0x40
        await half()
    dut.ui_in.value = 0x80
    await half()
    back = []
    for v in bits:
        back.append(pins(dut.uo_out.value, 7, 1))
        dut.ui_in.value = 0x80 | (v << 5)
        await half()
        dut.ui_in.value = 0x80 | (v << 5) | 0x40
        await half()
    dut.ui_in.value = 0x80
    await half()
    return back


async def run(dut, cycles, seed):
    """Run the configured fabric; return the number of cycles whose outputs differ from the model."""
    rng = random.Random(seed)
    dut.clk.value = 0
    dut.ui_in.value = 0x00  # cfg_en released while clk is low
    dut.rst_n.value = 0
    await half()
    dut.rst_n.value = 1
    await half()
    count, bad = 0, 0
    for c in range(cycles):
        ui = rng.randrange(0, 0x80)  # cfg_en stays 0
        dut.ui_in.value = ui
        await half()
        y = (ui ^ (ui >> 1)) & 1
        want = count | (y << 4)
        text = str(dut.uo_out.value)[-5:]
        got = int(text, 2) if set(text) <= {"0", "1"} else -1
        if got != want:
            bad += 1
            if bad <= 3:
                dut._log.info(f"cycle {c}: uo_out[4:0] {text}, model {want:05b}")
        dut.clk.value = 1
        await half()
        dut.clk.value = 0
        count = (count + 1) & 15
    return bad


async def start(dut):
    dut.rst_n.value = 1
    dut.clk.value = 0
    dut.ui_in.value = 0
    await half()


@cocotb.test()
async def test_demo_bitstream(dut):
    await start(dut)
    bits = read_bitstream(os.path.join(DEMO, "demo.bit"))
    assert len(bits) == config_map()["bits"] == 76
    back = await configure(dut, bits)
    assert back == bits, f"read-back differs at {[i for i in range(76) if back[i] != bits[i]]}"
    dut._log.info("read-back: 76 of 76 bits equal")
    bad = await run(dut, 40, seed=1)
    assert bad == 0, f"{bad} of 40 cycles differ from the model"
    dut._log.info("demo: 40 cycles, counter and XOR equal to the model")


def flips():
    m = config_map()
    lut = {l["bel"]: l["bit"] for l in m["luts"]}
    mux = {x["dst"]: x["bit"] for x in m["muxes"]}
    return [
        ("XOR table bit 0 (X1Y1)", lut["X1/Y1/B0.LUT"]),
        ("counter bit-0 table bit 0 (X4Y2)", lut["X4/Y2/B0.LUT"]),
        ("q0 output pad select (X4Y3)", mux["X4/Y3/IO1_I"]),
    ]


@cocotb.test()
async def test_flipped_bit(dut):
    await start(dut)
    bits = read_bitstream(os.path.join(DEMO, "demo.bit"))
    for name, i in flips():
        fl = list(bits)
        fl[i] ^= 1
        back = await configure(dut, fl)
        assert back == fl, "the read-back must show the flipped bitstream"
        assert back != bits
        bad = await run(dut, 40, seed=2)
        dut._log.info(f"flipped bit {i} ({name}): {bad} of 40 cycles differ")
        assert bad > 0, f"flipping bit {i} ({name}) went unseen"


def loop_luts(bits):
    """The LUTs on a combinational cycle that `bits` would close with the hold off: a LUT reads another LUT's output
    through the code its input mux holds, and only through an input its table depends on. Empty = no loop."""
    m = config_map()
    sel = {}
    for x in m["muxes"]:
        code = sum(bits[x["bit"] + w] << w for w in range(x["width"]))
        sel[x["dst"]] = x["inputs"][code] if code < len(x["inputs"]) else "0"
    out_of = {l["out"]: l for l in m["luts"]}
    dep = {}
    for l in m["luts"]:
        tab = [bits[l["bit"] + a] for a in range(1 << l["k"])]
        dep[l["out"]] = []
        for k, pin in enumerate(l["inputs"]):
            used = any(tab[a] != tab[a ^ (1 << k)] for a in range(len(tab)))
            src = sel.get(pin, "0")
            if used and src in out_of:
                dep[l["out"]].append(src)
    on_cycle, state = set(), {}

    def visit(w, path):
        state[w] = 1
        for v in dep[w]:
            if state.get(v) == 1:
                on_cycle.update(path[path.index(v):])
            elif v not in state:
                visit(v, path + [v])
        state[w] = 2

    for w in dep:
        if w not in state:
            visit(w, [w])
    return sorted(on_cycle)


@cocotb.test(skip=GL)
async def test_flip_sweep(dut):
    """All 76 bits flipped in turn. A flip that closes a LUT loop (a LUT-input select pointing at a neighbour that reads
    it back, through inputs both tables use) is caught by the loop check and not simulated: a zero-delay simulator
    cannot settle a loop, and on silicon it runs as a latch or an oscillator, never as the demo. Every other flip is
    loaded through the pins, read back, and run against the model."""
    await start(dut)
    bits = read_bitstream(os.path.join(DEMO, "demo.bit"))
    roles = config_map()["bit_roles"]
    seen, looped = [], []
    for i in range(len(bits)):
        fl = list(bits)
        fl[i] ^= 1
        if loop_luts(fl):
            looped.append(i)
            continue
        back = await configure(dut, fl)
        assert back == fl
        if await run(dut, 24, seed=3) > 0:
            seen.append(i)
    simmed = len(bits) - len(looped)
    dut._log.info(f"flip sweep, all {len(bits)} bits: {len(looped)} close a LUT loop (caught by the loop check), "
                  f"{simmed} simulated: {len(seen)} of {simmed} change what the check sees")
    for i in range(len(bits)):
        if i not in seen and i not in looped:
            dut._log.info(f"  unseen bit {i}: {roles[i]}")


def half_shift():
    """A shift count k such that the chain, k edges into loading demo.bit over itself, holds a configuration that
    closes a LUT loop (what the hold is for). The chain then holds bits[k:] + bits[:k]."""
    bits = read_bitstream(os.path.join(DEMO, "demo.bit"))
    for k in range(1, len(bits)):
        mid = bits[k:] + bits[:k]
        if loop_luts(mid):
            return k, mid
    return None, None


def leaves(h, depth):
    out = []
    for c in h:
        if isinstance(c, (HierarchyObject, HierarchyArrayObject)):
            if depth > 0:
                out += leaves(c, depth - 1)
            continue
        try:
            str(c.value)
            out.append(c)
        except Exception:
            pass
    return out


@cocotb.test()
async def test_clock_to_output(dut):
    """The demo loaded and running: the time from a rising clk edge to uo_out[0] (count[0]) changing, over 8 edges. Zero in
    RTL; with the corner's SDF (GL, `SDF`) it is the hardened tile's clock-to-output delay. It must stay under the half
    step at which the other tests sample uo_out."""
    await start(dut)
    bits = read_bitstream(os.path.join(DEMO, "demo.bit"))
    await configure(dut, bits)
    dut.ui_in.value = 0x00
    dut.rst_n.value = 0
    await half()
    dut.rst_n.value = 1
    await half()
    worst = 0
    for _ in range(8):
        before = pins(dut.uo_out.value, 0, 1)
        dut.clk.value = 1
        waited = 0
        while pins(dut.uo_out.value, 0, 1) == before and waited < STEP * 1000:
            await Timer(10, unit="ps")
            waited += 10
        worst = max(worst, waited)
        assert waited < STEP * 1000, "count[0] did not toggle within the half step"
        await Timer(STEP * 1000 - waited, unit="ps")
        dut.clk.value = 0
        await half()
    dut._log.info(f"clock to uo_out[0]: {worst / 1000:.2f} ns (worst of 8 edges, 10 ps steps)")


@cocotb.test()
async def test_half_shifted_chain_is_quiet(dut):
    """Stop a load half way, at a configuration that would close a LUT loop, and watch every net of the tile for 100 ns:
    with cfg_en = 1 the LUT outputs are held at 0, so nothing may toggle."""
    await start(dut)
    bits = read_bitstream(os.path.join(DEMO, "demo.bit"))
    k, mid = half_shift()
    assert k is not None, "no half-shifted configuration closes a loop: the case has nothing to show"
    await configure(dut, bits)  # the chain holds demo.bit
    for v in bits[:k]:  # k more edges: the chain holds bits[k:] + bits[:k]
        dut.ui_in.value = 0x80 | (v << 5)
        await half()
        dut.ui_in.value = 0x80 | (v << 5) | 0x40
        await half()
    dut.ui_in.value = 0x80
    await half()
    nets = leaves(dut.user_project, 1)  # RTL: the wrapper and the fabric core; GL: the tile and the routed block (u_blk)
    first = [str(n.value) for n in nets]
    moved = set()
    for _ in range(200):
        await Timer(500, unit="ps")
        for j, n in enumerate(nets):
            if str(n.value) != first[j]:
                moved.add(n._name)
    dut._log.info(f"half-shifted chain (k = {k}; loop through {', '.join(loop_luts(mid))} with the hold off): "
                  f"{len(nets)} nets watched 100 ns, {len(moved)} toggled")
    assert not moved, f"toggled: {sorted(moved)[:10]}"


@cocotb.test()
async def test_example_bitstream(dut):
    """example/example.bit (docs/info.md, "A first design"): load it, read it back, then run 24 cycles with random
    ui_in[1:0] and check every output pin each cycle: uo_out[1:0] counts, uo_out[4] = ui_in[0] AND ui_in[1], the other
    five pins stay 0. cfg_en stays 1 from the first step: an earlier test may have left the chain holding a
    configuration that closes a LUT loop, and releasing cfg_en before the new bits are in would let it run."""
    dut.rst_n.value = 1
    dut.clk.value = 0
    dut.ui_in.value = 0x80
    await half()
    bits = read_bitstream(os.path.join(EXAMPLE, "example.bit"))
    assert len(bits) == 76
    assert not loop_luts(bits), "the example closes a LUT loop"
    back = await configure(dut, bits)
    assert back == bits, f"read-back differs at {[i for i in range(76) if back[i] != bits[i]]}"
    dut._log.info("example read-back: 76 of 76 bits equal")
    rng = random.Random(4)
    dut.clk.value = 0
    dut.ui_in.value = 0x00
    dut.rst_n.value = 0
    await half()
    dut.rst_n.value = 1
    await half()
    count, bad = 0, 0
    for c in range(24):
        ui = rng.randrange(0, 4)
        dut.ui_in.value = ui
        await half()
        want = count | (((ui & 1) & (ui >> 1)) << 4)
        got = pins(dut.uo_out.value, 0, 8)
        if got != want:
            bad += 1
            dut._log.info(f"cycle {c}: uo_out {got:08b}, model {want:08b}")
        dut.clk.value = 1
        await half()
        dut.clk.value = 0
        count = (count + 1) & 3
    assert bad == 0, f"{bad} of 24 cycles differ from the model"
    dut._log.info("example: 24 cycles, counter, AND and the idle pins equal to the model")
