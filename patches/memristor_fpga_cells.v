// Cells for the Memristor_FPGA project (Role 1: CMOS fabric + RRAM config memory)
`default_nettype none

// Scan-chain configuration cell. Replaces SRAM config bit.
// Shifts a bit in on prog_clk; holds its value when programming is over.
module ccff_rram(p_reset, p_set, prog_clk, ccff_head, ccff_tail, mem_out, mem_outb);
  input p_reset, p_set, prog_clk, ccff_head;
  output ccff_tail, mem_out, mem_outb;
  reg mem_out;
  always @(posedge prog_clk) begin
    if (p_reset == 1'b1)      mem_out <= 1'b0;
    else if (p_set == 1'b1)   mem_out <= 1'b1;
    else                      mem_out <= ccff_head;
  end
  assign mem_outb  = ~mem_out;
  assign ccff_tail = mem_out;
endmodule

`default_nettype wire

// Simple I/O pad. DIR=1 -> input (PAD high-Z, Y follows PAD),
// DIR=0 -> output (drives PAD from A), matching pb_type mode_bits in the arch.
module io(PAD, A, DIR, Y);
  inout PAD;
  input A, DIR;
  output Y;
  assign Y = PAD;
  assign PAD = (DIR == 1'b1) ? 1'bZ : A;
endmodule
