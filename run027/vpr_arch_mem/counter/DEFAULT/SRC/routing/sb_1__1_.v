//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Verilog modules for Unique Switch Blocks[1][1]
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 00:48:26 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for sb_1__1_ -----
module sb_1__1_(p_reset,
                p_set,
                prog_clk,
                chany_top_in,
                top_left_grid_right_width_0_height_0_subtile_0__pin_O_3_,
                top_right_grid_left_width_0_height_0_subtile_0__pin_O_1_,
                chanx_right_in,
                right_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_,
                right_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_,
                chany_bottom_in,
                bottom_right_grid_left_width_0_height_0_subtile_0__pin_O_1_,
                bottom_left_grid_right_width_0_height_0_subtile_0__pin_O_3_,
                chanx_left_in,
                left_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_,
                left_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_,
                ccff_head,
                chany_top_out,
                chanx_right_out,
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
input [0:8] chany_top_in;
//----- INPUT PORTS -----
input [0:0] top_left_grid_right_width_0_height_0_subtile_0__pin_O_3_;
//----- INPUT PORTS -----
input [0:0] top_right_grid_left_width_0_height_0_subtile_0__pin_O_1_;
//----- INPUT PORTS -----
input [0:8] chanx_right_in;
//----- INPUT PORTS -----
input [0:0] right_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_;
//----- INPUT PORTS -----
input [0:0] right_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_;
//----- INPUT PORTS -----
input [0:8] chany_bottom_in;
//----- INPUT PORTS -----
input [0:0] bottom_right_grid_left_width_0_height_0_subtile_0__pin_O_1_;
//----- INPUT PORTS -----
input [0:0] bottom_left_grid_right_width_0_height_0_subtile_0__pin_O_3_;
//----- INPUT PORTS -----
input [0:8] chanx_left_in;
//----- INPUT PORTS -----
input [0:0] left_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_;
//----- INPUT PORTS -----
input [0:0] left_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:8] chany_top_out;
//----- OUTPUT PORTS -----
output [0:8] chanx_right_out;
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


wire [0:7] mem_bottom_track_17_undriven_mem_out;
wire [0:7] mem_bottom_track_17_undriven_mem_outb;
wire [0:8] mem_bottom_track_1_undriven_mem_out;
wire [0:8] mem_bottom_track_1_undriven_mem_outb;
wire [0:8] mem_bottom_track_9_undriven_mem_out;
wire [0:8] mem_bottom_track_9_undriven_mem_outb;
wire [0:7] mem_left_track_17_undriven_mem_out;
wire [0:7] mem_left_track_17_undriven_mem_outb;
wire [0:8] mem_left_track_1_undriven_mem_out;
wire [0:8] mem_left_track_1_undriven_mem_outb;
wire [0:8] mem_left_track_9_undriven_mem_out;
wire [0:8] mem_left_track_9_undriven_mem_outb;
wire [0:8] mem_right_track_0_undriven_mem_out;
wire [0:8] mem_right_track_0_undriven_mem_outb;
wire [0:7] mem_right_track_16_undriven_mem_out;
wire [0:7] mem_right_track_16_undriven_mem_outb;
wire [0:8] mem_right_track_8_undriven_mem_out;
wire [0:8] mem_right_track_8_undriven_mem_outb;
wire [0:8] mem_top_track_0_undriven_mem_out;
wire [0:8] mem_top_track_0_undriven_mem_outb;
wire [0:7] mem_top_track_16_undriven_mem_out;
wire [0:7] mem_top_track_16_undriven_mem_outb;
wire [0:8] mem_top_track_8_undriven_mem_out;
wire [0:8] mem_top_track_8_undriven_mem_outb;
wire [0:8] mux_bottom_track_17_undriven_blb;
wire [0:8] mux_bottom_track_17_undriven_wl;
wire [0:9] mux_bottom_track_1_undriven_blb;
wire [0:9] mux_bottom_track_1_undriven_wl;
wire [0:9] mux_bottom_track_9_undriven_blb;
wire [0:9] mux_bottom_track_9_undriven_wl;
wire [0:8] mux_left_track_17_undriven_blb;
wire [0:8] mux_left_track_17_undriven_wl;
wire [0:9] mux_left_track_1_undriven_blb;
wire [0:9] mux_left_track_1_undriven_wl;
wire [0:9] mux_left_track_9_undriven_blb;
wire [0:9] mux_left_track_9_undriven_wl;
wire [0:9] mux_right_track_0_undriven_blb;
wire [0:9] mux_right_track_0_undriven_wl;
wire [0:8] mux_right_track_16_undriven_blb;
wire [0:8] mux_right_track_16_undriven_wl;
wire [0:9] mux_right_track_8_undriven_blb;
wire [0:9] mux_right_track_8_undriven_wl;
wire [0:0] mux_rram_1level_size8_mem_0_ccff_tail;
wire [0:0] mux_rram_1level_size8_mem_1_ccff_tail;
wire [0:0] mux_rram_1level_size8_mem_2_ccff_tail;
wire [0:0] mux_rram_1level_size9_mem_0_ccff_tail;
wire [0:0] mux_rram_1level_size9_mem_1_ccff_tail;
wire [0:0] mux_rram_1level_size9_mem_2_ccff_tail;
wire [0:0] mux_rram_1level_size9_mem_3_ccff_tail;
wire [0:0] mux_rram_1level_size9_mem_4_ccff_tail;
wire [0:0] mux_rram_1level_size9_mem_5_ccff_tail;
wire [0:0] mux_rram_1level_size9_mem_6_ccff_tail;
wire [0:0] mux_rram_1level_size9_mem_7_ccff_tail;
wire [0:9] mux_top_track_0_undriven_blb;
wire [0:9] mux_top_track_0_undriven_wl;
wire [0:8] mux_top_track_16_undriven_blb;
wire [0:8] mux_top_track_16_undriven_wl;
wire [0:9] mux_top_track_8_undriven_blb;
wire [0:9] mux_top_track_8_undriven_wl;

