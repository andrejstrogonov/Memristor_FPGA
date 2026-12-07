// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vcounter_autocheck_top_tb.h for the primary calling header

#include "Vcounter_autocheck_top_tb__pch.h"

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___ctor_var_reset(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf);

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem__ctor(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf, Vcounter_autocheck_top_tb__Syms* symsp, const char* namep) {
    vlSelf->vlSymsp = symsp;
    vlSelf->vlNamep = strdup(namep);
    // Construct members
    // Reset structure values
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___ctor_var_reset(vlSelf);
}

Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem::Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem(Vcounter_autocheck_top_tb__Syms* symsp, const char* namep) {
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem__ctor(this, symsp, namep);
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem__dtor(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    // Destroy members
    VL_DO_DANGLING(std::free(const_cast<char*>(vlSelf->vlNamep)), vlSelf->vlNamep);
}

Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem::~Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem() {
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem__dtor(this);
}
