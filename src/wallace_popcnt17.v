`default_nettype none

module wallace_popcnt17 (
`ifdef USE_POWER_PINS
    inout wire VPWR,
    inout wire VGND,
`endif

    input wire i0,
    input wire i1,
    input wire i2,
    input wire i3,
    input wire i4,
    input wire i5,
    input wire i6,
    input wire i7,
    input wire i8,
    input wire i9,
    input wire i10,
    input wire i11,
    input wire i12,
    input wire i13,
    input wire i14,
    input wire i15,
    input wire i16,

    output wire P0,
    output wire P1,
    output wire P2,
    output wire P3,
    output wire P4
);

    wire net1;
    wire net2;
    wire net3;
    wire net4;
    wire net5;
    wire net6;
    wire net7;
    wire net8;
    wire net9;
    wire net10;
    wire net11;
    wire net12;
    wire net13;
    wire net14;
    wire net15;
    wire net16;
    wire net17;
    wire net18;
    wire net19;
    wire net20;
    wire net21;
    wire net22;
    wire net23;
    wire net24;
    wire net25;


    (* keep = "true" *)
    sky130_fd_sc_hd__fa_1 x1 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(i0),
        .B(i1),
        .CIN(i2),
        .COUT(net8),
        .SUM(net1)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__fa_1 x2 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(i3),
        .B(i4),
        .CIN(i5),
        .COUT(net9),
        .SUM(net2)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__fa_1 x3 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(i6),
        .B(i7),
        .CIN(i8),
        .COUT(net10),
        .SUM(net3)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__fa_1 x4 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(i9),
        .B(i10),
        .CIN(i11),
        .COUT(net11),
        .SUM(net4)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__fa_1 x5 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(i12),
        .B(i13),
        .CIN(i14),
        .COUT(net12),
        .SUM(net5)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__fa_1 x6 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(net1),
        .B(net2),
        .CIN(net3),
        .COUT(net13),
        .SUM(net6)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__fa_1 x7 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(net4),
        .B(net5),
        .CIN(i15),
        .COUT(net16),
        .SUM(net7)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__fa_1 x8 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(net6),
        .B(net7),
        .CIN(i16),
        .COUT(net21),
        .SUM(P0)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__fa_1 x9 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(net8),
        .B(net9),
        .CIN(net10),
        .COUT(net17),
        .SUM(net14)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__fa_1 x10 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(net11),
        .B(net12),
        .CIN(net13),
        .COUT(net18),
        .SUM(net15)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__fa_1 x11 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(net14),
        .B(net15),
        .CIN(net16),
        .COUT(net19),
        .SUM(net20)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__fa_1 x12 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(net17),
        .B(net18),
        .CIN(net19),
        .COUT(net25),
        .SUM(net23)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__ha_1 x13 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(net20),
        .B(net21),
        .COUT(net22),
        .SUM(P1)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__ha_1 x14 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(net23),
        .B(net22),
        .COUT(net24),
        .SUM(P2)
    );


    (* keep = "true" *)
    sky130_fd_sc_hd__ha_1 x15 (
`ifdef USE_POWER_PINS
        .VPWR(VPWR),
        .VGND(VGND),
        .VPB(VPWR),
        .VNB(VGND),
`endif
        .A(net25),
        .B(net24),
        .COUT(P4),
        .SUM(P3)
    );

endmodule

`default_nettype wire
