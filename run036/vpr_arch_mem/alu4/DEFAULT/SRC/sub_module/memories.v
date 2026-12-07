//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Memories used in FPGA
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Wed Dec  2 12:19:58 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size8_mem -----
module mux_rram_1level_size8_mem(p_reset,
                                 p_set,
                                 prog_clk,
                                 ccff_head,
                                 ccff_tail,
                                 mem_out,
                                 mem_outb);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;
//----- OUTPUT PORTS -----
output [0:7] mem_out;
//----- OUTPUT PORTS -----
output [0:7] mem_outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] ccff_rram_0_ccff_tail;
wire [0:0] ccff_rram_1_ccff_tail;
wire [0:0] ccff_rram_2_ccff_tail;
wire [0:0] ccff_rram_3_ccff_tail;
wire [0:0] ccff_rram_4_ccff_tail;
wire [0:0] ccff_rram_5_ccff_tail;
wire [0:0] ccff_rram_6_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	ccff_rram ccff_rram_0_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(ccff_rram_0_ccff_tail),
		.mem_out(mem_outb[0]),
		.mem_outb(mem_out[0]));

	ccff_rram ccff_rram_1_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_0_ccff_tail),
		.ccff_tail(ccff_rram_1_ccff_tail),
		.mem_out(mem_outb[1]),
		.mem_outb(mem_out[1]));

	ccff_rram ccff_rram_2_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_1_ccff_tail),
		.ccff_tail(ccff_rram_2_ccff_tail),
		.mem_out(mem_outb[2]),
		.mem_outb(mem_out[2]));

	ccff_rram ccff_rram_3_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_2_ccff_tail),
		.ccff_tail(ccff_rram_3_ccff_tail),
		.mem_out(mem_outb[3]),
		.mem_outb(mem_out[3]));

	ccff_rram ccff_rram_4_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_3_ccff_tail),
		.ccff_tail(ccff_rram_4_ccff_tail),
		.mem_out(mem_outb[4]),
		.mem_outb(mem_out[4]));

	ccff_rram ccff_rram_5_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_4_ccff_tail),
		.ccff_tail(ccff_rram_5_ccff_tail),
		.mem_out(mem_outb[5]),
		.mem_outb(mem_out[5]));

	ccff_rram ccff_rram_6_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_5_ccff_tail),
		.ccff_tail(ccff_rram_6_ccff_tail),
		.mem_out(mem_outb[6]),
		.mem_outb(mem_out[6]));

	ccff_rram ccff_rram_7_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_6_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_outb[7]),
		.mem_outb(mem_out[7]));

endmodule
// ----- END Verilog module for mux_rram_1level_size8_mem -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size4_mem -----
module mux_rram_1level_size4_mem(p_reset,
                                 p_set,
                                 prog_clk,
                                 ccff_head,
                                 ccff_tail,
                                 mem_out,
                                 mem_outb);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;
//----- OUTPUT PORTS -----
output [0:3] mem_out;
//----- OUTPUT PORTS -----
output [0:3] mem_outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] ccff_rram_0_ccff_tail;
wire [0:0] ccff_rram_1_ccff_tail;
wire [0:0] ccff_rram_2_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	ccff_rram ccff_rram_0_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(ccff_rram_0_ccff_tail),
		.mem_out(mem_outb[0]),
		.mem_outb(mem_out[0]));

	ccff_rram ccff_rram_1_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_0_ccff_tail),
		.ccff_tail(ccff_rram_1_ccff_tail),
		.mem_out(mem_outb[1]),
		.mem_outb(mem_out[1]));

	ccff_rram ccff_rram_2_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_1_ccff_tail),
		.ccff_tail(ccff_rram_2_ccff_tail),
		.mem_out(mem_outb[2]),
		.mem_outb(mem_out[2]));

	ccff_rram ccff_rram_3_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_2_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_outb[3]),
		.mem_outb(mem_out[3]));

endmodule
// ----- END Verilog module for mux_rram_1level_size4_mem -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size3_mem -----
module mux_rram_1level_size3_mem(p_reset,
                                 p_set,
                                 prog_clk,
                                 ccff_head,
                                 ccff_tail,
                                 mem_out,
                                 mem_outb);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;
