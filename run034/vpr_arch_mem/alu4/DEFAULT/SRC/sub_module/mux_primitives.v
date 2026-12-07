//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Multiplexer primitives
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 01:24:54 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input8_mem8 -----
module mux_rram_1level_basis_input8_mem8(in,
                                         mem,
                                         mem_inv,
                                         out);
//----- INPUT PORTS -----
input [0:7] in;
//----- INPUT PORTS -----
input [0:7] mem;
//----- INPUT PORTS -----
input [0:7] mem_inv;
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
		.S(mem[0]),
		.Sb(mem_inv[0]),
		.Y(out));

	TGATE TGATE_1_ (
		.A(in[1]),
		.S(mem[1]),
		.Sb(mem_inv[1]),
		.Y(out));

	TGATE TGATE_2_ (
		.A(in[2]),
		.S(mem[2]),
		.Sb(mem_inv[2]),
		.Y(out));

	TGATE TGATE_3_ (
		.A(in[3]),
		.S(mem[3]),
		.Sb(mem_inv[3]),
		.Y(out));

	TGATE TGATE_4_ (
		.A(in[4]),
		.S(mem[4]),
		.Sb(mem_inv[4]),
		.Y(out));

	TGATE TGATE_5_ (
		.A(in[5]),
		.S(mem[5]),
		.Sb(mem_inv[5]),
		.Y(out));

	TGATE TGATE_6_ (
		.A(in[6]),
		.S(mem[6]),
		.Sb(mem_inv[6]),
		.Y(out));

	TGATE TGATE_7_ (
		.A(in[7]),
		.S(mem[7]),
		.Sb(mem_inv[7]),
		.Y(out));

endmodule
// ----- END Verilog module for mux_rram_1level_basis_input8_mem8 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input4_mem4 -----
module mux_rram_1level_basis_input4_mem4(in,
                                         mem,
                                         mem_inv,
                                         out);
//----- INPUT PORTS -----
input [0:3] in;
//----- INPUT PORTS -----
input [0:3] mem;
//----- INPUT PORTS -----
input [0:3] mem_inv;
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
		.S(mem[0]),
		.Sb(mem_inv[0]),
		.Y(out));

	TGATE TGATE_1_ (
		.A(in[1]),
		.S(mem[1]),
		.Sb(mem_inv[1]),
		.Y(out));

	TGATE TGATE_2_ (
		.A(in[2]),
		.S(mem[2]),
		.Sb(mem_inv[2]),
		.Y(out));

	TGATE TGATE_3_ (
		.A(in[3]),
		.S(mem[3]),
		.Sb(mem_inv[3]),
		.Y(out));

endmodule
// ----- END Verilog module for mux_rram_1level_basis_input4_mem4 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input3_mem3 -----
module mux_rram_1level_basis_input3_mem3(in,
                                         mem,
                                         mem_inv,
                                         out);
//----- INPUT PORTS -----
input [0:2] in;
//----- INPUT PORTS -----
input [0:2] mem;
//----- INPUT PORTS -----
input [0:2] mem_inv;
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
		.S(mem[0]),
		.Sb(mem_inv[0]),
		.Y(out));

	TGATE TGATE_1_ (
		.A(in[1]),
		.S(mem[1]),
		.Sb(mem_inv[1]),
		.Y(out));

	TGATE TGATE_2_ (
		.A(in[2]),
		.S(mem[2]),
		.Sb(mem_inv[2]),
		.Y(out));

endmodule
// ----- END Verilog module for mux_rram_1level_basis_input3_mem3 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input10_mem10 -----
module mux_rram_1level_basis_input10_mem10(in,
                                           mem,
                                           mem_inv,
                                           out);
//----- INPUT PORTS -----
input [0:9] in;
//----- INPUT PORTS -----
input [0:9] mem;
//----- INPUT PORTS -----
input [0:9] mem_inv;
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
		.S(mem[0]),
		.Sb(mem_inv[0]),
		.Y(out));

	TGATE TGATE_1_ (
		.A(in[1]),
		.S(mem[1]),
		.Sb(mem_inv[1]),
		.Y(out));

	TGATE TGATE_2_ (
		.A(in[2]),
		.S(mem[2]),
		.Sb(mem_inv[2]),
		.Y(out));

	TGATE TGATE_3_ (
		.A(in[3]),
		.S(mem[3]),
		.Sb(mem_inv[3]),
		.Y(out));

	TGATE TGATE_4_ (
		.A(in[4]),
		.S(mem[4]),
		.Sb(mem_inv[4]),
		.Y(out));

	TGATE TGATE_5_ (
		.A(in[5]),
		.S(mem[5]),
		.Sb(mem_inv[5]),
		.Y(out));

	TGATE TGATE_6_ (
		.A(in[6]),
		.S(mem[6]),
		.Sb(mem_inv[6]),
		.Y(out));

	TGATE TGATE_7_ (
		.A(in[7]),
		.S(mem[7]),
		.Sb(mem_inv[7]),
		.Y(out));

	TGATE TGATE_8_ (
		.A(in[8]),
		.S(mem[8]),
		.Sb(mem_inv[8]),
		.Y(out));

	TGATE TGATE_9_ (
		.A(in[9]),
		.S(mem[9]),
		.Sb(mem_inv[9]),
		.Y(out));

