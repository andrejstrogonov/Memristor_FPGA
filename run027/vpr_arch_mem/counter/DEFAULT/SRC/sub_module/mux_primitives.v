//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Multiplexer primitives
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 00:48:26 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input6_mem6 -----
module mux_rram_1level_basis_input6_mem6(in,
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

// ---- Structure-level description of RRAM MUX -----
	PROG_TE PROG_TE_0_ (
		in[0],
		wl[0],
		blb[0],
		out[0]);
	PROG_TE PROG_TE_1_ (
		in[1],
		wl[1],
		blb[1],
		out[0]);
	PROG_TE PROG_TE_2_ (
		in[2],
		wl[2],
		blb[2],
		out[0]);
	PROG_TE PROG_TE_3_ (
		in[3],
		wl[3],
		blb[3],
		out[0]);
	PROG_TE PROG_TE_4_ (
		in[4],
		wl[4],
		blb[4],
		out[0]);
	PROG_TE PROG_TE_5_ (
		in[5],
		wl[5],
		blb[5],
		out[0]);
	PROG_BE PROG_BE_0_ (
		out[0],
		wl[6],
		blb[6]);
endmodule
// ----- END Verilog module for mux_rram_1level_basis_input6_mem6 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input2_mem2 -----
module mux_rram_1level_basis_input2_mem2(in,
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

// ---- Structure-level description of RRAM MUX -----
	PROG_TE PROG_TE_0_ (
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0]);
	PROG_TE PROG_TE_1_ (
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0]);
	PROG_BE PROG_BE_0_ (
		out[0],
		out[0],
		wl[2],
		blb[2],
		wl[2],
		blb[2]);
endmodule
// ----- END Verilog module for mux_rram_1level_basis_input2_mem2 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input8_mem8 -----
module mux_rram_1level_basis_input8_mem8(in,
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

// ---- Structure-level description of RRAM MUX -----
	PROG_TE PROG_TE_0_ (
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0]);
	PROG_TE PROG_TE_1_ (
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0]);
	PROG_TE PROG_TE_2_ (
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0]);
	PROG_TE PROG_TE_3_ (
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0]);
	PROG_TE PROG_TE_4_ (
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0]);
	PROG_TE PROG_TE_5_ (
		in[5],
		wl[5],
		blb[5],
		out[0],
		in[5],
		wl[5],
		blb[5],
		out[0],
		in[5],
		wl[5],
		blb[5],
		out[0]);
	PROG_TE PROG_TE_6_ (
		in[6],
		wl[6],
		blb[6],
		out[0],
		in[6],
		wl[6],
		blb[6],
		out[0],
		in[6],
		wl[6],
		blb[6],
		out[0]);
	PROG_TE PROG_TE_7_ (
		in[7],
		wl[7],
		blb[7],
		out[0],
		in[7],
		wl[7],
		blb[7],
		out[0],
		in[7],
		wl[7],
		blb[7],
		out[0]);
	PROG_BE PROG_BE_0_ (
		out[0],
		out[0],
		out[0],
		wl[8],
		blb[8],
		wl[8],
		blb[8],
		wl[8],
		blb[8]);
endmodule
// ----- END Verilog module for mux_rram_1level_basis_input8_mem8 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input9_mem9 -----
module mux_rram_1level_basis_input9_mem9(in,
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

// ---- Structure-level description of RRAM MUX -----
	PROG_TE PROG_TE_0_ (
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0]);
	PROG_TE PROG_TE_1_ (
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0]);
	PROG_TE PROG_TE_2_ (
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0]);
	PROG_TE PROG_TE_3_ (
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0]);
	PROG_TE PROG_TE_4_ (
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0]);
	PROG_TE PROG_TE_5_ (
		in[5],
		wl[5],
		blb[5],
		out[0],
		in[5],
		wl[5],
		blb[5],
		out[0],
		in[5],
		wl[5],
		blb[5],
		out[0],
		in[5],
		wl[5],
		blb[5],
		out[0]);
	PROG_TE PROG_TE_6_ (
		in[6],
		wl[6],
		blb[6],
		out[0],
		in[6],
		wl[6],
		blb[6],
		out[0],
		in[6],
		wl[6],
		blb[6],
		out[0],
		in[6],
		wl[6],
		blb[6],
		out[0]);
	PROG_TE PROG_TE_7_ (
		in[7],
		wl[7],
		blb[7],
		out[0],
		in[7],
		wl[7],
		blb[7],
		out[0],
		in[7],
		wl[7],
		blb[7],
		out[0],
		in[7],
		wl[7],
		blb[7],
		out[0]);
	PROG_TE PROG_TE_8_ (
		in[8],
		wl[8],
		blb[8],
		out[0],
		in[8],
		wl[8],
		blb[8],
		out[0],
		in[8],
		wl[8],
		blb[8],
		out[0],
		in[8],
		wl[8],
		blb[8],
		out[0]);
	PROG_BE PROG_BE_0_ (
		out[0],
		out[0],
		out[0],
		out[0],
		wl[9],
		blb[9],
		wl[9],
		blb[9],
		wl[9],
		blb[9],
		wl[9],
		blb[9]);