//----- OUTPUT PORTS -----
output [0:2] mem_out;
//----- OUTPUT PORTS -----
output [0:2] mem_outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] ccff_rram_0_ccff_tail;
wire [0:0] ccff_rram_1_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	ccff_rram ccff_rram_0_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(ccff_rram_0_ccff_tail),
		.mem_out(mem_outb[0]),
		.mem_outb(mem_out[0]));

	ccff_rram ccff_rram_1_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_0_ccff_tail),
		.ccff_tail(ccff_rram_1_ccff_tail),
		.mem_out(mem_outb[1]),
		.mem_outb(mem_out[1]));

	ccff_rram ccff_rram_2_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_1_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_outb[2]),
		.mem_outb(mem_out[2]));

endmodule
// ----- END Verilog module for mux_rram_1level_size3_mem -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size10_mem -----
module mux_rram_1level_size10_mem(p_reset,
                                  p_set,
                                  prog_clk,
                                  ccff_head,
                                  ccff_tail,
                                  mem_out,
                                  mem_outb);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;
//----- OUTPUT PORTS -----
output [0:9] mem_out;
//----- OUTPUT PORTS -----
output [0:9] mem_outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] ccff_rram_0_ccff_tail;
wire [0:0] ccff_rram_1_ccff_tail;
wire [0:0] ccff_rram_2_ccff_tail;
wire [0:0] ccff_rram_3_ccff_tail;
wire [0:0] ccff_rram_4_ccff_tail;
wire [0:0] ccff_rram_5_ccff_tail;
wire [0:0] ccff_rram_6_ccff_tail;
wire [0:0] ccff_rram_7_ccff_tail;
wire [0:0] ccff_rram_8_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	ccff_rram ccff_rram_0_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(ccff_rram_0_ccff_tail),
		.mem_out(mem_outb[0]),
		.mem_outb(mem_out[0]));

	ccff_rram ccff_rram_1_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_0_ccff_tail),
		.ccff_tail(ccff_rram_1_ccff_tail),
		.mem_out(mem_outb[1]),
		.mem_outb(mem_out[1]));

	ccff_rram ccff_rram_2_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_1_ccff_tail),
		.ccff_tail(ccff_rram_2_ccff_tail),
		.mem_out(mem_outb[2]),
		.mem_outb(mem_out[2]));

	ccff_rram ccff_rram_3_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_2_ccff_tail),
		.ccff_tail(ccff_rram_3_ccff_tail),
		.mem_out(mem_outb[3]),
		.mem_outb(mem_out[3]));

	ccff_rram ccff_rram_4_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_3_ccff_tail),
		.ccff_tail(ccff_rram_4_ccff_tail),
		.mem_out(mem_outb[4]),
		.mem_outb(mem_out[4]));

	ccff_rram ccff_rram_5_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_4_ccff_tail),
		.ccff_tail(ccff_rram_5_ccff_tail),
		.mem_out(mem_outb[5]),
		.mem_outb(mem_out[5]));

	ccff_rram ccff_rram_6_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_5_ccff_tail),
		.ccff_tail(ccff_rram_6_ccff_tail),
		.mem_out(mem_outb[6]),
		.mem_outb(mem_out[6]));

	ccff_rram ccff_rram_7_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_6_ccff_tail),
		.ccff_tail(ccff_rram_7_ccff_tail),
		.mem_out(mem_outb[7]),
		.mem_outb(mem_out[7]));

	ccff_rram ccff_rram_8_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_7_ccff_tail),
		.ccff_tail(ccff_rram_8_ccff_tail),
		.mem_out(mem_outb[8]),
		.mem_outb(mem_out[8]));

	ccff_rram ccff_rram_9_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_8_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_outb[9]),
		.mem_outb(mem_out[9]));

endmodule
// ----- END Verilog module for mux_rram_1level_size10_mem -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size2_mem -----
module mux_rram_1level_size2_mem(p_reset,
                                 p_set,
                                 prog_clk,
                                 ccff_head,
                                 ccff_tail,
                                 mem_out,
                                 mem_outb);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;
//----- OUTPUT PORTS -----
output [0:0] mem_out;
//----- OUTPUT PORTS -----
output [0:0] mem_outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----



// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	ccff_rram ccff_rram_0_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(ccff_tail),
		.mem_out(mem_outb),
		.mem_outb(mem_out));

endmodule
// ----- END Verilog module for mux_rram_1level_size2_mem -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size9_mem -----
module mux_rram_1level_size9_mem(p_reset,
                                 p_set,
                                 prog_clk,
                                 ccff_head,
                                 ccff_tail,
                                 mem_out,
                                 mem_outb);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;
//----- OUTPUT PORTS -----
output [0:8] mem_out;
//----- OUTPUT PORTS -----
output [0:8] mem_outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] ccff_rram_0_ccff_tail;
wire [0:0] ccff_rram_1_ccff_tail;
wire [0:0] ccff_rram_2_ccff_tail;
wire [0:0] ccff_rram_3_ccff_tail;
wire [0:0] ccff_rram_4_ccff_tail;
wire [0:0] ccff_rram_5_ccff_tail;
wire [0:0] ccff_rram_6_ccff_tail;
wire [0:0] ccff_rram_7_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	ccff_rram ccff_rram_0_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(ccff_rram_0_ccff_tail),
		.mem_out(mem_outb[0]),
		.mem_outb(mem_out[0]));

	ccff_rram ccff_rram_1_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_0_ccff_tail),
		.ccff_tail(ccff_rram_1_ccff_tail),
		.mem_out(mem_outb[1]),
		.mem_outb(mem_out[1]));

	ccff_rram ccff_rram_2_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_1_ccff_tail),
		.ccff_tail(ccff_rram_2_ccff_tail),
		.mem_out(mem_outb[2]),
		.mem_outb(mem_out[2]));

	ccff_rram ccff_rram_3_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_2_ccff_tail),
		.ccff_tail(ccff_rram_3_ccff_tail),
		.mem_out(mem_outb[3]),
		.mem_outb(mem_out[3]));

	ccff_rram ccff_rram_4_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_3_ccff_tail),
		.ccff_tail(ccff_rram_4_ccff_tail),
		.mem_out(mem_outb[4]),
		.mem_outb(mem_out[4]));

	ccff_rram ccff_rram_5_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_4_ccff_tail),
		.ccff_tail(ccff_rram_5_ccff_tail),
		.mem_out(mem_outb[5]),
		.mem_outb(mem_out[5]));

	ccff_rram ccff_rram_6_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_5_ccff_tail),
		.ccff_tail(ccff_rram_6_ccff_tail),
		.mem_out(mem_outb[6]),
		.mem_outb(mem_out[6]));

	ccff_rram ccff_rram_7_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_6_ccff_tail),
		.ccff_tail(ccff_rram_7_ccff_tail),
		.mem_out(mem_outb[7]),
		.mem_outb(mem_out[7]));

	ccff_rram ccff_rram_8_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_7_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_outb[8]),
		.mem_outb(mem_out[8]));

endmodule
// ----- END Verilog module for mux_rram_1level_size9_mem -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size12_mem -----
module mux_rram_1level_size12_mem(p_reset,
                                  p_set,
                                  prog_clk,
                                  ccff_head,
                                  ccff_tail,
                                  mem_out,
                                  mem_outb);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;
