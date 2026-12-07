//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Multiplexers
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 00:52:11 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size6 -----
module mux_rram_1level_size6(in,
                             blb,
                             wl,
                             out);
//----- INPUT PORTS -----
input [0:5] in;
//----- INPUT PORTS -----
input [0:6] blb;
//----- INPUT PORTS -----
input [0:6] wl;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----

// ---- BEGIN Internal Logic of a RRAM-based MUX module -----
// ---- BEGIN Internal wires of a RRAM-based MUX module -----
	wire [0:5] mux_l0_in;
// ---- END Internal wires of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of a branch RRAM-based MUX module -----
	mux_rram_1level_basis_input6_mem6 mux_rram_1level_basis_input6_mem6_0_ (
		mux_l0_in[0:5],
		blb[0:6],
		wl[0:6],
		mux_l1_in[0]);
// ---- END Instanciation of a branch RRAM-based MUX module -----

// ---- END Internal Logic of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_0_ (
		in[0],
		mux_l0_in[0]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_1_ (
		in[1],
		mux_l0_in[1]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_2_ (
		in[2],
		mux_l0_in[2]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_3_ (
		in[3],
		mux_l0_in[3]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_4_ (
		in[4],
		mux_l0_in[4]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_5_ (
		in[5],
		mux_l0_in[5]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an output buffer module -----
	INVTX1 INVTX1_6_ (
		mux_l1_in[0],
		out[0]);
// ---- END Instanciation of an output buffer module -----

endmodule
// ----- END Verilog module for mux_rram_1level_size6 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size2 -----
module mux_rram_1level_size2(in,
                             blb,
                             wl,
                             out);
//----- INPUT PORTS -----
input [0:1] in;
//----- INPUT PORTS -----
input [0:2] blb;
//----- INPUT PORTS -----
input [0:2] wl;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----

// ---- BEGIN Internal Logic of a RRAM-based MUX module -----
// ---- BEGIN Internal wires of a RRAM-based MUX module -----
	wire [0:1] mux_l0_in;
// ---- END Internal wires of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of a branch RRAM-based MUX module -----
	mux_rram_1level_basis_input2_mem2 mux_rram_1level_basis_input2_mem2_0_ (
		mux_l0_in[0:1],
		blb[0:2],
		wl[0:2],
		mux_l1_in[0]);
// ---- END Instanciation of a branch RRAM-based MUX module -----

// ---- END Internal Logic of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_0_ (
		in[0],
		mux_l0_in[0]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_1_ (
		in[1],
		mux_l0_in[1]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an output buffer module -----
	INVTX1 INVTX1_2_ (
		mux_l1_in[0],
		out[0]);
// ---- END Instanciation of an output buffer module -----

endmodule
// ----- END Verilog module for mux_rram_1level_size2 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size8 -----
module mux_rram_1level_size8(in,
                             blb,
                             wl,
                             out);
//----- INPUT PORTS -----
input [0:7] in;
//----- INPUT PORTS -----
input [0:8] blb;
//----- INPUT PORTS -----
input [0:8] wl;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----

// ---- BEGIN Internal Logic of a RRAM-based MUX module -----
// ---- BEGIN Internal wires of a RRAM-based MUX module -----
	wire [0:7] mux_l0_in;
// ---- END Internal wires of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of a branch RRAM-based MUX module -----
	mux_rram_1level_basis_input8_mem8 mux_rram_1level_basis_input8_mem8_0_ (
		mux_l0_in[0:7],
		blb[0:8],
		wl[0:8],
		mux_l1_in[0]);
// ---- END Instanciation of a branch RRAM-based MUX module -----

// ---- END Internal Logic of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_0_ (
		in[0],
		mux_l0_in[0]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_1_ (
		in[1],
		mux_l0_in[1]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_2_ (
		in[2],
		mux_l0_in[2]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_3_ (
		in[3],
		mux_l0_in[3]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_4_ (
		in[4],
		mux_l0_in[4]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_5_ (
		in[5],
		mux_l0_in[5]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_6_ (
		in[6],
		mux_l0_in[6]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_7_ (
		in[7],
		mux_l0_in[7]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an output buffer module -----
	INVTX1 INVTX1_8_ (
		mux_l1_in[0],
		out[0]);
// ---- END Instanciation of an output buffer module -----

endmodule
// ----- END Verilog module for mux_rram_1level_size8 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size9 -----
module mux_rram_1level_size9(in,
                             blb,
                             wl,
                             out);
//----- INPUT PORTS -----
input [0:8] in;
//----- INPUT PORTS -----
input [0:9] blb;
//----- INPUT PORTS -----
input [0:9] wl;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----

// ---- BEGIN Internal Logic of a RRAM-based MUX module -----
// ---- BEGIN Internal wires of a RRAM-based MUX module -----
	wire [0:8] mux_l0_in;
// ---- END Internal wires of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of a branch RRAM-based MUX module -----
	mux_rram_1level_basis_input9_mem9 mux_rram_1level_basis_input9_mem9_0_ (
		mux_l0_in[0:8],
		blb[0:9],
		wl[0:9],
		mux_l1_in[0]);
// ---- END Instanciation of a branch RRAM-based MUX module -----

// ---- END Internal Logic of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_0_ (
		in[0],
		mux_l0_in[0]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_1_ (
		in[1],
		mux_l0_in[1]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_2_ (
		in[2],
		mux_l0_in[2]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_3_ (
		in[3],
		mux_l0_in[3]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_4_ (
		in[4],
		mux_l0_in[4]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_5_ (
		in[5],
		mux_l0_in[5]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_6_ (
		in[6],
		mux_l0_in[6]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_7_ (
		in[7],
		mux_l0_in[7]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_8_ (
		in[8],
		mux_l0_in[8]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an output buffer module -----
	INVTX1 INVTX1_9_ (
		mux_l1_in[0],
		out[0]);
// ---- END Instanciation of an output buffer module -----

endmodule
// ----- END Verilog module for mux_rram_1level_size9 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size3 -----
module mux_rram_1level_size3(in,
                             blb,
                             wl,
                             out);
//----- INPUT PORTS -----
input [0:2] in;
//----- INPUT PORTS -----
input [0:3] blb;
//----- INPUT PORTS -----
input [0:3] wl;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----

// ---- BEGIN Internal Logic of a RRAM-based MUX module -----
// ---- BEGIN Internal wires of a RRAM-based MUX module -----
	wire [0:2] mux_l0_in;
// ---- END Internal wires of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of a branch RRAM-based MUX module -----
	mux_rram_1level_basis_input3_mem3 mux_rram_1level_basis_input3_mem3_0_ (
		mux_l0_in[0:2],
		blb[0:3],
		wl[0:3],
		mux_l1_in[0]);
// ---- END Instanciation of a branch RRAM-based MUX module -----

// ---- END Internal Logic of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_0_ (
		in[0],
		mux_l0_in[0]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_1_ (
		in[1],
		mux_l0_in[1]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_2_ (
		in[2],
		mux_l0_in[2]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an output buffer module -----
	INVTX1 INVTX1_3_ (
		mux_l1_in[0],
		out[0]);
// ---- END Instanciation of an output buffer module -----

endmodule
// ----- END Verilog module for mux_rram_1level_size3 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size5 -----
module mux_rram_1level_size5(in,
                             blb,
                             wl,
                             out);
//----- INPUT PORTS -----
input [0:4] in;
//----- INPUT PORTS -----
input [0:5] blb;
//----- INPUT PORTS -----
input [0:5] wl;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----

// ---- BEGIN Internal Logic of a RRAM-based MUX module -----
// ---- BEGIN Internal wires of a RRAM-based MUX module -----
	wire [0:4] mux_l0_in;
// ---- END Internal wires of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of a branch RRAM-based MUX module -----
	mux_rram_1level_basis_input5_mem5 mux_rram_1level_basis_input5_mem5_0_ (
		mux_l0_in[0:4],
		blb[0:5],
		wl[0:5],
		mux_l1_in[0]);
// ---- END Instanciation of a branch RRAM-based MUX module -----

// ---- END Internal Logic of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_0_ (
		in[0],
		mux_l0_in[0]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_1_ (
		in[1],
		mux_l0_in[1]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_2_ (
		in[2],
		mux_l0_in[2]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_3_ (
		in[3],
		mux_l0_in[3]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_4_ (
		in[4],
		mux_l0_in[4]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an output buffer module -----
	INVTX1 INVTX1_5_ (
		mux_l1_in[0],
		out[0]);
// ---- END Instanciation of an output buffer module -----

endmodule
// ----- END Verilog module for mux_rram_1level_size5 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size4 -----
module mux_rram_1level_size4(in,
                             blb,
                             wl,
                             out);
//----- INPUT PORTS -----
input [0:3] in;
//----- INPUT PORTS -----
input [0:4] blb;
//----- INPUT PORTS -----
input [0:4] wl;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----

// ---- BEGIN Internal Logic of a RRAM-based MUX module -----
// ---- BEGIN Internal wires of a RRAM-based MUX module -----
	wire [0:3] mux_l0_in;
// ---- END Internal wires of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of a branch RRAM-based MUX module -----
	mux_rram_1level_basis_input4_mem4 mux_rram_1level_basis_input4_mem4_0_ (
		mux_l0_in[0:3],
		blb[0:4],
		wl[0:4],
		mux_l1_in[0]);
// ---- END Instanciation of a branch RRAM-based MUX module -----

// ---- END Internal Logic of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_0_ (
		in[0],
		mux_l0_in[0]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_1_ (
		in[1],
		mux_l0_in[1]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_2_ (
		in[2],
		mux_l0_in[2]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_3_ (
		in[3],
		mux_l0_in[3]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an output buffer module -----
	INVTX1 INVTX1_4_ (
		mux_l1_in[0],
		out[0]);
// ---- END Instanciation of an output buffer module -----

endmodule
// ----- END Verilog module for mux_rram_1level_size4 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size14 -----
module mux_rram_1level_size14(in,
                              blb,
                              wl,
                              out);
//----- INPUT PORTS -----
input [0:13] in;
//----- INPUT PORTS -----
input [0:14] blb;
//----- INPUT PORTS -----
input [0:14] wl;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----

// ---- BEGIN Internal Logic of a RRAM-based MUX module -----
// ---- BEGIN Internal wires of a RRAM-based MUX module -----
	wire [0:13] mux_l0_in;
// ---- END Internal wires of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of a branch RRAM-based MUX module -----
	mux_rram_1level_basis_input14_mem14 mux_rram_1level_basis_input14_mem14_0_ (
		mux_l0_in[0:13],
		blb[0:14],
		wl[0:14],
		mux_l1_in[0]);
// ---- END Instanciation of a branch RRAM-based MUX module -----

// ---- END Internal Logic of a RRAM-based MUX module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_0_ (
		in[0],
		mux_l0_in[0]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_1_ (
		in[1],
		mux_l0_in[1]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_2_ (
		in[2],
		mux_l0_in[2]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_3_ (
		in[3],
		mux_l0_in[3]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_4_ (
		in[4],
		mux_l0_in[4]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_5_ (
		in[5],
		mux_l0_in[5]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_6_ (
		in[6],
		mux_l0_in[6]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_7_ (
		in[7],
		mux_l0_in[7]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_8_ (
		in[8],
		mux_l0_in[8]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_9_ (
		in[9],
		mux_l0_in[9]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_10_ (
		in[10],
		mux_l0_in[10]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_11_ (
		in[11],
		mux_l0_in[11]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_12_ (
		in[12],
		mux_l0_in[12]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an input buffer module -----
	INVTX1 INVTX1_13_ (
		in[13],
		mux_l0_in[13]);
// ---- END Instanciation of an input buffer module -----

// ---- BEGIN Instanciation of an output buffer module -----
	INVTX1 INVTX1_14_ (
		mux_l1_in[0],
		out[0]);
// ---- END Instanciation of an output buffer module -----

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




