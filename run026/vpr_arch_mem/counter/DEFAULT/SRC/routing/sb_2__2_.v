//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Verilog modules for Unique Switch Blocks[2][2]
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 00:46:39 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for sb_2__2_ -----
module sb_2__2_(p_reset,
                p_set,
                prog_clk,
                chany_bottom_in,
                bottom_right_grid_left_width_0_height_0_subtile_0__pin_inpad_0_,
                bottom_right_grid_left_width_0_height_0_subtile_1__pin_inpad_0_,
                bottom_right_grid_left_width_0_height_0_subtile_2__pin_inpad_0_,
                bottom_right_grid_left_width_0_height_0_subtile_3__pin_inpad_0_,
                bottom_right_grid_left_width_0_height_0_subtile_4__pin_inpad_0_,
                bottom_right_grid_left_width_0_height_0_subtile_5__pin_inpad_0_,
                bottom_right_grid_left_width_0_height_0_subtile_6__pin_inpad_0_,
                bottom_right_grid_left_width_0_height_0_subtile_7__pin_inpad_0_,
                bottom_left_grid_right_width_0_height_0_subtile_0__pin_O_3_,
                chanx_left_in,
                left_top_grid_bottom_width_0_height_0_subtile_0__pin_inpad_0_,
                left_top_grid_bottom_width_0_height_0_subtile_1__pin_inpad_0_,
                left_top_grid_bottom_width_0_height_0_subtile_2__pin_inpad_0_,
                left_top_grid_bottom_width_0_height_0_subtile_3__pin_inpad_0_,
                left_top_grid_bottom_width_0_height_0_subtile_4__pin_inpad_0_,
                left_top_grid_bottom_width_0_height_0_subtile_5__pin_inpad_0_,
                left_top_grid_bottom_width_0_height_0_subtile_6__pin_inpad_0_,
                left_top_grid_bottom_width_0_height_0_subtile_7__pin_inpad_0_,
                left_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_,
                ccff_head,
                chany_bottom_out,
                chanx_left_out,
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
input [0:0] bottom_right_grid_left_width_0_height_0_subtile_0__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_right_grid_left_width_0_height_0_subtile_1__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_right_grid_left_width_0_height_0_subtile_2__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_right_grid_left_width_0_height_0_subtile_3__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_right_grid_left_width_0_height_0_subtile_4__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_right_grid_left_width_0_height_0_subtile_5__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_right_grid_left_width_0_height_0_subtile_6__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_right_grid_left_width_0_height_0_subtile_7__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_left_grid_right_width_0_height_0_subtile_0__pin_O_3_;
//----- INPUT PORTS -----
input [0:8] chanx_left_in;
//----- INPUT PORTS -----
input [0:0] left_top_grid_bottom_width_0_height_0_subtile_0__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_top_grid_bottom_width_0_height_0_subtile_1__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_top_grid_bottom_width_0_height_0_subtile_2__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_top_grid_bottom_width_0_height_0_subtile_3__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_top_grid_bottom_width_0_height_0_subtile_4__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_top_grid_bottom_width_0_height_0_subtile_5__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_top_grid_bottom_width_0_height_0_subtile_6__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_top_grid_bottom_width_0_height_0_subtile_7__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:8] chany_bottom_out;
//----- OUTPUT PORTS -----
output [0:8] chanx_left_out;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:1] mem_bottom_track_11_undriven_mem_out;
wire [0:1] mem_bottom_track_11_undriven_mem_outb;
wire [0:1] mem_bottom_track_13_undriven_mem_out;
wire [0:1] mem_bottom_track_13_undriven_mem_outb;
wire [0:1] mem_bottom_track_15_undriven_mem_out;
wire [0:1] mem_bottom_track_15_undriven_mem_outb;
wire [0:1] mem_bottom_track_17_undriven_mem_out;
wire [0:1] mem_bottom_track_17_undriven_mem_outb;
wire [0:1] mem_bottom_track_1_undriven_mem_out;
wire [0:1] mem_bottom_track_1_undriven_mem_outb;
wire [0:1] mem_bottom_track_3_undriven_mem_out;
wire [0:1] mem_bottom_track_3_undriven_mem_outb;
wire [0:1] mem_bottom_track_5_undriven_mem_out;
wire [0:1] mem_bottom_track_5_undriven_mem_outb;
wire [0:1] mem_bottom_track_7_undriven_mem_out;
wire [0:1] mem_bottom_track_7_undriven_mem_outb;
wire [0:1] mem_bottom_track_9_undriven_mem_out;
wire [0:1] mem_bottom_track_9_undriven_mem_outb;
wire [0:1] mem_left_track_11_undriven_mem_out;
wire [0:1] mem_left_track_11_undriven_mem_outb;
wire [0:1] mem_left_track_13_undriven_mem_out;
wire [0:1] mem_left_track_13_undriven_mem_outb;
wire [0:1] mem_left_track_15_undriven_mem_out;
wire [0:1] mem_left_track_15_undriven_mem_outb;
wire [0:1] mem_left_track_17_undriven_mem_out;
wire [0:1] mem_left_track_17_undriven_mem_outb;
wire [0:1] mem_left_track_1_undriven_mem_out;
wire [0:1] mem_left_track_1_undriven_mem_outb;
wire [0:1] mem_left_track_3_undriven_mem_out;
wire [0:1] mem_left_track_3_undriven_mem_outb;
wire [0:1] mem_left_track_5_undriven_mem_out;
wire [0:1] mem_left_track_5_undriven_mem_outb;
wire [0:1] mem_left_track_7_undriven_mem_out;
wire [0:1] mem_left_track_7_undriven_mem_outb;
wire [0:1] mem_left_track_9_undriven_mem_out;
wire [0:1] mem_left_track_9_undriven_mem_outb;
wire [0:2] mux_bottom_track_11_undriven_blb;
wire [0:2] mux_bottom_track_11_undriven_wl;
wire [0:2] mux_bottom_track_13_undriven_blb;
wire [0:2] mux_bottom_track_13_undriven_wl;
wire [0:2] mux_bottom_track_15_undriven_blb;
wire [0:2] mux_bottom_track_15_undriven_wl;
wire [0:2] mux_bottom_track_17_undriven_blb;
wire [0:2] mux_bottom_track_17_undriven_wl;
wire [0:2] mux_bottom_track_1_undriven_blb;
wire [0:2] mux_bottom_track_1_undriven_wl;
wire [0:2] mux_bottom_track_3_undriven_blb;
wire [0:2] mux_bottom_track_3_undriven_wl;
wire [0:2] mux_bottom_track_5_undriven_blb;
wire [0:2] mux_bottom_track_5_undriven_wl;
wire [0:2] mux_bottom_track_7_undriven_blb;
wire [0:2] mux_bottom_track_7_undriven_wl;
wire [0:2] mux_bottom_track_9_undriven_blb;
wire [0:2] mux_bottom_track_9_undriven_wl;
wire [0:2] mux_left_track_11_undriven_blb;
wire [0:2] mux_left_track_11_undriven_wl;
wire [0:2] mux_left_track_13_undriven_blb;
wire [0:2] mux_left_track_13_undriven_wl;
wire [0:2] mux_left_track_15_undriven_blb;
wire [0:2] mux_left_track_15_undriven_wl;
wire [0:2] mux_left_track_17_undriven_blb;
wire [0:2] mux_left_track_17_undriven_wl;
wire [0:2] mux_left_track_1_undriven_blb;
wire [0:2] mux_left_track_1_undriven_wl;
wire [0:2] mux_left_track_3_undriven_blb;
wire [0:2] mux_left_track_3_undriven_wl;
wire [0:2] mux_left_track_5_undriven_blb;
wire [0:2] mux_left_track_5_undriven_wl;
wire [0:2] mux_left_track_7_undriven_blb;
wire [0:2] mux_left_track_7_undriven_wl;
wire [0:2] mux_left_track_9_undriven_blb;
wire [0:2] mux_left_track_9_undriven_wl;
wire [0:0] mux_rram_1level_size2_mem_0_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_10_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_11_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_12_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_13_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_14_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_15_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_16_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_1_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_2_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_3_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_4_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_5_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_6_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_7_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_8_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_9_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	mux_rram_1level_size2 mux_bottom_track_1 (
		.in({bottom_right_grid_left_width_0_height_0_subtile_0__pin_inpad_0_, chanx_left_in[1]}),
		.blb(mux_bottom_track_1_undriven_blb[0:2]),
		.wl(mux_bottom_track_1_undriven_wl[0:2]),
		.out(chany_bottom_out[0]));

	mux_rram_1level_size2 mux_bottom_track_3 (
		.in({bottom_right_grid_left_width_0_height_0_subtile_1__pin_inpad_0_, chanx_left_in[2]}),
		.blb(mux_bottom_track_3_undriven_blb[0:2]),
		.wl(mux_bottom_track_3_undriven_wl[0:2]),
		.out(chany_bottom_out[1]));

	mux_rram_1level_size2 mux_bottom_track_5 (
		.in({bottom_right_grid_left_width_0_height_0_subtile_2__pin_inpad_0_, chanx_left_in[3]}),
		.blb(mux_bottom_track_5_undriven_blb[0:2]),
		.wl(mux_bottom_track_5_undriven_wl[0:2]),
		.out(chany_bottom_out[2]));

	mux_rram_1level_size2 mux_bottom_track_7 (
		.in({bottom_right_grid_left_width_0_height_0_subtile_3__pin_inpad_0_, chanx_left_in[4]}),
		.blb(mux_bottom_track_7_undriven_blb[0:2]),
		.wl(mux_bottom_track_7_undriven_wl[0:2]),
		.out(chany_bottom_out[3]));

	mux_rram_1level_size2 mux_bottom_track_9 (
		.in({bottom_right_grid_left_width_0_height_0_subtile_4__pin_inpad_0_, chanx_left_in[5]}),
		.blb(mux_bottom_track_9_undriven_blb[0:2]),
		.wl(mux_bottom_track_9_undriven_wl[0:2]),
		.out(chany_bottom_out[4]));

	mux_rram_1level_size2 mux_bottom_track_11 (
		.in({bottom_right_grid_left_width_0_height_0_subtile_5__pin_inpad_0_, chanx_left_in[6]}),
		.blb(mux_bottom_track_11_undriven_blb[0:2]),
		.wl(mux_bottom_track_11_undriven_wl[0:2]),
		.out(chany_bottom_out[5]));

	mux_rram_1level_size2 mux_bottom_track_13 (
		.in({bottom_right_grid_left_width_0_height_0_subtile_6__pin_inpad_0_, chanx_left_in[7]}),
		.blb(mux_bottom_track_13_undriven_blb[0:2]),
		.wl(mux_bottom_track_13_undriven_wl[0:2]),
		.out(chany_bottom_out[6]));

	mux_rram_1level_size2 mux_bottom_track_15 (
		.in({bottom_right_grid_left_width_0_height_0_subtile_7__pin_inpad_0_, chanx_left_in[8]}),
		.blb(mux_bottom_track_15_undriven_blb[0:2]),
		.wl(mux_bottom_track_15_undriven_wl[0:2]),
		.out(chany_bottom_out[7]));

	mux_rram_1level_size2 mux_bottom_track_17 (
		.in({bottom_left_grid_right_width_0_height_0_subtile_0__pin_O_3_, chanx_left_in[0]}),
		.blb(mux_bottom_track_17_undriven_blb[0:2]),
		.wl(mux_bottom_track_17_undriven_wl[0:2]),
		.out(chany_bottom_out[8]));

	mux_rram_1level_size2 mux_left_track_1 (
		.in({chany_bottom_in[8], left_top_grid_bottom_width_0_height_0_subtile_0__pin_inpad_0_}),
		.blb(mux_left_track_1_undriven_blb[0:2]),
		.wl(mux_left_track_1_undriven_wl[0:2]),
		.out(chanx_left_out[0]));

	mux_rram_1level_size2 mux_left_track_3 (
		.in({chany_bottom_in[0], left_top_grid_bottom_width_0_height_0_subtile_1__pin_inpad_0_}),
		.blb(mux_left_track_3_undriven_blb[0:2]),
		.wl(mux_left_track_3_undriven_wl[0:2]),
		.out(chanx_left_out[1]));

	mux_rram_1level_size2 mux_left_track_5 (
		.in({chany_bottom_in[1], left_top_grid_bottom_width_0_height_0_subtile_2__pin_inpad_0_}),
		.blb(mux_left_track_5_undriven_blb[0:2]),
		.wl(mux_left_track_5_undriven_wl[0:2]),
		.out(chanx_left_out[2]));

	mux_rram_1level_size2 mux_left_track_7 (
		.in({chany_bottom_in[2], left_top_grid_bottom_width_0_height_0_subtile_3__pin_inpad_0_}),
		.blb(mux_left_track_7_undriven_blb[0:2]),
		.wl(mux_left_track_7_undriven_wl[0:2]),
		.out(chanx_left_out[3]));

	mux_rram_1level_size2 mux_left_track_9 (
		.in({chany_bottom_in[3], left_top_grid_bottom_width_0_height_0_subtile_4__pin_inpad_0_}),
		.blb(mux_left_track_9_undriven_blb[0:2]),
		.wl(mux_left_track_9_undriven_wl[0:2]),
		.out(chanx_left_out[4]));

	mux_rram_1level_size2 mux_left_track_11 (
		.in({chany_bottom_in[4], left_top_grid_bottom_width_0_height_0_subtile_5__pin_inpad_0_}),
		.blb(mux_left_track_11_undriven_blb[0:2]),
		.wl(mux_left_track_11_undriven_wl[0:2]),
		.out(chanx_left_out[5]));

	mux_rram_1level_size2 mux_left_track_13 (
		.in({chany_bottom_in[5], left_top_grid_bottom_width_0_height_0_subtile_6__pin_inpad_0_}),
		.blb(mux_left_track_13_undriven_blb[0:2]),
		.wl(mux_left_track_13_undriven_wl[0:2]),
		.out(chanx_left_out[6]));

	mux_rram_1level_size2 mux_left_track_15 (
		.in({chany_bottom_in[6], left_top_grid_bottom_width_0_height_0_subtile_7__pin_inpad_0_}),
		.blb(mux_left_track_15_undriven_blb[0:2]),
		.wl(mux_left_track_15_undriven_wl[0:2]),
		.out(chanx_left_out[7]));

	mux_rram_1level_size2 mux_left_track_17 (
		.in({chany_bottom_in[7], left_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_}),
		.blb(mux_left_track_17_undriven_blb[0:2]),
		.wl(mux_left_track_17_undriven_wl[0:2]),
		.out(chanx_left_out[8]));

	mux_rram_1level_size2_mem mem_bottom_track_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(mux_rram_1level_size2_mem_0_ccff_tail),
		.mem_out(mem_bottom_track_1_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_1_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_3 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_1_ccff_tail),
		.mem_out(mem_bottom_track_3_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_3_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_5 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_2_ccff_tail),
		.mem_out(mem_bottom_track_5_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_5_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_7 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_3_ccff_tail),
		.mem_out(mem_bottom_track_7_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_7_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_9 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_3_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_4_ccff_tail),
		.mem_out(mem_bottom_track_9_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_9_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_11 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_4_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_5_ccff_tail),
		.mem_out(mem_bottom_track_11_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_11_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_13 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_5_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_6_ccff_tail),
		.mem_out(mem_bottom_track_13_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_13_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_15 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_6_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_7_ccff_tail),
		.mem_out(mem_bottom_track_15_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_15_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_17 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_7_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_8_ccff_tail),
		.mem_out(mem_bottom_track_17_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_17_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_left_track_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_8_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_9_ccff_tail),
		.mem_out(mem_left_track_1_undriven_mem_out[0:1]),
		.mem_outb(mem_left_track_1_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_left_track_3 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_9_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_10_ccff_tail),
		.mem_out(mem_left_track_3_undriven_mem_out[0:1]),
		.mem_outb(mem_left_track_3_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_left_track_5 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_10_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_11_ccff_tail),
		.mem_out(mem_left_track_5_undriven_mem_out[0:1]),
		.mem_outb(mem_left_track_5_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_left_track_7 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_11_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_12_ccff_tail),
		.mem_out(mem_left_track_7_undriven_mem_out[0:1]),
		.mem_outb(mem_left_track_7_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_left_track_9 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_12_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_13_ccff_tail),
		.mem_out(mem_left_track_9_undriven_mem_out[0:1]),
		.mem_outb(mem_left_track_9_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_left_track_11 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_13_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_14_ccff_tail),
		.mem_out(mem_left_track_11_undriven_mem_out[0:1]),
		.mem_outb(mem_left_track_11_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_left_track_13 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_14_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_15_ccff_tail),
		.mem_out(mem_left_track_13_undriven_mem_out[0:1]),
		.mem_outb(mem_left_track_13_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_left_track_15 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_15_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_16_ccff_tail),
		.mem_out(mem_left_track_15_undriven_mem_out[0:1]),
		.mem_outb(mem_left_track_15_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_left_track_17 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_16_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_left_track_17_undriven_mem_out[0:1]),
		.mem_outb(mem_left_track_17_undriven_mem_outb[0:1]));

endmodule
// ----- END Verilog module for sb_2__2_ -----

//----- Default net type -----
`default_nettype wire



