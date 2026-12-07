//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Verilog modules for Unique Switch Blocks[0][0]
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 01:24:54 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for sb_0__0_ -----
module sb_0__0_(p_reset,
                p_set,
                prog_clk,
                chany_top_in,
                top_left_grid_right_width_0_height_0_subtile_0__pin_inpad_0_,
                top_left_grid_right_width_0_height_0_subtile_1__pin_inpad_0_,
                top_left_grid_right_width_0_height_0_subtile_2__pin_inpad_0_,
                top_left_grid_right_width_0_height_0_subtile_3__pin_inpad_0_,
                top_left_grid_right_width_0_height_0_subtile_4__pin_inpad_0_,
                top_left_grid_right_width_0_height_0_subtile_5__pin_inpad_0_,
                top_left_grid_right_width_0_height_0_subtile_6__pin_inpad_0_,
                top_left_grid_right_width_0_height_0_subtile_7__pin_inpad_0_,
                top_right_grid_left_width_0_height_0_subtile_0__pin_O_1_,
                chanx_right_in,
                right_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_,
                right_bottom_grid_top_width_0_height_0_subtile_0__pin_inpad_0_,
                right_bottom_grid_top_width_0_height_0_subtile_1__pin_inpad_0_,
                right_bottom_grid_top_width_0_height_0_subtile_2__pin_inpad_0_,
                right_bottom_grid_top_width_0_height_0_subtile_3__pin_inpad_0_,
                right_bottom_grid_top_width_0_height_0_subtile_4__pin_inpad_0_,
                right_bottom_grid_top_width_0_height_0_subtile_5__pin_inpad_0_,
                right_bottom_grid_top_width_0_height_0_subtile_6__pin_inpad_0_,
                right_bottom_grid_top_width_0_height_0_subtile_7__pin_inpad_0_,
                ccff_head,
                chany_top_out,
                chanx_right_out,
                ccff_tail);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:15] chany_top_in;
