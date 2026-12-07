//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Multiplexers
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Wed Dec  2 12:13:07 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size8 -----
module mux_rram_1level_size8(in,
                             sram,
                             sram_inv,
                             out);
//----- INPUT PORTS -----
input [0:7] in;
//----- INPUT PORTS -----
input [0:7] sram;
//----- INPUT PORTS -----
input [0:7] sram_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] INVTX1_0_Y;
wire [0:0] INVTX1_1_Y;
wire [0:0] INVTX1_2_Y;
wire [0:0] INVTX1_3_Y;
wire [0:0] INVTX1_4_Y;
wire [0:0] INVTX1_5_Y;
wire [0:0] INVTX1_6_Y;
wire [0:0] INVTX1_7_Y;
wire [0:0] mux_rram_1level_basis_input8_mem8_0_out;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	INVTX1 INVTX1_0_ (
		.A(in[0]),
		.Y(INVTX1_0_Y));

	INVTX1 INVTX1_1_ (
		.A(in[1]),
		.Y(INVTX1_1_Y));

	INVTX1 INVTX1_2_ (
		.A(in[2]),
		.Y(INVTX1_2_Y));

	INVTX1 INVTX1_3_ (
		.A(in[3]),
		.Y(INVTX1_3_Y));

	INVTX1 INVTX1_4_ (
		.A(in[4]),
		.Y(INVTX1_4_Y));

	INVTX1 INVTX1_5_ (
		.A(in[5]),
		.Y(INVTX1_5_Y));

	INVTX1 INVTX1_6_ (
		.A(in[6]),
		.Y(INVTX1_6_Y));

	INVTX1 INVTX1_7_ (
		.A(in[7]),
		.Y(INVTX1_7_Y));

	INVTX1 INVTX1_8_ (
		.A(mux_rram_1level_basis_input8_mem8_0_out),
		.Y(out));

	mux_rram_1level_basis_input8_mem8 mux_l1_in_0_ (
		.in({INVTX1_0_Y, INVTX1_1_Y, INVTX1_2_Y, INVTX1_3_Y, INVTX1_4_Y, INVTX1_5_Y, INVTX1_6_Y, INVTX1_7_Y}),
		.mem(sram[0:7]),
		.mem_inv(sram_inv[0:7]),
		.out(mux_rram_1level_basis_input8_mem8_0_out));

endmodule
// ----- END Verilog module for mux_rram_1level_size8 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size4 -----
module mux_rram_1level_size4(in,
                             sram,
                             sram_inv,
                             out);
//----- INPUT PORTS -----
input [0:3] in;
//----- INPUT PORTS -----
input [0:3] sram;
//----- INPUT PORTS -----
input [0:3] sram_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] INVTX1_0_Y;
wire [0:0] INVTX1_1_Y;
wire [0:0] INVTX1_2_Y;
wire [0:0] INVTX1_3_Y;
wire [0:0] mux_rram_1level_basis_input4_mem4_0_out;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	INVTX1 INVTX1_0_ (
		.A(in[0]),
		.Y(INVTX1_0_Y));

	INVTX1 INVTX1_1_ (
		.A(in[1]),
		.Y(INVTX1_1_Y));

	INVTX1 INVTX1_2_ (
		.A(in[2]),
		.Y(INVTX1_2_Y));

	INVTX1 INVTX1_3_ (
		.A(in[3]),
		.Y(INVTX1_3_Y));

	INVTX1 INVTX1_4_ (
		.A(mux_rram_1level_basis_input4_mem4_0_out),
		.Y(out));

	mux_rram_1level_basis_input4_mem4 mux_l1_in_0_ (
		.in({INVTX1_0_Y, INVTX1_1_Y, INVTX1_2_Y, INVTX1_3_Y}),
		.mem(sram[0:3]),
		.mem_inv(sram_inv[0:3]),
		.out(mux_rram_1level_basis_input4_mem4_0_out));

