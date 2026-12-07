//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Verilog modules for Unique Connection Blocks[1][2]
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 00:46:39 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for cbx_1__2_ -----
module cbx_1__2_(p_reset,
                 p_set,
                 prog_clk,
                 chanx_left_in,
                 chanx_right_in,
                 ccff_head,
                 chanx_left_out,
                 chanx_right_out,
                 top_grid_bottom_width_0_height_0_subtile_0__pin_outpad_0_,
                 top_grid_bottom_width_0_height_0_subtile_1__pin_outpad_0_,
                 top_grid_bottom_width_0_height_0_subtile_2__pin_outpad_0_,
                 top_grid_bottom_width_0_height_0_subtile_3__pin_outpad_0_,
                 top_grid_bottom_width_0_height_0_subtile_4__pin_outpad_0_,
                 top_grid_bottom_width_0_height_0_subtile_5__pin_outpad_0_,
                 top_grid_bottom_width_0_height_0_subtile_6__pin_outpad_0_,
                 top_grid_bottom_width_0_height_0_subtile_7__pin_outpad_0_,
                 bottom_grid_top_width_0_height_0_subtile_0__pin_I_0_,
                 bottom_grid_top_width_0_height_0_subtile_0__pin_I_4_,
                 bottom_grid_top_width_0_height_0_subtile_0__pin_I_8_,
                 ccff_tail);
//----- GLOBAL PORTS -----
input [0:0] p_reset;
//----- GLOBAL PORTS -----
input [0:0] p_set;
//----- GLOBAL PORTS -----
input [0:0] prog_clk;
//----- INPUT PORTS -----
input [0:8] chanx_left_in;
//----- INPUT PORTS -----
input [0:8] chanx_right_in;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:8] chanx_left_out;
//----- OUTPUT PORTS -----
output [0:8] chanx_right_out;
//----- OUTPUT PORTS -----
output [0:0] top_grid_bottom_width_0_height_0_subtile_0__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] top_grid_bottom_width_0_height_0_subtile_1__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] top_grid_bottom_width_0_height_0_subtile_2__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] top_grid_bottom_width_0_height_0_subtile_3__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] top_grid_bottom_width_0_height_0_subtile_4__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] top_grid_bottom_width_0_height_0_subtile_5__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] top_grid_bottom_width_0_height_0_subtile_6__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] top_grid_bottom_width_0_height_0_subtile_7__pin_outpad_0_;
//----- OUTPUT PORTS -----
output [0:0] bottom_grid_top_width_0_height_0_subtile_0__pin_I_0_;
//----- OUTPUT PORTS -----
output [0:0] bottom_grid_top_width_0_height_0_subtile_0__pin_I_4_;
//----- OUTPUT PORTS -----
output [0:0] bottom_grid_top_width_0_height_0_subtile_0__pin_I_8_;
//----- OUTPUT PORTS -----
output [0:0] ccff_tail;

//----- BEGIN wire-connection ports -----
//----- END wire-connection ports -----


//----- BEGIN Registered ports -----
//----- END Registered ports -----


