module rram_1t1r (
    input  wire bl, wl,
    output wire out, outb
);
    reg cfg = 1'b0;
    always @(posedge wl) cfg <= bl;
    assign out  = cfg;
    assign outb = ~cfg;
endmodule