endmodule
// ----- END Verilog module for mux_rram_1level_size4 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size3 -----
module mux_rram_1level_size3(in,
                             sram,
                             sram_inv,
                             out);
//----- INPUT PORTS -----
input [0:2] in;
//----- INPUT PORTS -----
input [0:2] sram;
//----- INPUT PORTS -----
input [0:2] sram_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] INVTX1_0_Y;
wire [0:0] INVTX1_1_Y;
wire [0:0] INVTX1_2_Y;
wire [0:0] mux_rram_1level_basis_input3_mem3_0_out;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	INVTX1 INVTX1_0_ (
		.A(in[0]),
		.Y(INVTX1_0_Y));

	INVTX1 INVTX1_1_ (
		.A(in[1]),
		.Y(INVTX1_1_Y));

	INVTX1 INVTX1_2_ (
		.A(in[2]),
		.Y(INVTX1_2_Y));

	INVTX1 INVTX1_3_ (
		.A(mux_rram_1level_basis_input3_mem3_0_out),
		.Y(out));

	mux_rram_1level_basis_input3_mem3 mux_l1_in_0_ (
		.in({INVTX1_0_Y, INVTX1_1_Y, INVTX1_2_Y}),
		.mem(sram[0:2]),
		.mem_inv(sram_inv[0:2]),
		.out(mux_rram_1level_basis_input3_mem3_0_out));

endmodule
// ----- END Verilog module for mux_rram_1level_size3 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size10 -----
module mux_rram_1level_size10(in,
                              sram,
                              sram_inv,
                              out);
//----- INPUT PORTS -----
input [0:9] in;
//----- INPUT PORTS -----
input [0:9] sram;
//----- INPUT PORTS -----
input [0:9] sram_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] INVTX1_0_Y;
wire [0:0] INVTX1_1_Y;
wire [0:0] INVTX1_2_Y;
wire [0:0] INVTX1_3_Y;
wire [0:0] INVTX1_4_Y;
wire [0:0] INVTX1_5_Y;
wire [0:0] INVTX1_6_Y;
wire [0:0] INVTX1_7_Y;
wire [0:0] INVTX1_8_Y;
wire [0:0] INVTX1_9_Y;
wire [0:0] mux_rram_1level_basis_input10_mem10_0_out;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	INVTX1 INVTX1_0_ (
		.A(in[0]),
		.Y(INVTX1_0_Y));

	INVTX1 INVTX1_1_ (
		.A(in[1]),
		.Y(INVTX1_1_Y));

	INVTX1 INVTX1_2_ (
		.A(in[2]),
		.Y(INVTX1_2_Y));

	INVTX1 INVTX1_3_ (
		.A(in[3]),
		.Y(INVTX1_3_Y));

	INVTX1 INVTX1_4_ (
		.A(in[4]),
		.Y(INVTX1_4_Y));

	INVTX1 INVTX1_5_ (
		.A(in[5]),
		.Y(INVTX1_5_Y));

	INVTX1 INVTX1_6_ (
		.A(in[6]),
		.Y(INVTX1_6_Y));

	INVTX1 INVTX1_7_ (
		.A(in[7]),
		.Y(INVTX1_7_Y));

	INVTX1 INVTX1_8_ (
		.A(in[8]),
		.Y(INVTX1_8_Y));

	INVTX1 INVTX1_9_ (
		.A(in[9]),
		.Y(INVTX1_9_Y));

	INVTX1 INVTX1_10_ (
		.A(mux_rram_1level_basis_input10_mem10_0_out),
		.Y(out));

	mux_rram_1level_basis_input10_mem10 mux_l1_in_0_ (
		.in({INVTX1_0_Y, INVTX1_1_Y, INVTX1_2_Y, INVTX1_3_Y, INVTX1_4_Y, INVTX1_5_Y, INVTX1_6_Y, INVTX1_7_Y, INVTX1_8_Y, INVTX1_9_Y}),
		.mem(sram[0:9]),
		.mem_inv(sram_inv[0:9]),
		.out(mux_rram_1level_basis_input10_mem10_0_out));

