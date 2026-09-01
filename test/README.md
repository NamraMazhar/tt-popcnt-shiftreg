# Testbench

This directory contains the Cocotb verification environment for the
17-bit Wallace-tree POPCNT with parallel/serial input loading.

## Input Protocol

Each 17-bit input word is loaded as follows:

1. `ui_in[7:0]` loads bits `i0-i7`.
2. `uio_in[7:0]` loads bits `i8-i15`.
3. On the following clock cycle, `ui_in[0]` loads the independent bit `i16`.
4. The Wallace-tree POPCNT result is then captured in the output register.

The 5-bit population-count result is available on `uo_out[4:0]`.

## Exhaustive Verification

The Cocotb test exhaustively verifies all possible 17-bit input words:

    2^17 = 131072 combinations

Equivalently, the test applies:

    65536 parallel 16-bit patterns x 2 values of i16

For every vector, the DUT output is compared against Python's
`bit_count()` result.

The RTL exhaustive test passes:

    131072 / 131072 combinations

## Running the RTL Test

From this directory:

    make clean
    make

The RTL simulation uses a 3334 ps clock period, approximately 300 MHz.

The ASIC physical-design timing target is separately specified as
3.333 ns in `src/config.json`. Meeting the 300 MHz physical target must
be confirmed using static timing analysis after implementation.
