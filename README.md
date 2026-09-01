![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/test/badge.svg) ![](../../workflows/fpga/badge.svg)

# 17-bit Wallace-Tree POPCNT with Parallel/Serial Input Loading

- [Read the project documentation](docs/info.md)

## Overview

This project implements a 17-bit population counter (POPCNT)
using a Wallace-tree compressor architecture.

The design counts the number of logic-1 values in a 17-bit input word and
produces a 5-bit binary population-count result.

Because Tiny Tapeout provides 16 physical input-capable data pins, the
17 logical input bits are loaded using a two-cycle parallel/serial scheme.
This allows all 17 POPCNT inputs to remain independently controllable.

## Architecture

The design consists of:

- 17-bit input register
- four-state control FSM
- combinational 17-bit Wallace-tree POPCNT
- 5-bit registered output

The Wallace-tree core explicitly contains:

- 12 `sky130_fd_sc_hd__fa_1` full adders
- 3 `sky130_fd_sc_hd__ha_1` half adders

The arithmetic cells are marked with synthesis keep attributes to preserve
the intended Wallace-tree structure.

## Input Loading

### Cycle 1 - Parallel Load

Sixteen input bits are loaded simultaneously:

- `ui_in[7:0]` -> `i0-i7`
- `uio_in[7:0]` -> `i8-i15`

### Cycle 2 - Serial Load

After the first 16 bits have been stored internally:

- `ui_in[0]` -> `i16`

The original `i0` value remains stored in the internal input register, so
`i16` is independent of `i0`.

### Cycle 3 - Result Capture

The Wallace-tree population count is captured into the output register.

The result is available on:

- `uo_out[4:0]` -> 5-bit population count
- `uo_out[7:5]` -> 0

The result then remains in the HOLD state until reset.

## Control Sequence

After reset, the FSM progresses through:

1. `LOAD_PARALLEL`
2. `LOAD_SERIAL`
3. `CAPTURE`
4. `HOLD`

A new transaction is started by resetting the design.

## Verification

The RTL design has been exhaustively verified using Cocotb over the complete
17-bit logical input space:

`2^17 = 131072 input combinations`

This is equivalent to:

`65536 parallel 16-bit patterns x 2 possible i16 values`

Verification result:

`131072 / 131072 combinations passed`

## Clock Target

Target clock frequency:

`300 MHz`

Physical-design clock constraint:

`3.333 ns`

The RTL Cocotb simulation uses a simulator-compatible period of `3334 ps`,
which is approximately 300 MHz.

The final achievable clock frequency is determined from post-route static
timing analysis.

## Files

- `src/project.v` - Tiny Tapeout wrapper, registers, FSM, and interface
- `src/wallace_popcnt17.v` - 17-bit Wallace-tree POPCNT core
- `test/test.py` - exhaustive Cocotb functional verification
- `test/sky130_cell_models.v` - RTL functional models for the explicit SKY130 adders
- `docs/info.md` - detailed project documentation

## Tiny Tapeout

This project targets the Tiny Tapeout SKY130 digital ASIC flow.

For more information about Tiny Tapeout, see the official Tiny Tapeout
documentation.