endmodule
// ----- END Verilog module for mux_rram_1level_size10 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size2 -----
module mux_rram_1level_size2(in,
                             sram,
                             sram_inv,
                             out);
//----- INPUT PORTS -----
input [0:1] in;
//----- INPUT PORTS -----
input [0:0] sram;
//----- INPUT PORTS -----
input [0:0] sram_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] INVTX1_0_Y;
wire [0:0] INVTX1_1_Y;
wire [0:0] mux_rram_1level_basis_input2_mem1_0_out;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	INVTX1 INVTX1_0_ (
		.A(in[0]),
		.Y(INVTX1_0_Y));

	INVTX1 INVTX1_1_ (
		.A(in[1]),
		.Y(INVTX1_1_Y));

	INVTX1 INVTX1_2_ (
		.A(mux_rram_1level_basis_input2_mem1_0_out),
		.Y(out));

	mux_rram_1level_basis_input2_mem1 mux_l1_in_0_ (
		.in({INVTX1_0_Y, INVTX1_1_Y}),
		.mem(sram),
		.mem_inv(sram_inv),
		.out(mux_rram_1level_basis_input2_mem1_0_out));

endmodule
// ----- END Verilog module for mux_rram_1level_size2 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size9 -----
module mux_rram_1level_size9(in,
                             sram,
                             sram_inv,
                             out);
//----- INPUT PORTS -----
input [0:8] in;
//----- INPUT PORTS -----
input [0:8] sram;
//----- INPUT PORTS -----
input [0:8] sram_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] INVTX1_0_Y;
wire [0:0] INVTX1_1_Y;
wire [0:0] INVTX1_2_Y;
wire [0:0] INVTX1_3_Y;
wire [0:0] INVTX1_4_Y;
wire [0:0] INVTX1_5_Y;
wire [0:0] INVTX1_6_Y;
wire [0:0] INVTX1_7_Y;
wire [0:0] INVTX1_8_Y;
wire [0:0] mux_rram_1level_basis_input9_mem9_0_out;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	INVTX1 INVTX1_0_ (
		.A(in[0]),
		.Y(INVTX1_0_Y));

	INVTX1 INVTX1_1_ (
		.A(in[1]),
		.Y(INVTX1_1_Y));

	INVTX1 INVTX1_2_ (
		.A(in[2]),
		.Y(INVTX1_2_Y));

	INVTX1 INVTX1_3_ (
		.A(in[3]),
		.Y(INVTX1_3_Y));

	INVTX1 INVTX1_4_ (
		.A(in[4]),
		.Y(INVTX1_4_Y));

	INVTX1 INVTX1_5_ (
		.A(in[5]),
		.Y(INVTX1_5_Y));

	INVTX1 INVTX1_6_ (
		.A(in[6]),
		.Y(INVTX1_6_Y));

	INVTX1 INVTX1_7_ (
		.A(in[7]),
		.Y(INVTX1_7_Y));

	INVTX1 INVTX1_8_ (
		.A(in[8]),
		.Y(INVTX1_8_Y));

	INVTX1 INVTX1_9_ (
		.A(mux_rram_1level_basis_input9_mem9_0_out),
		.Y(out));

	mux_rram_1level_basis_input9_mem9 mux_l1_in_0_ (
		.in({INVTX1_0_Y, INVTX1_1_Y, INVTX1_2_Y, INVTX1_3_Y, INVTX1_4_Y, INVTX1_5_Y, INVTX1_6_Y, INVTX1_7_Y, INVTX1_8_Y}),
		.mem(sram[0:8]),
		.mem_inv(sram_inv[0:8]),
		.out(mux_rram_1level_basis_input9_mem9_0_out));

endmodule
// ----- END Verilog module for mux_rram_1level_size9 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size12 -----
module mux_rram_1level_size12(in,
                              sram,
                              sram_inv,
                              out);
