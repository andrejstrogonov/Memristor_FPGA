//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Verilog modules for Unique Connection Blocks[2][1]
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 00:48:26 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for cby_2__1_ -----
module cby_2__1_(p_reset,
                 p_set,
                 prog_clk,
                 chany_bottom_in,
                 chany_top_in,
                 ccff_head,
                 chany_bottom_out,
                 chany_top_out,
                 right_grid_left_width_0_height_0_subtile_0__pin_outpad_0_,
                 right_grid_left_width_0_height_0_subtile_1__pin_outpad_0_,
                 right_grid_left_width_0_height_0_subtile_2__pin_outpad_0_,
                 right_grid_left_width_0_height_0_subtile_3__pin_outpad_0_,
                 right_grid_left_width_0_height_0_subtile_4__pin_outpad_0_,
                 right_grid_left_width_0_height_0_subtile_5__pin_outpad_0_,
                 right_grid_left_width_0_height_0_subtile_6__pin_outpad_0_,
                 right_grid_left_width_0_height_0_subtile_7__pin_outpad_0_,
                 left_grid_right_width_0_height_0_subtile_0__pin_I_1_,
                 left_grid_right_width_0_height_0_subtile_0__pin_I_5_,
                 left_grid_right_width_0_height_0_subtile_0__pin_I_9_,
                 ccff_tail);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:8] chany_bottom_in;