//----- OUTPUT PORTS -----
output [0:11] mem_out;
//----- OUTPUT PORTS -----
output [0:11] mem_outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] ccff_rram_0_ccff_tail;
wire [0:0] ccff_rram_10_ccff_tail;
wire [0:0] ccff_rram_1_ccff_tail;
wire [0:0] ccff_rram_2_ccff_tail;
wire [0:0] ccff_rram_3_ccff_tail;
wire [0:0] ccff_rram_4_ccff_tail;
wire [0:0] ccff_rram_5_ccff_tail;
wire [0:0] ccff_rram_6_ccff_tail;
wire [0:0] ccff_rram_7_ccff_tail;
wire [0:0] ccff_rram_8_ccff_tail;
wire [0:0] ccff_rram_9_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	ccff_rram ccff_rram_0_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(ccff_rram_0_ccff_tail),
		.mem_out(mem_outb[0]),
		.mem_outb(mem_out[0]));

	ccff_rram ccff_rram_1_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_0_ccff_tail),
		.ccff_tail(ccff_rram_1_ccff_tail),
		.mem_out(mem_outb[1]),
		.mem_outb(mem_out[1]));

	ccff_rram ccff_rram_2_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_1_ccff_tail),
		.ccff_tail(ccff_rram_2_ccff_tail),
		.mem_out(mem_outb[2]),
		.mem_outb(mem_out[2]));

	ccff_rram ccff_rram_3_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_2_ccff_tail),
		.ccff_tail(ccff_rram_3_ccff_tail),
		.mem_out(mem_outb[3]),
		.mem_outb(mem_out[3]));

	ccff_rram ccff_rram_4_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_3_ccff_tail),
		.ccff_tail(ccff_rram_4_ccff_tail),
		.mem_out(mem_outb[4]),
		.mem_outb(mem_out[4]));

	ccff_rram ccff_rram_5_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_4_ccff_tail),
		.ccff_tail(ccff_rram_5_ccff_tail),
		.mem_out(mem_outb[5]),
		.mem_outb(mem_out[5]));

	ccff_rram ccff_rram_6_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_5_ccff_tail),
		.ccff_tail(ccff_rram_6_ccff_tail),
		.mem_out(mem_outb[6]),
		.mem_outb(mem_out[6]));

	ccff_rram ccff_rram_7_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_6_ccff_tail),
		.ccff_tail(ccff_rram_7_ccff_tail),
		.mem_out(mem_outb[7]),
		.mem_outb(mem_out[7]));

	ccff_rram ccff_rram_8_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_7_ccff_tail),
		.ccff_tail(ccff_rram_8_ccff_tail),
		.mem_out(mem_outb[8]),
		.mem_outb(mem_out[8]));

	ccff_rram ccff_rram_9_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_8_ccff_tail),
		.ccff_tail(ccff_rram_9_ccff_tail),
		.mem_out(mem_outb[9]),
		.mem_outb(mem_out[9]));

	ccff_rram ccff_rram_10_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_9_ccff_tail),
		.ccff_tail(ccff_rram_10_ccff_tail),
		.mem_out(mem_outb[10]),
		.mem_outb(mem_out[10]));

	ccff_rram ccff_rram_11_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_10_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_outb[11]),
		.mem_outb(mem_out[11]));

endmodule
// ----- END Verilog module for mux_rram_1level_size12_mem -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size11_mem -----
module mux_rram_1level_size11_mem(p_reset,
                                  p_set,
                                  prog_clk,
                                  ccff_head,
                                  ccff_tail,
                                  mem_out,
                                  mem_outb);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;
//----- OUTPUT PORTS -----
output [0:10] mem_out;
//----- OUTPUT PORTS -----
output [0:10] mem_outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] ccff_rram_0_ccff_tail;
wire [0:0] ccff_rram_1_ccff_tail;
wire [0:0] ccff_rram_2_ccff_tail;
wire [0:0] ccff_rram_3_ccff_tail;
wire [0:0] ccff_rram_4_ccff_tail;
wire [0:0] ccff_rram_5_ccff_tail;
wire [0:0] ccff_rram_6_ccff_tail;
wire [0:0] ccff_rram_7_ccff_tail;
wire [0:0] ccff_rram_8_ccff_tail;
wire [0:0] ccff_rram_9_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	ccff_rram ccff_rram_0_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(ccff_rram_0_ccff_tail),
		.mem_out(mem_outb[0]),
		.mem_outb(mem_out[0]));

	ccff_rram ccff_rram_1_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_0_ccff_tail),
		.ccff_tail(ccff_rram_1_ccff_tail),
		.mem_out(mem_outb[1]),
		.mem_outb(mem_out[1]));

	ccff_rram ccff_rram_2_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_1_ccff_tail),
		.ccff_tail(ccff_rram_2_ccff_tail),
		.mem_out(mem_outb[2]),
		.mem_outb(mem_out[2]));

	ccff_rram ccff_rram_3_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_2_ccff_tail),
		.ccff_tail(ccff_rram_3_ccff_tail),
		.mem_out(mem_outb[3]),
		.mem_outb(mem_out[3]));

	ccff_rram ccff_rram_4_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_3_ccff_tail),
		.ccff_tail(ccff_rram_4_ccff_tail),
		.mem_out(mem_outb[4]),
		.mem_outb(mem_out[4]));

	ccff_rram ccff_rram_5_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_4_ccff_tail),
		.ccff_tail(ccff_rram_5_ccff_tail),
		.mem_out(mem_outb[5]),
		.mem_outb(mem_out[5]));

	ccff_rram ccff_rram_6_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_5_ccff_tail),
		.ccff_tail(ccff_rram_6_ccff_tail),
		.mem_out(mem_outb[6]),
		.mem_outb(mem_out[6]));

	ccff_rram ccff_rram_7_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_6_ccff_tail),
		.ccff_tail(ccff_rram_7_ccff_tail),
		.mem_out(mem_outb[7]),
		.mem_outb(mem_out[7]));

	ccff_rram ccff_rram_8_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_7_ccff_tail),
		.ccff_tail(ccff_rram_8_ccff_tail),
		.mem_out(mem_outb[8]),
		.mem_outb(mem_out[8]));

	ccff_rram ccff_rram_9_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_8_ccff_tail),
		.ccff_tail(ccff_rram_9_ccff_tail),
		.mem_out(mem_outb[9]),
		.mem_outb(mem_out[9]));

	ccff_rram ccff_rram_10_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_9_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_outb[10]),
		.mem_outb(mem_out[10]));