//----- INPUT PORTS -----
input [0:11] in;
//----- INPUT PORTS -----
input [0:11] sram;
//----- INPUT PORTS -----
input [0:11] sram_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] INVTX1_0_Y;
wire [0:0] INVTX1_10_Y;
wire [0:0] INVTX1_11_Y;
wire [0:0] INVTX1_1_Y;
wire [0:0] INVTX1_2_Y;
wire [0:0] INVTX1_3_Y;
wire [0:0] INVTX1_4_Y;
wire [0:0] INVTX1_5_Y;
wire [0:0] INVTX1_6_Y;
wire [0:0] INVTX1_7_Y;
wire [0:0] INVTX1_8_Y;
wire [0:0] INVTX1_9_Y;
wire [0:0] mux_rram_1level_basis_input12_mem12_0_out;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	INVTX1 INVTX1_0_ (
		.A(in[0]),
		.Y(INVTX1_0_Y));

	INVTX1 INVTX1_1_ (
		.A(in[1]),
		.Y(INVTX1_1_Y));

	INVTX1 INVTX1_2_ (
		.A(in[2]),
		.Y(INVTX1_2_Y));

	INVTX1 INVTX1_3_ (
		.A(in[3]),
		.Y(INVTX1_3_Y));

	INVTX1 INVTX1_4_ (
		.A(in[4]),
		.Y(INVTX1_4_Y));

	INVTX1 INVTX1_5_ (
		.A(in[5]),
		.Y(INVTX1_5_Y));

	INVTX1 INVTX1_6_ (
		.A(in[6]),
		.Y(INVTX1_6_Y));

	INVTX1 INVTX1_7_ (
		.A(in[7]),
		.Y(INVTX1_7_Y));

	INVTX1 INVTX1_8_ (
		.A(in[8]),
		.Y(INVTX1_8_Y));

	INVTX1 INVTX1_9_ (
		.A(in[9]),
		.Y(INVTX1_9_Y));

	INVTX1 INVTX1_10_ (
		.A(in[10]),
		.Y(INVTX1_10_Y));

	INVTX1 INVTX1_11_ (
		.A(in[11]),
		.Y(INVTX1_11_Y));

	INVTX1 INVTX1_12_ (
		.A(mux_rram_1level_basis_input12_mem12_0_out),
		.Y(out));

	mux_rram_1level_basis_input12_mem12 mux_l1_in_0_ (
		.in({INVTX1_0_Y, INVTX1_1_Y, INVTX1_2_Y, INVTX1_3_Y, INVTX1_4_Y, INVTX1_5_Y, INVTX1_6_Y, INVTX1_7_Y, INVTX1_8_Y, INVTX1_9_Y, INVTX1_10_Y, INVTX1_11_Y}),
		.mem(sram[0:11]),
		.mem_inv(sram_inv[0:11]),
		.out(mux_rram_1level_basis_input12_mem12_0_out));

endmodule
// ----- END Verilog module for mux_rram_1level_size12 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size11 -----
module mux_rram_1level_size11(in,
                              sram,
                              sram_inv,
                              out);
