//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Verilog modules for Unique Switch Blocks[0][15]
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Wed Dec  2 12:19:58 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for sb_0__15_ -----
module sb_0__15_(p_reset,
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
output [0:15] chanx_right_out;
//----- OUTPUT PORTS -----
output [0:15] chany_bottom_out;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:0] mux_rram_1level_size2_0_sram;
wire [0:0] mux_rram_1level_size2_0_sram_inv;
wire [0:0] mux_rram_1level_size2_10_sram;
wire [0:0] mux_rram_1level_size2_10_sram_inv;
wire [0:0] mux_rram_1level_size2_11_sram;
wire [0:0] mux_rram_1level_size2_11_sram_inv;
wire [0:0] mux_rram_1level_size2_12_sram;
wire [0:0] mux_rram_1level_size2_12_sram_inv;
wire [0:0] mux_rram_1level_size2_13_sram;
wire [0:0] mux_rram_1level_size2_13_sram_inv;
wire [0:0] mux_rram_1level_size2_14_sram;
wire [0:0] mux_rram_1level_size2_14_sram_inv;
wire [0:0] mux_rram_1level_size2_15_sram;
wire [0:0] mux_rram_1level_size2_15_sram_inv;
wire [0:0] mux_rram_1level_size2_16_sram;
wire [0:0] mux_rram_1level_size2_16_sram_inv;
wire [0:0] mux_rram_1level_size2_17_sram;
wire [0:0] mux_rram_1level_size2_17_sram_inv;
wire [0:0] mux_rram_1level_size2_18_sram;
wire [0:0] mux_rram_1level_size2_18_sram_inv;
wire [0:0] mux_rram_1level_size2_19_sram;
wire [0:0] mux_rram_1level_size2_19_sram_inv;
wire [0:0] mux_rram_1level_size2_1_sram;
wire [0:0] mux_rram_1level_size2_1_sram_inv;
wire [0:0] mux_rram_1level_size2_20_sram;
wire [0:0] mux_rram_1level_size2_20_sram_inv;
wire [0:0] mux_rram_1level_size2_21_sram;
wire [0:0] mux_rram_1level_size2_21_sram_inv;
wire [0:0] mux_rram_1level_size2_22_sram;
wire [0:0] mux_rram_1level_size2_22_sram_inv;
wire [0:0] mux_rram_1level_size2_23_sram;
wire [0:0] mux_rram_1level_size2_23_sram_inv;
wire [0:0] mux_rram_1level_size2_24_sram;
wire [0:0] mux_rram_1level_size2_24_sram_inv;
wire [0:0] mux_rram_1level_size2_25_sram;
wire [0:0] mux_rram_1level_size2_25_sram_inv;
wire [0:0] mux_rram_1level_size2_26_sram;
wire [0:0] mux_rram_1level_size2_26_sram_inv;
wire [0:0] mux_rram_1level_size2_27_sram;
wire [0:0] mux_rram_1level_size2_27_sram_inv;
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
wire [0:0] mux_rram_1level_size2_mem_13_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_14_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_15_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_16_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_17_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_18_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_19_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_1_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_20_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_21_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_22_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_23_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_24_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_25_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_26_ccff_tail;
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
wire [0:2] mux_rram_1level_size3_3_sram;
wire [0:2] mux_rram_1level_size3_3_sram_inv;
wire [0:0] mux_rram_1level_size3_mem_0_ccff_tail;
wire [0:0] mux_rram_1level_size3_mem_1_ccff_tail;
wire [0:0] mux_rram_1level_size3_mem_2_ccff_tail;
wire [0:0] mux_rram_1level_size3_mem_3_ccff_tail;

