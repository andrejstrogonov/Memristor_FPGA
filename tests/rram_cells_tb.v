`timescale 1ns / 1ps
// Cell-level 4-state checks for the RRAM models used by the fabric:
//   rram_1t1r  — HRS/LRS write and complementary read outputs;
//   ccff_rram  — scan-chain configuration bit and tail propagation;
//   PROG_TE    — programmed path conducts, otherwise high-Z;
//   PROG_BE    — body electrode stays high-Z in the ideal model.
// The testbench is simulator-agnostic enough for Icarus Verilog and fails
// loudly on X/Z where a defined level is required.
module rram_cells_tb;
  integer errors = 0;

  reg bl, wl;
  wire out, outb;

  reg p_reset, p_set, prog_clk, ccff_head;
  wire ccff_tail, mem_out, mem_outb;

  reg te_in, te_wl, te_blb;
  wire te_out;
  wire be_out;

  rram_1t1r cell_1t1r (
      .bl(bl), .wl(wl), .out(out), .outb(outb));

  ccff_rram cell_ccff (
      .p_reset(p_reset), .p_set(p_set), .prog_clk(prog_clk),
      .ccff_head(ccff_head), .ccff_tail(ccff_tail),
      .mem_out(mem_out), .mem_outb(mem_outb));

  PROG_TE cell_prog_te (
      .in(te_in), .wl(te_wl), .blb(te_blb), .out(te_out));

  PROG_BE cell_prog_be (
      .out(be_out), .wl(te_wl), .blb(te_blb));

  task check1;
    input [255:0] name;
    input value;
    input expected;
    begin
      if (value !== expected) begin
        errors = errors + 1;
        $display("RRAM_CELLS: FAIL %0s got=%b expected=%b", name, value,
                 expected);
      end
    end
  endtask

  initial begin
    bl = 0; wl = 0;
    p_reset = 0; p_set = 0; prog_clk = 0; ccff_head = 0;
    te_in = 0; te_wl = 0; te_blb = 0;

    // 1T1R: write LRS (bl=1), then HRS (bl=0); out/outb are complementary.
    #1 bl = 1; wl = 1;
    #1 check1("1t1r_lrs_out", out, 1'b1);
    check1("1t1r_lrs_outb", outb, 1'b0);
    wl = 0;
    #1 bl = 0; wl = 1;
    #1 check1("1t1r_hrs_out", out, 1'b0);
    check1("1t1r_hrs_outb", outb, 1'b1);
    wl = 0;

    // CCFF: reset clears the chain, a clock with head=1 shifts in a one.
    p_reset = 1;
    #1 check1("ccff_reset", ccff_tail, 1'b0);
    p_reset = 0;
    ccff_head = 1;
    prog_clk = 0; #1 prog_clk = 1; #1;
    check1("ccff_shift_one_tail", ccff_tail, 1'b1);
    check1("ccff_shift_one_mem", mem_out, 1'b1);
    check1("ccff_shift_one_memb", mem_outb, 1'b0);
    ccff_head = 0;
    prog_clk = 0; #1 prog_clk = 1; #1;
    check1("ccff_shift_zero_tail", ccff_tail, 1'b0);

    // PROG_TE: selected path passes data, unselected is high-Z.
    te_in = 1; te_wl = 1; te_blb = 0;
    #1 check1("prog_te_selected_one", te_out, 1'b1);
    te_in = 0;
    #1 check1("prog_te_selected_zero", te_out, 1'b0);
    te_wl = 0;
    #1 check1("prog_te_highz", te_out, 1'bz);

    // PROG_BE stays high-Z in the ideal programming model.
    check1("prog_be_highz", be_out, 1'bz);

    if (errors == 0)
      $display("RRAM_CELLS: PASS");
    else
      $display("RRAM_CELLS: FAIL (%0d errors)", errors);
    $finish;
  end
endmodule