//----- INPUT PORTS -----
input [0:10] in;
//----- INPUT PORTS -----
input [0:10] sram;
//----- INPUT PORTS -----
input [0:10] sram_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] INVTX1_0_Y;
wire [0:0] INVTX1_10_Y;
wire [0:0] INVTX1_1_Y;
wire [0:0] INVTX1_2_Y;
wire [0:0] INVTX1_3_Y;
wire [0:0] INVTX1_4_Y;
wire [0:0] INVTX1_5_Y;
wire [0:0] INVTX1_6_Y;
wire [0:0] INVTX1_7_Y;
wire [0:0] INVTX1_8_Y;
wire [0:0] INVTX1_9_Y;
wire [0:0] mux_rram_1level_basis_input11_mem11_0_out;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	INVTX1 INVTX1_0_ (
		.A(in[0]),
		.Y(INVTX1_0_Y));

	INVTX1 INVTX1_1_ (
		.A(in[1]),
		.Y(INVTX1_1_Y));

	INVTX1 INVTX1_2_ (
		.A(in[2]),
		.Y(INVTX1_2_Y));

	INVTX1 INVTX1_3_ (
		.A(in[3]),
		.Y(INVTX1_3_Y));

	INVTX1 INVTX1_4_ (
		.A(in[4]),
		.Y(INVTX1_4_Y));

	INVTX1 INVTX1_5_ (
		.A(in[5]),
		.Y(INVTX1_5_Y));

	INVTX1 INVTX1_6_ (
		.A(in[6]),
		.Y(INVTX1_6_Y));

	INVTX1 INVTX1_7_ (
		.A(in[7]),
		.Y(INVTX1_7_Y));

	INVTX1 INVTX1_8_ (
		.A(in[8]),
		.Y(INVTX1_8_Y));

	INVTX1 INVTX1_9_ (
		.A(in[9]),
		.Y(INVTX1_9_Y));

	INVTX1 INVTX1_10_ (
		.A(in[10]),
		.Y(INVTX1_10_Y));

	INVTX1 INVTX1_11_ (
		.A(mux_rram_1level_basis_input11_mem11_0_out),
		.Y(out));

	mux_rram_1level_basis_input11_mem11 mux_l1_in_0_ (
		.in({INVTX1_0_Y, INVTX1_1_Y, INVTX1_2_Y, INVTX1_3_Y, INVTX1_4_Y, INVTX1_5_Y, INVTX1_6_Y, INVTX1_7_Y, INVTX1_8_Y, INVTX1_9_Y, INVTX1_10_Y}),
		.mem(sram[0:10]),
		.mem_inv(sram_inv[0:10]),
		.out(mux_rram_1level_basis_input11_mem11_0_out));

endmodule
// ----- END Verilog module for mux_rram_1level_size11 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size5 -----
module mux_rram_1level_size5(in,
                             sram,
                             sram_inv,
                             out);
//----- INPUT PORTS -----
input [0:4] in;
//----- INPUT PORTS -----
input [0:4] sram;
//----- INPUT PORTS -----
input [0:4] sram_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] INVTX1_0_Y;
wire [0:0] INVTX1_1_Y;
wire [0:0] INVTX1_2_Y;
wire [0:0] INVTX1_3_Y;
wire [0:0] INVTX1_4_Y;
wire [0:0] mux_rram_1level_basis_input5_mem5_0_out;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	INVTX1 INVTX1_0_ (
		.A(in[0]),
		.Y(INVTX1_0_Y));

	INVTX1 INVTX1_1_ (
		.A(in[1]),
		.Y(INVTX1_1_Y));

	INVTX1 INVTX1_2_ (
		.A(in[2]),
		.Y(INVTX1_2_Y));

	INVTX1 INVTX1_3_ (
		.A(in[3]),
		.Y(INVTX1_3_Y));

	INVTX1 INVTX1_4_ (
		.A(in[4]),
		.Y(INVTX1_4_Y));

	INVTX1 INVTX1_5_ (
		.A(mux_rram_1level_basis_input5_mem5_0_out),
		.Y(out));

	mux_rram_1level_basis_input5_mem5 mux_l1_in_0_ (
		.in({INVTX1_0_Y, INVTX1_1_Y, INVTX1_2_Y, INVTX1_3_Y, INVTX1_4_Y}),
		.mem(sram[0:4]),
		.mem_inv(sram_inv[0:4]),
		.out(mux_rram_1level_basis_input5_mem5_0_out));

endmodule
// ----- END Verilog module for mux_rram_1level_size5 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size14 -----
module mux_rram_1level_size14(in,
                              sram,
                              sram_inv,
                              out);
