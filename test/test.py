import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, Timer


async def reset_dut(dut):
    """
    Reset the DUT so that the FSM returns to LOAD_PARALLEL.
    """
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0

    await RisingEdge(dut.clk)
    await RisingEdge(dut.clk)

    dut.rst_n.value = 1


async def load_and_read(dut, parallel_value, serial_bit):
    """
    Load one complete 17-bit input.

    Cycle 1:
        ui_in[7:0]  -> i0-i7
        uio_in[7:0] -> i8-i15

    Cycle 2:
        ui_in[0]    -> i16

    Cycle 3:
        Wallace-tree result is captured into result_reg.
    """

    # ---------------------------------------------------------
    # Cycle 1: load 16 bits in parallel
    # ---------------------------------------------------------
    dut.ui_in.value = parallel_value & 0xFF
    dut.uio_in.value = (parallel_value >> 8) & 0xFF

    await RisingEdge(dut.clk)

    # ---------------------------------------------------------
    # Cycle 2: load independent bit i16
    #
    # i0-i15 are already stored internally, so ui_in[0]
    # can now be reused for i16.
    # ---------------------------------------------------------
    dut.ui_in.value = serial_bit

    await RisingEdge(dut.clk)

    # ---------------------------------------------------------
    # Cycle 3: capture POPCNT result
    # ---------------------------------------------------------
    await RisingEdge(dut.clk)

    # Allow registered/combinational signals to settle.
    await Timer(1, unit="ns")

    return int(dut.uo_out.value) & 0x1F


@cocotb.test()
async def test_exhaustive_17bit_popcnt(dut):

    dut._log.info(
        "Starting exhaustive 17-bit parallel + serial POPCNT test"
    )

    # Simulator-friendly approximation of 300 MHz:
    # 3334 ps = 3.334 ns ~= 299.94 MHz
    clock = Clock(dut.clk, 3334, unit="ps")
    cocotb.start_soon(clock.start())

    tested = 0
    total_vectors = 131072

    # =========================================================
    # Test every possible 16-bit parallel input:
    #
    # 0x0000 through 0xFFFF
    #
    # For EACH parallel input test:
    #     i16 = 0
    #     i16 = 1
    #
    # 65536 * 2 = 131072 total 17-bit combinations.
    # =========================================================

    for parallel_value in range(65536):

        for serial_bit in (0, 1):

            await reset_dut(dut)

            actual = await load_and_read(
                dut,
                parallel_value,
                serial_bit
            )

            # Construct the complete logical 17-bit word.
            value17 = parallel_value | (serial_bit << 16)

            expected = value17.bit_count()

            assert actual == expected, (
                f"POPCNT mismatch: "
                f"parallel=0x{parallel_value:04X}, "
                f"i16={serial_bit}, "
                f"value17=0x{value17:05X}, "
                f"expected={expected}, "
                f"actual={actual}"
            )

            tested += 1

        # Print occasional progress instead of 131072 lines.
        if parallel_value % 4096 == 0:
            dut._log.info(
                f"Progress: {tested}/{total_vectors} "
                f"17-bit combinations tested"
            )

    assert tested == total_vectors

    dut._log.info(
        f"EXHAUSTIVE TEST PASSED: "
        f"{tested}/{total_vectors} "
        f"possible 17-bit combinations correct"
    )
