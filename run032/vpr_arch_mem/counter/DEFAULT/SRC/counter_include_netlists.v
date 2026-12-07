//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Netlist Summary
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Tue Dec  1 01:18:19 2026
//-------------------------------------------
//----- Time scale -----
`timescale 1ns / 1ps

// ------ Include fabric top-level netlists -----
`include "./SRC/fabric_netlists.v"

`include "counter_output_verilog.v"

`include "./SRC/counter_top_formal_verification.v"
`include "./SRC/counter_formal_random_top_tb.v"
