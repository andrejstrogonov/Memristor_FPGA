// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design internal header
// See Vcounter_autocheck_top_tb.h for the primary calling header

#ifndef VERILATED_VCOUNTER_AUTOCHECK_TOP_TB_MUX_RRAM_1LEVEL_SIZE14_MEM_H_
#define VERILATED_VCOUNTER_AUTOCHECK_TOP_TB_MUX_RRAM_1LEVEL_SIZE14_MEM_H_  // guard

#include "verilated.h"
#include "verilated_timing.h"


class Vcounter_autocheck_top_tb__Syms;

class alignas(VL_CACHE_LINE_BYTES) Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem final {
  public:

    // TRIVIALLY CONSTRUCTIBLE STATE
    ::CData/*0:0*/ p_reset;
    ::CData/*0:0*/ p_set;
    ::CData/*0:0*/ prog_clk;
    ::CData/*0:0*/ ccff_head;
    ::CData/*0:0*/ ccff_rram_13___DOT__mem_out;
    ::CData/*0:0*/ __PVT__ccff_rram_12___DOT__mem_out;
    ::CData/*0:0*/ __PVT__ccff_rram_11___DOT__mem_out;
    ::CData/*0:0*/ __PVT__ccff_rram_10___DOT__mem_out;
    ::CData/*0:0*/ __PVT__ccff_rram_9___DOT__mem_out;
    ::CData/*0:0*/ __PVT__ccff_rram_8___DOT__mem_out;
    ::CData/*0:0*/ __PVT__ccff_rram_7___DOT__mem_out;
    ::CData/*0:0*/ __PVT__ccff_rram_6___DOT__mem_out;
    ::CData/*0:0*/ __PVT__ccff_rram_5___DOT__mem_out;
    ::CData/*0:0*/ __PVT__ccff_rram_4___DOT__mem_out;
    ::CData/*0:0*/ __PVT__ccff_rram_3___DOT__mem_out;
    ::CData/*0:0*/ __PVT__ccff_rram_2___DOT__mem_out;
    ::CData/*0:0*/ __PVT__ccff_rram_1___DOT__mem_out;
    ::CData/*0:0*/ __PVT__ccff_rram_0___DOT__mem_out;

    // INTERNAL VARIABLES
    Vcounter_autocheck_top_tb__Syms* vlSymsp;
    const char* vlNamep;

    // CONSTRUCTORS
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem(Vcounter_autocheck_top_tb__Syms* symsp, const char* namep);
    ~Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem();
    VL_UNCOPYABLE(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem);
    VL_UNMOVABLE(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem);

    // INTERNAL METHODS
};


#endif  // guard