endmodule
// ----- END Verilog module for mux_rram_1level_size11_mem -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size5_mem -----
module mux_rram_1level_size5_mem(p_reset,
                                 p_set,
                                 prog_clk,
                                 ccff_head,
                                 ccff_tail,
                                 mem_out,
                                 mem_outb);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;
//----- OUTPUT PORTS -----
output [0:4] mem_out;
//----- OUTPUT PORTS -----
output [0:4] mem_outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] ccff_rram_0_ccff_tail;
wire [0:0] ccff_rram_1_ccff_tail;
wire [0:0] ccff_rram_2_ccff_tail;
wire [0:0] ccff_rram_3_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	ccff_rram ccff_rram_0_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(ccff_rram_0_ccff_tail),
		.mem_out(mem_outb[0]),
		.mem_outb(mem_out[0]));

	ccff_rram ccff_rram_1_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_0_ccff_tail),
		.ccff_tail(ccff_rram_1_ccff_tail),
		.mem_out(mem_outb[1]),
		.mem_outb(mem_out[1]));

	ccff_rram ccff_rram_2_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_1_ccff_tail),
		.ccff_tail(ccff_rram_2_ccff_tail),
		.mem_out(mem_outb[2]),
		.mem_outb(mem_out[2]));

	ccff_rram ccff_rram_3_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_2_ccff_tail),
		.ccff_tail(ccff_rram_3_ccff_tail),
		.mem_out(mem_outb[3]),
		.mem_outb(mem_out[3]));

	ccff_rram ccff_rram_4_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_3_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_outb[4]),
		.mem_outb(mem_out[4]));

endmodule
// ----- END Verilog module for mux_rram_1level_size5_mem -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for mux_rram_1level_size14_mem -----
module mux_rram_1level_size14_mem(p_reset,
                                  p_set,
                                  prog_clk,
                                  ccff_head,
                                  ccff_tail,
                                  mem_out,
                                  mem_outb);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;
