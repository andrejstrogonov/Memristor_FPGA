//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: FPGA Verilog Testbench for Formal Top-level netlist of Design: counter
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 01:25:58 2026
//-------------------------------------------
//----- Default net type -----
`default_nettype none

module counter_top_formal_verification_random_tb;
// ----- Default clock port is added here since benchmark does not contain one -------
	reg [0:0] clk;

// ----- Shared inputs -------
	reg [0:0] rst;

// ----- FPGA fabric outputs -------
	wire [0:0] q_0__gfpga;
	wire [0:0] q_1__gfpga;
	wire [0:0] q_2__gfpga;
	wire [0:0] q_3__gfpga;
	wire [0:0] q_4__gfpga;
	wire [0:0] q_5__gfpga;
	wire [0:0] q_6__gfpga;
	wire [0:0] q_7__gfpga;

// ----- Benchmark outputs -------
	wire [0:0] q_0__bench;
	wire [0:0] q_1__bench;
	wire [0:0] q_2__bench;
	wire [0:0] q_3__bench;
	wire [0:0] q_4__bench;
	wire [0:0] q_5__bench;
	wire [0:0] q_6__bench;
	wire [0:0] q_7__bench;

// ----- Output vectors checking flags -------
	reg [0:0] q_0__flag;
	reg [0:0] q_1__flag;
	reg [0:0] q_2__flag;
	reg [0:0] q_3__flag;
	reg [0:0] q_4__flag;
	reg [0:0] q_5__flag;
	reg [0:0] q_6__flag;
	reg [0:0] q_7__flag;

// ----- Error counter -------
	integer nb_error= 0;

// ----- FPGA fabric instanciation -------
	counter_top_formal_verification FPGA_DUT(
		clk,
		rst,
		q_0__gfpga,
		q_1__gfpga,
		q_2__gfpga,
		q_3__gfpga,
		q_4__gfpga,
		q_5__gfpga,
		q_6__gfpga,
		q_7__gfpga
	);
// ----- End FPGA Fabric Instanication -------

// ----- Reference Benchmark Instanication -------
	counter REF_DUT(
		clk,
		rst,
		q_0__bench,
		q_1__bench,
		q_2__bench,
		q_3__bench,
		q_4__bench,
		q_5__bench,
		q_6__bench,
		q_7__bench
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
		rst <= 1'b0;

		q_0__flag[0] <= 1'b0;
		q_1__flag[0] <= 1'b0;
		q_2__flag[0] <= 1'b0;
		q_3__flag[0] <= 1'b0;
		q_4__flag[0] <= 1'b0;
		q_5__flag[0] <= 1'b0;
		q_6__flag[0] <= 1'b0;
		q_7__flag[0] <= 1'b0;
	end

// ----- Input Stimulus -------
	always@(negedge clk[0]) begin
		rst <= $random;
	end

// ----- Begin checking output vectors -------
// ----- Skip the first falling edge of clock, it is for initialization -------
	reg [0:0] sim_start;

	always@(negedge clk[0]) begin
		if (1'b1 == sim_start[0]) begin
			sim_start[0] <= ~sim_start[0];
		end else 
begin
			if(!(q_0__gfpga === q_0__bench) && !(q_0__bench === 1'bx)) begin
				q_0__flag <= 1'b1;
			end else begin
				q_0__flag<= 1'b0;
			end
			if(!(q_1__gfpga === q_1__bench) && !(q_1__bench === 1'bx)) begin
				q_1__flag <= 1'b1;
			end else begin
				q_1__flag<= 1'b0;
			end
			if(!(q_2__gfpga === q_2__bench) && !(q_2__bench === 1'bx)) begin
				q_2__flag <= 1'b1;
			end else begin
				q_2__flag<= 1'b0;
			end
			if(!(q_3__gfpga === q_3__bench) && !(q_3__bench === 1'bx)) begin
				q_3__flag <= 1'b1;
			end else begin
				q_3__flag<= 1'b0;
			end
			if(!(q_4__gfpga === q_4__bench) && !(q_4__bench === 1'bx)) begin
				q_4__flag <= 1'b1;
			end else begin
				q_4__flag<= 1'b0;
			end
			if(!(q_5__gfpga === q_5__bench) && !(q_5__bench === 1'bx)) begin
				q_5__flag <= 1'b1;
			end else begin
				q_5__flag<= 1'b0;
			end
			if(!(q_6__gfpga === q_6__bench) && !(q_6__bench === 1'bx)) begin
				q_6__flag <= 1'b1;
			end else begin
				q_6__flag<= 1'b0;
			end
			if(!(q_7__gfpga === q_7__bench) && !(q_7__bench === 1'bx)) begin
				q_7__flag <= 1'b1;
			end else begin
				q_7__flag<= 1'b0;
			end
		end
	end

	always@(posedge q_0__flag) begin
		if(q_0__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on q_0__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge q_1__flag) begin
		if(q_1__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on q_1__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge q_2__flag) begin
		if(q_2__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on q_2__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge q_3__flag) begin
		if(q_3__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on q_3__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge q_4__flag) begin
		if(q_4__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on q_4__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge q_5__flag) begin
		if(q_5__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on q_5__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge q_6__flag) begin
		if(q_6__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on q_6__gfpga at time = %t", $realtime);
		end
	end

	always@(posedge q_7__flag) begin
		if(q_7__flag) begin
			nb_error = nb_error + 1;
			$display("Mismatch on q_7__gfpga at time = %t", $realtime);
		end
	end


// ----- Begin output waveform to VCD file-------
	initial begin
		$dumpfile("counter_formal.vcd");
		$dumpvars(1, counter_top_formal_verification_random_tb);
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
// ----- END Verilog module for counter_top_formal_verification_random_tb -----