// ----- BEGIN Local short connections -----
// ----- Local connection due to Wire 0 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chany_bottom_out[1] = chany_top_in[0];
// ----- Local connection due to Wire 1 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chany_bottom_out[2] = chany_top_in[1];
// ----- Local connection due to Wire 2 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chany_bottom_out[3] = chany_top_in[2];
// ----- Local connection due to Wire 4 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chany_bottom_out[5] = chany_top_in[4];
// ----- Local connection due to Wire 5 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chany_bottom_out[6] = chany_top_in[5];
// ----- Local connection due to Wire 6 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chany_bottom_out[7] = chany_top_in[6];
// ----- Local connection due to Wire 11 -----
// ----- Net source id 0 -----
// ----- Net sink id 3 -----
	assign chanx_left_out[1] = chanx_right_in[0];
// ----- Local connection due to Wire 12 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[2] = chanx_right_in[1];
// ----- Local connection due to Wire 13 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[3] = chanx_right_in[2];
// ----- Local connection due to Wire 15 -----
// ----- Net source id 0 -----
// ----- Net sink id 3 -----
	assign chanx_left_out[5] = chanx_right_in[4];
// ----- Local connection due to Wire 16 -----
// ----- Net source id 0 -----
// ----- Net sink id 3 -----
	assign chanx_left_out[6] = chanx_right_in[5];
