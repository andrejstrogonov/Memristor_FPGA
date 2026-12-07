//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Verilog modules for Unique Switch Blocks[1][15]
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 01:24:54 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for sb_1__15_ -----
module sb_1__15_(p_reset,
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
input [0:15] chanx_right_in;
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
input [0:15] chany_bottom_in;
//----- INPUT PORTS -----
input [0:0] bottom_right_grid_left_width_0_height_0_subtile_0__pin_O_1_;
//----- INPUT PORTS -----
input [0:0] bottom_left_grid_right_width_0_height_0_subtile_0__pin_O_3_;
//----- INPUT PORTS -----
input [0:15] chanx_left_in;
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
output [0:15] chanx_right_out;
//----- OUTPUT PORTS -----
output [0:15] chany_bottom_out;
//----- OUTPUT PORTS -----
output [0:15] chanx_left_out;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:9] mux_rram_1level_size10_0_sram;
wire [0:9] mux_rram_1level_size10_0_sram_inv;
wire [0:9] mux_rram_1level_size10_1_sram;
wire [0:9] mux_rram_1level_size10_1_sram_inv;
wire [0:0] mux_rram_1level_size10_mem_0_ccff_tail;
wire [0:0] mux_rram_1level_size10_mem_1_ccff_tail;
wire [0:0] mux_rram_1level_size2_0_sram;
wire [0:0] mux_rram_1level_size2_0_sram_inv;
wire [0:0] mux_rram_1level_size2_10_sram;
wire [0:0] mux_rram_1level_size2_10_sram_inv;
wire [0:0] mux_rram_1level_size2_11_sram;
wire [0:0] mux_rram_1level_size2_11_sram_inv;
wire [0:0] mux_rram_1level_size2_12_sram;
wire [0:0] mux_rram_1level_size2_12_sram_inv;
wire [0:0] mux_rram_1level_size2_1_sram;
wire [0:0] mux_rram_1level_size2_1_sram_inv;
wire [0:0] mux_rram_1level_size2_2_sram;
wire [0:0] mux_rram_1level_size2_2_sram_inv;
wire [0:0] mux_rram_1level_size2_3_sram;
wire [0:0] mux_rram_1level_size2_3_sram_inv;
wire [0:0] mux_rram_1level_size2_4_sram;
wire [0:0] mux_rram_1level_size2_4_sram_inv;
wire [0:0] mux_rram_1level_size2_5_sram;
wire [0:0] mux_rram_1level_size2_5_sram_inv;
wire [0:0] mux_rram_1level_size2_6_sram;
wire [0:0] mux_rram_1level_size2_6_sram_inv;
wire [0:0] mux_rram_1level_size2_7_sram;
wire [0:0] mux_rram_1level_size2_7_sram_inv;
wire [0:0] mux_rram_1level_size2_8_sram;
wire [0:0] mux_rram_1level_size2_8_sram_inv;
wire [0:0] mux_rram_1level_size2_9_sram;
wire [0:0] mux_rram_1level_size2_9_sram_inv;
wire [0:0] mux_rram_1level_size2_mem_0_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_10_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_11_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_12_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_1_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_2_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_3_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_4_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_5_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_6_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_7_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_8_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_9_ccff_tail;
wire [0:2] mux_rram_1level_size3_0_sram;
wire [0:2] mux_rram_1level_size3_0_sram_inv;
wire [0:2] mux_rram_1level_size3_1_sram;
wire [0:2] mux_rram_1level_size3_1_sram_inv;
wire [0:2] mux_rram_1level_size3_2_sram;
wire [0:2] mux_rram_1level_size3_2_sram_inv;
wire [0:0] mux_rram_1level_size3_mem_0_ccff_tail;
wire [0:0] mux_rram_1level_size3_mem_1_ccff_tail;
wire [0:0] mux_rram_1level_size3_mem_2_ccff_tail;
wire [0:8] mux_rram_1level_size9_0_sram;
wire [0:8] mux_rram_1level_size9_0_sram_inv;
wire [0:8] mux_rram_1level_size9_1_sram;
wire [0:8] mux_rram_1level_size9_1_sram_inv;
wire [0:8] mux_rram_1level_size9_2_sram;
wire [0:8] mux_rram_1level_size9_2_sram_inv;
wire [0:8] mux_rram_1level_size9_3_sram;
wire [0:8] mux_rram_1level_size9_3_sram_inv;
wire [0:8] mux_rram_1level_size9_4_sram;
wire [0:8] mux_rram_1level_size9_4_sram_inv;
wire [0:8] mux_rram_1level_size9_5_sram;
wire [0:8] mux_rram_1level_size9_5_sram_inv;
wire [0:0] mux_rram_1level_size9_mem_0_ccff_tail;
wire [0:0] mux_rram_1level_size9_mem_1_ccff_tail;
wire [0:0] mux_rram_1level_size9_mem_2_ccff_tail;
wire [0:0] mux_rram_1level_size9_mem_3_ccff_tail;
wire [0:0] mux_rram_1level_size9_mem_4_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- Local connection due to Wire 0 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[1] = chanx_right_in[0];
// ----- Local connection due to Wire 1 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_left_out[2] = chanx_right_in[1];
// ----- Local connection due to Wire 2 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_left_out[3] = chanx_right_in[2];
// ----- Local connection due to Wire 4 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_left_out[5] = chanx_right_in[4];
// ----- Local connection due to Wire 5 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[6] = chanx_right_in[5];
// ----- Local connection due to Wire 6 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[7] = chanx_right_in[6];
// ----- Local connection due to Wire 8 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[9] = chanx_right_in[8];
// ----- Local connection due to Wire 9 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_left_out[10] = chanx_right_in[9];
// ----- Local connection due to Wire 10 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[11] = chanx_right_in[10];
// ----- Local connection due to Wire 12 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[13] = chanx_right_in[12];
// ----- Local connection due to Wire 13 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[14] = chanx_right_in[13];
// ----- Local connection due to Wire 14 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[15] = chanx_right_in[14];
// ----- Local connection due to Wire 43 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[1] = chanx_left_in[0];
// ----- Local connection due to Wire 44 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_right_out[2] = chanx_left_in[1];
// ----- Local connection due to Wire 45 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_right_out[3] = chanx_left_in[2];
// ----- Local connection due to Wire 47 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_right_out[5] = chanx_left_in[4];
// ----- Local connection due to Wire 48 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[6] = chanx_left_in[5];
// ----- Local connection due to Wire 49 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[7] = chanx_left_in[6];
// ----- Local connection due to Wire 51 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[9] = chanx_left_in[8];
// ----- Local connection due to Wire 52 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_right_out[10] = chanx_left_in[9];
// ----- Local connection due to Wire 53 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[11] = chanx_left_in[10];
// ----- Local connection due to Wire 55 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[13] = chanx_left_in[12];
// ----- Local connection due to Wire 56 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[14] = chanx_left_in[13];
// ----- Local connection due to Wire 57 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[15] = chanx_left_in[14];
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	mux_rram_1level_size10 mux_right_track_0 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_0__pin_inpad_0_, right_top_grid_bottom_width_0_height_0_subtile_4__pin_inpad_0_, right_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_, chany_bottom_in[2], chany_bottom_in[6], chany_bottom_in[10], chany_bottom_in[14], chanx_left_in[0], chanx_left_in[5], chanx_left_in[10]}),
		.sram(mux_rram_1level_size10_0_sram[0:9]),
		.sram_inv(mux_rram_1level_size10_0_sram_inv[0:9]),
		.out(chanx_right_out[0]));

	mux_rram_1level_size10 mux_left_track_1 (
		.in({chanx_right_in[0], chanx_right_in[5], chanx_right_in[10], chany_bottom_in[3], chany_bottom_in[7], chany_bottom_in[11], chany_bottom_in[15], left_top_grid_bottom_width_0_height_0_subtile_0__pin_inpad_0_, left_top_grid_bottom_width_0_height_0_subtile_4__pin_inpad_0_, left_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_}),
		.sram(mux_rram_1level_size10_1_sram[0:9]),
		.sram_inv(mux_rram_1level_size10_1_sram_inv[0:9]),
		.out(chanx_left_out[0]));

	mux_rram_1level_size10_mem mem_right_track_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(mux_rram_1level_size10_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size10_0_sram[0:9]),
		.mem_outb(mux_rram_1level_size10_0_sram_inv[0:9]));

	mux_rram_1level_size10_mem mem_left_track_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_12_ccff_tail),
		.ccff_tail(mux_rram_1level_size10_mem_1_ccff_tail),
		.mem_out(mux_rram_1level_size10_1_sram[0:9]),
		.mem_outb(mux_rram_1level_size10_1_sram_inv[0:9]));

	mux_rram_1level_size9 mux_right_track_8 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_1__pin_inpad_0_, right_top_grid_bottom_width_0_height_0_subtile_5__pin_inpad_0_, chany_bottom_in[1], chany_bottom_in[5], chany_bottom_in[9], chany_bottom_in[13], chanx_left_in[1], chanx_left_in[6], chanx_left_in[12]}),
		.sram(mux_rram_1level_size9_0_sram[0:8]),
		.sram_inv(mux_rram_1level_size9_0_sram_inv[0:8]),
		.out(chanx_right_out[4]));

	mux_rram_1level_size9 mux_right_track_16 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_2__pin_inpad_0_, right_top_grid_bottom_width_0_height_0_subtile_6__pin_inpad_0_, chany_bottom_in[0], chany_bottom_in[4], chany_bottom_in[8], chany_bottom_in[12], chanx_left_in[2], chanx_left_in[8], chanx_left_in[13]}),
		.sram(mux_rram_1level_size9_1_sram[0:8]),
		.sram_inv(mux_rram_1level_size9_1_sram_inv[0:8]),
		.out(chanx_right_out[8]));

	mux_rram_1level_size9 mux_right_track_24 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_3__pin_inpad_0_, right_top_grid_bottom_width_0_height_0_subtile_7__pin_inpad_0_, chany_bottom_in[3], chany_bottom_in[7], chany_bottom_in[11], chany_bottom_in[15], chanx_left_in[4], chanx_left_in[9], chanx_left_in[14]}),
		.sram(mux_rram_1level_size9_2_sram[0:8]),
		.sram_inv(mux_rram_1level_size9_2_sram_inv[0:8]),
		.out(chanx_right_out[12]));

	mux_rram_1level_size9 mux_left_track_9 (
		.in({chanx_right_in[1], chanx_right_in[6], chanx_right_in[12], chany_bottom_in[0], chany_bottom_in[4], chany_bottom_in[8], chany_bottom_in[12], left_top_grid_bottom_width_0_height_0_subtile_1__pin_inpad_0_, left_top_grid_bottom_width_0_height_0_subtile_5__pin_inpad_0_}),
		.sram(mux_rram_1level_size9_3_sram[0:8]),
		.sram_inv(mux_rram_1level_size9_3_sram_inv[0:8]),
		.out(chanx_left_out[4]));

	mux_rram_1level_size9 mux_left_track_17 (
		.in({chanx_right_in[2], chanx_right_in[8], chanx_right_in[13], chany_bottom_in[1], chany_bottom_in[5], chany_bottom_in[9], chany_bottom_in[13], left_top_grid_bottom_width_0_height_0_subtile_2__pin_inpad_0_, left_top_grid_bottom_width_0_height_0_subtile_6__pin_inpad_0_}),
		.sram(mux_rram_1level_size9_4_sram[0:8]),
		.sram_inv(mux_rram_1level_size9_4_sram_inv[0:8]),
		.out(chanx_left_out[8]));

	mux_rram_1level_size9 mux_left_track_25 (
		.in({chanx_right_in[4], chanx_right_in[9], chanx_right_in[14], chany_bottom_in[2], chany_bottom_in[6], chany_bottom_in[10], chany_bottom_in[14], left_top_grid_bottom_width_0_height_0_subtile_3__pin_inpad_0_, left_top_grid_bottom_width_0_height_0_subtile_7__pin_inpad_0_}),
		.sram(mux_rram_1level_size9_5_sram[0:8]),
		.sram_inv(mux_rram_1level_size9_5_sram_inv[0:8]),
		.out(chanx_left_out[12]));

	mux_rram_1level_size9_mem mem_right_track_8 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size10_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size9_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size9_0_sram[0:8]),
		.mem_outb(mux_rram_1level_size9_0_sram_inv[0:8]));

	mux_rram_1level_size9_mem mem_right_track_16 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size9_mem_1_ccff_tail),
		.mem_out(mux_rram_1level_size9_1_sram[0:8]),
		.mem_outb(mux_rram_1level_size9_1_sram_inv[0:8]));

	mux_rram_1level_size9_mem mem_right_track_24 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size9_mem_2_ccff_tail),
		.mem_out(mux_rram_1level_size9_2_sram[0:8]),
		.mem_outb(mux_rram_1level_size9_2_sram_inv[0:8]));

	mux_rram_1level_size9_mem mem_left_track_9 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size10_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size9_mem_3_ccff_tail),
		.mem_out(mux_rram_1level_size9_3_sram[0:8]),
		.mem_outb(mux_rram_1level_size9_3_sram_inv[0:8]));

	mux_rram_1level_size9_mem mem_left_track_17 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_3_ccff_tail),
		.ccff_tail(mux_rram_1level_size9_mem_4_ccff_tail),
		.mem_out(mux_rram_1level_size9_4_sram[0:8]),
		.mem_outb(mux_rram_1level_size9_4_sram_inv[0:8]));

	mux_rram_1level_size9_mem mem_left_track_25 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_4_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mux_rram_1level_size9_5_sram[0:8]),
		.mem_outb(mux_rram_1level_size9_5_sram_inv[0:8]));

	mux_rram_1level_size3 mux_bottom_track_1 (
		.in({bottom_right_grid_left_width_0_height_0_subtile_0__pin_O_1_, chanx_left_in[1], chanx_left_in[7]}),
		.sram(mux_rram_1level_size3_0_sram[0:2]),
		.sram_inv(mux_rram_1level_size3_0_sram_inv[0:2]),
		.out(chany_bottom_out[0]));

	mux_rram_1level_size3 mux_bottom_track_3 (
		.in({bottom_left_grid_right_width_0_height_0_subtile_0__pin_O_3_, chanx_left_in[2], chanx_left_in[11]}),
		.sram(mux_rram_1level_size3_1_sram[0:2]),
		.sram_inv(mux_rram_1level_size3_1_sram_inv[0:2]),
		.out(chany_bottom_out[1]));

	mux_rram_1level_size3 mux_bottom_track_17 (
		.in({chanx_right_in[8], bottom_right_grid_left_width_0_height_0_subtile_0__pin_O_1_, chanx_left_in[12]}),
		.sram(mux_rram_1level_size3_2_sram[0:2]),
		.sram_inv(mux_rram_1level_size3_2_sram_inv[0:2]),
		.out(chany_bottom_out[8]));

	mux_rram_1level_size3_mem mem_bottom_track_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size3_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size3_0_sram[0:2]),
		.mem_outb(mux_rram_1level_size3_0_sram_inv[0:2]));

	mux_rram_1level_size3_mem mem_bottom_track_3 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size3_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size3_mem_1_ccff_tail),
		.mem_out(mux_rram_1level_size3_1_sram[0:2]),
		.mem_outb(mux_rram_1level_size3_1_sram_inv[0:2]));

	mux_rram_1level_size3_mem mem_bottom_track_17 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_5_ccff_tail),
		.ccff_tail(mux_rram_1level_size3_mem_2_ccff_tail),
		.mem_out(mux_rram_1level_size3_2_sram[0:2]),
		.mem_outb(mux_rram_1level_size3_2_sram_inv[0:2]));

	mux_rram_1level_size2 mux_bottom_track_5 (
		.in({chanx_left_in[4], chanx_left_in[15]}),
		.sram(mux_rram_1level_size2_0_sram),
		.sram_inv(mux_rram_1level_size2_0_sram_inv),
		.out(chany_bottom_out[2]));

	mux_rram_1level_size2 mux_bottom_track_7 (
		.in({chanx_right_in[14], chanx_left_in[5]}),
		.sram(mux_rram_1level_size2_1_sram),
		.sram_inv(mux_rram_1level_size2_1_sram_inv),
		.out(chany_bottom_out[3]));

	mux_rram_1level_size2 mux_bottom_track_9 (
		.in({chanx_right_in[13], chanx_left_in[6]}),
		.sram(mux_rram_1level_size2_2_sram),
		.sram_inv(mux_rram_1level_size2_2_sram_inv),
		.out(chany_bottom_out[4]));

	mux_rram_1level_size2 mux_bottom_track_11 (
		.in({chanx_right_in[12], chanx_left_in[8]}),
		.sram(mux_rram_1level_size2_3_sram),
		.sram_inv(mux_rram_1level_size2_3_sram_inv),
		.out(chany_bottom_out[5]));

	mux_rram_1level_size2 mux_bottom_track_13 (
		.in({chanx_right_in[10], chanx_left_in[9]}),
		.sram(mux_rram_1level_size2_4_sram),
		.sram_inv(mux_rram_1level_size2_4_sram_inv),
		.out(chany_bottom_out[6]));

	mux_rram_1level_size2 mux_bottom_track_15 (
		.in({chanx_right_in[9], chanx_left_in[10]}),
		.sram(mux_rram_1level_size2_5_sram),
		.sram_inv(mux_rram_1level_size2_5_sram_inv),
		.out(chany_bottom_out[7]));

	mux_rram_1level_size2 mux_bottom_track_19 (
		.in({chanx_right_in[6], chanx_left_in[13]}),
		.sram(mux_rram_1level_size2_6_sram),
		.sram_inv(mux_rram_1level_size2_6_sram_inv),
		.out(chany_bottom_out[9]));

	mux_rram_1level_size2 mux_bottom_track_21 (
		.in({chanx_right_in[5], chanx_left_in[14]}),
		.sram(mux_rram_1level_size2_7_sram),
		.sram_inv(mux_rram_1level_size2_7_sram_inv),
		.out(chany_bottom_out[10]));

	mux_rram_1level_size2 mux_bottom_track_23 (
		.in({chanx_right_in[4], chanx_right_in[15]}),
		.sram(mux_rram_1level_size2_8_sram),
		.sram_inv(mux_rram_1level_size2_8_sram_inv),
		.out(chany_bottom_out[11]));

	mux_rram_1level_size2 mux_bottom_track_25 (
		.in({chanx_right_in[2], chanx_right_in[11]}),
		.sram(mux_rram_1level_size2_9_sram),
		.sram_inv(mux_rram_1level_size2_9_sram_inv),
		.out(chany_bottom_out[12]));

	mux_rram_1level_size2 mux_bottom_track_27 (
		.in({chanx_right_in[1], chanx_right_in[7]}),
		.sram(mux_rram_1level_size2_10_sram),
		.sram_inv(mux_rram_1level_size2_10_sram_inv),
		.out(chany_bottom_out[13]));

	mux_rram_1level_size2 mux_bottom_track_29 (
		.in({chanx_right_in[0], chanx_right_in[3]}),
		.sram(mux_rram_1level_size2_11_sram),
		.sram_inv(mux_rram_1level_size2_11_sram_inv),
		.out(chany_bottom_out[14]));

	mux_rram_1level_size2 mux_bottom_track_31 (
		.in({chanx_left_in[0], chanx_left_in[3]}),
		.sram(mux_rram_1level_size2_12_sram),
		.sram_inv(mux_rram_1level_size2_12_sram_inv),
		.out(chany_bottom_out[15]));

	mux_rram_1level_size2_mem mem_bottom_track_5 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size3_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size2_0_sram),
		.mem_outb(mux_rram_1level_size2_0_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_7 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_1_ccff_tail),
		.mem_out(mux_rram_1level_size2_1_sram),
		.mem_outb(mux_rram_1level_size2_1_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_9 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_2_ccff_tail),
		.mem_out(mux_rram_1level_size2_2_sram),
		.mem_outb(mux_rram_1level_size2_2_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_11 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_3_ccff_tail),
		.mem_out(mux_rram_1level_size2_3_sram),
		.mem_outb(mux_rram_1level_size2_3_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_13 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_3_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_4_ccff_tail),
		.mem_out(mux_rram_1level_size2_4_sram),
		.mem_outb(mux_rram_1level_size2_4_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_15 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_4_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_5_ccff_tail),
		.mem_out(mux_rram_1level_size2_5_sram),
		.mem_outb(mux_rram_1level_size2_5_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_19 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size3_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_6_ccff_tail),
		.mem_out(mux_rram_1level_size2_6_sram),
		.mem_outb(mux_rram_1level_size2_6_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_21 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_6_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_7_ccff_tail),
		.mem_out(mux_rram_1level_size2_7_sram),
		.mem_outb(mux_rram_1level_size2_7_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_23 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_7_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_8_ccff_tail),
		.mem_out(mux_rram_1level_size2_8_sram),
		.mem_outb(mux_rram_1level_size2_8_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_25 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_8_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_9_ccff_tail),
		.mem_out(mux_rram_1level_size2_9_sram),
		.mem_outb(mux_rram_1level_size2_9_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_27 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_9_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_10_ccff_tail),
		.mem_out(mux_rram_1level_size2_10_sram),
		.mem_outb(mux_rram_1level_size2_10_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_29 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_10_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_11_ccff_tail),
		.mem_out(mux_rram_1level_size2_11_sram),
		.mem_outb(mux_rram_1level_size2_11_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_31 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_11_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_12_ccff_tail),
		.mem_out(mux_rram_1level_size2_12_sram),
		.mem_outb(mux_rram_1level_size2_12_sram_inv));

endmodule
// ----- END Verilog module for sb_1__15_ -----

//----- Default net type -----
`default_nettype wire



