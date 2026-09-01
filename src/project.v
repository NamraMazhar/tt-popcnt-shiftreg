`default_nettype none

module tt_um_namramazhar_popcnt_shiftreg (
`ifdef USE_POWER_PINS
    inout wire VPWR,
    inout wire VGND,
`endif

    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);

    // ============================================================
    // State machine
    //
    // 00 = LOAD_PARALLEL
    // 01 = LOAD_SERIAL
    // 10 = CAPTURE_RESULT
    // 11 = HOLD_RESULT
    // ============================================================

    localparam STATE_LOAD_PARALLEL = 2'b00;
    localparam STATE_LOAD_SERIAL   = 2'b01;
    localparam STATE_CAPTURE       = 2'b10;
    localparam STATE_HOLD          = 2'b11;

    reg [1:0] state;

    // 17-bit internal input register
    reg [16:0] data_reg;

    // Registered 5-bit POPCNT output
    reg [4:0] result_reg;


    // ============================================================
    // Wallace-tree combinational outputs
    // ============================================================

    wire P0;
    wire P1;
    wire P2;
    wire P3;
    wire P4;


    // ============================================================
    // Sequential loading / result capture
    //
    // Cycle 1:
    //   ui_in[7:0]  -> i0..i7
    //   uio_in[7:0] -> i8..i15
    //
    // Cycle 2:
    //   ui_in[0]    -> i16
    //
    // Cycle 3:
    //   capture Wallace-tree result
    //
    // Then hold until reset.
    // ============================================================

    always @(posedge clk or negedge rst_n) begin

        if (!rst_n) begin

            state      <= STATE_LOAD_PARALLEL;
            data_reg   <= 17'b0;
            result_reg <= 5'b0;

        end else if (ena) begin

            case (state)

                STATE_LOAD_PARALLEL: begin

                    data_reg[7:0]  <= ui_in;
                    data_reg[15:8] <= uio_in;

                    state <= STATE_LOAD_SERIAL;

                end


                STATE_LOAD_SERIAL: begin

                    // ui_in[0] is reused after the original i0
                    // value has already been stored in data_reg[0].
                    data_reg[16] <= ui_in[0];

                    state <= STATE_CAPTURE;

                end


                STATE_CAPTURE: begin

                    result_reg <= {P4, P3, P2, P1, P0};

                    state <= STATE_HOLD;

                end


                STATE_HOLD: begin

                    // Hold captured data and result until reset.
                    state <= STATE_HOLD;

                end


                default: begin

                    state <= STATE_LOAD_PARALLEL;

                end

            endcase

        end

    end


    // ============================================================
    // Verified 17-bit Wallace-tree POPCNT core
    // ============================================================

    wallace_popcnt17 u_popcnt (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
`endif

        .i0(data_reg[0]),
        .i1(data_reg[1]),
        .i2(data_reg[2]),
        .i3(data_reg[3]),
        .i4(data_reg[4]),
        .i5(data_reg[5]),
        .i6(data_reg[6]),
        .i7(data_reg[7]),
        .i8(data_reg[8]),
        .i9(data_reg[9]),
        .i10(data_reg[10]),
        .i11(data_reg[11]),
        .i12(data_reg[12]),
        .i13(data_reg[13]),
        .i14(data_reg[14]),
        .i15(data_reg[15]),
        .i16(data_reg[16]),

        .P0(P0),
        .P1(P1),
        .P2(P2),
        .P3(P3),
        .P4(P4)
    );


    // ============================================================
    // Tiny Tapeout outputs
    // ============================================================

    assign uo_out[4:0] = result_reg;
    assign uo_out[7:5] = 3'b000;

    // All uio pins are inputs.
    assign uio_out = 8'b00000000;
    assign uio_oe  = 8'b00000000;

endmodule

`default_nettype wire