//----- OUTPUT PORTS -----
output [0:13] mem_out;
//----- OUTPUT PORTS -----
output [0:13] mem_outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] ccff_rram_0_ccff_tail;
wire [0:0] ccff_rram_10_ccff_tail;
wire [0:0] ccff_rram_11_ccff_tail;
wire [0:0] ccff_rram_12_ccff_tail;
wire [0:0] ccff_rram_1_ccff_tail;
wire [0:0] ccff_rram_2_ccff_tail;
wire [0:0] ccff_rram_3_ccff_tail;
wire [0:0] ccff_rram_4_ccff_tail;
wire [0:0] ccff_rram_5_ccff_tail;
wire [0:0] ccff_rram_6_ccff_tail;
wire [0:0] ccff_rram_7_ccff_tail;
wire [0:0] ccff_rram_8_ccff_tail;
wire [0:0] ccff_rram_9_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	ccff_rram ccff_rram_0_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(ccff_rram_0_ccff_tail),
		.mem_out(mem_outb[0]),
		.mem_outb(mem_out[0]));

	ccff_rram ccff_rram_1_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_0_ccff_tail),
		.ccff_tail(ccff_rram_1_ccff_tail),
		.mem_out(mem_outb[1]),
		.mem_outb(mem_out[1]));

	ccff_rram ccff_rram_2_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_1_ccff_tail),
		.ccff_tail(ccff_rram_2_ccff_tail),
		.mem_out(mem_outb[2]),
		.mem_outb(mem_out[2]));

	ccff_rram ccff_rram_3_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_2_ccff_tail),
		.ccff_tail(ccff_rram_3_ccff_tail),
		.mem_out(mem_outb[3]),
		.mem_outb(mem_out[3]));

	ccff_rram ccff_rram_4_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_3_ccff_tail),
		.ccff_tail(ccff_rram_4_ccff_tail),
		.mem_out(mem_outb[4]),
		.mem_outb(mem_out[4]));

	ccff_rram ccff_rram_5_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_4_ccff_tail),
		.ccff_tail(ccff_rram_5_ccff_tail),
		.mem_out(mem_outb[5]),
		.mem_outb(mem_out[5]));

	ccff_rram ccff_rram_6_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_5_ccff_tail),
		.ccff_tail(ccff_rram_6_ccff_tail),
		.mem_out(mem_outb[6]),
		.mem_outb(mem_out[6]));

	ccff_rram ccff_rram_7_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_6_ccff_tail),
		.ccff_tail(ccff_rram_7_ccff_tail),
		.mem_out(mem_outb[7]),
		.mem_outb(mem_out[7]));

	ccff_rram ccff_rram_8_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_7_ccff_tail),
		.ccff_tail(ccff_rram_8_ccff_tail),
		.mem_out(mem_outb[8]),
		.mem_outb(mem_out[8]));

	ccff_rram ccff_rram_9_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_8_ccff_tail),
		.ccff_tail(ccff_rram_9_ccff_tail),
		.mem_out(mem_outb[9]),
		.mem_outb(mem_out[9]));

	ccff_rram ccff_rram_10_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_9_ccff_tail),
		.ccff_tail(ccff_rram_10_ccff_tail),
		.mem_out(mem_outb[10]),
		.mem_outb(mem_out[10]));

	ccff_rram ccff_rram_11_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_10_ccff_tail),
		.ccff_tail(ccff_rram_11_ccff_tail),
		.mem_out(mem_outb[11]),
		.mem_outb(mem_out[11]));

	ccff_rram ccff_rram_12_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_11_ccff_tail),
		.ccff_tail(ccff_rram_12_ccff_tail),
		.mem_out(mem_outb[12]),
		.mem_outb(mem_out[12]));

	ccff_rram ccff_rram_13_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_12_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_outb[13]),
		.mem_outb(mem_out[13]));

endmodule
// ----- END Verilog module for mux_rram_1level_size14_mem -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for lut4_ccff_rram_mem -----
module lut4_ccff_rram_mem(p_reset,
                          p_set,
                          prog_clk,
                          ccff_head,
                          ccff_tail,
                          mem_out,
                          mem_outb);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;
