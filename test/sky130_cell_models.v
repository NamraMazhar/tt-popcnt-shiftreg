`default_nettype none

module sky130_fd_sc_hd__fa_1 (
    input  wire A,
    input  wire B,
    input  wire CIN,
    output wire COUT,
    output wire SUM
);

    assign SUM  = A ^ B ^ CIN;
    assign COUT = (A & B) | (A & CIN) | (B & CIN);

endmodule


module sky130_fd_sc_hd__ha_1 (
    input  wire A,
    input  wire B,
    output wire COUT,
    output wire SUM
);

    assign SUM  = A ^ B;
    assign COUT = A & B;

endmodule

`default_nettype wire
