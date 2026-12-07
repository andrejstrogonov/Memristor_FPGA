// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vcounter_autocheck_top_tb.h for the primary calling header

#include "Vcounter_autocheck_top_tb__pch.h"

void Vcounter_autocheck_top_tb___024root___ctor_var_reset(Vcounter_autocheck_top_tb___024root* vlSelf);

void Vcounter_autocheck_top_tb___024root__ctor(Vcounter_autocheck_top_tb___024root* vlSelf, Vcounter_autocheck_top_tb__Syms* symsp, const char* namep) {
    vlSelf->vlSymsp = symsp;
    vlSelf->vlNamep = strdup(namep);
    // Construct members
    VL_INPLACE_CONSTRUCT(vlSelf->__Vnontrivs.__VnbaClosurePool_0);
    VL_INPLACE_CONSTRUCT(vlSelf->__Vnontrivs.__VnbaClosurePool_1);
    VL_INPLACE_CONSTRUCT(vlSelf->__Vnontrivs.__VnbaClosurePool_2);
    VL_INPLACE_CONSTRUCT(vlSelf->__Vnontrivs.__VnbaClosurePool_3);
    VL_INPLACE_CONSTRUCT(vlSelf->__Vnontrivs.__VdlySched, *vlSelf->vlSymsp->_vm_contextp__);
    VL_INPLACE_CONSTRUCT(vlSelf->__Vnontrivs.__VtrigSched_h242b2bc0__0);
    VL_INPLACE_CONSTRUCT(vlSelf->__Vnontrivs.__VtrigSched_h8c5fa586__0);
    VL_INPLACE_CONSTRUCT(vlSelf->__Vnontrivs.__VNbaGlobalQueue);
    // Reset structure values
    Vcounter_autocheck_top_tb___024root___ctor_var_reset(vlSelf);
}

Vcounter_autocheck_top_tb___024root::Vcounter_autocheck_top_tb___024root(Vcounter_autocheck_top_tb__Syms* symsp, const char* namep) {
    Vcounter_autocheck_top_tb___024root__ctor(this, symsp, namep);
}

void Vcounter_autocheck_top_tb___024root__dtor(Vcounter_autocheck_top_tb___024root* vlSelf) {
    // Destroy members
    VL_INPLACE_DESTRUCT(vlSelf->__Vnontrivs.__VNbaGlobalQueue);
    VL_INPLACE_DESTRUCT(vlSelf->__Vnontrivs.__VtrigSched_h8c5fa586__0);
    VL_INPLACE_DESTRUCT(vlSelf->__Vnontrivs.__VtrigSched_h242b2bc0__0);
    VL_INPLACE_DESTRUCT(vlSelf->__Vnontrivs.__VdlySched);
    VL_INPLACE_DESTRUCT(vlSelf->__Vnontrivs.__VnbaClosurePool_3);
    VL_INPLACE_DESTRUCT(vlSelf->__Vnontrivs.__VnbaClosurePool_2);
    VL_INPLACE_DESTRUCT(vlSelf->__Vnontrivs.__VnbaClosurePool_1);
    VL_INPLACE_DESTRUCT(vlSelf->__Vnontrivs.__VnbaClosurePool_0);
    VL_DO_DANGLING(std::free(const_cast<char*>(vlSelf->vlNamep)), vlSelf->vlNamep);
}

Vcounter_autocheck_top_tb___024root::~Vcounter_autocheck_top_tb___024root() {
    Vcounter_autocheck_top_tb___024root__dtor(this);
}