endmodule
// ----- END Verilog module for mux_rram_1level_basis_input9_mem9 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input3_mem3 -----
module mux_rram_1level_basis_input3_mem3(in,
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

// ---- Structure-level description of RRAM MUX -----
	PROG_TE PROG_TE_0_ (
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0]);
	PROG_TE PROG_TE_1_ (
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0]);
	PROG_TE PROG_TE_2_ (
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0]);
	PROG_BE PROG_BE_0_ (
		out[0],
		out[0],
		out[0],
		out[0],
		out[0],
		wl[3],
		blb[3],
		wl[3],
		blb[3],
		wl[3],
		blb[3],
		wl[3],
		blb[3],
		wl[3],
		blb[3]);
endmodule
// ----- END Verilog module for mux_rram_1level_basis_input3_mem3 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input5_mem5 -----
module mux_rram_1level_basis_input5_mem5(in,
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

// ---- Structure-level description of RRAM MUX -----
	PROG_TE PROG_TE_0_ (
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0]);
	PROG_TE PROG_TE_1_ (
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0]);
	PROG_TE PROG_TE_2_ (
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0]);
	PROG_TE PROG_TE_3_ (
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0]);
	PROG_TE PROG_TE_4_ (
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0]);
	PROG_BE PROG_BE_0_ (
		out[0],
		out[0],
		out[0],
		out[0],
		out[0],
		out[0],
		wl[5],
		blb[5],
		wl[5],
		blb[5],
		wl[5],
		blb[5],
		wl[5],
		blb[5],
		wl[5],
		blb[5],
		wl[5],
		blb[5]);
endmodule
// ----- END Verilog module for mux_rram_1level_basis_input5_mem5 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input4_mem4 -----
module mux_rram_1level_basis_input4_mem4(in,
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

// ---- Structure-level description of RRAM MUX -----
	PROG_TE PROG_TE_0_ (
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0]);
	PROG_TE PROG_TE_1_ (
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0]);
	PROG_TE PROG_TE_2_ (
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0]);
	PROG_TE PROG_TE_3_ (
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0]);
	PROG_BE PROG_BE_0_ (
		out[0],
		out[0],
		out[0],
		out[0],
		out[0],
		out[0],
		out[0],
		wl[4],
		blb[4],
		wl[4],
		blb[4],
		wl[4],
		blb[4],
		wl[4],
		blb[4],
		wl[4],
		blb[4],
		wl[4],
		blb[4],
		wl[4],
		blb[4]);
