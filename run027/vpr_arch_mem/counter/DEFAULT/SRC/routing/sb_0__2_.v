//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Verilog modules for Unique Switch Blocks[0][2]
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 00:48:26 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for sb_0__2_ -----
module sb_0__2_(p_reset,
                p_set,
                prog_clk,
                chanx_right_in,
                right_top_grid_bottom_width_0_height_0_subtile_0__pin_inpad_0_,
                right_top_grid_bottom_width_0_height_0_subtile_1__pin_inpad_0_,
                right_top_grid_bottom_width_0_height_0_subtile_2__pin_inpad_0_,
                right_top_grid_bottom_width_0_height_0_subtile_3__pin_inpad_0_,
                right_top_grid_bottom_width_0_height_0_subtile_4__pin_inpad_0_,
                right_top_grid_bottom_width_0_height_0_subtile_5__pin_inpad_0_,
                right_top_grid_bottom_width_0_height_0_subtile_6__pin_inpad_0_,
                right_top_grid_bottom_width_0_height_0_subtile_7__pin_inpad_0_,
                right_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_,
                chany_bottom_in,
                bottom_right_grid_left_width_0_height_0_subtile_0__pin_O_1_,
                bottom_left_grid_right_width_0_height_0_subtile_0__pin_inpad_0_,
                bottom_left_grid_right_width_0_height_0_subtile_1__pin_inpad_0_,
                bottom_left_grid_right_width_0_height_0_subtile_2__pin_inpad_0_,
                bottom_left_grid_right_width_0_height_0_subtile_3__pin_inpad_0_,
                bottom_left_grid_right_width_0_height_0_subtile_4__pin_inpad_0_,
                bottom_left_grid_right_width_0_height_0_subtile_5__pin_inpad_0_,
                bottom_left_grid_right_width_0_height_0_subtile_6__pin_inpad_0_,
                bottom_left_grid_right_width_0_height_0_subtile_7__pin_inpad_0_,
                ccff_head,
                chanx_right_out,
                chany_bottom_out,
                ccff_tail);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:8] chanx_right_in;
