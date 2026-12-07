//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Multiplexer primitives
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 01:26:02 2026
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

	assign out = (mem[0] & in[0]) | (mem[1] & in[1]) | (mem[2] & in[2]) | (mem[3] & in[3]) | (mem[4] & in[4]) | (mem[5] & in[5]) | (mem[6] & in[6]) | (mem[7] & in[7]);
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

	assign out = (mem[0] & in[0]) | (mem[1] & in[1]) | (mem[2] & in[2]) | (mem[3] & in[3]);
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

	assign out = (mem[0] & in[0]) | (mem[1] & in[1]) | (mem[2] & in[2]);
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

	assign out = (mem[0] & in[0]) | (mem[1] & in[1]) | (mem[2] & in[2]) | (mem[3] & in[3]) | (mem[4] & in[4]) | (mem[5] & in[5]) | (mem[6] & in[6]) | (mem[7] & in[7]) | (mem[8] & in[8]) | (mem[9] & in[9]);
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

	assign out = mem ? in[0] : in[1];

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

	assign out = (mem[0] & in[0]) | (mem[1] & in[1]) | (mem[2] & in[2]) | (mem[3] & in[3]) | (mem[4] & in[4]) | (mem[5] & in[5]) | (mem[6] & in[6]) | (mem[7] & in[7]) | (mem[8] & in[8]);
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

	assign out = (mem[0] & in[0]) | (mem[1] & in[1]) | (mem[2] & in[2]) | (mem[3] & in[3]) | (mem[4] & in[4]) | (mem[5] & in[5]) | (mem[6] & in[6]) | (mem[7] & in[7]) | (mem[8] & in[8]) | (mem[9] & in[9]) | (mem[10] & in[10]) | (mem[11] & in[11]);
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

	assign out = (mem[0] & in[0]) | (mem[1] & in[1]) | (mem[2] & in[2]) | (mem[3] & in[3]) | (mem[4] & in[4]) | (mem[5] & in[5]) | (mem[6] & in[6]) | (mem[7] & in[7]) | (mem[8] & in[8]) | (mem[9] & in[9]) | (mem[10] & in[10]);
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

	assign out = (mem[0] & in[0]) | (mem[1] & in[1]) | (mem[2] & in[2]) | (mem[3] & in[3]) | (mem[4] & in[4]);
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

	assign out = (mem[0] & in[0]) | (mem[1] & in[1]) | (mem[2] & in[2]) | (mem[3] & in[3]) | (mem[4] & in[4]) | (mem[5] & in[5]) | (mem[6] & in[6]) | (mem[7] & in[7]) | (mem[8] & in[8]) | (mem[9] & in[9]) | (mem[10] & in[10]) | (mem[11] & in[11]) | (mem[12] & in[12]) | (mem[13] & in[13]);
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

	assign out = mem ? in[0] : in[1];

endmodule
// ----- END Verilog module for lut4_mux_basis_input2_mem1 -----

//----- Default net type -----
`default_nettype wire





module mux_rram_1level_basis_input6_mem6(in,
                                         mem,
                                         mem_inv,
                                         out);
//----- INPUT PORTS -----
input [0:5] in;
//----- INPUT PORTS -----
input [0:5] mem;
//----- INPUT PORTS -----
input [0:5] mem_inv;
//----- OUTPUT PORTS -----
output [0:0] out;

	assign out = (mem[0] & in[0]) | (mem[1] & in[1]) | (mem[2] & in[2]) | (mem[3] & in[3]) | (mem[4] & in[4]) | (mem[5] & in[5]);
endmodule
