//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Verilog modules for Unique Switch Blocks[1][0]
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Wed Dec  2 12:13:07 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for sb_1__0_ -----
module sb_1__0_(p_reset,
                p_set,
                prog_clk,
                chany_top_in,
                top_left_grid_right_width_0_height_0_subtile_0__pin_O_3_,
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
                chanx_left_in,
                left_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_,
                left_bottom_grid_top_width_0_height_0_subtile_0__pin_inpad_0_,
                left_bottom_grid_top_width_0_height_0_subtile_1__pin_inpad_0_,
                left_bottom_grid_top_width_0_height_0_subtile_2__pin_inpad_0_,
                left_bottom_grid_top_width_0_height_0_subtile_3__pin_inpad_0_,
                left_bottom_grid_top_width_0_height_0_subtile_4__pin_inpad_0_,
                left_bottom_grid_top_width_0_height_0_subtile_5__pin_inpad_0_,
                left_bottom_grid_top_width_0_height_0_subtile_6__pin_inpad_0_,
                left_bottom_grid_top_width_0_height_0_subtile_7__pin_inpad_0_,
                ccff_head,
                chany_top_out,
                chanx_right_out,
                chanx_left_out,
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
input [0:0] top_left_grid_right_width_0_height_0_subtile_0__pin_O_3_;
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
input [0:15] chanx_left_in;
//----- INPUT PORTS -----
input [0:0] left_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_;
//----- INPUT PORTS -----
input [0:0] left_bottom_grid_top_width_0_height_0_subtile_0__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_bottom_grid_top_width_0_height_0_subtile_1__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_bottom_grid_top_width_0_height_0_subtile_2__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_bottom_grid_top_width_0_height_0_subtile_3__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_bottom_grid_top_width_0_height_0_subtile_4__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_bottom_grid_top_width_0_height_0_subtile_5__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_bottom_grid_top_width_0_height_0_subtile_6__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] left_bottom_grid_top_width_0_height_0_subtile_7__pin_inpad_0_;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:15] chany_top_out;
//----- OUTPUT PORTS -----
output [0:15] chanx_right_out;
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
wire [0:0] mux_rram_1level_size2_mem_0_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_1_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_2_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_3_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_4_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_5_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_6_ccff_tail;
wire [0:0] mux_rram_1level_size2_mem_7_ccff_tail;
wire [0:2] mux_rram_1level_size3_0_sram;
wire [0:2] mux_rram_1level_size3_0_sram_inv;
wire [0:2] mux_rram_1level_size3_1_sram;
wire [0:2] mux_rram_1level_size3_1_sram_inv;
wire [0:0] mux_rram_1level_size3_mem_0_ccff_tail;
wire [0:0] mux_rram_1level_size3_mem_1_ccff_tail;
wire [0:3] mux_rram_1level_size4_0_sram;
wire [0:3] mux_rram_1level_size4_0_sram_inv;
wire [0:0] mux_rram_1level_size4_mem_0_ccff_tail;
wire [0:4] mux_rram_1level_size5_0_sram;
wire [0:4] mux_rram_1level_size5_0_sram_inv;
wire [0:0] mux_rram_1level_size5_mem_0_ccff_tail;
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
// ----- Local connection due to Wire 18 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[1] = chanx_right_in[0];
// ----- Local connection due to Wire 19 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_left_out[2] = chanx_right_in[1];
// ----- Local connection due to Wire 20 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_left_out[3] = chanx_right_in[2];
// ----- Local connection due to Wire 22 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_left_out[5] = chanx_right_in[4];
// ----- Local connection due to Wire 23 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[3] = chanx_right_in[5];
// ----- Net sink id 2 -----
	assign chanx_left_out[6] = chanx_right_in[5];
// ----- Local connection due to Wire 24 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[4] = chanx_right_in[6];
// ----- Net sink id 2 -----
	assign chanx_left_out[7] = chanx_right_in[6];
// ----- Local connection due to Wire 26 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[9] = chanx_right_in[8];
// ----- Local connection due to Wire 27 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_left_out[10] = chanx_right_in[9];
// ----- Local connection due to Wire 28 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[11] = chanx_right_in[10];
// ----- Local connection due to Wire 30 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[13] = chanx_right_in[12];
// ----- Local connection due to Wire 31 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[14] = chanx_right_in[13];
// ----- Local connection due to Wire 32 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_left_out[15] = chanx_right_in[14];
// ----- Local connection due to Wire 43 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_right_out[1] = chanx_left_in[0];
// ----- Local connection due to Wire 44 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[2] = chanx_left_in[1];
// ----- Local connection due to Wire 45 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[3] = chanx_left_in[2];
// ----- Local connection due to Wire 47 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[5] = chanx_left_in[4];
// ----- Local connection due to Wire 48 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[12] = chanx_left_in[5];
// ----- Net sink id 2 -----
	assign chanx_right_out[6] = chanx_left_in[5];
