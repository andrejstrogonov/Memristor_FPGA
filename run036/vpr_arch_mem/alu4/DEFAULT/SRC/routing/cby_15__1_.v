//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Verilog modules for Unique Connection Blocks[15][1]
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Wed Dec  2 12:19:58 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

// ----- Verilog module for cby_15__1_ -----
module cby_15__1_(p_reset,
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
input [0:15] chany_bottom_in;
//----- INPUT PORTS -----
input [0:15] chany_top_in;
//----- INPUT PORTS -----
input [0:0] ccff_head;
//----- OUTPUT PORTS -----
output [0:15] chany_bottom_out;
//----- OUTPUT PORTS -----
output [0:15] chany_top_out;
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


wire [0:3] mux_rram_1level_size4_0_sram;
wire [0:3] mux_rram_1level_size4_0_sram_inv;
wire [0:3] mux_rram_1level_size4_1_sram;
wire [0:3] mux_rram_1level_size4_1_sram_inv;
wire [0:0] mux_rram_1level_size4_mem_0_ccff_tail;
wire [0:7] mux_rram_1level_size8_0_sram;
wire [0:7] mux_rram_1level_size8_0_sram_inv;
wire [0:7] mux_rram_1level_size8_1_sram;
wire [0:7] mux_rram_1level_size8_1_sram_inv;
wire [0:7] mux_rram_1level_size8_2_sram;
wire [0:7] mux_rram_1level_size8_2_sram_inv;
wire [0:7] mux_rram_1level_size8_3_sram;
wire [0:7] mux_rram_1level_size8_3_sram_inv;
wire [0:7] mux_rram_1level_size8_4_sram;
wire [0:7] mux_rram_1level_size8_4_sram_inv;
wire [0:7] mux_rram_1level_size8_5_sram;
wire [0:7] mux_rram_1level_size8_5_sram_inv;
wire [0:7] mux_rram_1level_size8_6_sram;
wire [0:7] mux_rram_1level_size8_6_sram_inv;
wire [0:7] mux_rram_1level_size8_7_sram;
wire [0:7] mux_rram_1level_size8_7_sram_inv;
wire [0:7] mux_rram_1level_size8_8_sram;
wire [0:7] mux_rram_1level_size8_8_sram_inv;
wire [0:0] mux_rram_1level_size8_mem_0_ccff_tail;
wire [0:0] mux_rram_1level_size8_mem_1_ccff_tail;
wire [0:0] mux_rram_1level_size8_mem_2_ccff_tail;
wire [0:0] mux_rram_1level_size8_mem_3_ccff_tail;
wire [0:0] mux_rram_1level_size8_mem_4_ccff_tail;
wire [0:0] mux_rram_1level_size8_mem_5_ccff_tail;
wire [0:0] mux_rram_1level_size8_mem_6_ccff_tail;
wire [0:0] mux_rram_1level_size8_mem_7_ccff_tail;
wire [0:0] mux_rram_1level_size8_mem_8_ccff_tail;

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
	assign chany_top_out[9] = chany_bottom_in[9];
// ----- Local connection due to Wire 10 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[10] = chany_bottom_in[10];
// ----- Local connection due to Wire 11 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[11] = chany_bottom_in[11];
// ----- Local connection due to Wire 12 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[12] = chany_bottom_in[12];
// ----- Local connection due to Wire 13 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[13] = chany_bottom_in[13];
// ----- Local connection due to Wire 14 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[14] = chany_bottom_in[14];
// ----- Local connection due to Wire 15 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_top_out[15] = chany_bottom_in[15];
// ----- Local connection due to Wire 16 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[0] = chany_top_in[0];
// ----- Local connection due to Wire 17 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[1] = chany_top_in[1];
// ----- Local connection due to Wire 18 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[2] = chany_top_in[2];
// ----- Local connection due to Wire 19 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[3] = chany_top_in[3];
// ----- Local connection due to Wire 20 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[4] = chany_top_in[4];
// ----- Local connection due to Wire 21 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[5] = chany_top_in[5];
// ----- Local connection due to Wire 22 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[6] = chany_top_in[6];
// ----- Local connection due to Wire 23 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[7] = chany_top_in[7];
// ----- Local connection due to Wire 24 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[8] = chany_top_in[8];
// ----- Local connection due to Wire 25 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[9] = chany_top_in[9];
// ----- Local connection due to Wire 26 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[10] = chany_top_in[10];
// ----- Local connection due to Wire 27 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[11] = chany_top_in[11];
// ----- Local connection due to Wire 28 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[12] = chany_top_in[12];
// ----- Local connection due to Wire 29 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[13] = chany_top_in[13];
// ----- Local connection due to Wire 30 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[14] = chany_top_in[14];
// ----- Local connection due to Wire 31 -----
// ----- Net source id 0 -----
// ----- Net sink id 0 -----
	assign chany_bottom_out[15] = chany_top_in[15];
// ----- END Local short connections -----
// ----- BEGIN Local output short connections -----
// ----- END Local output short connections -----

	mux_rram_1level_size8 mux_left_ipin_0 (
		.in({chany_bottom_in[0], chany_top_in[0], chany_bottom_in[5], chany_top_in[5], chany_bottom_in[10], chany_top_in[10], chany_bottom_in[15], chany_top_in[15]}),
		.sram(mux_rram_1level_size8_0_sram[0:7]),
		.sram_inv(mux_rram_1level_size8_0_sram_inv[0:7]),
		.out(right_grid_left_width_0_height_0_subtile_0__pin_outpad_0_));

	mux_rram_1level_size8 mux_left_ipin_1 (
		.in({chany_bottom_in[0], chany_top_in[0], chany_bottom_in[1], chany_top_in[1], chany_bottom_in[6], chany_top_in[6], chany_bottom_in[11], chany_top_in[11]}),
		.sram(mux_rram_1level_size8_1_sram[0:7]),
		.sram_inv(mux_rram_1level_size8_1_sram_inv[0:7]),
		.out(right_grid_left_width_0_height_0_subtile_1__pin_outpad_0_));

	mux_rram_1level_size8 mux_left_ipin_2 (
		.in({chany_bottom_in[1], chany_top_in[1], chany_bottom_in[2], chany_top_in[2], chany_bottom_in[7], chany_top_in[7], chany_bottom_in[12], chany_top_in[12]}),
		.sram(mux_rram_1level_size8_2_sram[0:7]),
		.sram_inv(mux_rram_1level_size8_2_sram_inv[0:7]),
		.out(right_grid_left_width_0_height_0_subtile_2__pin_outpad_0_));

	mux_rram_1level_size8 mux_left_ipin_3 (
		.in({chany_bottom_in[2], chany_top_in[2], chany_bottom_in[3], chany_top_in[3], chany_bottom_in[8], chany_top_in[8], chany_bottom_in[13], chany_top_in[13]}),
		.sram(mux_rram_1level_size8_3_sram[0:7]),
		.sram_inv(mux_rram_1level_size8_3_sram_inv[0:7]),
		.out(right_grid_left_width_0_height_0_subtile_3__pin_outpad_0_));

	mux_rram_1level_size8 mux_left_ipin_4 (
		.in({chany_bottom_in[3], chany_top_in[3], chany_bottom_in[4], chany_top_in[4], chany_bottom_in[9], chany_top_in[9], chany_bottom_in[14], chany_top_in[14]}),
		.sram(mux_rram_1level_size8_4_sram[0:7]),
		.sram_inv(mux_rram_1level_size8_4_sram_inv[0:7]),
		.out(right_grid_left_width_0_height_0_subtile_4__pin_outpad_0_));

	mux_rram_1level_size8 mux_left_ipin_5 (
		.in({chany_bottom_in[4], chany_top_in[4], chany_bottom_in[5], chany_top_in[5], chany_bottom_in[10], chany_top_in[10], chany_bottom_in[15], chany_top_in[15]}),
		.sram(mux_rram_1level_size8_5_sram[0:7]),
		.sram_inv(mux_rram_1level_size8_5_sram_inv[0:7]),
		.out(right_grid_left_width_0_height_0_subtile_5__pin_outpad_0_));

	mux_rram_1level_size8 mux_left_ipin_6 (
		.in({chany_bottom_in[0], chany_top_in[0], chany_bottom_in[5], chany_top_in[5], chany_bottom_in[6], chany_top_in[6], chany_bottom_in[11], chany_top_in[11]}),
		.sram(mux_rram_1level_size8_6_sram[0:7]),
		.sram_inv(mux_rram_1level_size8_6_sram_inv[0:7]),
		.out(right_grid_left_width_0_height_0_subtile_6__pin_outpad_0_));

	mux_rram_1level_size8 mux_left_ipin_7 (
		.in({chany_bottom_in[1], chany_top_in[1], chany_bottom_in[6], chany_top_in[6], chany_bottom_in[7], chany_top_in[7], chany_bottom_in[12], chany_top_in[12]}),
		.sram(mux_rram_1level_size8_7_sram[0:7]),
		.sram_inv(mux_rram_1level_size8_7_sram_inv[0:7]),
		.out(right_grid_left_width_0_height_0_subtile_7__pin_outpad_0_));

	mux_rram_1level_size8 mux_right_ipin_0 (
		.in({chany_bottom_in[2], chany_top_in[2], chany_bottom_in[7], chany_top_in[7], chany_bottom_in[8], chany_top_in[8], chany_bottom_in[13], chany_top_in[13]}),
		.sram(mux_rram_1level_size8_8_sram[0:7]),
		.sram_inv(mux_rram_1level_size8_8_sram_inv[0:7]),
		.out(left_grid_right_width_0_height_0_subtile_0__pin_I_1_));

	mux_rram_1level_size8_mem mem_left_ipin_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(ccff_head),
		.ccff_tail(mux_rram_1level_size8_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size8_0_sram[0:7]),
		.mem_outb(mux_rram_1level_size8_0_sram_inv[0:7]));

	mux_rram_1level_size8_mem mem_left_ipin_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size8_mem_0_ccff_tail),
		.ccff_tail(mux_rram_1level_size8_mem_1_ccff_tail),
		.mem_out(mux_rram_1level_size8_1_sram[0:7]),
		.mem_outb(mux_rram_1level_size8_1_sram_inv[0:7]));

	mux_rram_1level_size8_mem mem_left_ipin_2 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size8_mem_1_ccff_tail),
		.ccff_tail(mux_rram_1level_size8_mem_2_ccff_tail),
		.mem_out(mux_rram_1level_size8_2_sram[0:7]),
		.mem_outb(mux_rram_1level_size8_2_sram_inv[0:7]));

	mux_rram_1level_size8_mem mem_left_ipin_3 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size8_mem_2_ccff_tail),
		.ccff_tail(mux_rram_1level_size8_mem_3_ccff_tail),
		.mem_out(mux_rram_1level_size8_3_sram[0:7]),
		.mem_outb(mux_rram_1level_size8_3_sram_inv[0:7]));

	mux_rram_1level_size8_mem mem_left_ipin_4 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size8_mem_3_ccff_tail),
		.ccff_tail(mux_rram_1level_size8_mem_4_ccff_tail),
		.mem_out(mux_rram_1level_size8_4_sram[0:7]),
		.mem_outb(mux_rram_1level_size8_4_sram_inv[0:7]));

	mux_rram_1level_size8_mem mem_left_ipin_5 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size8_mem_4_ccff_tail),
		.ccff_tail(mux_rram_1level_size8_mem_5_ccff_tail),
		.mem_out(mux_rram_1level_size8_5_sram[0:7]),
		.mem_outb(mux_rram_1level_size8_5_sram_inv[0:7]));

	mux_rram_1level_size8_mem mem_left_ipin_6 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size8_mem_5_ccff_tail),
		.ccff_tail(mux_rram_1level_size8_mem_6_ccff_tail),
		.mem_out(mux_rram_1level_size8_6_sram[0:7]),
		.mem_outb(mux_rram_1level_size8_6_sram_inv[0:7]));

	mux_rram_1level_size8_mem mem_left_ipin_7 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size8_mem_6_ccff_tail),
		.ccff_tail(mux_rram_1level_size8_mem_7_ccff_tail),
		.mem_out(mux_rram_1level_size8_7_sram[0:7]),
		.mem_outb(mux_rram_1level_size8_7_sram_inv[0:7]));

	mux_rram_1level_size8_mem mem_right_ipin_0 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size8_mem_7_ccff_tail),
		.ccff_tail(mux_rram_1level_size8_mem_8_ccff_tail),
		.mem_out(mux_rram_1level_size8_8_sram[0:7]),
		.mem_outb(mux_rram_1level_size8_8_sram_inv[0:7]));

	mux_rram_1level_size4 mux_right_ipin_1 (
		.in({chany_bottom_in[1], chany_top_in[1], chany_bottom_in[9], chany_top_in[9]}),
		.sram(mux_rram_1level_size4_0_sram[0:3]),
		.sram_inv(mux_rram_1level_size4_0_sram_inv[0:3]),
		.out(left_grid_right_width_0_height_0_subtile_0__pin_I_5_));

	mux_rram_1level_size4 mux_right_ipin_2 (
		.in({chany_bottom_in[2], chany_top_in[2], chany_bottom_in[10], chany_top_in[10]}),
		.sram(mux_rram_1level_size4_1_sram[0:3]),
		.sram_inv(mux_rram_1level_size4_1_sram_inv[0:3]),
		.out(left_grid_right_width_0_height_0_subtile_0__pin_I_9_));

	mux_rram_1level_size4_mem mem_right_ipin_1 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size8_mem_8_ccff_tail),
		.ccff_tail(mux_rram_1level_size4_mem_0_ccff_tail),
		.mem_out(mux_rram_1level_size4_0_sram[0:3]),
		.mem_outb(mux_rram_1level_size4_0_sram_inv[0:3]));

	mux_rram_1level_size4_mem mem_right_ipin_2 (
		.p_reset(p_reset),
		.p_set(p_set),
		.prog_clk(prog_clk),
		.ccff_head(mux_rram_1level_size4_mem_0_ccff_tail),
		.ccff_tail(ccff_tail),
		.mem_out(mux_rram_1level_size4_1_sram[0:3]),
		.mem_outb(mux_rram_1level_size4_1_sram_inv[0:3]));

endmodule
// ----- END Verilog module for cby_15__1_ -----

//----- Default net type -----
`default_nettype wire