// ----- Local connection due to Wire 17 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[7] = chanx_right_in[6];
// ----- Local connection due to Wire 22 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chany_top_out[1] = chany_bottom_in[0];
// ----- Local connection due to Wire 23 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[2] = chany_bottom_in[1];
// ----- Local connection due to Wire 24 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[3] = chany_bottom_in[2];
// ----- Local connection due to Wire 26 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chany_top_out[5] = chany_bottom_in[4];
// ----- Local connection due to Wire 27 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chany_top_out[6] = chany_bottom_in[5];
// ----- Local connection due to Wire 28 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[7] = chany_bottom_in[6];
// ----- Local connection due to Wire 33 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_right_out[1] = chanx_left_in[0];
// ----- Local connection due to Wire 34 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[2] = chanx_left_in[1];
// ----- Local connection due to Wire 35 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[3] = chanx_left_in[2];
// ----- Local connection due to Wire 37 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_right_out[5] = chanx_left_in[4];
// ----- Local connection due to Wire 38 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_right_out[6] = chanx_left_in[5];
// ----- Local connection due to Wire 39 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[7] = chanx_left_in[6];
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	mux_rram_1level_size9 mux_top_track_0 (
		.in({top_left_grid_right_width_0_height_0_subtile_0__pin_O_3_, chanx_right_in[1], chanx_right_in[5], chanx_right_in[7], chany_bottom_in[0], chany_bottom_in[4], chanx_left_in[0], chanx_left_in[3:4]}),
		.blb(mux_top_track_0_undriven_blb[0:9]),
		.wl(mux_top_track_0_undriven_wl[0:9]),
		.out(chany_top_out[0]));

	mux_rram_1level_size9 mux_top_track_8 (
		.in({top_right_grid_left_width_0_height_0_subtile_0__pin_O_1_, chanx_right_in[2], chanx_right_in[6], chanx_right_in[8], chany_bottom_in[1], chany_bottom_in[5], chanx_left_in[2], chanx_left_in[6], chanx_left_in[8]}),
		.blb(mux_top_track_8_undriven_blb[0:9]),
		.wl(mux_top_track_8_undriven_wl[0:9]),
		.out(chany_top_out[4]));

	mux_rram_1level_size9 mux_right_track_0 (
		.in({chany_top_in[2], chany_top_in[6], chany_top_in[8], right_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_, chany_bottom_in[1], chany_bottom_in[5], chany_bottom_in[7], chanx_left_in[0], chanx_left_in[4]}),
		.blb(mux_right_track_0_undriven_blb[0:9]),
		.wl(mux_right_track_0_undriven_wl[0:9]),
		.out(chanx_right_out[0]));

	mux_rram_1level_size9 mux_right_track_8 (
		.in({chany_top_in[0], chany_top_in[3:4], right_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_, chany_bottom_in[0], chany_bottom_in[3:4], chanx_left_in[1], chanx_left_in[5]}),
		.blb(mux_right_track_8_undriven_blb[0:9]),
		.wl(mux_right_track_8_undriven_wl[0:9]),
		.out(chanx_right_out[4]));

	mux_rram_1level_size9 mux_bottom_track_1 (
		.in({chany_top_in[0], chany_top_in[4], chanx_right_in[1], chanx_right_in[5], chanx_right_in[7], bottom_right_grid_left_width_0_height_0_subtile_0__pin_O_1_, chanx_left_in[1], chanx_left_in[5], chanx_left_in[7]}),
		.blb(mux_bottom_track_1_undriven_blb[0:9]),
		.wl(mux_bottom_track_1_undriven_wl[0:9]),
		.out(chany_bottom_out[0]));

	mux_rram_1level_size9 mux_bottom_track_9 (
		.in({chany_top_in[1], chany_top_in[5], chanx_right_in[0], chanx_right_in[3:4], bottom_left_grid_right_width_0_height_0_subtile_0__pin_O_3_, chanx_left_in[2], chanx_left_in[6], chanx_left_in[8]}),
		.blb(mux_bottom_track_9_undriven_blb[0:9]),
		.wl(mux_bottom_track_9_undriven_wl[0:9]),
		.out(chany_bottom_out[4]));

	mux_rram_1level_size9 mux_left_track_1 (
		.in({chany_top_in[0], chany_top_in[3:4], chanx_right_in[0], chanx_right_in[4], chany_bottom_in[2], chany_bottom_in[6], chany_bottom_in[8], left_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_}),
		.blb(mux_left_track_1_undriven_blb[0:9]),
		.wl(mux_left_track_1_undriven_wl[0:9]),
		.out(chanx_left_out[0]));

	mux_rram_1level_size9 mux_left_track_9 (
		.in({chany_top_in[2], chany_top_in[6], chany_top_in[8], chanx_right_in[1], chanx_right_in[5], chany_bottom_in[0], chany_bottom_in[3:4], left_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_}),
		.blb(mux_left_track_9_undriven_blb[0:9]),
		.wl(mux_left_track_9_undriven_wl[0:9]),
		.out(chanx_left_out[4]));

	mux_rram_1level_size9_mem mem_top_track_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(mux_rram_1level_size9_mem_0_ccff_tail),
		.mem_out(mem_top_track_0_undriven_mem_out[0:8]),
		.mem_outb(mem_top_track_0_undriven_mem_outb[0:8]));

	mux_rram_1level_size9_mem mem_top_track_8 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size9_mem_1_ccff_tail),
		.mem_out(mem_top_track_8_undriven_mem_out[0:8]),
		.mem_outb(mem_top_track_8_undriven_mem_outb[0:8]));

	mux_rram_1level_size9_mem mem_right_track_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size8_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size9_mem_2_ccff_tail),
		.mem_out(mem_right_track_0_undriven_mem_out[0:8]),
		.mem_outb(mem_right_track_0_undriven_mem_outb[0:8]));

	mux_rram_1level_size9_mem mem_right_track_8 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size9_mem_3_ccff_tail),
		.mem_out(mem_right_track_8_undriven_mem_out[0:8]),
		.mem_outb(mem_right_track_8_undriven_mem_outb[0:8]));

	mux_rram_1level_size9_mem mem_bottom_track_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size8_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size9_mem_4_ccff_tail),
		.mem_out(mem_bottom_track_1_undriven_mem_out[0:8]),
		.mem_outb(mem_bottom_track_1_undriven_mem_outb[0:8]));

	mux_rram_1level_size9_mem mem_bottom_track_9 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_4_ccff_tail),
		.ccff_tail(mux_rram_1level_size9_mem_5_ccff_tail),
		.mem_out(mem_bottom_track_9_undriven_mem_out[0:8]),
		.mem_outb(mem_bottom_track_9_undriven_mem_outb[0:8]));

	mux_rram_1level_size9_mem mem_left_track_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size8_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size9_mem_6_ccff_tail),
		.mem_out(mem_left_track_1_undriven_mem_out[0:8]),
		.mem_outb(mem_left_track_1_undriven_mem_outb[0:8]));

	mux_rram_1level_size9_mem mem_left_track_9 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_6_ccff_tail),
		.ccff_tail(mux_rram_1level_size9_mem_7_ccff_tail),
		.mem_out(mem_left_track_9_undriven_mem_out[0:8]),
		.mem_outb(mem_left_track_9_undriven_mem_outb[0:8]));

	mux_rram_1level_size8 mux_top_track_16 (
		.in({chanx_right_in[0], chanx_right_in[3:4], chany_bottom_in[2], chany_bottom_in[6], chanx_left_in[1], chanx_left_in[5], chanx_left_in[7]}),
		.blb(mux_top_track_16_undriven_blb[0:8]),
		.wl(mux_top_track_16_undriven_wl[0:8]),
		.out(chany_top_out[8]));

	mux_rram_1level_size8 mux_right_track_16 (
		.in({chany_top_in[1], chany_top_in[5], chany_top_in[7], chany_bottom_in[2], chany_bottom_in[6], chany_bottom_in[8], chanx_left_in[2], chanx_left_in[6]}),
		.blb(mux_right_track_16_undriven_blb[0:8]),
		.wl(mux_right_track_16_undriven_wl[0:8]),
		.out(chanx_right_out[8]));

	mux_rram_1level_size8 mux_bottom_track_17 (
		.in({chany_top_in[2], chany_top_in[6], chanx_right_in[2], chanx_right_in[6], chanx_right_in[8], chanx_left_in[0], chanx_left_in[3:4]}),
		.blb(mux_bottom_track_17_undriven_blb[0:8]),
		.wl(mux_bottom_track_17_undriven_wl[0:8]),
		.out(chany_bottom_out[8]));

	mux_rram_1level_size8 mux_left_track_17 (
		.in({chany_top_in[1], chany_top_in[5], chany_top_in[7], chanx_right_in[2], chanx_right_in[6], chany_bottom_in[1], chany_bottom_in[5], chany_bottom_in[7]}),
		.blb(mux_left_track_17_undriven_blb[0:8]),
		.wl(mux_left_track_17_undriven_wl[0:8]),
		.out(chanx_left_out[8]));

	mux_rram_1level_size8_mem mem_top_track_16 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size8_mem_0_ccff_tail),
		.mem_out(mem_top_track_16_undriven_mem_out[0:7]),
		.mem_outb(mem_top_track_16_undriven_mem_outb[0:7]));

	mux_rram_1level_size8_mem mem_right_track_16 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_3_ccff_tail),
		.ccff_tail(mux_rram_1level_size8_mem_1_ccff_tail),
		.mem_out(mem_right_track_16_undriven_mem_out[0:7]),
		.mem_outb(mem_right_track_16_undriven_mem_outb[0:7]));

	mux_rram_1level_size8_mem mem_bottom_track_17 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_5_ccff_tail),
		.ccff_tail(mux_rram_1level_size8_mem_2_ccff_tail),
		.mem_out(mem_bottom_track_17_undriven_mem_out[0:7]),
		.mem_outb(mem_bottom_track_17_undriven_mem_outb[0:7]));

	mux_rram_1level_size8_mem mem_left_track_17 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_7_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_left_track_17_undriven_mem_out[0:7]),
		.mem_outb(mem_left_track_17_undriven_mem_outb[0:7]));

endmodule
// ----- END Verilog module for sb_1__1_ -----

//----- Default net type -----
`default_nettype wire



