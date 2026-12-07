// 1T1R мемристивная ячейка конфигурации.
// Один транзистор + один мемристор (ReRAM): запись по стробу WL значением BL,
// чтение - по выходам out/outb (прямое и инверсное сопротивительное состояние).
module rram_1t1r (
    input  wire bl, wl,
    output wire out, outb
);
    reg cfg = 1'b0;
    always @(posedge wl) cfg <= bl;
    assign out  = cfg;
    assign outb = ~cfg;
endmodule