//----- INPUT PORTS -----
input [0:13] in;
//----- INPUT PORTS -----
input [0:13] sram;
//----- INPUT PORTS -----
input [0:13] sram_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] INVTX1_0_Y;
wire [0:0] INVTX1_10_Y;
wire [0:0] INVTX1_11_Y;
wire [0:0] INVTX1_12_Y;
wire [0:0] INVTX1_13_Y;
wire [0:0] INVTX1_1_Y;
wire [0:0] INVTX1_2_Y;
wire [0:0] INVTX1_3_Y;
wire [0:0] INVTX1_4_Y;
wire [0:0] INVTX1_5_Y;
wire [0:0] INVTX1_6_Y;
wire [0:0] INVTX1_7_Y;
wire [0:0] INVTX1_8_Y;
wire [0:0] INVTX1_9_Y;
wire [0:0] mux_rram_1level_basis_input14_mem14_0_out;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	INVTX1 INVTX1_0_ (
		.A(in[0]),
		.Y(INVTX1_0_Y));

	INVTX1 INVTX1_1_ (
		.A(in[1]),
		.Y(INVTX1_1_Y));

	INVTX1 INVTX1_2_ (
		.A(in[2]),
		.Y(INVTX1_2_Y));

	INVTX1 INVTX1_3_ (
		.A(in[3]),
		.Y(INVTX1_3_Y));

	INVTX1 INVTX1_4_ (
		.A(in[4]),
		.Y(INVTX1_4_Y));

	INVTX1 INVTX1_5_ (
		.A(in[5]),
		.Y(INVTX1_5_Y));

	INVTX1 INVTX1_6_ (
		.A(in[6]),
		.Y(INVTX1_6_Y));

	INVTX1 INVTX1_7_ (
		.A(in[7]),
		.Y(INVTX1_7_Y));

	INVTX1 INVTX1_8_ (
		.A(in[8]),
		.Y(INVTX1_8_Y));

	INVTX1 INVTX1_9_ (
		.A(in[9]),
		.Y(INVTX1_9_Y));

	INVTX1 INVTX1_10_ (
		.A(in[10]),
		.Y(INVTX1_10_Y));

	INVTX1 INVTX1_11_ (
		.A(in[11]),
		.Y(INVTX1_11_Y));

	INVTX1 INVTX1_12_ (
		.A(in[12]),
		.Y(INVTX1_12_Y));

	INVTX1 INVTX1_13_ (
		.A(in[13]),
		.Y(INVTX1_13_Y));

	INVTX1 INVTX1_14_ (
		.A(mux_rram_1level_basis_input14_mem14_0_out),
		.Y(out));

	mux_rram_1level_basis_input14_mem14 mux_l1_in_0_ (
		.in({INVTX1_0_Y, INVTX1_1_Y, INVTX1_2_Y, INVTX1_3_Y, INVTX1_4_Y, INVTX1_5_Y, INVTX1_6_Y, INVTX1_7_Y, INVTX1_8_Y, INVTX1_9_Y, INVTX1_10_Y, INVTX1_11_Y, INVTX1_12_Y, INVTX1_13_Y}),
		.mem(sram[0:13]),
		.mem_inv(sram_inv[0:13]),
		.out(mux_rram_1level_basis_input14_mem14_0_out));

endmodule
// ----- END Verilog module for mux_rram_1level_size14 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for lut4_mux -----
module lut4_mux(in,
                sram,
                sram_inv,
                out);
