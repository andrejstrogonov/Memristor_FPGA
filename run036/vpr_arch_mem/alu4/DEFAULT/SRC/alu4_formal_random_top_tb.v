//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: FPGA Verilog Testbench for Formal Top-level netlist of Design: alu4
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Wed Dec  2 12:19:58 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

module alu4_top_formal_verification_random_tb;
// ----- Default clock port is added here since benchmark does not contain one -------
	reg [0:0] clk;

// ----- Shared inputs -------
	reg [0:0] i_0_;
	reg [0:0] i_1_;
	reg [0:0] i_2_;
	reg [0:0] i_3_;
	reg [0:0] i_4_;
	reg [0:0] i_5_;
	reg [0:0] i_6_;
	reg [0:0] i_7_;
	reg [0:0] i_8_;
	reg [0:0] i_9_;
	reg [0:0] i_10_;
	reg [0:0] i_11_;
	reg [0:0] i_12_;
	reg [0:0] i_13_;

// ----- FPGA fabric outputs -------
	wire [0:0] o_0__gfpga;
	wire [0:0] o_1__gfpga;
	wire [0:0] o_2__gfpga;
	wire [0:0] o_3__gfpga;
	wire [0:0] o_4__gfpga;
	wire [0:0] o_5__gfpga;
	wire [0:0] o_6__gfpga;
	wire [0:0] o_7__gfpga;

// ----- Benchmark outputs -------
	wire [0:0] o_0__bench;
	wire [0:0] o_1__bench;
	wire [0:0] o_2__bench;
	wire [0:0] o_3__bench;
	wire [0:0] o_4__bench;
	wire [0:0] o_5__bench;
	wire [0:0] o_6__bench;
	wire [0:0] o_7__bench;

// ----- Output vectors checking flags -------
	reg [0:0] o_0__flag;
	reg [0:0] o_1__flag;
	reg [0:0] o_2__flag;
	reg [0:0] o_3__flag;
	reg [0:0] o_4__flag;
	reg [0:0] o_5__flag;
	reg [0:0] o_6__flag;
	reg [0:0] o_7__flag;

// ----- Error counter -------
	integer nb_error= 0;

// ----- FPGA fabric instanciation -------
	alu4_top_formal_verification FPGA_DUT(
		i_0_,
		i_1_,
		i_2_,
		i_3_,
		i_4_,
		i_5_,
		i_6_,
		i_7_,
		i_8_,
		i_9_,
		i_10_,
		i_11_,
		i_12_,
		i_13_,
		o_0__gfpga,
		o_1__gfpga,
		o_2__gfpga,
		o_3__gfpga,
		o_4__gfpga,
		o_5__gfpga,
		o_6__gfpga,
		o_7__gfpga
	);
// ----- End FPGA Fabric Instanication -------

// ----- Reference Benchmark Instanication -------
	alu4 REF_DUT(
		i_0_,
		i_1_,
		i_2_,
		i_3_,
		i_4_,
		i_5_,
		i_6_,
		i_7_,
		i_8_,
		i_9_,
		i_10_,
		i_11_,
		i_12_,
		i_13_,
		o_0__bench,
		o_1__bench,
		o_2__bench,
		o_3__bench,
		o_4__bench,
		o_5__bench,
		o_6__bench,
		o_7__bench
	);
// ----- End reference Benchmark Instanication -------

// ----- Clock 'clk' Initialization -------
	initial begin
		clk[0] <= 1'b0;
		while(1) begin
			#1
			clk[0] <= !clk[0];
		end
	end

// ----- Begin reset signal generation -----
// ----- End reset signal generation -----

// ----- Input Initialization -------
	initial begin
		i_0_ <= 1'b0;
		i_1_ <= 1'b0;
		i_2_ <= 1'b0;
		i_3_ <= 1'b0;
		i_4_ <= 1'b0;
		i_5_ <= 1'b0;
		i_6_ <= 1'b0;
		i_7_ <= 1'b0;
		i_8_ <= 1'b0;
		i_9_ <= 1'b0;
		i_10_ <= 1'b0;
		i_11_ <= 1'b0;
		i_12_ <= 1'b0;
		i_13_ <= 1'b0;

		o_0__flag[0] <= 1'b0;
		o_1__flag[0] <= 1'b0;
		o_2__flag[0] <= 1'b0;
		o_3__flag[0] <= 1'b0;
		o_4__flag[0] <= 1'b0;
		o_5__flag[0] <= 1'b0;
		o_6__flag[0] <= 1'b0;
		o_7__flag[0] <= 1'b0;
	end