endmodule
// ----- END Verilog module for mux_rram_1level_basis_input4_mem4 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input14_mem14 -----
module mux_rram_1level_basis_input14_mem14(in,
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

// ---- Structure-level description of RRAM MUX -----
	PROG_TE PROG_TE_0_ (
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0],
		in[0],
		wl[0],
		blb[0],
		out[0]);
	PROG_TE PROG_TE_1_ (
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0],
		in[1],
		wl[1],
		blb[1],
		out[0]);
	PROG_TE PROG_TE_2_ (
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0],
		in[2],
		wl[2],
		blb[2],
		out[0]);
	PROG_TE PROG_TE_3_ (
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0],
		in[3],
		wl[3],
		blb[3],
		out[0]);
	PROG_TE PROG_TE_4_ (
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0],
		in[4],
		wl[4],
		blb[4],
		out[0]);
	PROG_TE PROG_TE_5_ (
		in[5],
		wl[5],
		blb[5],
		out[0],
		in[5],
		wl[5],
		blb[5],
		out[0],
		in[5],
		wl[5],
		blb[5],
		out[0],
		in[5],
		wl[5],
		blb[5],
		out[0],
		in[5],
		wl[5],
		blb[5],
		out[0],
		in[5],
		wl[5],
		blb[5],
		out[0],
		in[5],
		wl[5],
		blb[5],
		out[0],
		in[5],
		wl[5],
		blb[5],
		out[0]);
	PROG_TE PROG_TE_6_ (
		in[6],
		wl[6],
		blb[6],
		out[0],
		in[6],
		wl[6],
		blb[6],
		out[0],
		in[6],
		wl[6],
		blb[6],
		out[0],
		in[6],
		wl[6],
		blb[6],
		out[0],
		in[6],
		wl[6],
		blb[6],
		out[0],
		in[6],
		wl[6],
		blb[6],
		out[0],
		in[6],
		wl[6],
		blb[6],
		out[0],
		in[6],
		wl[6],
		blb[6],
		out[0]);
	PROG_TE PROG_TE_7_ (
		in[7],
		wl[7],
		blb[7],
		out[0],
		in[7],
		wl[7],
		blb[7],
		out[0],
		in[7],
		wl[7],
		blb[7],
		out[0],
		in[7],
		wl[7],
		blb[7],
		out[0],
		in[7],
		wl[7],
		blb[7],
		out[0],
		in[7],
		wl[7],
		blb[7],
		out[0],
		in[7],
		wl[7],
		blb[7],
		out[0],
		in[7],
		wl[7],
		blb[7],
		out[0]);
	PROG_TE PROG_TE_8_ (
		in[8],
		wl[8],
		blb[8],
		out[0],
		in[8],
		wl[8],
		blb[8],
		out[0],
		in[8],
		wl[8],
		blb[8],
		out[0],
		in[8],
		wl[8],
		blb[8],
		out[0],
		in[8],
		wl[8],
		blb[8],
		out[0],
		in[8],
		wl[8],
		blb[8],
		out[0],
		in[8],
		wl[8],
		blb[8],
		out[0],
		in[8],
		wl[8],
		blb[8],
		out[0]);
	PROG_TE PROG_TE_9_ (
		in[9],
		wl[9],
		blb[9],
		out[0],
		in[9],
		wl[9],
		blb[9],
		out[0],
		in[9],
		wl[9],
		blb[9],
		out[0],
		in[9],
		wl[9],
		blb[9],
		out[0],
		in[9],
		wl[9],
		blb[9],
		out[0],
		in[9],
		wl[9],
		blb[9],
		out[0],
		in[9],
		wl[9],
		blb[9],
		out[0],
		in[9],
		wl[9],
		blb[9],
		out[0]);
	PROG_TE PROG_TE_10_ (
		in[10],
		wl[10],
		blb[10],
		out[0],
		in[10],
		wl[10],
		blb[10],
		out[0],
		in[10],
		wl[10],
		blb[10],
		out[0],
		in[10],
		wl[10],
		blb[10],
		out[0],
		in[10],
		wl[10],
		blb[10],
		out[0],
		in[10],
		wl[10],
		blb[10],
		out[0],
		in[10],
		wl[10],
		blb[10],
		out[0],
		in[10],
		wl[10],
		blb[10],
		out[0]);
	PROG_TE PROG_TE_11_ (
		in[11],
		wl[11],
		blb[11],
		out[0],
		in[11],
		wl[11],
		blb[11],
		out[0],
		in[11],
		wl[11],
		blb[11],
		out[0],
		in[11],
		wl[11],
		blb[11],
		out[0],
		in[11],
		wl[11],
		blb[11],
		out[0],
		in[11],
		wl[11],
		blb[11],
		out[0],
		in[11],
		wl[11],
		blb[11],
		out[0],
		in[11],
		wl[11],
		blb[11],
		out[0]);
	PROG_TE PROG_TE_12_ (
		in[12],
		wl[12],
		blb[12],
		out[0],
		in[12],
		wl[12],
		blb[12],
		out[0],
		in[12],
		wl[12],
		blb[12],
		out[0],
		in[12],
		wl[12],
		blb[12],
		out[0],
		in[12],
		wl[12],
		blb[12],
		out[0],
		in[12],
		wl[12],
		blb[12],
		out[0],
		in[12],
		wl[12],
		blb[12],
		out[0],
		in[12],
		wl[12],
		blb[12],
		out[0]);
	PROG_TE PROG_TE_13_ (
		in[13],
		wl[13],
		blb[13],
		out[0],
		in[13],
		wl[13],
		blb[13],
		out[0],
		in[13],
		wl[13],
		blb[13],
		out[0],
		in[13],
		wl[13],
		blb[13],
		out[0],
		in[13],
		wl[13],
		blb[13],
		out[0],
		in[13],
		wl[13],
		blb[13],
		out[0],
		in[13],
		wl[13],
		blb[13],
		out[0],
		in[13],
		wl[13],
		blb[13],
		out[0]);
	PROG_BE PROG_BE_0_ (
		out[0],
		out[0],
		out[0],
		out[0],
		out[0],
		out[0],
		out[0],
		out[0],
		wl[14],
		blb[14],
		wl[14],
		blb[14],
		wl[14],
		blb[14],
		wl[14],
		blb[14],
		wl[14],
		blb[14],
		wl[14],
		blb[14],
		wl[14],
		blb[14],
		wl[14],
		blb[14]);
endmodule
// ----- END Verilog module for mux_rram_1level_basis_input14_mem14 -----

//----- Default net type -----
`default_nettype wire

//----- Default net type -----
`default_nettype none

// ----- Verilog module for lut4_mux_basis_input2_mem1 -----
module lut4_mux_basis_input2_mem1(in,
                                  mem,
                                  mem_inv,
                                  out);
//----- INPUT PORTS -----
input [0:1] in;
//----- INPUT PORTS -----
input [0:0] mem;
//----- INPUT PORTS -----
input [0:0] mem_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----



// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	TGATE TGATE_0_ (
		.A(in[0]),
		.S(mem),
		.Sb(mem_inv),
		.Y(out));

	TGATE TGATE_1_ (
		.A(in[1]),
		.S(mem_inv),
		.Sb(mem),
		.Y(out));

endmodule
// ----- END Verilog module for lut4_mux_basis_input2_mem1 -----

//----- Default net type -----
`default_nettype wire




