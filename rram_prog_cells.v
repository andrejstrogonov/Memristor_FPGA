// Идеализированные программирующие элементы RRAM-мультиплексора
// (структурный дамп OpenFPGA инстанцирует PROG_TE/PROG_BE, но не дампит
// их определения в SRC — см. RUN_GUIDE §9). Физика мемристора здесь не
// моделируется (SPICE-точность/endurance вне рамок), поведение:
//   - вне фазы программирования (wl=0) элемент прозрачен (TE) / high-Z (BE);
//   - в фазе программирования выход задаётся уровнем BLB/BL.
module PROG_TE (
    input  wire in,
    input  wire wl,
    input  wire blb,
    output wire out
);
    // wl here is the configuration bit of this RRAM path (see
    // generate_verilog_rram_mux_module): programmed cells conduct, the rest
    // are high-Z, so exactly one branch driver resolves the wired output.
    assign out = wl ? in : 1'bz;
endmodule

module PROG_BE (
    output wire out,
    input  wire wl,
    input  wire blb
);
    assign out = 1'bz;
endmodule