//----- INPUT PORTS -----
input [0:0] right_top_grid_bottom_width_0_height_0_subtile_0__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_top_grid_bottom_width_0_height_0_subtile_1__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_top_grid_bottom_width_0_height_0_subtile_2__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_top_grid_bottom_width_0_height_0_subtile_3__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_top_grid_bottom_width_0_height_0_subtile_4__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_top_grid_bottom_width_0_height_0_subtile_5__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_top_grid_bottom_width_0_height_0_subtile_6__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_top_grid_bottom_width_0_height_0_subtile_7__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_;
//----- INPUT PORTS -----
input [0:8] chany_bottom_in;
//----- INPUT PORTS -----
input [0:0] bottom_right_grid_left_width_0_height_0_subtile_0__pin_O_1_;
//----- INPUT PORTS -----
input [0:0] bottom_left_grid_right_width_0_height_0_subtile_0__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_left_grid_right_width_0_height_0_subtile_1__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_left_grid_right_width_0_height_0_subtile_2__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_left_grid_right_width_0_height_0_subtile_3__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_left_grid_right_width_0_height_0_subtile_4__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_left_grid_right_width_0_height_0_subtile_5__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_left_grid_right_width_0_height_0_subtile_6__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] bottom_left_grid_right_width_0_height_0_subtile_7__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:8] chanx_right_out;
//----- OUTPUT PORTS -----
output [0:8] chany_bottom_out;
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
wire [0:1] mem_right_track_0_undriven_mem_out;
wire [0:1] mem_right_track_0_undriven_mem_outb;
wire [0:1] mem_right_track_10_undriven_mem_out;
wire [0:1] mem_right_track_10_undriven_mem_outb;
wire [0:1] mem_right_track_12_undriven_mem_out;
wire [0:1] mem_right_track_12_undriven_mem_outb;
wire [0:1] mem_right_track_14_undriven_mem_out;
wire [0:1] mem_right_track_14_undriven_mem_outb;
wire [0:1] mem_right_track_16_undriven_mem_out;
wire [0:1] mem_right_track_16_undriven_mem_outb;
wire [0:1] mem_right_track_2_undriven_mem_out;
wire [0:1] mem_right_track_2_undriven_mem_outb;
wire [0:1] mem_right_track_4_undriven_mem_out;
wire [0:1] mem_right_track_4_undriven_mem_outb;
wire [0:1] mem_right_track_6_undriven_mem_out;
wire [0:1] mem_right_track_6_undriven_mem_outb;
wire [0:1] mem_right_track_8_undriven_mem_out;
wire [0:1] mem_right_track_8_undriven_mem_outb;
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
wire [0:2] mux_right_track_0_undriven_blb;
wire [0:2] mux_right_track_0_undriven_wl;
wire [0:2] mux_right_track_10_undriven_blb;
wire [0:2] mux_right_track_10_undriven_wl;
wire [0:2] mux_right_track_12_undriven_blb;
wire [0:2] mux_right_track_12_undriven_wl;
wire [0:2] mux_right_track_14_undriven_blb;
wire [0:2] mux_right_track_14_undriven_wl;
wire [0:2] mux_right_track_16_undriven_blb;
wire [0:2] mux_right_track_16_undriven_wl;
wire [0:2] mux_right_track_2_undriven_blb;
wire [0:2] mux_right_track_2_undriven_wl;
wire [0:2] mux_right_track_4_undriven_blb;
wire [0:2] mux_right_track_4_undriven_wl;
wire [0:2] mux_right_track_6_undriven_blb;
wire [0:2] mux_right_track_6_undriven_wl;
wire [0:2] mux_right_track_8_undriven_blb;
wire [0:2] mux_right_track_8_undriven_wl;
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

	mux_rram_1level_size2 mux_right_track_0 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_0__pin_inpad_0_, chany_bottom_in[7]}),
		.blb(mux_right_track_0_undriven_blb[0:2]),
		.wl(mux_right_track_0_undriven_wl[0:2]),
		.out(chanx_right_out[0]));

	mux_rram_1level_size2 mux_right_track_2 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_1__pin_inpad_0_, chany_bottom_in[6]}),
		.blb(mux_right_track_2_undriven_blb[0:2]),
		.wl(mux_right_track_2_undriven_wl[0:2]),
		.out(chanx_right_out[1]));

	mux_rram_1level_size2 mux_right_track_4 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_2__pin_inpad_0_, chany_bottom_in[5]}),
		.blb(mux_right_track_4_undriven_blb[0:2]),
		.wl(mux_right_track_4_undriven_wl[0:2]),
		.out(chanx_right_out[2]));

	mux_rram_1level_size2 mux_right_track_6 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_3__pin_inpad_0_, chany_bottom_in[4]}),
		.blb(mux_right_track_6_undriven_blb[0:2]),
		.wl(mux_right_track_6_undriven_wl[0:2]),
		.out(chanx_right_out[3]));

	mux_rram_1level_size2 mux_right_track_8 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_4__pin_inpad_0_, chany_bottom_in[3]}),
		.blb(mux_right_track_8_undriven_blb[0:2]),
		.wl(mux_right_track_8_undriven_wl[0:2]),
		.out(chanx_right_out[4]));

	mux_rram_1level_size2 mux_right_track_10 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_5__pin_inpad_0_, chany_bottom_in[2]}),
		.blb(mux_right_track_10_undriven_blb[0:2]),
		.wl(mux_right_track_10_undriven_wl[0:2]),
		.out(chanx_right_out[5]));

	mux_rram_1level_size2 mux_right_track_12 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_6__pin_inpad_0_, chany_bottom_in[1]}),
		.blb(mux_right_track_12_undriven_blb[0:2]),
		.wl(mux_right_track_12_undriven_wl[0:2]),
		.out(chanx_right_out[6]));

	mux_rram_1level_size2 mux_right_track_14 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_7__pin_inpad_0_, chany_bottom_in[0]}),
		.blb(mux_right_track_14_undriven_blb[0:2]),
		.wl(mux_right_track_14_undriven_wl[0:2]),
		.out(chanx_right_out[7]));

	mux_rram_1level_size2 mux_right_track_16 (
		.in({right_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_, chany_bottom_in[8]}),
		.blb(mux_right_track_16_undriven_blb[0:2]),
		.wl(mux_right_track_16_undriven_wl[0:2]),
		.out(chanx_right_out[8]));

	mux_rram_1level_size2 mux_bottom_track_1 (
		.in({chanx_right_in[7], bottom_right_grid_left_width_0_height_0_subtile_0__pin_O_1_}),
		.blb(mux_bottom_track_1_undriven_blb[0:2]),
		.wl(mux_bottom_track_1_undriven_wl[0:2]),
		.out(chany_bottom_out[0]));

	mux_rram_1level_size2 mux_bottom_track_3 (
		.in({chanx_right_in[6], bottom_left_grid_right_width_0_height_0_subtile_0__pin_inpad_0_}),
		.blb(mux_bottom_track_3_undriven_blb[0:2]),
		.wl(mux_bottom_track_3_undriven_wl[0:2]),
		.out(chany_bottom_out[1]));

	mux_rram_1level_size2 mux_bottom_track_5 (
		.in({chanx_right_in[5], bottom_left_grid_right_width_0_height_0_subtile_1__pin_inpad_0_}),
		.blb(mux_bottom_track_5_undriven_blb[0:2]),
		.wl(mux_bottom_track_5_undriven_wl[0:2]),
		.out(chany_bottom_out[2]));

	mux_rram_1level_size2 mux_bottom_track_7 (
		.in({chanx_right_in[4], bottom_left_grid_right_width_0_height_0_subtile_2__pin_inpad_0_}),
		.blb(mux_bottom_track_7_undriven_blb[0:2]),
		.wl(mux_bottom_track_7_undriven_wl[0:2]),
		.out(chany_bottom_out[3]));

	mux_rram_1level_size2 mux_bottom_track_9 (
		.in({chanx_right_in[3], bottom_left_grid_right_width_0_height_0_subtile_3__pin_inpad_0_}),
		.blb(mux_bottom_track_9_undriven_blb[0:2]),
		.wl(mux_bottom_track_9_undriven_wl[0:2]),
		.out(chany_bottom_out[4]));

	mux_rram_1level_size2 mux_bottom_track_11 (
		.in({chanx_right_in[2], bottom_left_grid_right_width_0_height_0_subtile_4__pin_inpad_0_}),
		.blb(mux_bottom_track_11_undriven_blb[0:2]),
		.wl(mux_bottom_track_11_undriven_wl[0:2]),
		.out(chany_bottom_out[5]));

	mux_rram_1level_size2 mux_bottom_track_13 (
		.in({chanx_right_in[1], bottom_left_grid_right_width_0_height_0_subtile_5__pin_inpad_0_}),
		.blb(mux_bottom_track_13_undriven_blb[0:2]),
		.wl(mux_bottom_track_13_undriven_wl[0:2]),
		.out(chany_bottom_out[6]));

	mux_rram_1level_size2 mux_bottom_track_15 (
		.in({chanx_right_in[0], bottom_left_grid_right_width_0_height_0_subtile_6__pin_inpad_0_}),
		.blb(mux_bottom_track_15_undriven_blb[0:2]),
		.wl(mux_bottom_track_15_undriven_wl[0:2]),
		.out(chany_bottom_out[7]));

	mux_rram_1level_size2 mux_bottom_track_17 (
		.in({chanx_right_in[8], bottom_left_grid_right_width_0_height_0_subtile_7__pin_inpad_0_}),
		.blb(mux_bottom_track_17_undriven_blb[0:2]),
		.wl(mux_bottom_track_17_undriven_wl[0:2]),
		.out(chany_bottom_out[8]));

	mux_rram_1level_size2_mem mem_right_track_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(mux_rram_1level_size2_mem_0_ccff_tail),
		.mem_out(mem_right_track_0_undriven_mem_out[0:1]),
		.mem_outb(mem_right_track_0_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_right_track_2 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_1_ccff_tail),
		.mem_out(mem_right_track_2_undriven_mem_out[0:1]),
		.mem_outb(mem_right_track_2_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_right_track_4 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_2_ccff_tail),
		.mem_out(mem_right_track_4_undriven_mem_out[0:1]),
		.mem_outb(mem_right_track_4_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_right_track_6 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_3_ccff_tail),
		.mem_out(mem_right_track_6_undriven_mem_out[0:1]),
		.mem_outb(mem_right_track_6_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_right_track_8 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_3_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_4_ccff_tail),
		.mem_out(mem_right_track_8_undriven_mem_out[0:1]),
		.mem_outb(mem_right_track_8_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_right_track_10 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_4_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_5_ccff_tail),
		.mem_out(mem_right_track_10_undriven_mem_out[0:1]),
		.mem_outb(mem_right_track_10_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_right_track_12 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_5_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_6_ccff_tail),
		.mem_out(mem_right_track_12_undriven_mem_out[0:1]),
		.mem_outb(mem_right_track_12_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_right_track_14 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_6_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_7_ccff_tail),
		.mem_out(mem_right_track_14_undriven_mem_out[0:1]),
		.mem_outb(mem_right_track_14_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_right_track_16 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_7_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_8_ccff_tail),
		.mem_out(mem_right_track_16_undriven_mem_out[0:1]),
		.mem_outb(mem_right_track_16_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_8_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_9_ccff_tail),
		.mem_out(mem_bottom_track_1_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_1_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_3 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_9_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_10_ccff_tail),
		.mem_out(mem_bottom_track_3_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_3_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_5 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_10_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_11_ccff_tail),
		.mem_out(mem_bottom_track_5_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_5_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_7 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_11_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_12_ccff_tail),
		.mem_out(mem_bottom_track_7_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_7_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_9 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_12_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_13_ccff_tail),
		.mem_out(mem_bottom_track_9_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_9_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_11 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_13_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_14_ccff_tail),
		.mem_out(mem_bottom_track_11_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_11_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_13 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_14_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_15_ccff_tail),
		.mem_out(mem_bottom_track_13_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_13_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_15 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_15_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_16_ccff_tail),
		.mem_out(mem_bottom_track_15_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_15_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_bottom_track_17 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_16_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_bottom_track_17_undriven_mem_out[0:1]),
		.mem_outb(mem_bottom_track_17_undriven_mem_outb[0:1]));

endmodule
// ----- END Verilog module for sb_0__2_ -----

//----- Default net type -----
`default_nettype wire