// ----- Local connection due to Wire 49 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[11] = chanx_left_in[6];
// ----- Net sink id 2 -----
	assign chanx_right_out[7] = chanx_left_in[6];
// ----- Local connection due to Wire 51 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_right_out[9] = chanx_left_in[8];
// ----- Local connection due to Wire 52 -----
// ----- Net source id 0 -----
// ----- Net sink id 1 -----
	assign chanx_right_out[10] = chanx_left_in[9];
// ----- Local connection due to Wire 53 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_right_out[11] = chanx_left_in[10];
// ----- Local connection due to Wire 55 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_right_out[13] = chanx_left_in[12];
// ----- Local connection due to Wire 56 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_right_out[14] = chanx_left_in[13];
// ----- Local connection due to Wire 57 -----
// ----- Net source id 0 -----
// ----- Net sink id 2 -----
	assign chanx_right_out[15] = chanx_left_in[14];
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
	assign chanx_left_out[6] = chany_top_out[3];
	assign chanx_left_out[7] = chany_top_out[4];
	assign chanx_right_out[6] = chany_top_out[12];
	assign chanx_right_out[7] = chany_top_out[11];
// ----- END Local output short connections -----

	mux_rram_1level_size5 mux_top_track_0 (
		.in({top_left_grid_right_width_0_height_0_subtile_0__pin_O_3_, chanx_right_in[1], chanx_right_in[7], chanx_left_in[0], chanx_left_in[3]}),
		.sram(mux_rram_1level_size5_0_sram[0:4]),
		.sram_inv(mux_rram_1level_size5_0_sram_inv[0:4]),
		.out(chany_top_out[0]));

	mux_rram_1level_size5_mem mem_top_track_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(mux_rram_1level_size5_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size5_0_sram[0:4]),
		.mem_outb(mux_rram_1level_size5_0_sram_inv[0:4]));

	mux_rram_1level_size3 mux_top_track_2 (
		.in({top_right_grid_left_width_0_height_0_subtile_0__pin_O_1_, chanx_right_in[2], chanx_right_in[11]}),
		.sram(mux_rram_1level_size3_0_sram[0:2]),
		.sram_inv(mux_rram_1level_size3_0_sram_inv[0:2]),
		.out(chany_top_out[1]));

	mux_rram_1level_size3 mux_top_track_18 (
		.in({top_right_grid_left_width_0_height_0_subtile_0__pin_O_1_, chanx_right_in[13], chanx_left_in[9]}),
		.sram(mux_rram_1level_size3_1_sram[0:2]),
		.sram_inv(mux_rram_1level_size3_1_sram_inv[0:2]),
		.out(chany_top_out[9]));

	mux_rram_1level_size3_mem mem_top_track_2 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size5_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size3_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size3_0_sram[0:2]),
		.mem_outb(mux_rram_1level_size3_0_sram_inv[0:2]));

	mux_rram_1level_size3_mem mem_top_track_18 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_4_ccff_tail),
		.ccff_tail(mux_rram_1level_size3_mem_1_ccff_tail),
		.mem_out(mux_rram_1level_size3_1_sram[0:2]),
		.mem_outb(mux_rram_1level_size3_1_sram_inv[0:2]));

	mux_rram_1level_size2 mux_top_track_4 (
		.in({chanx_right_in[4], chanx_right_in[15]}),
		.sram(mux_rram_1level_size2_0_sram),
		.sram_inv(mux_rram_1level_size2_0_sram_inv),
		.out(chany_top_out[2]));

	mux_rram_1level_size2 mux_top_track_10 (
		.in({chanx_right_in[8], chanx_left_in[14]}),
		.sram(mux_rram_1level_size2_1_sram),
		.sram_inv(mux_rram_1level_size2_1_sram_inv),
		.out(chany_top_out[5]));

	mux_rram_1level_size2 mux_top_track_12 (
		.in({chanx_right_in[9], chanx_left_in[13]}),
		.sram(mux_rram_1level_size2_2_sram),
		.sram_inv(mux_rram_1level_size2_2_sram_inv),
		.out(chany_top_out[6]));

	mux_rram_1level_size2 mux_top_track_14 (
		.in({chanx_right_in[10], chanx_left_in[12]}),
		.sram(mux_rram_1level_size2_3_sram),
		.sram_inv(mux_rram_1level_size2_3_sram_inv),
		.out(chany_top_out[7]));

	mux_rram_1level_size2 mux_top_track_16 (
		.in({chanx_right_in[12], chanx_left_in[10]}),
		.sram(mux_rram_1level_size2_4_sram),
		.sram_inv(mux_rram_1level_size2_4_sram_inv),
		.out(chany_top_out[8]));

	mux_rram_1level_size2 mux_top_track_20 (
		.in({chanx_right_in[14], chanx_left_in[8]}),
		.sram(mux_rram_1level_size2_5_sram),
		.sram_inv(mux_rram_1level_size2_5_sram_inv),
		.out(chany_top_out[10]));

	mux_rram_1level_size2 mux_top_track_26 (
		.in({chanx_left_in[4], chanx_left_in[15]}),
		.sram(mux_rram_1level_size2_6_sram),
		.sram_inv(mux_rram_1level_size2_6_sram_inv),
		.out(chany_top_out[13]));

	mux_rram_1level_size2 mux_top_track_28 (
		.in({chanx_left_in[2], chanx_left_in[11]}),
		.sram(mux_rram_1level_size2_7_sram),
		.sram_inv(mux_rram_1level_size2_7_sram_inv),
		.out(chany_top_out[14]));

	mux_rram_1level_size2_mem mem_top_track_4 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size3_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size2_0_sram),
		.mem_outb(mux_rram_1level_size2_0_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_10 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_1_ccff_tail),
		.mem_out(mux_rram_1level_size2_1_sram),
		.mem_outb(mux_rram_1level_size2_1_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_12 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_2_ccff_tail),
		.mem_out(mux_rram_1level_size2_2_sram),
		.mem_outb(mux_rram_1level_size2_2_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_14 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_3_ccff_tail),
		.mem_out(mux_rram_1level_size2_3_sram),
		.mem_outb(mux_rram_1level_size2_3_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_16 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_3_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_4_ccff_tail),
		.mem_out(mux_rram_1level_size2_4_sram),
		.mem_outb(mux_rram_1level_size2_4_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_20 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size3_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_5_ccff_tail),
		.mem_out(mux_rram_1level_size2_5_sram),
		.mem_outb(mux_rram_1level_size2_5_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_26 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_5_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_6_ccff_tail),
		.mem_out(mux_rram_1level_size2_6_sram),
		.mem_outb(mux_rram_1level_size2_6_sram_inv));

	mux_rram_1level_size2_mem mem_top_track_28 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_6_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_7_ccff_tail),
		.mem_out(mux_rram_1level_size2_7_sram),
		.mem_outb(mux_rram_1level_size2_7_sram_inv));

	mux_rram_1level_size4 mux_top_track_30 (
		.in({chanx_right_in[0], chanx_right_in[3], chanx_left_in[1], chanx_left_in[7]}),
		.sram(mux_rram_1level_size4_0_sram[0:3]),
		.sram_inv(mux_rram_1level_size4_0_sram_inv[0:3]),
		.out(chany_top_out[15]));

	mux_rram_1level_size4_mem mem_top_track_30 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_7_ccff_tail),
		.ccff_tail(mux_rram_1level_size4_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size4_0_sram[0:3]),
		.mem_outb(mux_rram_1level_size4_0_sram_inv[0:3]));

	mux_rram_1level_size10 mux_right_track_0 (
		.in({chany_top_in[3], chany_top_in[7], chany_top_in[11], chany_top_in[15], right_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_, right_bottom_grid_top_width_0_height_0_subtile_3__pin_inpad_0_, right_bottom_grid_top_width_0_height_0_subtile_7__pin_inpad_0_, chanx_left_in[0], chanx_left_in[5], chanx_left_in[10]}),
		.sram(mux_rram_1level_size10_0_sram[0:9]),
		.sram_inv(mux_rram_1level_size10_0_sram_inv[0:9]),
		.out(chanx_right_out[0]));

	mux_rram_1level_size10 mux_left_track_1 (
		.in({chany_top_in[0], chany_top_in[4], chany_top_in[8], chany_top_in[12], chanx_right_in[0], chanx_right_in[5], chanx_right_in[10], left_top_grid_bottom_width_0_height_0_subtile_0__pin_O_0_, left_bottom_grid_top_width_0_height_0_subtile_3__pin_inpad_0_, left_bottom_grid_top_width_0_height_0_subtile_7__pin_inpad_0_}),
		.sram(mux_rram_1level_size10_1_sram[0:9]),
		.sram_inv(mux_rram_1level_size10_1_sram_inv[0:9]),
		.out(chanx_left_out[0]));

	mux_rram_1level_size10_mem mem_right_track_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size4_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size10_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size10_0_sram[0:9]),
		.mem_outb(mux_rram_1level_size10_0_sram_inv[0:9]));

	mux_rram_1level_size10_mem mem_left_track_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size9_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size10_mem_1_ccff_tail),
		.mem_out(mux_rram_1level_size10_1_sram[0:9]),
		.mem_outb(mux_rram_1level_size10_1_sram_inv[0:9]));

	mux_rram_1level_size9 mux_right_track_8 (
		.in({chany_top_in[0], chany_top_in[4], chany_top_in[8], chany_top_in[12], right_bottom_grid_top_width_0_height_0_subtile_0__pin_inpad_0_, right_bottom_grid_top_width_0_height_0_subtile_4__pin_inpad_0_, chanx_left_in[1], chanx_left_in[6], chanx_left_in[12]}),
		.sram(mux_rram_1level_size9_0_sram[0:8]),
		.sram_inv(mux_rram_1level_size9_0_sram_inv[0:8]),
		.out(chanx_right_out[4]));

	mux_rram_1level_size9 mux_right_track_16 (
		.in({chany_top_in[1], chany_top_in[5], chany_top_in[9], chany_top_in[13], right_bottom_grid_top_width_0_height_0_subtile_1__pin_inpad_0_, right_bottom_grid_top_width_0_height_0_subtile_5__pin_inpad_0_, chanx_left_in[2], chanx_left_in[8], chanx_left_in[13]}),
		.sram(mux_rram_1level_size9_1_sram[0:8]),
		.sram_inv(mux_rram_1level_size9_1_sram_inv[0:8]),
		.out(chanx_right_out[8]));

	mux_rram_1level_size9 mux_right_track_24 (
		.in({chany_top_in[2], chany_top_in[6], chany_top_in[10], chany_top_in[14], right_bottom_grid_top_width_0_height_0_subtile_2__pin_inpad_0_, right_bottom_grid_top_width_0_height_0_subtile_6__pin_inpad_0_, chanx_left_in[4], chanx_left_in[9], chanx_left_in[14]}),
		.sram(mux_rram_1level_size9_2_sram[0:8]),
		.sram_inv(mux_rram_1level_size9_2_sram_inv[0:8]),
		.out(chanx_right_out[12]));

	mux_rram_1level_size9 mux_left_track_9 (
		.in({chany_top_in[3], chany_top_in[7], chany_top_in[11], chany_top_in[15], chanx_right_in[1], chanx_right_in[6], chanx_right_in[12], left_bottom_grid_top_width_0_height_0_subtile_0__pin_inpad_0_, left_bottom_grid_top_width_0_height_0_subtile_4__pin_inpad_0_}),
		.sram(mux_rram_1level_size9_3_sram[0:8]),
		.sram_inv(mux_rram_1level_size9_3_sram_inv[0:8]),
		.out(chanx_left_out[4]));

	mux_rram_1level_size9 mux_left_track_17 (
		.in({chany_top_in[2], chany_top_in[6], chany_top_in[10], chany_top_in[14], chanx_right_in[2], chanx_right_in[8], chanx_right_in[13], left_bottom_grid_top_width_0_height_0_subtile_1__pin_inpad_0_, left_bottom_grid_top_width_0_height_0_subtile_5__pin_inpad_0_}),
		.sram(mux_rram_1level_size9_4_sram[0:8]),
		.sram_inv(mux_rram_1level_size9_4_sram_inv[0:8]),
		.out(chanx_left_out[8]));

	mux_rram_1level_size9 mux_left_track_25 (
		.in({chany_top_in[1], chany_top_in[5], chany_top_in[9], chany_top_in[13], chanx_right_in[4], chanx_right_in[9], chanx_right_in[14], left_bottom_grid_top_width_0_height_0_subtile_2__pin_inpad_0_, left_bottom_grid_top_width_0_height_0_subtile_6__pin_inpad_0_}),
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

endmodule
// ----- END Verilog module for sb_1__0_ -----

//----- Default net type -----
`default_nettype wire