// ----- Input Stimulus -------
	always@(negedge clk[0]) begin
		i_0_ <= $random;
		i_1_ <= $random;
		i_2_ <= $random;
		i_3_ <= $random;
		i_4_ <= $random;
		i_5_ <= $random;
		i_6_ <= $random;
		i_7_ <= $random;
		i_8_ <= $random;
		i_9_ <= $random;
		i_10_ <= $random;
		i_11_ <= $random;
		i_12_ <= $random;
		i_13_ <= $random;
	end

// ----- Begin checking output vectors -------
// ----- Skip the first falling edge of clock, it is for initialization -------
	reg [0:0] sim_start;

	always@(negedge clk[0]) begin
		if (1'b1 == sim_start[0]) begin
			sim_start[0] <= ~sim_start[0];
		end else 
begin
			if(!(o_0__gfpga === o_0__bench) && !(o_0__bench === 1'bx)) begin
				o_0__flag <= 1'b1;
			end else begin
				o_0__flag<= 1'b0;
			end
			if(!(o_1__gfpga === o_1__bench) && !(o_1__bench === 1'bx)) begin
				o_1__flag <= 1'b1;
			end else begin
				o_1__flag<= 1'b0;
			end
			if(!(o_2__gfpga === o_2__bench) && !(o_2__bench === 1'bx)) begin
				o_2__flag <= 1'b1;
			end else begin
				o_2__flag<= 1'b0;
			end
			if(!(o_3__gfpga === o_3__bench) && !(o_3__bench === 1'bx)) begin
				o_3__flag <= 1'b1;
			end else begin
				o_3__flag<= 1'b0;
			end
			if(!(o_4__gfpga === o_4__bench) && !(o_4__bench === 1'bx)) begin
				o_4__flag <= 1'b1;
			end else begin
				o_4__flag<= 1'b0;
			end
			if(!(o_5__gfpga === o_5__bench) && !(o_5__bench === 1'bx)) begin
				o_5__flag <= 1'b1;
			end else begin
				o_5__flag<= 1'b0;
			end
			if(!(o_6__gfpga === o_6__bench) && !(o_6__bench === 1'bx)) begin
				o_6__flag <= 1'b1;
			end else begin
				o_6__flag<= 1'b0;
			end
			if(!(o_7__gfpga === o_7__bench) && !(o_7__bench === 1'bx)) begin
				o_7__flag <= 1'b1;
			end else begin
				o_7__flag<= 1'b0;
			end
		end
	end

	always@(posedge o_0__flag) begin
		if(o_0__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on o_0__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge o_1__flag) begin
		if(o_1__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on o_1__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge o_2__flag) begin
		if(o_2__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on o_2__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge o_3__flag) begin
		if(o_3__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on o_3__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge o_4__flag) begin
		if(o_4__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on o_4__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge o_5__flag) begin
		if(o_5__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on o_5__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge o_6__flag) begin
		if(o_6__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on o_6__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge o_7__flag) begin
		if(o_7__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on o_7__gfpga at time = %t", $realtime);
		end
	end


// ----- Begin output waveform to VCD file-------
	initial begin
		$dumpfile("alu4_formal.vcd");
		$dumpvars(1, alu4_top_formal_verification_random_tb);
	end
// ----- END output waveform to VCD file -------

initial begin
	sim_start[0] <= 1'b1;
	$timeformat(-9, 2, "ns", 20);
	$display("Simulation start");
// ----- Can be changed by the user for his/her need -------
	#20
	if(nb_error == 0) begin
		$display("Simulation Succeed");
	end else begin
		$display("Simulation Failed with %d error(s)", nb_error);
	end
	$finish;
end

endmodule
// ----- END Verilog module for alu4_top_formal_verification_random_tb -----