wire [0:5] mem_bottom_ipin_0_undriven_mem_out;
wire [0:5] mem_bottom_ipin_0_undriven_mem_outb;
wire [0:5] mem_bottom_ipin_1_undriven_mem_out;
wire [0:5] mem_bottom_ipin_1_undriven_mem_outb;
wire [0:5] mem_bottom_ipin_2_undriven_mem_out;
wire [0:5] mem_bottom_ipin_2_undriven_mem_outb;
wire [0:5] mem_bottom_ipin_3_undriven_mem_out;
wire [0:5] mem_bottom_ipin_3_undriven_mem_outb;
wire [0:5] mem_bottom_ipin_4_undriven_mem_out;
wire [0:5] mem_bottom_ipin_4_undriven_mem_outb;
wire [0:5] mem_bottom_ipin_5_undriven_mem_out;
wire [0:5] mem_bottom_ipin_5_undriven_mem_outb;
wire [0:5] mem_bottom_ipin_6_undriven_mem_out;
wire [0:5] mem_bottom_ipin_6_undriven_mem_outb;
wire [0:5] mem_bottom_ipin_7_undriven_mem_out;
wire [0:5] mem_bottom_ipin_7_undriven_mem_outb;
wire [0:5] mem_top_ipin_0_undriven_mem_out;
wire [0:5] mem_top_ipin_0_undriven_mem_outb;
wire [0:1] mem_top_ipin_1_undriven_mem_out;
wire [0:1] mem_top_ipin_1_undriven_mem_outb;
wire [0:1] mem_top_ipin_2_undriven_mem_out;
wire [0:1] mem_top_ipin_2_undriven_mem_outb;
wire [0:6] mux_bottom_ipin_0_undriven_blb;
wire [0:6] mux_bottom_ipin_0_undriven_wl;
wire [0:6] mux_bottom_ipin_1_undriven_blb;
wire [0:6] mux_bottom_ipin_1_undriven_wl;
wire [0:6] mux_bottom_ipin_2_undriven_blb;
wire [0:6] mux_bottom_ipin_2_undriven_wl;
wire [0:6] mux_bottom_ipin_3_undriven_blb;
wire [0:6] mux_bottom_ipin_3_undriven_wl;
wire [0:6] mux_bottom_ipin_4_undriven_blb;
wire [0:6] mux_bottom_ipin_4_undriven_wl;
wire [0:6] mux_bottom_ipin_5_undriven_blb;
wire [0:6] mux_bottom_ipin_5_undriven_wl;
wire [0:6] mux_bottom_ipin_6_undriven_blb;
wire [0:6] mux_bottom_ipin_6_undriven_wl;
wire [0:6] mux_bottom_ipin_7_undriven_blb;
wire [0:6] mux_bottom_ipin_7_undriven_wl;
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
wire [0:6] mux_top_ipin_0_undriven_blb;
wire [0:6] mux_top_ipin_0_undriven_wl;
wire [0:2] mux_top_ipin_1_undriven_blb;
wire [0:2] mux_top_ipin_1_undriven_wl;
wire [0:2] mux_top_ipin_2_undriven_blb;
wire [0:2] mux_top_ipin_2_undriven_wl;