//----- INPUT PORTS -----
input [0:0] top_left_grid_right_width_0_height_0_subtile_0__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] top_left_grid_right_width_0_height_0_subtile_1__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] top_left_grid_right_width_0_height_0_subtile_2__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] top_left_grid_right_width_0_height_0_subtile_3__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] top_left_grid_right_width_0_height_0_subtile_4__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] top_left_grid_right_width_0_height_0_subtile_5__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] top_left_grid_right_width_0_height_0_subtile_6__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] top_left_grid_right_width_0_height_0_subtile_7__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] top_right_grid_left_width_0_height_0_subtile_0__pin_O_1_;
//----- INPUT PORTS -----
input [0:15] chanx_right_in;
//----- INPUT PORTS -----
input [0:0] right_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_;
//----- INPUT PORTS -----
input [0:0] right_bottom_grid_top_width_0_height_0_subtile_0__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_bottom_grid_top_width_0_height_0_subtile_1__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_bottom_grid_top_width_0_height_0_subtile_2__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_bottom_grid_top_width_0_height_0_subtile_3__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_bottom_grid_top_width_0_height_0_subtile_4__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_bottom_grid_top_width_0_height_0_subtile_5__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_bottom_grid_top_width_0_height_0_subtile_6__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] right_bottom_grid_top_width_0_height_0_subtile_7__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:15] chany_top_out;
//----- OUTPUT PORTS -----
output [0:15] chanx_right_out;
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

	mux_rram_1level_size3 mux_top_track_0 (
		.in({top_left_grid_right_width_0_height_0_subtile_0__pin_inpad_0_, top_right_grid_left_width_0_height_0_subtile_0__pin_O_1_, chanx_right_in[1]}),
		.sram(mux_rram_1level_size3_0_sram[0:2]),
		.sram_inv(mux_rram_1level_size3_0_sram_inv[0:2]),
		.out(chany_top_out[0]));

	mux_rram_1level_size3 mux_top_track_16 (
		.in({top_left_grid_right_width_0_height_0_subtile_0__pin_inpad_0_, top_right_grid_left_width_0_height_0_subtile_0__pin_O_1_, chanx_right_in[9]}),
		.sram(mux_rram_1level_size3_1_sram[0:2]),
		.sram_inv(mux_rram_1level_size3_1_sram_inv[0:2]),
		.out(chany_top_out[8]));

	mux_rram_1level_size3 mux_right_track_0 (
		.in({chany_top_in[15], right_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_, right_bottom_grid_top_width_0_height_0_subtile_7__pin_inpad_0_}),
		.sram(mux_rram_1level_size3_2_sram[0:2]),
		.sram_inv(mux_rram_1level_size3_2_sram_inv[0:2]),
		.out(chanx_right_out[0]));

	mux_rram_1level_size3 mux_right_track_16 (
		.in({chany_top_in[7], right_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_, right_bottom_grid_top_width_0_height_0_subtile_7__pin_inpad_0_}),
		.sram(mux_rram_1level_size3_3_sram[0:2]),
		.sram_inv(mux_rram_1level_size3_3_sram_inv[0:2]),
		.out(chanx_right_out[8]));

	mux_rram_1level_size3_mem mem_top_track_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(mux_rram_1level_size3_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size3_0_sram[0:2]),
		.mem_outb(mux_rram_1level_size3_0_sram_inv[0:2]));

	mux_rram_1level_size3_mem mem_top_track_16 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_6_ccff_tail),
		.ccff_tail(mux_rram_1level_size3_mem_1_ccff_tail),
		.mem_out(mux_rram_1level_size3_1_sram[0:2]),
		.mem_outb(mux_rram_1level_size3_1_sram_inv[0:2]));

	mux_rram_1level_size3_mem mem_right_track_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_13_ccff_tail),
		.ccff_tail(mux_rram_1level_size3_mem_2_ccff_tail),
		.mem_out(mux_rram_1level_size3_2_sram[0:2]),
		.mem_outb(mux_rram_1level_size3_2_sram_inv[0:2]));

	mux_rram_1level_size3_mem mem_right_track_16 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_20_ccff_tail),
		.ccff_tail(mux_rram_1level_size3_mem_3_ccff_tail),
		.mem_out(mux_rram_1level_size3_3_sram[0:2]),
		.mem_outb(mux_rram_1level_size3_3_sram_inv[0:2]));

	mux_rram_1level_size2 mux_top_track_2 (
		.in({top_left_grid_right_width_0_height_0_subtile_1__pin_inpad_0_, chanx_right_in[2]}),
		.sram(mux_rram_1level_size2_0_sram),
		.sram_inv(mux_rram_1level_size2_0_sram_inv),
		.out(chany_top_out[1]));

	mux_rram_1level_size2 mux_top_track_4 (
		.in({top_left_grid_right_width_0_height_0_subtile_2__pin_inpad_0_, chanx_right_in[3]}),
		.sram(mux_rram_1level_size2_1_sram),
		.sram_inv(mux_rram_1level_size2_1_sram_inv),
		.out(chany_top_out[2]));

	mux_rram_1level_size2 mux_top_track_6 (
		.in({top_left_grid_right_width_0_height_0_subtile_3__pin_inpad_0_, chanx_right_in[4]}),
		.sram(mux_rram_1level_size2_2_sram),
		.sram_inv(mux_rram_1level_size2_2_sram_inv),
		.out(chany_top_out[3]));

	mux_rram_1level_size2 mux_top_track_8 (
		.in({top_left_grid_right_width_0_height_0_subtile_4__pin_inpad_0_, chanx_right_in[5]}),
		.sram(mux_rram_1level_size2_3_sram),
		.sram_inv(mux_rram_1level_size2_3_sram_inv),
		.out(chany_top_out[4]));

	mux_rram_1level_size2 mux_top_track_10 (
		.in({top_left_grid_right_width_0_height_0_subtile_5__pin_inpad_0_, chanx_right_in[6]}),
		.sram(mux_rram_1level_size2_4_sram),
		.sram_inv(mux_rram_1level_size2_4_sram_inv),
		.out(chany_top_out[5]));

	mux_rram_1level_size2 mux_top_track_12 (
		.in({top_left_grid_right_width_0_height_0_subtile_6__pin_inpad_0_, chanx_right_in[7]}),
		.sram(mux_rram_1level_size2_5_sram),
		.sram_inv(mux_rram_1level_size2_5_sram_inv),
		.out(chany_top_out[6]));

	mux_rram_1level_size2 mux_top_track_14 (
		.in({top_left_grid_right_width_0_height_0_subtile_7__pin_inpad_0_, chanx_right_in[8]}),
		.sram(mux_rram_1level_size2_6_sram),
		.sram_inv(mux_rram_1level_size2_6_sram_inv),
		.out(chany_top_out[7]));

	mux_rram_1level_size2 mux_top_track_18 (
		.in({top_left_grid_right_width_0_height_0_subtile_1__pin_inpad_0_, chanx_right_in[10]}),
		.sram(mux_rram_1level_size2_7_sram),
		.sram_inv(mux_rram_1level_size2_7_sram_inv),
		.out(chany_top_out[9]));

	mux_rram_1level_size2 mux_top_track_20 (
		.in({top_left_grid_right_width_0_height_0_subtile_2__pin_inpad_0_, chanx_right_in[11]}),
		.sram(mux_rram_1level_size2_8_sram),
		.sram_inv(mux_rram_1level_size2_8_sram_inv),
		.out(chany_top_out[10]));

	mux_rram_1level_size2 mux_top_track_22 (
		.in({top_left_grid_right_width_0_height_0_subtile_3__pin_inpad_0_, chanx_right_in[12]}),
		.sram(mux_rram_1level_size2_9_sram),
		.sram_inv(mux_rram_1level_size2_9_sram_inv),
		.out(chany_top_out[11]));

	mux_rram_1level_size2 mux_top_track_24 (
		.in({top_left_grid_right_width_0_height_0_subtile_4__pin_inpad_0_, chanx_right_in[13]}),
		.sram(mux_rram_1level_size2_10_sram),
		.sram_inv(mux_rram_1level_size2_10_sram_inv),
		.out(chany_top_out[12]));

	mux_rram_1level_size2 mux_top_track_26 (
		.in({top_left_grid_right_width_0_height_0_subtile_5__pin_inpad_0_, chanx_right_in[14]}),
		.sram(mux_rram_1level_size2_11_sram),
		.sram_inv(mux_rram_1level_size2_11_sram_inv),
		.out(chany_top_out[13]));

	mux_rram_1level_size2 mux_top_track_28 (
		.in({top_left_grid_right_width_0_height_0_subtile_6__pin_inpad_0_, chanx_right_in[15]}),
		.sram(mux_rram_1level_size2_12_sram),
		.sram_inv(mux_rram_1level_size2_12_sram_inv),
		.out(chany_top_out[14]));

	mux_rram_1level_size2 mux_top_track_30 (
		.in({top_left_grid_right_width_0_height_0_subtile_7__pin_inpad_0_, chanx_right_in[0]}),
		.sram(mux_rram_1level_size2_13_sram),
		.sram_inv(mux_rram_1level_size2_13_sram_inv),
		.out(chany_top_out[15]));

	mux_rram_1level_size2 mux_right_track_2 (
		.in({chany_top_in[0], right_bottom_grid_top_width_0_height_0_subtile_0__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_14_sram),
		.sram_inv(mux_rram_1level_size2_14_sram_inv),
		.out(chanx_right_out[1]));

	mux_rram_1level_size2 mux_right_track_4 (
		.in({chany_top_in[1], right_bottom_grid_top_width_0_height_0_subtile_1__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_15_sram),
		.sram_inv(mux_rram_1level_size2_15_sram_inv),
		.out(chanx_right_out[2]));

	mux_rram_1level_size2 mux_right_track_6 (
		.in({chany_top_in[2], right_bottom_grid_top_width_0_height_0_subtile_2__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_16_sram),
		.sram_inv(mux_rram_1level_size2_16_sram_inv),
		.out(chanx_right_out[3]));

	mux_rram_1level_size2 mux_right_track_8 (
		.in({chany_top_in[3], right_bottom_grid_top_width_0_height_0_subtile_3__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_17_sram),
		.sram_inv(mux_rram_1level_size2_17_sram_inv),
		.out(chanx_right_out[4]));

	mux_rram_1level_size2 mux_right_track_10 (
		.in({chany_top_in[4], right_bottom_grid_top_width_0_height_0_subtile_4__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_18_sram),
		.sram_inv(mux_rram_1level_size2_18_sram_inv),
		.out(chanx_right_out[5]));

	mux_rram_1level_size2 mux_right_track_12 (
		.in({chany_top_in[5], right_bottom_grid_top_width_0_height_0_subtile_5__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_19_sram),
		.sram_inv(mux_rram_1level_size2_19_sram_inv),
		.out(chanx_right_out[6]));

	mux_rram_1level_size2 mux_right_track_14 (
		.in({chany_top_in[6], right_bottom_grid_top_width_0_height_0_subtile_6__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_20_sram),
		.sram_inv(mux_rram_1level_size2_20_sram_inv),
		.out(chanx_right_out[7]));

	mux_rram_1level_size2 mux_right_track_18 (
		.in({chany_top_in[8], right_bottom_grid_top_width_0_height_0_subtile_0__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_21_sram),
		.sram_inv(mux_rram_1level_size2_21_sram_inv),
		.out(chanx_right_out[9]));

	mux_rram_1level_size2 mux_right_track_20 (
		.in({chany_top_in[9], right_bottom_grid_top_width_0_height_0_subtile_1__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_22_sram),
		.sram_inv(mux_rram_1level_size2_22_sram_inv),
		.out(chanx_right_out[10]));

	mux_rram_1level_size2 mux_right_track_22 (
		.in({chany_top_in[10], right_bottom_grid_top_width_0_height_0_subtile_2__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_23_sram),
		.sram_inv(mux_rram_1level_size2_23_sram_inv),
		.out(chanx_right_out[11]));

	mux_rram_1level_size2 mux_right_track_24 (
		.in({chany_top_in[11], right_bottom_grid_top_width_0_height_0_subtile_3__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_24_sram),
		.sram_inv(mux_rram_1level_size2_24_sram_inv),
		.out(chanx_right_out[12]));

	mux_rram_1level_size2 mux_right_track_26 (
		.in({chany_top_in[12], right_bottom_grid_top_width_0_height_0_subtile_4__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_25_sram),
		.sram_inv(mux_rram_1level_size2_25_sram_inv),
		.out(chanx_right_out[13]));

	mux_rram_1level_size2 mux_right_track_28 (
		.in({chany_top_in[13], right_bottom_grid_top_width_0_height_0_subtile_5__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_26_sram),
		.sram_inv(mux_rram_1level_size2_26_sram_inv),
		.out(chanx_right_out[14]));

	mux_rram_1level_size2 mux_right_track_30 (
		.in({chany_top_in[14], right_bottom_grid_top_width_0_height_0_subtile_6__pin_inpad_0_}),
		.sram(mux_rram_1level_size2_27_sram),
		.sram_inv(mux_rram_1level_size2_27_sram_inv),
		.out(chanx_right_out[15]));

	mux_rram_1level_size2_mem mem_top_track_2 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size3_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size2_0_sram),
		.mem_outb(mux_rram_1level_size2_0_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_4 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_1_ccff_tail),
		.mem_out(mux_rram_1level_size2_1_sram),
		.mem_outb(mux_rram_1level_size2_1_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_6 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_2_ccff_tail),
		.mem_out(mux_rram_1level_size2_2_sram),
		.mem_outb(mux_rram_1level_size2_2_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_8 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_3_ccff_tail),
		.mem_out(mux_rram_1level_size2_3_sram),
		.mem_outb(mux_rram_1level_size2_3_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_10 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_3_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_4_ccff_tail),
		.mem_out(mux_rram_1level_size2_4_sram),
		.mem_outb(mux_rram_1level_size2_4_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_12 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_4_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_5_ccff_tail),
		.mem_out(mux_rram_1level_size2_5_sram),
		.mem_outb(mux_rram_1level_size2_5_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_14 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_5_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_6_ccff_tail),
		.mem_out(mux_rram_1level_size2_6_sram),
		.mem_outb(mux_rram_1level_size2_6_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_18 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size3_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_7_ccff_tail),
		.mem_out(mux_rram_1level_size2_7_sram),
		.mem_outb(mux_rram_1level_size2_7_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_20 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_7_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_8_ccff_tail),
		.mem_out(mux_rram_1level_size2_8_sram),
		.mem_outb(mux_rram_1level_size2_8_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_22 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_8_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_9_ccff_tail),
		.mem_out(mux_rram_1level_size2_9_sram),
		.mem_outb(mux_rram_1level_size2_9_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_24 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_9_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_10_ccff_tail),
		.mem_out(mux_rram_1level_size2_10_sram),
		.mem_outb(mux_rram_1level_size2_10_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_26 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_10_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_11_ccff_tail),
		.mem_out(mux_rram_1level_size2_11_sram),
		.mem_outb(mux_rram_1level_size2_11_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_28 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_11_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_12_ccff_tail),
		.mem_out(mux_rram_1level_size2_12_sram),
		.mem_outb(mux_rram_1level_size2_12_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_30 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_12_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_13_ccff_tail),
		.mem_out(mux_rram_1level_size2_13_sram),
		.mem_outb(mux_rram_1level_size2_13_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_2 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size3_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_14_ccff_tail),
		.mem_out(mux_rram_1level_size2_14_sram),
		.mem_outb(mux_rram_1level_size2_14_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_4 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_14_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_15_ccff_tail),
		.mem_out(mux_rram_1level_size2_15_sram),
		.mem_outb(mux_rram_1level_size2_15_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_6 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_15_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_16_ccff_tail),
		.mem_out(mux_rram_1level_size2_16_sram),
		.mem_outb(mux_rram_1level_size2_16_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_8 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_16_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_17_ccff_tail),
		.mem_out(mux_rram_1level_size2_17_sram),
		.mem_outb(mux_rram_1level_size2_17_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_10 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_17_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_18_ccff_tail),
		.mem_out(mux_rram_1level_size2_18_sram),
		.mem_outb(mux_rram_1level_size2_18_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_12 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_18_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_19_ccff_tail),
		.mem_out(mux_rram_1level_size2_19_sram),
		.mem_outb(mux_rram_1level_size2_19_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_14 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_19_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_20_ccff_tail),
		.mem_out(mux_rram_1level_size2_20_sram),
		.mem_outb(mux_rram_1level_size2_20_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_18 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size3_mem_3_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_21_ccff_tail),
		.mem_out(mux_rram_1level_size2_21_sram),
		.mem_outb(mux_rram_1level_size2_21_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_20 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_21_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_22_ccff_tail),
		.mem_out(mux_rram_1level_size2_22_sram),
		.mem_outb(mux_rram_1level_size2_22_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_22 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_22_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_23_ccff_tail),
		.mem_out(mux_rram_1level_size2_23_sram),
		.mem_outb(mux_rram_1level_size2_23_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_24 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_23_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_24_ccff_tail),
		.mem_out(mux_rram_1level_size2_24_sram),
		.mem_outb(mux_rram_1level_size2_24_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_26 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_24_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_25_ccff_tail),
		.mem_out(mux_rram_1level_size2_25_sram),
		.mem_outb(mux_rram_1level_size2_25_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_28 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_25_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_26_ccff_tail),
		.mem_out(mux_rram_1level_size2_26_sram),
		.mem_outb(mux_rram_1level_size2_26_sram_inv));

	mux_rram_1level_size2_mem mem_right_track_30 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_26_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mux_rram_1level_size2_27_sram),
		.mem_outb(mux_rram_1level_size2_27_sram_inv));

endmodule
// ----- END Verilog module for sb_0__0_ -----

//----- Default net type -----
`default_nettype wire