endmodule
// ----- END Verilog module for mux_rram_1level_basis_input10_mem10 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input2_mem1 -----
module mux_rram_1level_basis_input2_mem1(in,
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
// ----- END Verilog module for mux_rram_1level_basis_input2_mem1 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input9_mem9 -----
module mux_rram_1level_basis_input9_mem9(in,
                                         mem,
                                         mem_inv,
                                         out);
//----- INPUT PORTS -----
input [0:8] in;
//----- INPUT PORTS -----
input [0:8] mem;
//----- INPUT PORTS -----
input [0:8] mem_inv;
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
		.S(mem[0]),
		.Sb(mem_inv[0]),
		.Y(out));

	TGATE TGATE_1_ (
		.A(in[1]),
		.S(mem[1]),
		.Sb(mem_inv[1]),
		.Y(out));

	TGATE TGATE_2_ (
		.A(in[2]),
		.S(mem[2]),
		.Sb(mem_inv[2]),
		.Y(out));

	TGATE TGATE_3_ (
		.A(in[3]),
		.S(mem[3]),
		.Sb(mem_inv[3]),
		.Y(out));

	TGATE TGATE_4_ (
		.A(in[4]),
		.S(mem[4]),
		.Sb(mem_inv[4]),
		.Y(out));

	TGATE TGATE_5_ (
		.A(in[5]),
		.S(mem[5]),
		.Sb(mem_inv[5]),
		.Y(out));

	TGATE TGATE_6_ (
		.A(in[6]),
		.S(mem[6]),
		.Sb(mem_inv[6]),
		.Y(out));

	TGATE TGATE_7_ (
		.A(in[7]),
		.S(mem[7]),
		.Sb(mem_inv[7]),
		.Y(out));

	TGATE TGATE_8_ (
		.A(in[8]),
		.S(mem[8]),
		.Sb(mem_inv[8]),
		.Y(out));

endmodule
// ----- END Verilog module for mux_rram_1level_basis_input9_mem9 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input12_mem12 -----
module mux_rram_1level_basis_input12_mem12(in,
                                           mem,
                                           mem_inv,
                                           out);
//----- INPUT PORTS -----
input [0:11] in;
//----- INPUT PORTS -----
input [0:11] mem;
//----- INPUT PORTS -----
input [0:11] mem_inv;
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
		.S(mem[0]),
		.Sb(mem_inv[0]),
		.Y(out));

	TGATE TGATE_1_ (
		.A(in[1]),
		.S(mem[1]),
		.Sb(mem_inv[1]),
		.Y(out));

	TGATE TGATE_2_ (
		.A(in[2]),
		.S(mem[2]),
		.Sb(mem_inv[2]),
		.Y(out));

	TGATE TGATE_3_ (
		.A(in[3]),
		.S(mem[3]),
		.Sb(mem_inv[3]),
		.Y(out));

	TGATE TGATE_4_ (
		.A(in[4]),
		.S(mem[4]),
		.Sb(mem_inv[4]),
		.Y(out));

	TGATE TGATE_5_ (
		.A(in[5]),
		.S(mem[5]),
		.Sb(mem_inv[5]),
		.Y(out));

	TGATE TGATE_6_ (
		.A(in[6]),
		.S(mem[6]),
		.Sb(mem_inv[6]),
		.Y(out));

	TGATE TGATE_7_ (
		.A(in[7]),
		.S(mem[7]),
		.Sb(mem_inv[7]),
		.Y(out));

	TGATE TGATE_8_ (
		.A(in[8]),
		.S(mem[8]),
		.Sb(mem_inv[8]),
		.Y(out));

	TGATE TGATE_9_ (
		.A(in[9]),
		.S(mem[9]),
		.Sb(mem_inv[9]),
		.Y(out));

	TGATE TGATE_10_ (
		.A(in[10]),
		.S(mem[10]),
		.Sb(mem_inv[10]),
		.Y(out));

	TGATE TGATE_11_ (
		.A(in[11]),
		.S(mem[11]),
		.Sb(mem_inv[11]),
		.Y(out));

endmodule
// ----- END Verilog module for mux_rram_1level_basis_input12_mem12 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input11_mem11 -----
module mux_rram_1level_basis_input11_mem11(in,
                                           mem,
                                           mem_inv,
                                           out);
