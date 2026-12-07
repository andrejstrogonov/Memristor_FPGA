//-------------------------------------------
//	FPGA Synthesizable Verilog Netlist
//	Description: Netlist Summary
//	Author: Xifan TANG
//	Organization: University of Utah
//	Date: Wed Dec  2 12:13:08 2026
//-------------------------------------------
//----- Time scale -----
`timescale 1ns / 1ps

// ------ Include fabric top-level netlists -----
`include "./SRC/fabric_netlists.v"

`include "alu4_output_verilog.v"

`include "./SRC/alu4_top_formal_verification.v"
`include "./SRC/alu4_formal_random_top_tb.v"