//----- INPUT PORTS -----
input [0:15] in;
//----- INPUT PORTS -----
input [0:3] sram;
//----- INPUT PORTS -----
input [0:3] sram_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] INVTX1_0_Y;
wire [0:0] INVTX1_10_Y;
wire [0:0] INVTX1_11_Y;
wire [0:0] INVTX1_12_Y;
wire [0:0] INVTX1_13_Y;
wire [0:0] INVTX1_14_Y;
wire [0:0] INVTX1_15_Y;
wire [0:0] INVTX1_1_Y;
wire [0:0] INVTX1_2_Y;
wire [0:0] INVTX1_3_Y;
wire [0:0] INVTX1_4_Y;
wire [0:0] INVTX1_5_Y;
wire [0:0] INVTX1_6_Y;
wire [0:0] INVTX1_7_Y;
wire [0:0] INVTX1_8_Y;
wire [0:0] INVTX1_9_Y;
wire [0:0] lut4_mux_basis_input2_mem1_0_out;
wire [0:0] lut4_mux_basis_input2_mem1_10_out;
wire [0:0] lut4_mux_basis_input2_mem1_11_out;
wire [0:0] lut4_mux_basis_input2_mem1_12_out;
wire [0:0] lut4_mux_basis_input2_mem1_13_out;
wire [0:0] lut4_mux_basis_input2_mem1_14_out;
wire [0:0] lut4_mux_basis_input2_mem1_1_out;
wire [0:0] lut4_mux_basis_input2_mem1_2_out;
wire [0:0] lut4_mux_basis_input2_mem1_3_out;
wire [0:0] lut4_mux_basis_input2_mem1_4_out;
wire [0:0] lut4_mux_basis_input2_mem1_5_out;
wire [0:0] lut4_mux_basis_input2_mem1_6_out;
wire [0:0] lut4_mux_basis_input2_mem1_7_out;
wire [0:0] lut4_mux_basis_input2_mem1_8_out;
wire [0:0] lut4_mux_basis_input2_mem1_9_out;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	INVTX1 INVTX1_0_ (
		.A(in[0]),
		.Y(INVTX1_0_Y));

	INVTX1 INVTX1_1_ (
		.A(in[1]),
		.Y(INVTX1_1_Y));

	INVTX1 INVTX1_2_ (
		.A(in[2]),
		.Y(INVTX1_2_Y));

	INVTX1 INVTX1_3_ (
		.A(in[3]),
		.Y(INVTX1_3_Y));

	INVTX1 INVTX1_4_ (
		.A(in[4]),
		.Y(INVTX1_4_Y));

	INVTX1 INVTX1_5_ (
		.A(in[5]),
		.Y(INVTX1_5_Y));

	INVTX1 INVTX1_6_ (
		.A(in[6]),
		.Y(INVTX1_6_Y));

	INVTX1 INVTX1_7_ (
		.A(in[7]),
		.Y(INVTX1_7_Y));

	INVTX1 INVTX1_8_ (
		.A(in[8]),
		.Y(INVTX1_8_Y));

	INVTX1 INVTX1_9_ (
		.A(in[9]),
		.Y(INVTX1_9_Y));

	INVTX1 INVTX1_10_ (
		.A(in[10]),
		.Y(INVTX1_10_Y));

	INVTX1 INVTX1_11_ (
		.A(in[11]),
		.Y(INVTX1_11_Y));

	INVTX1 INVTX1_12_ (
		.A(in[12]),
		.Y(INVTX1_12_Y));

	INVTX1 INVTX1_13_ (
		.A(in[13]),
		.Y(INVTX1_13_Y));

	INVTX1 INVTX1_14_ (
		.A(in[14]),
		.Y(INVTX1_14_Y));

	INVTX1 INVTX1_15_ (
		.A(in[15]),
		.Y(INVTX1_15_Y));

	INVTX1 INVTX1_16_ (
		.A(lut4_mux_basis_input2_mem1_14_out),
		.Y(out));

	lut4_mux_basis_input2_mem1 mux_l1_in_0_ (
		.in({INVTX1_0_Y, INVTX1_1_Y}),
		.mem(sram[0]),
		.mem_inv(sram_inv[0]),
		.out(lut4_mux_basis_input2_mem1_0_out));

	lut4_mux_basis_input2_mem1 mux_l1_in_1_ (
		.in({INVTX1_2_Y, INVTX1_3_Y}),
		.mem(sram[0]),
		.mem_inv(sram_inv[0]),
		.out(lut4_mux_basis_input2_mem1_1_out));

	lut4_mux_basis_input2_mem1 mux_l1_in_2_ (
		.in({INVTX1_4_Y, INVTX1_5_Y}),
		.mem(sram[0]),
		.mem_inv(sram_inv[0]),
		.out(lut4_mux_basis_input2_mem1_2_out));

	lut4_mux_basis_input2_mem1 mux_l1_in_3_ (
		.in({INVTX1_6_Y, INVTX1_7_Y}),
		.mem(sram[0]),
		.mem_inv(sram_inv[0]),
		.out(lut4_mux_basis_input2_mem1_3_out));

	lut4_mux_basis_input2_mem1 mux_l1_in_4_ (
		.in({INVTX1_8_Y, INVTX1_9_Y}),
		.mem(sram[0]),
		.mem_inv(sram_inv[0]),
		.out(lut4_mux_basis_input2_mem1_4_out));

	lut4_mux_basis_input2_mem1 mux_l1_in_5_ (
		.in({INVTX1_10_Y, INVTX1_11_Y}),
		.mem(sram[0]),
		.mem_inv(sram_inv[0]),
		.out(lut4_mux_basis_input2_mem1_5_out));

	lut4_mux_basis_input2_mem1 mux_l1_in_6_ (
		.in({INVTX1_12_Y, INVTX1_13_Y}),
		.mem(sram[0]),
		.mem_inv(sram_inv[0]),
		.out(lut4_mux_basis_input2_mem1_6_out));

	lut4_mux_basis_input2_mem1 mux_l1_in_7_ (
		.in({INVTX1_14_Y, INVTX1_15_Y}),
		.mem(sram[0]),
		.mem_inv(sram_inv[0]),
		.out(lut4_mux_basis_input2_mem1_7_out));

	lut4_mux_basis_input2_mem1 mux_l2_in_0_ (
		.in({lut4_mux_basis_input2_mem1_0_out, lut4_mux_basis_input2_mem1_1_out}),
		.mem(sram[1]),
		.mem_inv(sram_inv[1]),
		.out(lut4_mux_basis_input2_mem1_8_out));

	lut4_mux_basis_input2_mem1 mux_l2_in_1_ (
		.in({lut4_mux_basis_input2_mem1_2_out, lut4_mux_basis_input2_mem1_3_out}),
		.mem(sram[1]),
		.mem_inv(sram_inv[1]),
		.out(lut4_mux_basis_input2_mem1_9_out));

	lut4_mux_basis_input2_mem1 mux_l2_in_2_ (
		.in({lut4_mux_basis_input2_mem1_4_out, lut4_mux_basis_input2_mem1_5_out}),
		.mem(sram[1]),
		.mem_inv(sram_inv[1]),
		.out(lut4_mux_basis_input2_mem1_10_out));

	lut4_mux_basis_input2_mem1 mux_l2_in_3_ (
		.in({lut4_mux_basis_input2_mem1_6_out, lut4_mux_basis_input2_mem1_7_out}),
		.mem(sram[1]),
		.mem_inv(sram_inv[1]),
		.out(lut4_mux_basis_input2_mem1_11_out));

	lut4_mux_basis_input2_mem1 mux_l3_in_0_ (
		.in({lut4_mux_basis_input2_mem1_8_out, lut4_mux_basis_input2_mem1_9_out}),
		.mem(sram[2]),
		.mem_inv(sram_inv[2]),
		.out(lut4_mux_basis_input2_mem1_12_out));

	lut4_mux_basis_input2_mem1 mux_l3_in_1_ (
		.in({lut4_mux_basis_input2_mem1_10_out, lut4_mux_basis_input2_mem1_11_out}),
		.mem(sram[2]),
		.mem_inv(sram_inv[2]),
		.out(lut4_mux_basis_input2_mem1_13_out));

	lut4_mux_basis_input2_mem1 mux_l4_in_0_ (
		.in({lut4_mux_basis_input2_mem1_12_out, lut4_mux_basis_input2_mem1_13_out}),
		.mem(sram[3]),
		.mem_inv(sram_inv[3]),
		.out(lut4_mux_basis_input2_mem1_14_out));

endmodule
// ----- END Verilog module for lut4_mux -----

//----- Default net type -----
`default_nettype wire