//----- INPUT PORTS -----
input [0:8] chany_top_in;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:8] chany_bottom_out;
//----- OUTPUT PORTS -----
output [0:8] chany_top_out;
//----- OUTPUT PORTS -----
output [0:0] right_grid_left_width_0_height_0_subtile_0__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] right_grid_left_width_0_height_0_subtile_1__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] right_grid_left_width_0_height_0_subtile_2__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] right_grid_left_width_0_height_0_subtile_3__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] right_grid_left_width_0_height_0_subtile_4__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] right_grid_left_width_0_height_0_subtile_5__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] right_grid_left_width_0_height_0_subtile_6__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] right_grid_left_width_0_height_0_subtile_7__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] left_grid_right_width_0_height_0_subtile_0__pin_I_1_;
//----- OUTPUT PORTS -----
output [0:0] left_grid_right_width_0_height_0_subtile_0__pin_I_5_;
//----- OUTPUT PORTS -----
output [0:0] left_grid_right_width_0_height_0_subtile_0__pin_I_9_;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:5] mem_left_ipin_0_undriven_mem_out;
wire [0:5] mem_left_ipin_0_undriven_mem_outb;
wire [0:5] mem_left_ipin_1_undriven_mem_out;
wire [0:5] mem_left_ipin_1_undriven_mem_outb;
wire [0:5] mem_left_ipin_2_undriven_mem_out;
wire [0:5] mem_left_ipin_2_undriven_mem_outb;
wire [0:5] mem_left_ipin_3_undriven_mem_out;
wire [0:5] mem_left_ipin_3_undriven_mem_outb;
wire [0:5] mem_left_ipin_4_undriven_mem_out;
wire [0:5] mem_left_ipin_4_undriven_mem_outb;
wire [0:5] mem_left_ipin_5_undriven_mem_out;
wire [0:5] mem_left_ipin_5_undriven_mem_outb;
wire [0:5] mem_left_ipin_6_undriven_mem_out;
wire [0:5] mem_left_ipin_6_undriven_mem_outb;
wire [0:5] mem_left_ipin_7_undriven_mem_out;
wire [0:5] mem_left_ipin_7_undriven_mem_outb;
wire [0:5] mem_right_ipin_0_undriven_mem_out;
wire [0:5] mem_right_ipin_0_undriven_mem_outb;
wire [0:1] mem_right_ipin_1_undriven_mem_out;
wire [0:1] mem_right_ipin_1_undriven_mem_outb;
wire [0:1] mem_right_ipin_2_undriven_mem_out;
wire [0:1] mem_right_ipin_2_undriven_mem_outb;
wire [0:6] mux_left_ipin_0_undriven_blb;
wire [0:6] mux_left_ipin_0_undriven_wl;
wire [0:6] mux_left_ipin_1_undriven_blb;
wire [0:6] mux_left_ipin_1_undriven_wl;
wire [0:6] mux_left_ipin_2_undriven_blb;
wire [0:6] mux_left_ipin_2_undriven_wl;
wire [0:6] mux_left_ipin_3_undriven_blb;
wire [0:6] mux_left_ipin_3_undriven_wl;
wire [0:6] mux_left_ipin_4_undriven_blb;
wire [0:6] mux_left_ipin_4_undriven_wl;
wire [0:6] mux_left_ipin_5_undriven_blb;
wire [0:6] mux_left_ipin_5_undriven_wl;
wire [0:6] mux_left_ipin_6_undriven_blb;
wire [0:6] mux_left_ipin_6_undriven_wl;
wire [0:6] mux_left_ipin_7_undriven_blb;
wire [0:6] mux_left_ipin_7_undriven_wl;
wire [0:6] mux_right_ipin_0_undriven_blb;
wire [0:6] mux_right_ipin_0_undriven_wl;
wire [0:2] mux_right_ipin_1_undriven_blb;
wire [0:2] mux_right_ipin_1_undriven_wl;
wire [0:2] mux_right_ipin_2_undriven_blb;
wire [0:2] mux_right_ipin_2_undriven_wl;
wire [0:0] mux_rram_1level_size2_mem_0_ccff_tail;
wire [0:0] mux_rram_1level_size6_mem_0_ccff_tail;
wire [0:0] mux_rram_1level_size6_mem_1_ccff_tail;
wire [0:0] mux_rram_1level_size6_mem_2_ccff_tail;
wire [0:0] mux_rram_1level_size6_mem_3_ccff_tail;
wire [0:0] mux_rram_1level_size6_mem_4_ccff_tail;
wire [0:0] mux_rram_1level_size6_mem_5_ccff_tail;
wire [0:0] mux_rram_1level_size6_mem_6_ccff_tail;
wire [0:0] mux_rram_1level_size6_mem_7_ccff_tail;
wire [0:0] mux_rram_1level_size6_mem_8_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- Local connection due to Wire 0 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[0] = chany_bottom_in[0];
// ----- Local connection due to Wire 1 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[1] = chany_bottom_in[1];
// ----- Local connection due to Wire 2 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[2] = chany_bottom_in[2];
// ----- Local connection due to Wire 3 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[3] = chany_bottom_in[3];
// ----- Local connection due to Wire 4 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[4] = chany_bottom_in[4];
// ----- Local connection due to Wire 5 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[5] = chany_bottom_in[5];
// ----- Local connection due to Wire 6 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[6] = chany_bottom_in[6];
// ----- Local connection due to Wire 7 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[7] = chany_bottom_in[7];
// ----- Local connection due to Wire 8 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[8] = chany_bottom_in[8];
// ----- Local connection due to Wire 9 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[0] = chany_top_in[0];
// ----- Local connection due to Wire 10 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[1] = chany_top_in[1];
// ----- Local connection due to Wire 11 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[2] = chany_top_in[2];
// ----- Local connection due to Wire 12 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[3] = chany_top_in[3];
// ----- Local connection due to Wire 13 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[4] = chany_top_in[4];
// ----- Local connection due to Wire 14 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[5] = chany_top_in[5];
// ----- Local connection due to Wire 15 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[6] = chany_top_in[6];
// ----- Local connection due to Wire 16 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[7] = chany_top_in[7];
// ----- Local connection due to Wire 17 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[8] = chany_top_in[8];
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	mux_rram_1level_size6 mux_left_ipin_0 (
		.in({chany_bottom_in[0], chany_top_in[0], chany_bottom_in[4], chany_top_in[4], chany_bottom_in[8], chany_top_in[8]}),
		.blb(mux_left_ipin_0_undriven_blb[0:6]),
		.wl(mux_left_ipin_0_undriven_wl[0:6]),
		.out(right_grid_left_width_0_height_0_subtile_0__pin_outpad_0_));

	mux_rram_1level_size6 mux_left_ipin_1 (
		.in({chany_bottom_in[0], chany_top_in[0], chany_bottom_in[1], chany_top_in[1], chany_bottom_in[5], chany_top_in[5]}),
		.blb(mux_left_ipin_1_undriven_blb[0:6]),
		.wl(mux_left_ipin_1_undriven_wl[0:6]),
		.out(right_grid_left_width_0_height_0_subtile_1__pin_outpad_0_));

	mux_rram_1level_size6 mux_left_ipin_2 (
		.in({chany_bottom_in[1], chany_top_in[1], chany_bottom_in[2], chany_top_in[2], chany_bottom_in[6], chany_top_in[6]}),
		.blb(mux_left_ipin_2_undriven_blb[0:6]),
		.wl(mux_left_ipin_2_undriven_wl[0:6]),
		.out(right_grid_left_width_0_height_0_subtile_2__pin_outpad_0_));

	mux_rram_1level_size6 mux_left_ipin_3 (
		.in({chany_bottom_in[2], chany_top_in[2], chany_bottom_in[3], chany_top_in[3], chany_bottom_in[7], chany_top_in[7]}),
		.blb(mux_left_ipin_3_undriven_blb[0:6]),
		.wl(mux_left_ipin_3_undriven_wl[0:6]),
		.out(right_grid_left_width_0_height_0_subtile_3__pin_outpad_0_));

	mux_rram_1level_size6 mux_left_ipin_4 (
		.in({chany_bottom_in[3], chany_top_in[3], chany_bottom_in[4], chany_top_in[4], chany_bottom_in[8], chany_top_in[8]}),
		.blb(mux_left_ipin_4_undriven_blb[0:6]),
		.wl(mux_left_ipin_4_undriven_wl[0:6]),
		.out(right_grid_left_width_0_height_0_subtile_4__pin_outpad_0_));

	mux_rram_1level_size6 mux_left_ipin_5 (
		.in({chany_bottom_in[0], chany_top_in[0], chany_bottom_in[4], chany_top_in[4], chany_bottom_in[5], chany_top_in[5]}),
		.blb(mux_left_ipin_5_undriven_blb[0:6]),
		.wl(mux_left_ipin_5_undriven_wl[0:6]),
		.out(right_grid_left_width_0_height_0_subtile_5__pin_outpad_0_));

	mux_rram_1level_size6 mux_left_ipin_6 (
		.in({chany_bottom_in[1], chany_top_in[1], chany_bottom_in[5], chany_top_in[5], chany_bottom_in[6], chany_top_in[6]}),
		.blb(mux_left_ipin_6_undriven_blb[0:6]),
		.wl(mux_left_ipin_6_undriven_wl[0:6]),
		.out(right_grid_left_width_0_height_0_subtile_6__pin_outpad_0_));

	mux_rram_1level_size6 mux_left_ipin_7 (
		.in({chany_bottom_in[2], chany_top_in[2], chany_bottom_in[6], chany_top_in[6], chany_bottom_in[7], chany_top_in[7]}),
		.blb(mux_left_ipin_7_undriven_blb[0:6]),
		.wl(mux_left_ipin_7_undriven_wl[0:6]),
		.out(right_grid_left_width_0_height_0_subtile_7__pin_outpad_0_));

	mux_rram_1level_size6 mux_right_ipin_0 (
		.in({chany_bottom_in[3], chany_top_in[3], chany_bottom_in[7], chany_top_in[7], chany_bottom_in[8], chany_top_in[8]}),
		.blb(mux_right_ipin_0_undriven_blb[0:6]),
		.wl(mux_right_ipin_0_undriven_wl[0:6]),
		.out(left_grid_right_width_0_height_0_subtile_0__pin_I_1_));

	mux_rram_1level_size6_mem mem_left_ipin_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(mux_rram_1level_size6_mem_0_ccff_tail),
		.mem_out(mem_left_ipin_0_undriven_mem_out[0:5]),
		.mem_outb(mem_left_ipin_0_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_left_ipin_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_1_ccff_tail),
		.mem_out(mem_left_ipin_1_undriven_mem_out[0:5]),
		.mem_outb(mem_left_ipin_1_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_left_ipin_2 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_2_ccff_tail),
		.mem_out(mem_left_ipin_2_undriven_mem_out[0:5]),
		.mem_outb(mem_left_ipin_2_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_left_ipin_3 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_3_ccff_tail),
		.mem_out(mem_left_ipin_3_undriven_mem_out[0:5]),
		.mem_outb(mem_left_ipin_3_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_left_ipin_4 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_3_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_4_ccff_tail),
		.mem_out(mem_left_ipin_4_undriven_mem_out[0:5]),
		.mem_outb(mem_left_ipin_4_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_left_ipin_5 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_4_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_5_ccff_tail),
		.mem_out(mem_left_ipin_5_undriven_mem_out[0:5]),
		.mem_outb(mem_left_ipin_5_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_left_ipin_6 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_5_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_6_ccff_tail),
		.mem_out(mem_left_ipin_6_undriven_mem_out[0:5]),
		.mem_outb(mem_left_ipin_6_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_left_ipin_7 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_6_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_7_ccff_tail),
		.mem_out(mem_left_ipin_7_undriven_mem_out[0:5]),
		.mem_outb(mem_left_ipin_7_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_right_ipin_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_7_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_8_ccff_tail),
		.mem_out(mem_right_ipin_0_undriven_mem_out[0:5]),
		.mem_outb(mem_right_ipin_0_undriven_mem_outb[0:5]));

	mux_rram_1level_size2 mux_right_ipin_1 (
		.in({chany_bottom_in[0], chany_top_in[0]}),
		.blb(mux_right_ipin_1_undriven_blb[0:2]),
		.wl(mux_right_ipin_1_undriven_wl[0:2]),
		.out(left_grid_right_width_0_height_0_subtile_0__pin_I_5_));

	mux_rram_1level_size2 mux_right_ipin_2 (
		.in({chany_bottom_in[1], chany_top_in[1]}),
		.blb(mux_right_ipin_2_undriven_blb[0:2]),
		.wl(mux_right_ipin_2_undriven_wl[0:2]),
		.out(left_grid_right_width_0_height_0_subtile_0__pin_I_9_));

	mux_rram_1level_size2_mem mem_right_ipin_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_8_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_0_ccff_tail),
		.mem_out(mem_right_ipin_1_undriven_mem_out[0:1]),
		.mem_outb(mem_right_ipin_1_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_right_ipin_2 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_0_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_right_ipin_2_undriven_mem_out[0:1]),
		.mem_outb(mem_right_ipin_2_undriven_mem_outb[0:1]));

endmodule
// ----- END Verilog module for cby_2__1_ -----

//----- Default net type -----
`default_nettype wire