// ----- BEGIN Local short connections -----
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	mux_rram_1level_size3 mux_right_track_0 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_0__pin_inpad_0_, right_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_, chany_bottom_in[14]}),
		.sram(mux_rram_1level_size3_0_sram[0:2]),
		.sram_inv(mux_rram_1level_size3_0_sram_inv[0:2]),
		.out(chanx_right_out[0]));

	mux_rram_1level_size3 mux_right_track_16 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_0__pin_inpad_0_, right_bottom_grid_top_width_0_height_0_subtile_0__pin_O_2_, chany_bottom_in[6]}),
		.sram(mux_rram_1level_size3_1_sram[0:2]),
		.sram_inv(mux_rram_1level_size3_1_sram_inv[0:2]),
		.out(chanx_right_out[8]));

	mux_rram_1level_size3 mux_bottom_track_1 (
		.in({chanx_right_in[14], bottom_right_grid_left_width_0_height_0_subtile_0__pin_O_1_, bottom_left_grid_right_width_0_height_0_subtile_7__pin_inpad_0_}),
		.sram(mux_rram_1level_size3_2_sram[0:2]),
		.sram_inv(mux_rram_1level_size3_2_sram_inv[0:2]),
		.out(chany_bottom_out[0]));

	mux_rram_1level_size3 mux_bottom_track_17 (
		.in({chanx_right_in[6], bottom_right_grid_left_width_0_height_0_subtile_0__pin_O_1_, bottom_left_grid_right_width_0_height_0_subtile_7__pin_inpad_0_}),
		.sram(mux_rram_1level_size3_3_sram[0:2]),
		.sram_inv(mux_rram_1level_size3_3_sram_inv[0:2]),
		.out(chany_bottom_out[8]));

	mux_rram_1level_size3_mem mem_right_track_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(mux_rram_1level_size3_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size3_0_sram[0:2]),
		.mem_outb(mux_rram_1level_size3_0_sram_inv[0:2]));

	mux_rram_1level_size3_mem mem_right_track_16 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_6_ccff_tail),
		.ccff_tail(mux_rram_1level_size3_mem_1_ccff_tail),
		.mem_out(mux_rram_1level_size3_1_sram[0:2]),
		.mem_outb(mux_rram_1level_size3_1_sram_inv[0:2]));

	mux_rram_1level_size3_mem mem_bottom_track_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_13_ccff_tail),
		.ccff_tail(mux_rram_1level_size3_mem_2_ccff_tail),
		.mem_out(mux_rram_1level_size3_2_sram[0:2]),
		.mem_outb(mux_rram_1level_size3_2_sram_inv[0:2]));

	mux_rram_1level_size3_mem mem_bottom_track_17 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_20_ccff_tail),
		.ccff_tail(mux_rram_1level_size3_mem_3_ccff_tail),
		.mem_out(mux_rram_1level_size3_3_sram[0:2]),
		.mem_outb(mux_rram_1level_size3_3_sram_inv[0:2]));

	mux_rram_1level_size2 mux_right_track_2 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_1__pin_inpad_0_, chany_bottom_in[13]}),
		.sram(mux_rram_1level_size2_0_sram),
		.sram_inv(mux_rram_1level_size2_0_sram_inv),
		.out(chanx_right_out[1]));

	mux_rram_1level_size2 mux_right_track_4 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_2__pin_inpad_0_, chany_bottom_in[12]}),
		.sram(mux_rram_1level_size2_1_sram),
		.sram_inv(mux_rram_1level_size2_1_sram_inv),
		.out(chanx_right_out[2]));

	mux_rram_1level_size2 mux_right_track_6 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_3__pin_inpad_0_, chany_bottom_in[11]}),
		.sram(mux_rram_1level_size2_2_sram),
		.sram_inv(mux_rram_1level_size2_2_sram_inv),
		.out(chanx_right_out[3]));

	mux_rram_1level_size2 mux_right_track_8 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_4__pin_inpad_0_, chany_bottom_in[10]}),
		.sram(mux_rram_1level_size2_3_sram),
		.sram_inv(mux_rram_1level_size2_3_sram_inv),
		.out(chanx_right_out[4]));

	mux_rram_1level_size2 mux_right_track_10 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_5__pin_inpad_0_, chany_bottom_in[9]}),
		.sram(mux_rram_1level_size2_4_sram),
		.sram_inv(mux_rram_1level_size2_4_sram_inv),
		.out(chanx_right_out[5]));

	mux_rram_1level_size2 mux_right_track_12 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_6__pin_inpad_0_, chany_bottom_in[8]}),
		.sram(mux_rram_1level_size2_5_sram),
		.sram_inv(mux_rram_1level_size2_5_sram_inv),
		.out(chanx_right_out[6]));

	mux_rram_1level_size2 mux_right_track_14 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_7__pin_inpad_0_, chany_bottom_in[7]}),
		.sram(mux_rram_1level_size2_6_sram),
		.sram_inv(mux_rram_1level_size2_6_sram_inv),
		.out(chanx_right_out[7]));

	mux_rram_1level_size2 mux_right_track_18 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_1__pin_inpad_0_, chany_bottom_in[5]}),
		.sram(mux_rram_1level_size2_7_sram),
		.sram_inv(mux_rram_1level_size2_7_sram_inv),
		.out(chanx_right_out[9]));

	mux_rram_1level_size2 mux_right_track_20 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_2__pin_inpad_0_, chany_bottom_in[4]}),
		.sram(mux_rram_1level_size2_8_sram),
		.sram_inv(mux_rram_1level_size2_8_sram_inv),
		.out(chanx_right_out[10]));

	mux_rram_1level_size2 mux_right_track_22 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_3__pin_inpad_0_, chany_bottom_in[3]}),
		.sram(mux_rram_1level_size2_9_sram),
		.sram_inv(mux_rram_1level_size2_9_sram_inv),
		.out(chanx_right_out[11]));

	mux_rram_1level_size2 mux_right_track_24 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_4__pin_inpad_0_, chany_bottom_in[2]}),
		.sram(mux_rram_1level_size2_10_sram),
		.sram_inv(mux_rram_1level_size2_10_sram_inv),
		.out(chanx_right_out[12]));

	mux_rram_1level_size2 mux_right_track_26 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_5__pin_inpad_0_, chany_bottom_in[1]}),
		.sram(mux_rram_1level_size2_11_sram),
		.sram_inv(mux_rram_1level_size2_11_sram_inv),
		.out(chanx_right_out[13]));

	mux_rram_1level_size2 mux_right_track_28 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_6__pin_inpad_0_, chany_bottom_in[0]}),
		.sram(mux_rram_1level_size2_12_sram),
		.sram_inv(mux_rram_1level_size2_12_sram_inv),
		.out(chanx_right_out[14]));

	mux_rram_1level_size2 mux_right_track_30 (
		.in({right_top_grid_bottom_width_0_height_0_subtile_7__pin_inpad_0_, chany_bottom_in[15]}),
		.sram(mux_rram_1level_size2_13_sram),
		.sram_inv(mux_rram_1level_size2_13_sram_inv),
		.out(chanx_right_out[15]));

	mux_rram_1level_size2 mux_bottom_track_3 (
		.in({chanx_right_in[13], bottom_left_grid_right_width_0_height_0_subtile_0__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_14_sram),
		.sram_inv(mux_rram_1level_size2_14_sram_inv),
		.out(chany_bottom_out[1]));

	mux_rram_1level_size2 mux_bottom_track_5 (
		.in({chanx_right_in[12], bottom_left_grid_right_width_0_height_0_subtile_1__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_15_sram),
		.sram_inv(mux_rram_1level_size2_15_sram_inv),
		.out(chany_bottom_out[2]));

	mux_rram_1level_size2 mux_bottom_track_7 (
		.in({chanx_right_in[11], bottom_left_grid_right_width_0_height_0_subtile_2__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_16_sram),
		.sram_inv(mux_rram_1level_size2_16_sram_inv),
		.out(chany_bottom_out[3]));

	mux_rram_1level_size2 mux_bottom_track_9 (
		.in({chanx_right_in[10], bottom_left_grid_right_width_0_height_0_subtile_3__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_17_sram),
		.sram_inv(mux_rram_1level_size2_17_sram_inv),
		.out(chany_bottom_out[4]));

	mux_rram_1level_size2 mux_bottom_track_11 (
		.in({chanx_right_in[9], bottom_left_grid_right_width_0_height_0_subtile_4__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_18_sram),
		.sram_inv(mux_rram_1level_size2_18_sram_inv),
		.out(chany_bottom_out[5]));

	mux_rram_1level_size2 mux_bottom_track_13 (
		.in({chanx_right_in[8], bottom_left_grid_right_width_0_height_0_subtile_5__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_19_sram),
		.sram_inv(mux_rram_1level_size2_19_sram_inv),
		.out(chany_bottom_out[6]));

	mux_rram_1level_size2 mux_bottom_track_15 (
		.in({chanx_right_in[7], bottom_left_grid_right_width_0_height_0_subtile_6__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_20_sram),
		.sram_inv(mux_rram_1level_size2_20_sram_inv),
		.out(chany_bottom_out[7]));

	mux_rram_1level_size2 mux_bottom_track_19 (
		.in({chanx_right_in[5], bottom_left_grid_right_width_0_height_0_subtile_0__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_21_sram),
		.sram_inv(mux_rram_1level_size2_21_sram_inv),
		.out(chany_bottom_out[9]));

	mux_rram_1level_size2 mux_bottom_track_21 (
		.in({chanx_right_in[4], bottom_left_grid_right_width_0_height_0_subtile_1__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_22_sram),
		.sram_inv(mux_rram_1level_size2_22_sram_inv),
		.out(chany_bottom_out[10]));

	mux_rram_1level_size2 mux_bottom_track_23 (
		.in({chanx_right_in[3], bottom_left_grid_right_width_0_height_0_subtile_2__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_23_sram),
		.sram_inv(mux_rram_1level_size2_23_sram_inv),
		.out(chany_bottom_out[11]));

	mux_rram_1level_size2 mux_bottom_track_25 (
		.in({chanx_right_in[2], bottom_left_grid_right_width_0_height_0_subtile_3__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_24_sram),
		.sram_inv(mux_rram_1level_size2_24_sram_inv),
		.out(chany_bottom_out[12]));

	mux_rram_1level_size2 mux_bottom_track_27 (
		.in({chanx_right_in[1], bottom_left_grid_right_width_0_height_0_subtile_4__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_25_sram),
		.sram_inv(mux_rram_1level_size2_25_sram_inv),
		.out(chany_bottom_out[13]));

	mux_rram_1level_size2 mux_bottom_track_29 (
		.in({chanx_right_in[0], bottom_left_grid_right_width_0_height_0_subtile_5__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_26_sram),
		.sram_inv(mux_rram_1level_size2_26_sram_inv),
		.out(chany_bottom_out[14]));

	mux_rram_1level_size2 mux_bottom_track_31 (
		.in({chanx_right_in[15], bottom_left_grid_right_width_0_height_0_subtile_6__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_27_sram),
		.sram_inv(mux_rram_1level_size2_27_sram_inv),
		.out(chany_bottom_out[15]));

	mux_rram_1level_size2_mem mem_right_track_2 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size3_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size2_0_sram),
		.mem_outb(mux_rram_1level_size2_0_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_4 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_1_ccff_tail),
		.mem_out(mux_rram_1level_size2_1_sram),
		.mem_outb(mux_rram_1level_size2_1_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_6 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_2_ccff_tail),
		.mem_out(mux_rram_1level_size2_2_sram),
		.mem_outb(mux_rram_1level_size2_2_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_8 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_3_ccff_tail),
		.mem_out(mux_rram_1level_size2_3_sram),
		.mem_outb(mux_rram_1level_size2_3_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_10 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_3_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_4_ccff_tail),
		.mem_out(mux_rram_1level_size2_4_sram),
		.mem_outb(mux_rram_1level_size2_4_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_12 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_4_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_5_ccff_tail),
		.mem_out(mux_rram_1level_size2_5_sram),
		.mem_outb(mux_rram_1level_size2_5_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_14 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_5_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_6_ccff_tail),
		.mem_out(mux_rram_1level_size2_6_sram),
		.mem_outb(mux_rram_1level_size2_6_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_18 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size3_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_7_ccff_tail),
		.mem_out(mux_rram_1level_size2_7_sram),
		.mem_outb(mux_rram_1level_size2_7_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_20 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_7_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_8_ccff_tail),
		.mem_out(mux_rram_1level_size2_8_sram),
		.mem_outb(mux_rram_1level_size2_8_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_22 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_8_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_9_ccff_tail),
		.mem_out(mux_rram_1level_size2_9_sram),
		.mem_outb(mux_rram_1level_size2_9_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_24 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_9_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_10_ccff_tail),
		.mem_out(mux_rram_1level_size2_10_sram),
		.mem_outb(mux_rram_1level_size2_10_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_26 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_10_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_11_ccff_tail),
		.mem_out(mux_rram_1level_size2_11_sram),
		.mem_outb(mux_rram_1level_size2_11_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_28 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_11_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_12_ccff_tail),
		.mem_out(mux_rram_1level_size2_12_sram),
		.mem_outb(mux_rram_1level_size2_12_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_30 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_12_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_13_ccff_tail),
		.mem_out(mux_rram_1level_size2_13_sram),
		.mem_outb(mux_rram_1level_size2_13_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_3 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size3_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_14_ccff_tail),
		.mem_out(mux_rram_1level_size2_14_sram),
		.mem_outb(mux_rram_1level_size2_14_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_5 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_14_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_15_ccff_tail),
		.mem_out(mux_rram_1level_size2_15_sram),
		.mem_outb(mux_rram_1level_size2_15_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_7 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_15_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_16_ccff_tail),
		.mem_out(mux_rram_1level_size2_16_sram),
		.mem_outb(mux_rram_1level_size2_16_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_9 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_16_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_17_ccff_tail),
		.mem_out(mux_rram_1level_size2_17_sram),
		.mem_outb(mux_rram_1level_size2_17_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_11 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_17_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_18_ccff_tail),
		.mem_out(mux_rram_1level_size2_18_sram),
		.mem_outb(mux_rram_1level_size2_18_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_13 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_18_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_19_ccff_tail),
		.mem_out(mux_rram_1level_size2_19_sram),
		.mem_outb(mux_rram_1level_size2_19_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_15 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_19_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_20_ccff_tail),
		.mem_out(mux_rram_1level_size2_20_sram),
		.mem_outb(mux_rram_1level_size2_20_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_19 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size3_mem_3_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_21_ccff_tail),
		.mem_out(mux_rram_1level_size2_21_sram),
		.mem_outb(mux_rram_1level_size2_21_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_21 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_21_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_22_ccff_tail),
		.mem_out(mux_rram_1level_size2_22_sram),
		.mem_outb(mux_rram_1level_size2_22_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_23 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_22_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_23_ccff_tail),
		.mem_out(mux_rram_1level_size2_23_sram),
		.mem_outb(mux_rram_1level_size2_23_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_25 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_23_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_24_ccff_tail),
		.mem_out(mux_rram_1level_size2_24_sram),
		.mem_outb(mux_rram_1level_size2_24_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_27 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_24_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_25_ccff_tail),
		.mem_out(mux_rram_1level_size2_25_sram),
		.mem_outb(mux_rram_1level_size2_25_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_29 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_25_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_26_ccff_tail),
		.mem_out(mux_rram_1level_size2_26_sram),
		.mem_outb(mux_rram_1level_size2_26_sram_inv));

	mux_rram_1level_size2_mem mem_bottom_track_31 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_26_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mux_rram_1level_size2_27_sram),
		.mem_outb(mux_rram_1level_size2_27_sram_inv));

endmodule
// ----- END Verilog module for sb_0__15_ -----

//----- Default net type -----
`default_nettype wire