//----- INPUT PORTS -----
input [0:10] in;
//----- INPUT PORTS -----
input [0:10] mem;
//----- INPUT PORTS -----
input [0:10] mem_inv;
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
		.S(mem[0]),
		.Sb(mem_inv[0]),
		.Y(out));

	TGATE TGATE_1_ (
		.A(in[1]),
		.S(mem[1]),
		.Sb(mem_inv[1]),
		.Y(out));

	TGATE TGATE_2_ (
		.A(in[2]),
		.S(mem[2]),
		.Sb(mem_inv[2]),
		.Y(out));

	TGATE TGATE_3_ (
		.A(in[3]),
		.S(mem[3]),
		.Sb(mem_inv[3]),
		.Y(out));

	TGATE TGATE_4_ (
		.A(in[4]),
		.S(mem[4]),
		.Sb(mem_inv[4]),
		.Y(out));

	TGATE TGATE_5_ (
		.A(in[5]),
		.S(mem[5]),
		.Sb(mem_inv[5]),
		.Y(out));

	TGATE TGATE_6_ (
		.A(in[6]),
		.S(mem[6]),
		.Sb(mem_inv[6]),
		.Y(out));

	TGATE TGATE_7_ (
		.A(in[7]),
		.S(mem[7]),
		.Sb(mem_inv[7]),
		.Y(out));

	TGATE TGATE_8_ (
		.A(in[8]),
		.S(mem[8]),
		.Sb(mem_inv[8]),
		.Y(out));

	TGATE TGATE_9_ (
		.A(in[9]),
		.S(mem[9]),
		.Sb(mem_inv[9]),
		.Y(out));

	TGATE TGATE_10_ (
		.A(in[10]),
		.S(mem[10]),
		.Sb(mem_inv[10]),
		.Y(out));

endmodule
// ----- END Verilog module for mux_rram_1level_basis_input11_mem11 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input5_mem5 -----
module mux_rram_1level_basis_input5_mem5(in,
                                         mem,
                                         mem_inv,
                                         out);
//----- INPUT PORTS -----
input [0:4] in;
//----- INPUT PORTS -----
input [0:4] mem;
//----- INPUT PORTS -----
input [0:4] mem_inv;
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
		.S(mem[0]),
		.Sb(mem_inv[0]),
		.Y(out));

	TGATE TGATE_1_ (
		.A(in[1]),
		.S(mem[1]),
		.Sb(mem_inv[1]),
		.Y(out));

	TGATE TGATE_2_ (
		.A(in[2]),
		.S(mem[2]),
		.Sb(mem_inv[2]),
		.Y(out));

	TGATE TGATE_3_ (
		.A(in[3]),
		.S(mem[3]),
		.Sb(mem_inv[3]),
		.Y(out));

	TGATE TGATE_4_ (
		.A(in[4]),
		.S(mem[4]),
		.Sb(mem_inv[4]),
		.Y(out));

endmodule
// ----- END Verilog module for mux_rram_1level_basis_input5_mem5 -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_basis_input14_mem14 -----
module mux_rram_1level_basis_input14_mem14(in,
                                           mem,
                                           mem_inv,
                                           out);
//----- INPUT PORTS -----
input [0:13] in;
//----- INPUT PORTS -----
input [0:13] mem;
//----- INPUT PORTS -----
input [0:13] mem_inv;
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
		.S(mem[0]),
		.Sb(mem_inv[0]),
		.Y(out));

	TGATE TGATE_1_ (
		.A(in[1]),
		.S(mem[1]),
		.Sb(mem_inv[1]),
		.Y(out));

	TGATE TGATE_2_ (
		.A(in[2]),
		.S(mem[2]),
		.Sb(mem_inv[2]),
		.Y(out));

	TGATE TGATE_3_ (
		.A(in[3]),
		.S(mem[3]),
		.Sb(mem_inv[3]),
		.Y(out));

	TGATE TGATE_4_ (
		.A(in[4]),
		.S(mem[4]),
		.Sb(mem_inv[4]),
		.Y(out));

	TGATE TGATE_5_ (
		.A(in[5]),
		.S(mem[5]),
		.Sb(mem_inv[5]),
		.Y(out));

	TGATE TGATE_6_ (
		.A(in[6]),
		.S(mem[6]),
		.Sb(mem_inv[6]),
		.Y(out));

	TGATE TGATE_7_ (
		.A(in[7]),
		.S(mem[7]),
		.Sb(mem_inv[7]),
		.Y(out));

	TGATE TGATE_8_ (
		.A(in[8]),
		.S(mem[8]),
		.Sb(mem_inv[8]),
		.Y(out));

	TGATE TGATE_9_ (
		.A(in[9]),
		.S(mem[9]),
		.Sb(mem_inv[9]),
		.Y(out));

	TGATE TGATE_10_ (
		.A(in[10]),
		.S(mem[10]),
		.Sb(mem_inv[10]),
		.Y(out));

	TGATE TGATE_11_ (
		.A(in[11]),
		.S(mem[11]),
		.Sb(mem_inv[11]),
		.Y(out));

	TGATE TGATE_12_ (
		.A(in[12]),
		.S(mem[12]),
		.Sb(mem_inv[12]),
		.Y(out));

	TGATE TGATE_13_ (
		.A(in[13]),
		.S(mem[13]),
		.Sb(mem_inv[13]),
		.Y(out));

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




