//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Look-Up Tables
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 01:20:09 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for lut4 -----
module lut4(in,
            sram,
            sram_inv,
            out);
//----- INPUT PORTS -----
input [0:3] in;
//----- INPUT PORTS -----
input [0:15] sram;
//----- INPUT PORTS -----
input [0:15] sram_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
wire [0:3] in;
wire [0:0] out;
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
		.A(in[0]),
		.Y(INVTX1_4_Y));

	INVTX1 INVTX1_5_ (
		.A(in[1]),
		.Y(INVTX1_5_Y));

	INVTX1 INVTX1_6_ (
		.A(in[2]),
		.Y(INVTX1_6_Y));

	INVTX1 INVTX1_7_ (
		.A(in[3]),
		.Y(INVTX1_7_Y));

	lut4_mux lut4_mux_0_ (
		.in(sram[0:15]),
		.sram({INVTX1_4_Y, INVTX1_5_Y, INVTX1_6_Y, INVTX1_7_Y}),
		.sram_inv({INVTX1_0_Y, INVTX1_1_Y, INVTX1_2_Y, INVTX1_3_Y}),
		.out(out));

endmodule
// ----- END Verilog module for lut4 -----

//----- Default net type -----
`default_nettype wire