//----- OUTPUT PORTS -----
output [0:15] mem_out;
//----- OUTPUT PORTS -----
output [0:15] mem_outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] ccff_rram_0_ccff_tail;
wire [0:0] ccff_rram_10_ccff_tail;
wire [0:0] ccff_rram_11_ccff_tail;
wire [0:0] ccff_rram_12_ccff_tail;
wire [0:0] ccff_rram_13_ccff_tail;
wire [0:0] ccff_rram_14_ccff_tail;
wire [0:0] ccff_rram_1_ccff_tail;
wire [0:0] ccff_rram_2_ccff_tail;
wire [0:0] ccff_rram_3_ccff_tail;
wire [0:0] ccff_rram_4_ccff_tail;
wire [0:0] ccff_rram_5_ccff_tail;
wire [0:0] ccff_rram_6_ccff_tail;
wire [0:0] ccff_rram_7_ccff_tail;
wire [0:0] ccff_rram_8_ccff_tail;
wire [0:0] ccff_rram_9_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	ccff_rram ccff_rram_0_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(ccff_rram_0_ccff_tail),
		.mem_out(mem_outb[0]),
		.mem_outb(mem_out[0]));

	ccff_rram ccff_rram_1_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_0_ccff_tail),
		.ccff_tail(ccff_rram_1_ccff_tail),
		.mem_out(mem_outb[1]),
		.mem_outb(mem_out[1]));

	ccff_rram ccff_rram_2_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_1_ccff_tail),
		.ccff_tail(ccff_rram_2_ccff_tail),
		.mem_out(mem_outb[2]),
		.mem_outb(mem_out[2]));

	ccff_rram ccff_rram_3_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_2_ccff_tail),
		.ccff_tail(ccff_rram_3_ccff_tail),
		.mem_out(mem_outb[3]),
		.mem_outb(mem_out[3]));

	ccff_rram ccff_rram_4_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_3_ccff_tail),
		.ccff_tail(ccff_rram_4_ccff_tail),
		.mem_out(mem_outb[4]),
		.mem_outb(mem_out[4]));

	ccff_rram ccff_rram_5_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_4_ccff_tail),
		.ccff_tail(ccff_rram_5_ccff_tail),
		.mem_out(mem_outb[5]),
		.mem_outb(mem_out[5]));

	ccff_rram ccff_rram_6_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_5_ccff_tail),
		.ccff_tail(ccff_rram_6_ccff_tail),
		.mem_out(mem_outb[6]),
		.mem_outb(mem_out[6]));

	ccff_rram ccff_rram_7_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_6_ccff_tail),
		.ccff_tail(ccff_rram_7_ccff_tail),
		.mem_out(mem_outb[7]),
		.mem_outb(mem_out[7]));

	ccff_rram ccff_rram_8_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_7_ccff_tail),
		.ccff_tail(ccff_rram_8_ccff_tail),
		.mem_out(mem_outb[8]),
		.mem_outb(mem_out[8]));

	ccff_rram ccff_rram_9_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_8_ccff_tail),
		.ccff_tail(ccff_rram_9_ccff_tail),
		.mem_out(mem_outb[9]),
		.mem_outb(mem_out[9]));

	ccff_rram ccff_rram_10_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_9_ccff_tail),
		.ccff_tail(ccff_rram_10_ccff_tail),
		.mem_out(mem_outb[10]),
		.mem_outb(mem_out[10]));

	ccff_rram ccff_rram_11_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_10_ccff_tail),
		.ccff_tail(ccff_rram_11_ccff_tail),
		.mem_out(mem_outb[11]),
		.mem_outb(mem_out[11]));

	ccff_rram ccff_rram_12_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_11_ccff_tail),
		.ccff_tail(ccff_rram_12_ccff_tail),
		.mem_out(mem_outb[12]),
		.mem_outb(mem_out[12]));

	ccff_rram ccff_rram_13_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_12_ccff_tail),
		.ccff_tail(ccff_rram_13_ccff_tail),
		.mem_out(mem_outb[13]),
		.mem_outb(mem_out[13]));

	ccff_rram ccff_rram_14_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_13_ccff_tail),
		.ccff_tail(ccff_rram_14_ccff_tail),
		.mem_out(mem_outb[14]),
		.mem_outb(mem_out[14]));

	ccff_rram ccff_rram_15_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_rram_14_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_outb[15]),
		.mem_outb(mem_out[15]));

endmodule
// ----- END Verilog module for lut4_ccff_rram_mem -----

//----- Default net type -----
`default_nettype wire




//----- Default net type -----
`default_nettype none

// ----- Verilog module for io_ccff_rram_mem -----
module io_ccff_rram_mem(p_reset,
                        p_set,
                        prog_clk,
                        ccff_head,
                        ccff_tail,
                        mem_out,
                        mem_outb);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;
//----- OUTPUT PORTS -----
output [0:0] mem_out;
//----- OUTPUT PORTS -----
output [0:0] mem_outb;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----



// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	ccff_rram ccff_rram_0_ (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(ccff_tail),
		.mem_out(mem_outb),
		.mem_outb(mem_out));

endmodule
// ----- END Verilog module for io_ccff_rram_mem -----

//----- Default net type -----
`default_nettype wire