// ----- BEGIN Local short connections -----
// ----- Local connection due to Wire 0 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_right_out[0] = chanx_left_in[0];
// ----- Local connection due to Wire 1 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_right_out[1] = chanx_left_in[1];
// ----- Local connection due to Wire 2 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_right_out[2] = chanx_left_in[2];
// ----- Local connection due to Wire 3 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_right_out[3] = chanx_left_in[3];
// ----- Local connection due to Wire 4 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_right_out[4] = chanx_left_in[4];
// ----- Local connection due to Wire 5 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_right_out[5] = chanx_left_in[5];
// ----- Local connection due to Wire 6 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_right_out[6] = chanx_left_in[6];
// ----- Local connection due to Wire 7 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_right_out[7] = chanx_left_in[7];
// ----- Local connection due to Wire 8 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_right_out[8] = chanx_left_in[8];
// ----- Local connection due to Wire 9 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_left_out[0] = chanx_right_in[0];
// ----- Local connection due to Wire 10 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_left_out[1] = chanx_right_in[1];
// ----- Local connection due to Wire 11 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_left_out[2] = chanx_right_in[2];
// ----- Local connection due to Wire 12 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_left_out[3] = chanx_right_in[3];
// ----- Local connection due to Wire 13 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_left_out[4] = chanx_right_in[4];
// ----- Local connection due to Wire 14 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_left_out[5] = chanx_right_in[5];
// ----- Local connection due to Wire 15 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_left_out[6] = chanx_right_in[6];
// ----- Local connection due to Wire 16 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_left_out[7] = chanx_right_in[7];
// ----- Local connection due to Wire 17 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chanx_left_out[8] = chanx_right_in[8];
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	mux_rram_1level_size6 mux_bottom_ipin_0 (
		.in({chanx_left_in[0], chanx_right_in[0], chanx_left_in[4], chanx_right_in[4], chanx_left_in[8], chanx_right_in[8]}),
		.blb(mux_bottom_ipin_0_undriven_blb[0:6]),
		.wl(mux_bottom_ipin_0_undriven_wl[0:6]),
		.out(top_grid_bottom_width_0_height_0_subtile_0__pin_outpad_0_));

	mux_rram_1level_size6 mux_bottom_ipin_1 (
		.in({chanx_left_in[0], chanx_right_in[0], chanx_left_in[1], chanx_right_in[1], chanx_left_in[5], chanx_right_in[5]}),
		.blb(mux_bottom_ipin_1_undriven_blb[0:6]),
		.wl(mux_bottom_ipin_1_undriven_wl[0:6]),
		.out(top_grid_bottom_width_0_height_0_subtile_1__pin_outpad_0_));

	mux_rram_1level_size6 mux_bottom_ipin_2 (
		.in({chanx_left_in[1], chanx_right_in[1], chanx_left_in[2], chanx_right_in[2], chanx_left_in[6], chanx_right_in[6]}),
		.blb(mux_bottom_ipin_2_undriven_blb[0:6]),
		.wl(mux_bottom_ipin_2_undriven_wl[0:6]),
		.out(top_grid_bottom_width_0_height_0_subtile_2__pin_outpad_0_));

	mux_rram_1level_size6 mux_bottom_ipin_3 (
		.in({chanx_left_in[2], chanx_right_in[2], chanx_left_in[3], chanx_right_in[3], chanx_left_in[7], chanx_right_in[7]}),
		.blb(mux_bottom_ipin_3_undriven_blb[0:6]),
		.wl(mux_bottom_ipin_3_undriven_wl[0:6]),
		.out(top_grid_bottom_width_0_height_0_subtile_3__pin_outpad_0_));

	mux_rram_1level_size6 mux_bottom_ipin_4 (
		.in({chanx_left_in[3], chanx_right_in[3], chanx_left_in[4], chanx_right_in[4], chanx_left_in[8], chanx_right_in[8]}),
		.blb(mux_bottom_ipin_4_undriven_blb[0:6]),
		.wl(mux_bottom_ipin_4_undriven_wl[0:6]),
		.out(top_grid_bottom_width_0_height_0_subtile_4__pin_outpad_0_));

	mux_rram_1level_size6 mux_bottom_ipin_5 (
		.in({chanx_left_in[0], chanx_right_in[0], chanx_left_in[4], chanx_right_in[4], chanx_left_in[5], chanx_right_in[5]}),
		.blb(mux_bottom_ipin_5_undriven_blb[0:6]),
		.wl(mux_bottom_ipin_5_undriven_wl[0:6]),
		.out(top_grid_bottom_width_0_height_0_subtile_5__pin_outpad_0_));

	mux_rram_1level_size6 mux_bottom_ipin_6 (
		.in({chanx_left_in[1], chanx_right_in[1], chanx_left_in[5], chanx_right_in[5], chanx_left_in[6], chanx_right_in[6]}),
		.blb(mux_bottom_ipin_6_undriven_blb[0:6]),
		.wl(mux_bottom_ipin_6_undriven_wl[0:6]),
		.out(top_grid_bottom_width_0_height_0_subtile_6__pin_outpad_0_));

	mux_rram_1level_size6 mux_bottom_ipin_7 (
		.in({chanx_left_in[2], chanx_right_in[2], chanx_left_in[6], chanx_right_in[6], chanx_left_in[7], chanx_right_in[7]}),
		.blb(mux_bottom_ipin_7_undriven_blb[0:6]),
		.wl(mux_bottom_ipin_7_undriven_wl[0:6]),
		.out(top_grid_bottom_width_0_height_0_subtile_7__pin_outpad_0_));

	mux_rram_1level_size6 mux_top_ipin_0 (
		.in({chanx_left_in[3], chanx_right_in[3], chanx_left_in[7], chanx_right_in[7], chanx_left_in[8], chanx_right_in[8]}),
		.blb(mux_top_ipin_0_undriven_blb[0:6]),
		.wl(mux_top_ipin_0_undriven_wl[0:6]),
		.out(bottom_grid_top_width_0_height_0_subtile_0__pin_I_0_));

	mux_rram_1level_size6_mem mem_bottom_ipin_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(mux_rram_1level_size6_mem_0_ccff_tail),
		.mem_out(mem_bottom_ipin_0_undriven_mem_out[0:5]),
		.mem_outb(mem_bottom_ipin_0_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_bottom_ipin_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_1_ccff_tail),
		.mem_out(mem_bottom_ipin_1_undriven_mem_out[0:5]),
		.mem_outb(mem_bottom_ipin_1_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_bottom_ipin_2 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_2_ccff_tail),
		.mem_out(mem_bottom_ipin_2_undriven_mem_out[0:5]),
		.mem_outb(mem_bottom_ipin_2_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_bottom_ipin_3 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_3_ccff_tail),
		.mem_out(mem_bottom_ipin_3_undriven_mem_out[0:5]),
		.mem_outb(mem_bottom_ipin_3_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_bottom_ipin_4 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_3_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_4_ccff_tail),
		.mem_out(mem_bottom_ipin_4_undriven_mem_out[0:5]),
		.mem_outb(mem_bottom_ipin_4_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_bottom_ipin_5 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_4_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_5_ccff_tail),
		.mem_out(mem_bottom_ipin_5_undriven_mem_out[0:5]),
		.mem_outb(mem_bottom_ipin_5_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_bottom_ipin_6 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_5_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_6_ccff_tail),
		.mem_out(mem_bottom_ipin_6_undriven_mem_out[0:5]),
		.mem_outb(mem_bottom_ipin_6_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_bottom_ipin_7 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_6_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_7_ccff_tail),
		.mem_out(mem_bottom_ipin_7_undriven_mem_out[0:5]),
		.mem_outb(mem_bottom_ipin_7_undriven_mem_outb[0:5]));

	mux_rram_1level_size6_mem mem_top_ipin_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_7_ccff_tail),
		.ccff_tail(mux_rram_1level_size6_mem_8_ccff_tail),
		.mem_out(mem_top_ipin_0_undriven_mem_out[0:5]),
		.mem_outb(mem_top_ipin_0_undriven_mem_outb[0:5]));

	mux_rram_1level_size2 mux_top_ipin_1 (
		.in({chanx_left_in[0], chanx_right_in[0]}),
		.blb(mux_top_ipin_1_undriven_blb[0:2]),
		.wl(mux_top_ipin_1_undriven_wl[0:2]),
		.out(bottom_grid_top_width_0_height_0_subtile_0__pin_I_4_));

	mux_rram_1level_size2 mux_top_ipin_2 (
		.in({chanx_left_in[1], chanx_right_in[1]}),
		.blb(mux_top_ipin_2_undriven_blb[0:2]),
		.wl(mux_top_ipin_2_undriven_wl[0:2]),
		.out(bottom_grid_top_width_0_height_0_subtile_0__pin_I_8_));

	mux_rram_1level_size2_mem mem_top_ipin_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size6_mem_8_ccff_tail),
		.ccff_tail(mux_rram_1level_size2_mem_0_ccff_tail),
		.mem_out(mem_top_ipin_1_undriven_mem_out[0:1]),
		.mem_outb(mem_top_ipin_1_undriven_mem_outb[0:1]));

	mux_rram_1level_size2_mem mem_top_ipin_2 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size2_mem_0_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mem_top_ipin_2_undriven_mem_out[0:1]),
		.mem_outb(mem_top_ipin_2_undriven_mem_outb[0:1]));

endmodule
// ----- END Verilog module for cbx_1__2_ -----

//----- Default net type -----
`default_nettype wire




