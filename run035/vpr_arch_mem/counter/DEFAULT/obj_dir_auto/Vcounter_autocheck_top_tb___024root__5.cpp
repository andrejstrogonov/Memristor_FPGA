// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vcounter_autocheck_top_tb.h for the primary calling header

#include "Vcounter_autocheck_top_tb__pch.h"

void Vcounter_autocheck_top_tb___024root___nba_hybrid__TOP__40(Vcounter_autocheck_top_tb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vcounter_autocheck_top_tb___024root___nba_hybrid__TOP__40\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_3__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_2__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_1__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_0__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_3__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_2__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_1__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_0__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_3__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_2__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_1__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_0__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_3__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_2__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_1__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_0__DOT__INVTX1_2___DOT__Y;
    ::SData/*8:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chany_top_out;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_7__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_7__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_6__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_6__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_5__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_5__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_4__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_4__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_3__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_2__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_1__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_0__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_1__DOT__INVTX1_2___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_1__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_16__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_14__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_14__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_12__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_12__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_10__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_10__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_8__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_8__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_6__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_6__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_4__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_4__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_2__DOT__INVTX1_1___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y;
    ::CData/*0:0*/ counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_0__DOT__INVTX1_1___DOT__Y;
    // Body
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_3__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_2__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_1__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_0__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_3__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_2__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_1__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_0__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_3__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_2__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_1__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_0__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_3__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_2__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_1__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_0__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chany_top_out = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_7__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_7__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_6__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_6__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_5__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_5__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_4__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_4__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_3__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_2__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_1__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_0__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_1__DOT__INVTX1_2___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_1__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_16__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_14__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_14__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_12__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_12__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_10__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_10__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_8__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_8__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_6__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_6__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_4__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_4__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_2__DOT__INVTX1_1___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y = 0;
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_0__DOT__INVTX1_1___DOT__Y = 0;
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_2___05F0___DOT__chanx_left_out 
        = ((((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_2___05F0___DOT__mux_left_track_1__DOT__INVTX1_2___DOT__Y) 
               << 4U) | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_2___05F0___DOT__mux_left_track_3__DOT__INVTX1_2___DOT__Y) 
                          << 3U) | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_2___05F0___DOT__mux_left_track_5__DOT__INVTX1_2___DOT__Y) 
                                    << 2U))) | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_2___05F0___DOT__mux_left_track_7__DOT__INVTX1_2___DOT__Y) 
                                                 << 1U) 
                                                | (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_2___05F0___DOT__mux_left_track_9__DOT__INVTX1_2___DOT__Y))) 
            << 4U) | ((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_2___05F0___DOT__mux_left_track_11__DOT__INVTX1_2___DOT__Y) 
                        << 3U) | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_2___05F0___DOT__mux_left_track_13__DOT__INVTX1_2___DOT__Y) 
                                  << 2U)) | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_2___05F0___DOT__mux_left_track_15__DOT__INVTX1_2___DOT__Y) 
                                              << 1U) 
                                             | (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_2___05F0___DOT__mux_left_track_17__DOT__INVTX1_2___DOT__Y))));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out 
        = ((0x011fU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out)) 
           | (0x000000e0U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_2___05F0___DOT__chanx_left_out) 
                             >> 1U)));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out 
        = ((0x01f1U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out)) 
           | (0x0000000eU & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_2___05F0___DOT__chanx_left_out) 
                             >> 1U)));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chany_top_out 
        = ((((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__mux_top_track_0__DOT__INVTX1_5___DOT__Y) 
               << 4U) | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__mux_top_track_2__DOT__INVTX1_3___DOT__Y) 
                         << 3U)) | ((6U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_2___05F0___DOT__chanx_left_out) 
                                           >> 2U)) 
                                    | (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__mux_top_track_8__DOT__INVTX1_2___DOT__Y))) 
            << 4U) | ((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_right_track_10__DOT__INVTX1_2___DOT__Y) 
                        << 3U) | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_right_track_8__DOT__INVTX1_2___DOT__Y) 
                                  << 2U)) | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__mux_top_track_14__DOT__INVTX1_2___DOT__Y) 
                                              << 1U) 
                                             | (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__mux_top_track_16__DOT__INVTX1_4___DOT__Y))));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out 
        = ((0x01f3U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out)) 
           | (0x0000000cU & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chany_top_out) 
                             >> 3U)));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_right_out 
        = ((0x01f3U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_right_out)) 
           | (((2U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chany_top_out) 
                      >> 1U)) | (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chany_top_out) 
                                       >> 3U))) << 2U));
    if ((0x00000100U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out))) {
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_16__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 8U)))));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_7__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 8U)))));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_3__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 8U)))));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 8U)))));
    } else {
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_16__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_7__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_3__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
    }
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_14__DOT__INVTX1_1___DOT__Y 
        = (1U & ((1U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out))
                  ? (~ (::IData)((1U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out))))
                  : VL_RANDOM_I()));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_12__DOT__INVTX1_1___DOT__Y 
        = (1U & ((2U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out))
                  ? (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 1U)))) : 
                 VL_RANDOM_I()));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_10__DOT__INVTX1_1___DOT__Y 
        = (1U & ((4U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out))
                  ? (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 2U)))) : 
                 VL_RANDOM_I()));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_8__DOT__INVTX1_1___DOT__Y 
        = (1U & ((8U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out))
                  ? (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 3U)))) : 
                 VL_RANDOM_I()));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_6__DOT__INVTX1_1___DOT__Y 
        = (1U & ((0x00000010U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out))
                  ? (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 4U)))) : 
                 VL_RANDOM_I()));
    if ((0x00000020U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out))) {
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_4__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 5U)))));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_6__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 5U)))));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_2__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 5U)))));
    } else {
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_4__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_6__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_2__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
    }
    if ((0x00000040U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out))) {
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_2__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 6U)))));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_5__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 6U)))));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_1__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 6U)))));
    } else {
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_2__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_5__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_1__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
    }
    if ((0x00000080U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out))) {
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_0__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 7U)))));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_4__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 7U)))));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_0__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 7U)))));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_1__DOT__INVTX1_1___DOT__Y 
            = (1U & (~ (::IData)((1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_left_out) 
                                        >> 7U)))));
    } else {
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_0__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_4__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_0__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_1__DOT__INVTX1_1___DOT__Y 
            = (1U & VL_RANDOM_I());
    }
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_16__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mem_top_track_16__DOT__ccff_rram_0___DOT__mem_out) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_16__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_14__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mem_top_track_14__DOT__ccff_rram_0___DOT__mem_out) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_14__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_12__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mem_top_track_12__DOT__ccff_rram_0___DOT__mem_out) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_12__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_10__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mem_top_track_10__DOT__ccff_rram_0___DOT__mem_out) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_10__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_8__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mem_top_track_8__DOT__ccff_rram_0___DOT__mem_out) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_8__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_6__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mem_top_track_6__DOT__ccff_rram_0___DOT__mem_out) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_6__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_4__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mem_top_track_4__DOT__ccff_rram_0___DOT__mem_out) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_4__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mem_top_track_2__DOT__ccff_rram_0___DOT__mem_out) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_2__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mem_top_track_0__DOT__ccff_rram_0___DOT__mem_out) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_0__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_7__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mem_top_ipin_7__DOT__ccff_rram_1___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_7__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_6__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mem_top_ipin_6__DOT__ccff_rram_1___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_6__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_5__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mem_top_ipin_5__DOT__ccff_rram_1___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_5__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_4__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mem_top_ipin_4__DOT__ccff_rram_1___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_4__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mem_top_ipin_3__DOT__ccff_rram_1___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_3__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mem_top_ipin_2__DOT__ccff_rram_1___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_2__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mem_top_ipin_1__DOT__ccff_rram_1___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_1__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mem_top_ipin_0__DOT__ccff_rram_1___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_0__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mem_bottom_ipin_1__DOT__ccff_rram_0___DOT__mem_out) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_1__DOT__INVTX1_1___DOT__Y));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mem_bottom_ipin_0__DOT__ccff_rram_1___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_1___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_16__DOT__INVTX1_2___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_16__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_16__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_14__DOT__INVTX1_2___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_14__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_14__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_12__DOT__INVTX1_2___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_12__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_12__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_10__DOT__INVTX1_2___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_10__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_10__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_8__DOT__INVTX1_2___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_8__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_8__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_6__DOT__INVTX1_2___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_6__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_6__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_4__DOT__INVTX1_2___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_4__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_4__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_2__DOT__INVTX1_2___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_0__DOT__INVTX1_2___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_top_track_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_7__DOT__INVTX1_6___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_7__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_7__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_6__DOT__INVTX1_6___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_6__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_6__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_5__DOT__INVTX1_6___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_5__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_5__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_4__DOT__INVTX1_6___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_4__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_4__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_3__DOT__INVTX1_6___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_2__DOT__INVTX1_6___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_1__DOT__INVTX1_6___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_0__DOT__INVTX1_6___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_1__DOT__INVTX1_2___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y 
        = (1U & ((::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    if (counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y) {
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_3__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_2__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_1__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_0__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_3__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_2__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_1__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_0__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_3__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_2__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_1__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_0__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_3__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_2__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_1__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_0__DOT__INVTX1_2___DOT__Y 
            = (1U & (~ (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y)));
    } else {
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_3__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_2__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_1__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_0__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_3__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_2__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_1__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_0__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_3__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_2__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_1__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_0__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_3__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_2__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_1__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
        counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_0__DOT__INVTX1_2___DOT__Y 
            = (1U & VL_RANDOM_I());
    }
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_3__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_3__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_2__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_1__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_0__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_3__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_2__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_1__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_0__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_3__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_2__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_1__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_0__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_3__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_2__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_1__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y 
        = ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__DOT__ccff_rram_2___DOT__mem_out))) 
           && (::IData)(counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_0__DOT__INVTX1_2___DOT__Y));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_3__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_2__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_1__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_0__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_3_in_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_3__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_2__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_1__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_0__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_2_in_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_3__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_2__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_1__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_0__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_1_in_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_3__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_3__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_2__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_2__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_1__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_1__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
    vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_0__DOT__INVTX1_14___DOT__Y 
        = (1U & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y)
                  ? (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mux_fle_0_in_0__DOT__mux_l1_in_0___DOT__TGATE_0___DOT__Y))
                  : VL_RANDOM_I()));
}

void Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_17(Vcounter_autocheck_top_tb__Syms* __restrict vlSymsp, VlClosure<Vcounter_autocheck_top_tb__Syms>* __Vclosurep);
void Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_18(Vcounter_autocheck_top_tb__Syms* __restrict vlSymsp, VlClosure<Vcounter_autocheck_top_tb__Syms>* __Vclosurep);
void Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_26(Vcounter_autocheck_top_tb__Syms* __restrict vlSymsp, VlClosure<Vcounter_autocheck_top_tb__Syms>* __Vclosurep);
void Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_25(Vcounter_autocheck_top_tb__Syms* __restrict vlSymsp, VlClosure<Vcounter_autocheck_top_tb__Syms>* __Vclosurep);
void Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_24(Vcounter_autocheck_top_tb__Syms* __restrict vlSymsp, VlClosure<Vcounter_autocheck_top_tb__Syms>* __Vclosurep);
void Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_22(Vcounter_autocheck_top_tb__Syms* __restrict vlSymsp, VlClosure<Vcounter_autocheck_top_tb__Syms>* __Vclosurep);
void Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_21(Vcounter_autocheck_top_tb__Syms* __restrict vlSymsp, VlClosure<Vcounter_autocheck_top_tb__Syms>* __Vclosurep);
void Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_19(Vcounter_autocheck_top_tb__Syms* __restrict vlSymsp, VlClosure<Vcounter_autocheck_top_tb__Syms>* __Vclosurep);
void Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_23(Vcounter_autocheck_top_tb__Syms* __restrict vlSymsp, VlClosure<Vcounter_autocheck_top_tb__Syms>* __Vclosurep);
void Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_20(Vcounter_autocheck_top_tb__Syms* __restrict vlSymsp, VlClosure<Vcounter_autocheck_top_tb__Syms>* __Vclosurep);
void Vcounter_autocheck_top_tb___024root___nba_sequent__TOP__1(Vcounter_autocheck_top_tb___024root* vlSelf);
void Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_4(Vcounter_autocheck_top_tb__Syms* __restrict vlSymsp, VlClosure<Vcounter_autocheck_top_tb__Syms>* __Vclosurep);
void Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_15(Vcounter_autocheck_top_tb__Syms* __restrict vlSymsp, VlClosure<Vcounter_autocheck_top_tb__Syms>* __Vclosurep);
void Vcounter_autocheck_top_tb___024root___nba_sequent__TOP__12(Vcounter_autocheck_top_tb___024root* vlSelf);
void Vcounter_autocheck_top_tb___024root___nba_comb__TOP__0(Vcounter_autocheck_top_tb___024root* vlSelf);
void Vcounter_autocheck_top_tb___024root___nba_comb__TOP__2(Vcounter_autocheck_top_tb___024root* vlSelf);
void Vcounter_autocheck_top_tb___024root___nba_comb__TOP__11(Vcounter_autocheck_top_tb___024root* vlSelf);
void Vcounter_autocheck_top_tb___024root___act_comb__TOP__157(Vcounter_autocheck_top_tb___024root* vlSelf);

void Vcounter_autocheck_top_tb___024root___eval_body__nba(Vcounter_autocheck_top_tb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vcounter_autocheck_top_tb___024root___eval_body__nba\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((((0x0000000020000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _nba_sequent__TOP__0
            {
                Vcounter_autocheck_top_tb___VnbaClosureType_2& __Vclosure = vlSelfRef.__Vnontrivs.__VnbaClosurePool_2.allocate();
                __Vclosure.m_funcp = &Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_17;
                __Vclosure.val0 = (1U & VL_RANDOM_I());
                vlSelfRef.__Vnontrivs.__VNbaGlobalQueue.enqueue(&__Vclosure);
            }
            if (vlSelfRef.counter_autocheck_top_tb__DOT__sim_start) {
                {
                    Vcounter_autocheck_top_tb___VnbaClosureType_3& __Vclosure = vlSelfRef.__Vnontrivs.__VnbaClosurePool_3.allocate();
                    __Vclosure.m_funcp = &Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_18;
                    __Vclosure.val0 = (1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__sim_start)));
                    vlSelfRef.__Vnontrivs.__VNbaGlobalQueue.enqueue(&__Vclosure);
                }
            }
            if ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__sim_start)))) {
                if (vlSelfRef.counter_autocheck_top_tb__DOT_____05Fconfig_done___05F) {
                    {
                        Vcounter_autocheck_top_tb___VnbaClosureType_2& __Vclosure = vlSelfRef.__Vnontrivs.__VnbaClosurePool_2.allocate();
                        __Vclosure.m_funcp = &Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_26;
                        __Vclosure.val0 = ((1U & (::IData)(
                                                           (vlSelfRef.counter_autocheck_top_tb__DOT__gfpga_pad_io_PAD__strong 
                                                            >> 7U))) 
                                           != (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__REF_DUT__DOT__q__05b7__05d));
                        vlSelfRef.__Vnontrivs.__VNbaGlobalQueue.enqueue(&__Vclosure);
                    }
                }
            }
            if ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__sim_start)))) {
                if (vlSelfRef.counter_autocheck_top_tb__DOT_____05Fconfig_done___05F) {
                    {
                        Vcounter_autocheck_top_tb___VnbaClosureType_2& __Vclosure = vlSelfRef.__Vnontrivs.__VnbaClosurePool_2.allocate();
                        __Vclosure.m_funcp = &Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_25;
                        __Vclosure.val0 = ((1U & (::IData)(
                                                           (vlSelfRef.counter_autocheck_top_tb__DOT__gfpga_pad_io_PAD__strong 
                                                            >> 6U))) 
                                           != (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__REF_DUT__DOT__q__05b6__05d));
                        vlSelfRef.__Vnontrivs.__VNbaGlobalQueue.enqueue(&__Vclosure);
                    }
                }
            }
            if ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__sim_start)))) {
                if (vlSelfRef.counter_autocheck_top_tb__DOT_____05Fconfig_done___05F) {
                    {
                        Vcounter_autocheck_top_tb___VnbaClosureType_2& __Vclosure = vlSelfRef.__Vnontrivs.__VnbaClosurePool_2.allocate();
                        __Vclosure.m_funcp = &Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_24;
                        __Vclosure.val0 = ((1U & (::IData)(
                                                           (vlSelfRef.counter_autocheck_top_tb__DOT__gfpga_pad_io_PAD__strong 
                                                            >> 3U))) 
                                           != (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__REF_DUT__DOT__q__05b5__05d));
                        vlSelfRef.__Vnontrivs.__VNbaGlobalQueue.enqueue(&__Vclosure);
                    }
                }
            }
            if ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__sim_start)))) {
                if (vlSelfRef.counter_autocheck_top_tb__DOT_____05Fconfig_done___05F) {
                    {
                        Vcounter_autocheck_top_tb___VnbaClosureType_2& __Vclosure = vlSelfRef.__Vnontrivs.__VnbaClosurePool_2.allocate();
                        __Vclosure.m_funcp = &Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_22;
                        __Vclosure.val0 = ((1U & (::IData)(
                                                           (vlSelfRef.counter_autocheck_top_tb__DOT__gfpga_pad_io_PAD__strong 
                                                            >> 0x0000001dU))) 
                                           != (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__REF_DUT__DOT__q__05b3__05d));
                        vlSelfRef.__Vnontrivs.__VNbaGlobalQueue.enqueue(&__Vclosure);
                    }
                }
            }
            if ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__sim_start)))) {
                if (vlSelfRef.counter_autocheck_top_tb__DOT_____05Fconfig_done___05F) {
                    {
                        Vcounter_autocheck_top_tb___VnbaClosureType_2& __Vclosure = vlSelfRef.__Vnontrivs.__VnbaClosurePool_2.allocate();
                        __Vclosure.m_funcp = &Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_21;
                        __Vclosure.val0 = ((1U & (::IData)(
                                                           (vlSelfRef.counter_autocheck_top_tb__DOT__gfpga_pad_io_PAD__strong 
                                                            >> 0x00000011U))) 
                                           != (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__REF_DUT__DOT__q__05b2__05d));
                        vlSelfRef.__Vnontrivs.__VNbaGlobalQueue.enqueue(&__Vclosure);
                    }
                }
            }
            if ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__sim_start)))) {
                if (vlSelfRef.counter_autocheck_top_tb__DOT_____05Fconfig_done___05F) {
                    {
                        Vcounter_autocheck_top_tb___VnbaClosureType_2& __Vclosure = vlSelfRef.__Vnontrivs.__VnbaClosurePool_2.allocate();
                        __Vclosure.m_funcp = &Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_19;
                        __Vclosure.val0 = ((1U & (::IData)(
                                                           (vlSelfRef.counter_autocheck_top_tb__DOT__gfpga_pad_io_PAD__strong 
                                                            >> 4U))) 
                                           != (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__REF_DUT__DOT__q__05b0__05d));
                        vlSelfRef.__Vnontrivs.__VNbaGlobalQueue.enqueue(&__Vclosure);
                    }
                }
            }
            if ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__sim_start)))) {
                if (vlSelfRef.counter_autocheck_top_tb__DOT_____05Fconfig_done___05F) {
                    {
                        Vcounter_autocheck_top_tb___VnbaClosureType_2& __Vclosure = vlSelfRef.__Vnontrivs.__VnbaClosurePool_2.allocate();
                        __Vclosure.m_funcp = &Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_23;
                        __Vclosure.val0 = ((1U & (::IData)(
                                                           (vlSelfRef.counter_autocheck_top_tb__DOT__gfpga_pad_io_PAD__strong 
                                                            >> 8U))) 
                                           != (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__REF_DUT__DOT__q__05b4__05d));
                        vlSelfRef.__Vnontrivs.__VNbaGlobalQueue.enqueue(&__Vclosure);
                    }
                }
            }
            if ((1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__sim_start)))) {
                if (vlSelfRef.counter_autocheck_top_tb__DOT_____05Fconfig_done___05F) {
                    {
                        Vcounter_autocheck_top_tb___VnbaClosureType_2& __Vclosure = vlSelfRef.__Vnontrivs.__VnbaClosurePool_2.allocate();
                        __Vclosure.m_funcp = &Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_20;
                        __Vclosure.val0 = ((1U & (::IData)(
                                                           (vlSelfRef.counter_autocheck_top_tb__DOT__gfpga_pad_io_PAD__strong 
                                                            >> 0x00000013U))) 
                                           != (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__REF_DUT__DOT__q__05b1__05d));
                        vlSelfRef.__Vnontrivs.__VNbaGlobalQueue.enqueue(&__Vclosure);
                    }
                }
            }
        }
    }
    if ((((0x0000010000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        Vcounter_autocheck_top_tb___024root___nba_sequent__TOP__1(vlSelf);
    }
    if ((((0x0000000010000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _nba_sequent__TOP__2
            if ((0x0871U > (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__bit_index))) {
                if ((0x0871U > (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__bit_index))) {
                    {
                        Vcounter_autocheck_top_tb___VnbaClosureType_1& __Vclosure = vlSelfRef.__Vnontrivs.__VnbaClosurePool_1.allocate();
                        __Vclosure.m_funcp = &Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_4;
                        __Vclosure.val0 = (0x00001fffU 
                                           & ((::IData)(1U) 
                                              + (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__bit_index)));
                        vlSelfRef.__Vnontrivs.__VNbaGlobalQueue.enqueue(&__Vclosure);
                    }
                }
            }
            if ((0x0871U > (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__bit_index))) {
                if ((0x0871U > (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__bit_index))) {
                    {
                        Vcounter_autocheck_top_tb___VnbaClosureType_2& __Vclosure = vlSelfRef.__Vnontrivs.__VnbaClosurePool_2.allocate();
                        __Vclosure.m_funcp = &Vcounter_autocheck_top_tb___024root____VnbaClosureFunc_15;
                        __Vclosure.val0 = ((0x0870U 
                                            >= (0x00000fffU 
                                                & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__bit_index))) 
                                           && vlSelfRef.counter_autocheck_top_tb__DOT__bit_mem
                                           [(0x00000fffU 
                                             & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__bit_index))]);
                        vlSelfRef.__Vnontrivs.__VNbaGlobalQueue.enqueue(&__Vclosure);
                    }
                }
            }
            if ((0x0871U <= (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__bit_index))) {
                vlSelfRef.counter_autocheck_top_tb__DOT_____05Fconfig_done___05F = 1U;
            }
        }
    }
    if ((((0x0000004000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _nba_sequent__TOP__3
            vlSelfRef.counter_autocheck_top_tb__DOT__nb_error 
                = (vlSelfRef.counter_autocheck_top_tb__DOT__nb_error 
                   - (::IData)(1U));
        }
    }
    if ((((0x0000000040000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _nba_sequent__TOP__4
            if (VL_UNLIKELY((vlSelfRef.counter_autocheck_top_tb__DOT__q_0___05Fflag))) {
                vlSelfRef.counter_autocheck_top_tb__DOT__nb_error 
                    = ((::IData)(1U) + vlSelfRef.counter_autocheck_top_tb__DOT__nb_error);
                VL_WRITEF_NX("Mismatch on q_0__fpga at time = %t\n",2, 'T',-9
                             , 'D',VL_TIME_UNITED_D(1e+06));
            }
        }
    }
    if ((((0x0000000080000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _nba_sequent__TOP__5
            if (VL_UNLIKELY((vlSelfRef.counter_autocheck_top_tb__DOT__q_1___05Fflag))) {
                vlSelfRef.counter_autocheck_top_tb__DOT__nb_error 
                    = ((::IData)(1U) + vlSelfRef.counter_autocheck_top_tb__DOT__nb_error);
                VL_WRITEF_NX("Mismatch on q_1__fpga at time = %t\n",2, 'T',-9
                             , 'D',VL_TIME_UNITED_D(1e+06));
            }
        }
    }
    if ((((0x0000000100000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _nba_sequent__TOP__6
            if (VL_UNLIKELY((vlSelfRef.counter_autocheck_top_tb__DOT__q_2___05Fflag))) {
                vlSelfRef.counter_autocheck_top_tb__DOT__nb_error 
                    = ((::IData)(1U) + vlSelfRef.counter_autocheck_top_tb__DOT__nb_error);
                VL_WRITEF_NX("Mismatch on q_2__fpga at time = %t\n",2, 'T',-9
                             , 'D',VL_TIME_UNITED_D(1e+06));
            }
        }
    }
    if ((((0x0000000200000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _nba_sequent__TOP__7
            if (VL_UNLIKELY((vlSelfRef.counter_autocheck_top_tb__DOT__q_3___05Fflag))) {
                vlSelfRef.counter_autocheck_top_tb__DOT__nb_error 
                    = ((::IData)(1U) + vlSelfRef.counter_autocheck_top_tb__DOT__nb_error);
                VL_WRITEF_NX("Mismatch on q_3__fpga at time = %t\n",2, 'T',-9
                             , 'D',VL_TIME_UNITED_D(1e+06));
            }
        }
    }
    if ((((0x0000000400000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _nba_sequent__TOP__8
            if (VL_UNLIKELY((vlSelfRef.counter_autocheck_top_tb__DOT__q_4___05Fflag))) {
                vlSelfRef.counter_autocheck_top_tb__DOT__nb_error 
                    = ((::IData)(1U) + vlSelfRef.counter_autocheck_top_tb__DOT__nb_error);
                VL_WRITEF_NX("Mismatch on q_4__fpga at time = %t\n",2, 'T',-9
                             , 'D',VL_TIME_UNITED_D(1e+06));
            }
        }
    }
    if ((((0x0000000800000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _nba_sequent__TOP__9
            if (VL_UNLIKELY((vlSelfRef.counter_autocheck_top_tb__DOT__q_5___05Fflag))) {
                vlSelfRef.counter_autocheck_top_tb__DOT__nb_error 
                    = ((::IData)(1U) + vlSelfRef.counter_autocheck_top_tb__DOT__nb_error);
                VL_WRITEF_NX("Mismatch on q_5__fpga at time = %t\n",2, 'T',-9
                             , 'D',VL_TIME_UNITED_D(1e+06));
            }
        }
    }
    if ((((0x0000001000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _nba_sequent__TOP__10
            if (VL_UNLIKELY((vlSelfRef.counter_autocheck_top_tb__DOT__q_6___05Fflag))) {
                vlSelfRef.counter_autocheck_top_tb__DOT__nb_error 
                    = ((::IData)(1U) + vlSelfRef.counter_autocheck_top_tb__DOT__nb_error);
                VL_WRITEF_NX("Mismatch on q_6__fpga at time = %t\n",2, 'T',-9
                             , 'D',VL_TIME_UNITED_D(1e+06));
            }
        }
    }
    if ((((0x0000002000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _nba_sequent__TOP__11
            if (VL_UNLIKELY((vlSelfRef.counter_autocheck_top_tb__DOT__q_7___05Fflag))) {
                vlSelfRef.counter_autocheck_top_tb__DOT__nb_error 
                    = ((::IData)(1U) + vlSelfRef.counter_autocheck_top_tb__DOT__nb_error);
                VL_WRITEF_NX("Mismatch on q_7__fpga at time = %t\n",2, 'T',-9
                             , 'D',VL_TIME_UNITED_D(1e+06));
            }
        }
    }
    if ((((0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        Vcounter_autocheck_top_tb___024root___nba_sequent__TOP__12(vlSelf);
        Vcounter_autocheck_top_tb___024root___nba_comb__TOP__0(vlSelf);
    }
    if ((((0x0000140010000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_comb__TOP__0
            vlSelfRef.counter_autocheck_top_tb__DOT_____05Fop_clock___05F 
                = ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT_____05Fconfig_done___05F) 
                   & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT_____05Fop_clock___05F_reg___05F));
            vlSelfRef.counter_autocheck_top_tb__DOT__gfpga_pad_io_PAD__strong__out31 
                = ((0xffffffffffefffffULL & vlSelfRef.counter_autocheck_top_tb__DOT__gfpga_pad_io_PAD__strong__out31) 
                   | ((::QData)((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT_____05Fop_clock___05F)) 
                      << 0x00000014U));
        }
    }
    if ((((0x0000018000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        Vcounter_autocheck_top_tb___024root___nba_comb__TOP__2(vlSelf);
    }
    if ((((0x0000008000000100ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__132
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out15 
                = ((0xfeU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out15)) 
                   | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_0___05F1___DOT__mux_right_ipin_7__DOT__INVTX1_6___DOT__Y) 
                      & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__logical_tile_io_mode_io___05F7__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)));
        }
    }
    if ((((0x0000008000000200ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__133
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out14 
                = ((0xfdU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out14)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_0___05F1___DOT__mux_right_ipin_6__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__logical_tile_io_mode_io___05F6__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 1U));
        }
    }
    if ((((0x0000008000000400ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__134
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out11 
                = ((0xefU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out11)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_0___05F1___DOT__mux_right_ipin_3__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__logical_tile_io_mode_io___05F3__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 4U));
        }
    }
    if ((((0x0000008000000800ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__135
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out10 
                = ((0xdfU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out10)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_0___05F1___DOT__mux_right_ipin_2__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__logical_tile_io_mode_io___05F2__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 5U));
        }
    }
    if ((((0x0000008000000010ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__128
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out15 
                = ((0xfeU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out15)) 
                   | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_0___05F2___DOT__mux_right_ipin_7__DOT__INVTX1_6___DOT__Y) 
                      & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__logical_tile_io_mode_io___05F7__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)));
        }
    }
    if ((((0x0000008000000020ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__129
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out14 
                = ((0xfdU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out14)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_0___05F2___DOT__mux_right_ipin_6__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__logical_tile_io_mode_io___05F6__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 1U));
        }
    }
    if ((((0x0000008000000040ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__130
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out11 
                = ((0xefU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out11)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_0___05F2___DOT__mux_right_ipin_3__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__logical_tile_io_mode_io___05F3__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 4U));
        }
    }
    if ((((0x0000008000000080ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__131
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out10 
                = ((0xdfU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out10)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_0___05F2___DOT__mux_right_ipin_2__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__logical_tile_io_mode_io___05F2__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 5U));
        }
    }
    if ((((0x0000008000000001ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__124
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out13 
                = ((0xfbU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out13)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F2___DOT__mux_bottom_ipin_5__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 2U));
        }
    }
    if ((((0x0000008000000002ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__125
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out12 
                = ((0xf7U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out12)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F2___DOT__mux_bottom_ipin_4__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 3U));
        }
    }
    if ((((0x0000008000000004ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__126
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out9 
                = ((0xbfU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out9)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F2___DOT__mux_bottom_ipin_1__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 6U));
        }
    }
    if ((((0x0000008000000008ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__127
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out8 
                = ((0x7fU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out8)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F2___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 7U));
        }
    }
    if ((((0x1000000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__120
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out13 
                = ((0xfbU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out13)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_2___05F2___DOT__mux_bottom_ipin_5__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 2U));
        }
    }
    if ((((0x2000000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__121
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out12 
                = ((0xf7U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out12)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_2___05F2___DOT__mux_bottom_ipin_4__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 3U));
        }
    }
    if ((((0x4000000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__122
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out9 
                = ((0xbfU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out9)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_2___05F2___DOT__mux_bottom_ipin_1__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 6U));
        }
    }
    if ((((0x8000000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__123
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out8 
                = ((0x7fU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out8)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_2___05F2___DOT__mux_bottom_ipin_0__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 7U));
        }
    }
    if ((((0x0010000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__112
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out13 
                = ((0xfbU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out13)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_2___05F2___DOT__mux_left_ipin_5__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 2U));
        }
    }
    if ((((0x0020000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__113
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out12 
                = ((0xf7U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out12)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_2___05F2___DOT__mux_left_ipin_4__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 3U));
        }
    }
    if ((((0x0040000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__114
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out9 
                = ((0xbfU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out9)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_2___05F2___DOT__mux_left_ipin_1__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 6U));
        }
    }
    if ((((0x0080000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__115
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out8 
                = ((0x7fU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out8)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_2___05F2___DOT__mux_left_ipin_0__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 7U));
        }
    }
    if ((((0x0100000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__116
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out13 
                = ((0xfbU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out13)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_2___05F1___DOT__mux_left_ipin_5__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 2U));
        }
    }
    if ((((0x0200000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__117
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out12 
                = ((0xf7U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out12)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_2___05F1___DOT__mux_left_ipin_4__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 3U));
        }
    }
    if ((((0x0400000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__118
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out9 
                = ((0xbfU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out9)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_2___05F1___DOT__mux_left_ipin_1__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 6U));
        }
    }
    if ((((0x0800000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__119
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out8 
                = ((0x7fU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out8)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cby_2___05F1___DOT__mux_left_ipin_0__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 7U));
        }
    }
    if ((((0x0000008000001000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__136
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out15 
                = ((0xfeU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out15)) 
                   | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F7__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                      & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_2___05F0___DOT__mux_top_ipin_7__DOT__INVTX1_6___DOT__Y)));
        }
    }
    if ((((0x0000008000002000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__137
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out14 
                = ((0xfdU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out14)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_2___05F0___DOT__mux_top_ipin_6__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F6__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 1U));
        }
    }
    if ((((0x0000008000004000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__138
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out13 
                = ((0xfbU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out13)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_2___05F0___DOT__mux_top_ipin_5__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 2U));
        }
    }
    if ((((0x0000008000008000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__139
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out12 
                = ((0xf7U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out12)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_2___05F0___DOT__mux_top_ipin_4__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 3U));
        }
    }
    if ((((0x0000008000010000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__140
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out11 
                = ((0xefU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out11)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_2___05F0___DOT__mux_top_ipin_3__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F3__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 4U));
        }
    }
    if ((((0x0000008000020000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__141
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out10 
                = ((0xdfU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out10)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_2___05F0___DOT__mux_top_ipin_2__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F2__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 5U));
        }
    }
    if ((((0x0000008000040000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__142
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out9 
                = ((0xbfU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out9)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_2___05F0___DOT__mux_top_ipin_1__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 6U));
        }
    }
    if ((((0x0000008000080000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__143
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out8 
                = ((0x7fU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out8)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_2___05F0___DOT__mux_top_ipin_0__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 7U));
        }
    }
    if ((((0x0000008000100000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__144
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out15 
                = ((0xfeU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out15)) 
                   | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_7__DOT__INVTX1_6___DOT__Y) 
                      & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F7__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)));
        }
    }
    if ((((0x0000008000200000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__145
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out14 
                = ((0xfdU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out14)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_6__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F6__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 1U));
        }
    }
    if ((((0x0000008000400000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__146
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out13 
                = ((0xfbU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out13)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_5__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 2U));
        }
    }
    if ((((0x0000008000800000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__147
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out12 
                = ((0xf7U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out12)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_4__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 3U));
        }
    }
    if ((((0x0000008001000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__148
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out11 
                = ((0xefU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out11)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_3__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F3__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 4U));
        }
    }
    if ((((0x0000008002000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__149
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out10 
                = ((0xdfU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out10)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_2__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F2__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 5U));
        }
    }
    if ((((0x0000008004000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__150
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out9 
                = ((0xbfU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out9)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_1__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 6U));
        }
    }
    if ((((0x0000008008000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_hybrid__TOP__151
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out8 
                = ((0x7fU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out8)) 
                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__cbx_1___05F0___DOT__mux_top_ipin_0__DOT__INVTX1_6___DOT__Y) 
                       & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out)) 
                      << 7U));
        }
    }
    if ((((0x0000020030000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _nba_sequent__TOP__13
            vlSelfRef.__Vnontrivs.__VNbaGlobalQueue.commit(vlSymsp);
            vlSelfRef.counter_autocheck_top_tb__DOT__gfpga_pad_io_PAD__strong__out32 
                = ((0xffffffffff7fffffULL & vlSelfRef.counter_autocheck_top_tb__DOT__gfpga_pad_io_PAD__strong__out32) 
                   | ((::QData)((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__rst_shared_input)) 
                      << 0x00000017U));
        }
    }
    if ((((0x0000018000000f00ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_comb__TOP__119
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out14 
                = ((0xffffffffffff00ffULL & vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out14) 
                   | ((::QData)((::IData)((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out8) 
                                            & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                               << 7U)) 
                                           | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out9) 
                                               & (::IData)(
                                                           ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                            << 6U))) 
                                              | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out10) 
                                                  & (::IData)(
                                                              ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__logical_tile_io_mode_io___05F2__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                               << 5U))) 
                                                 | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out11) 
                                                     & (::IData)(
                                                                 ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__logical_tile_io_mode_io___05F3__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                  << 4U))) 
                                                    | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out12) 
                                                        & (::IData)(
                                                                    ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                     << 3U))) 
                                                       | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out13) 
                                                           & (::IData)(
                                                                       ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                        << 2U))) 
                                                          | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out14) 
                                                              & (::IData)(
                                                                          ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__logical_tile_io_mode_io___05F6__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                           << 1U))) 
                                                             | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__gfpga_pad_io_PAD__out__strong__out15) 
                                                                & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F1___DOT__logical_tile_io_mode_io___05F7__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out))))))))))) 
                      << 8U));
        }
    }
    if ((((0x00000080000000f0ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_comb__TOP__65
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out15 
                = ((0xffffffffffffff00ULL & vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out15) 
                   | (::IData)((::IData)((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out8) 
                                           & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                              << 7U)) 
                                          | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out9) 
                                              & (::IData)(
                                                          ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                           << 6U))) 
                                             | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out10) 
                                                 & (::IData)(
                                                             ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__logical_tile_io_mode_io___05F2__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                              << 5U))) 
                                                | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out11) 
                                                    & (::IData)(
                                                                ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__logical_tile_io_mode_io___05F3__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                 << 4U))) 
                                                   | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out12) 
                                                       & (::IData)(
                                                                   ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                    << 3U))) 
                                                      | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out13) 
                                                          & (::IData)(
                                                                      ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                       << 2U))) 
                                                         | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out14) 
                                                             & (::IData)(
                                                                         ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__logical_tile_io_mode_io___05F6__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                          << 1U))) 
                                                            | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__gfpga_pad_io_PAD__out__strong__out15) 
                                                               & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_left_0___05F2___DOT__logical_tile_io_mode_io___05F7__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out))))))))))));
        }
    }
    if ((((0x000000800000000fULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_comb__TOP__69
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out8 
                = ((0x00ffffffffffffffULL & vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out8) 
                   | ((::QData)((::IData)((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out8) 
                                            & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                               << 7U)) 
                                           | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out9) 
                                               & (::IData)(
                                                           ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                            << 6U))) 
                                              | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out10) 
                                                  & (::IData)(
                                                              ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__logical_tile_io_mode_io___05F2__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                               << 5U))) 
                                                 | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out11) 
                                                     & (::IData)(
                                                                 ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__logical_tile_io_mode_io___05F3__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                  << 4U))) 
                                                    | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out12) 
                                                        & (::IData)(
                                                                    ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                     << 3U))) 
                                                       | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out13) 
                                                           & (::IData)(
                                                                       ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                        << 2U))) 
                                                          | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out14) 
                                                              & (::IData)(
                                                                          ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__logical_tile_io_mode_io___05F6__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                           << 1U))) 
                                                             | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__gfpga_pad_io_PAD__out__strong__out15) 
                                                                & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_1___05F3___DOT__logical_tile_io_mode_io___05F7__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out))))))))))) 
                      << 0x00000038U));
        }
    }
    if ((((0xf000000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_comb__TOP__70
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out9 
                = ((0xff00ffffffffffffULL & vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out9) 
                   | ((::QData)((::IData)((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out8) 
                                            & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                               << 7U)) 
                                           | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out9) 
                                               & (::IData)(
                                                           ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                            << 6U))) 
                                              | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out10) 
                                                  & (::IData)(
                                                              ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__logical_tile_io_mode_io___05F2__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                               << 5U))) 
                                                 | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out11) 
                                                     & (::IData)(
                                                                 ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__logical_tile_io_mode_io___05F3__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                  << 4U))) 
                                                    | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out12) 
                                                        & (::IData)(
                                                                    ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                     << 3U))) 
                                                       | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out13) 
                                                           & (::IData)(
                                                                       ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                        << 2U))) 
                                                          | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out14) 
                                                              & (::IData)(
                                                                          ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__logical_tile_io_mode_io___05F6__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                           << 1U))) 
                                                             | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__gfpga_pad_io_PAD__out__strong__out15) 
                                                                & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_top_2___05F3___DOT__logical_tile_io_mode_io___05F7__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out))))))))))) 
                      << 0x00000030U));
        }
    }
    if ((((0x00f0000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_comb__TOP__66
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out10 
                = ((0xffff00ffffffffffULL & vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out10) 
                   | ((::QData)((::IData)((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out8) 
                                            & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                               << 7U)) 
                                           | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out9) 
                                               & (::IData)(
                                                           ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                            << 6U))) 
                                              | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out10) 
                                                  & (::IData)(
                                                              ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__logical_tile_io_mode_io___05F2__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                               << 5U))) 
                                                 | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out11) 
                                                     & (::IData)(
                                                                 ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__logical_tile_io_mode_io___05F3__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                  << 4U))) 
                                                    | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out12) 
                                                        & (::IData)(
                                                                    ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                     << 3U))) 
                                                       | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out13) 
                                                           & (::IData)(
                                                                       ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                        << 2U))) 
                                                          | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out14) 
                                                              & (::IData)(
                                                                          ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__logical_tile_io_mode_io___05F6__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                           << 1U))) 
                                                             | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__gfpga_pad_io_PAD__out__strong__out15) 
                                                                & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F2___DOT__logical_tile_io_mode_io___05F7__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out))))))))))) 
                      << 0x00000028U));
        }
    }
    if ((((0x0f00000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x0000008000000000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_comb__TOP__68
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out11 
                = ((0xffffff00ffffffffULL & vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out11) 
                   | ((::QData)((::IData)((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out8) 
                                            & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                               << 7U)) 
                                           | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out9) 
                                               & (::IData)(
                                                           ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                            << 6U))) 
                                              | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out10) 
                                                  & (::IData)(
                                                              ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__logical_tile_io_mode_io___05F2__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                               << 5U))) 
                                                 | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out11) 
                                                     & (::IData)(
                                                                 ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__logical_tile_io_mode_io___05F3__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                  << 4U))) 
                                                    | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out12) 
                                                        & (::IData)(
                                                                    ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                     << 3U))) 
                                                       | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out13) 
                                                           & (::IData)(
                                                                       ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                        << 2U))) 
                                                          | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out14) 
                                                              & (::IData)(
                                                                          ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__logical_tile_io_mode_io___05F6__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                           << 1U))) 
                                                             | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__gfpga_pad_io_PAD__out__strong__out15) 
                                                                & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_right_3___05F1___DOT__logical_tile_io_mode_io___05F7__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out))))))))))) 
                      << 0x00000020U));
        }
    }
    if ((((0x00000080000ff000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_comb__TOP__61
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out12 
                = ((0xffffffff00ffffffULL & vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out12) 
                   | ((::QData)((::IData)((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out8) 
                                            & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                               << 7U)) 
                                           | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out9) 
                                               & (::IData)(
                                                           ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                            << 6U))) 
                                              | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out10) 
                                                  & (::IData)(
                                                              ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F2__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                               << 5U))) 
                                                 | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out11) 
                                                     & (::IData)(
                                                                 ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F3__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                  << 4U))) 
                                                    | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out12) 
                                                        & (::IData)(
                                                                    ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                     << 3U))) 
                                                       | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out13) 
                                                           & (::IData)(
                                                                       ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                        << 2U))) 
                                                          | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out14) 
                                                              & (::IData)(
                                                                          ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F6__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                           << 1U))) 
                                                             | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__gfpga_pad_io_PAD__out__strong__out15) 
                                                                & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_2___05F0___DOT__logical_tile_io_mode_io___05F7__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out))))))))))) 
                      << 0x00000018U));
        }
    }
    if ((((0x000000800ff00000ULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Body
            // Inlined CFunc: _act_comb__TOP__62
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out13 
                = ((0xffffffffff00ffffULL & vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__gfpga_pad_io_PAD__out__strong__out13) 
                   | ((::QData)((::IData)((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out8) 
                                            & ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F0__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                               << 7U)) 
                                           | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out9) 
                                               & (::IData)(
                                                           ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F1__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                            << 6U))) 
                                              | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out10) 
                                                  & (::IData)(
                                                              ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F2__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                               << 5U))) 
                                                 | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out11) 
                                                     & (::IData)(
                                                                 ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F3__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                  << 4U))) 
                                                    | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out12) 
                                                        & (::IData)(
                                                                    ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F4__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                     << 3U))) 
                                                       | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out13) 
                                                           & (::IData)(
                                                                       ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F5__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                        << 2U))) 
                                                          | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out14) 
                                                              & (::IData)(
                                                                          ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F6__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out) 
                                                                           << 1U))) 
                                                             | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__gfpga_pad_io_PAD__out__strong__out15) 
                                                                & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_io_bottom_1___05F0___DOT__logical_tile_io_mode_io___05F7__DOT__logical_tile_io_mode_physical___05Fiopad_0__DOT__io_ccff_rram_mem__DOT__ccff_rram_0___DOT__mem_out))))))))))) 
                      << 0x00000010U));
        }
    }
    if ((((0xfff0000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x000017803fffffffULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        Vcounter_autocheck_top_tb___024root___nba_comb__TOP__11(vlSelf);
    }
    if ((((0xfff4000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x000017803fffffffULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        Vcounter_autocheck_top_tb___024root___nba_hybrid__TOP__40(vlSelf);
    }
    if ((((0xfff8000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x000017803fffffffULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        {
            // Locals
            ::SData/*8:0*/ __Vinline_0__nba_hybrid__TOP__41_counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__chanx_right_out;
            // Body
            __Vinline_0__nba_hybrid__TOP__41_counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__chanx_right_out = 0;
            // Inlined CFunc: _nba_hybrid__TOP__41
            __Vinline_0__nba_hybrid__TOP__41_counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__chanx_right_out 
                = ((((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_right_track_0__DOT__INVTX1_2___DOT__Y) 
                       << 4U) | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_right_track_2__DOT__INVTX1_2___DOT__Y) 
                                  << 3U) | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_right_track_4__DOT__INVTX1_2___DOT__Y) 
                                            << 2U))) 
                     | (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_right_track_6__DOT__INVTX1_2___DOT__Y) 
                         << 1U) | (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_right_track_8__DOT__INVTX1_2___DOT__Y))) 
                    << 4U) | ((((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_right_track_10__DOT__INVTX1_2___DOT__Y) 
                                << 3U) | ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_right_track_12__DOT__INVTX1_2___DOT__Y) 
                                          << 2U)) | 
                              (((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_right_track_14__DOT__INVTX1_2___DOT__Y) 
                                << 1U) | (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__mux_right_track_16__DOT__INVTX1_2___DOT__Y))));
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_right_out 
                = ((0x011fU & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_right_out)) 
                   | (0x000000e0U & ((::IData)(__Vinline_0__nba_hybrid__TOP__41_counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__chanx_right_out) 
                                     >> 1U)));
            vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_right_out 
                = ((0x01f1U & (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_1___05F0___DOT__chanx_right_out)) 
                   | (0x0000000eU & ((::IData)(__Vinline_0__nba_hybrid__TOP__41_counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__sb_0___05F0___DOT__chanx_right_out) 
                                     >> 1U)));
        }
    }
    if ((((0xfffc000000000000ULL & vlSelfRef.__VnbaTriggered[1U])
                | (0x000017803fffffffULL & vlSelfRef.__VnbaTriggered[2U])) != 0ULL)) {
        Vcounter_autocheck_top_tb___024root___act_comb__TOP__157(vlSelf);
    }
}

void Vcounter_autocheck_top_tb___024root___timing_ready(Vcounter_autocheck_top_tb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vcounter_autocheck_top_tb___024root___timing_ready\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    if ((((0x0000080000000000ULL & vlSelfRef.__VactTriggered[2U])) != 0ULL)) {
        vlSelfRef.__Vnontrivs.__VtrigSched_h8c5fa586__0.ready(
                                                              "@( counter_autocheck_top_tb.__config_done__)");
    }
    if ((((0x0000100000000000ULL & vlSelfRef.__VactTriggered[2U])) != 0ULL)) {
        vlSelfRef.__Vnontrivs.__VtrigSched_h242b2bc0__0.ready(
                                                              "@( (~ counter_autocheck_top_tb.__greset__))");
    }
}

void Vcounter_autocheck_top_tb___024root___timing_resume(Vcounter_autocheck_top_tb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vcounter_autocheck_top_tb___024root___timing_resume\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.__Vnontrivs.__VtrigSched_h8c5fa586__0.moveToResumeQueue(
                                                                      "@( counter_autocheck_top_tb.__config_done__)");
    vlSelfRef.__Vnontrivs.__VtrigSched_h242b2bc0__0.moveToResumeQueue(
                                                                      "@( (~ counter_autocheck_top_tb.__greset__))");
    vlSelfRef.__Vnontrivs.__VtrigSched_h8c5fa586__0.resume(
                                                           "@( counter_autocheck_top_tb.__config_done__)");
    vlSelfRef.__Vnontrivs.__VtrigSched_h242b2bc0__0.resume(
                                                           "@( (~ counter_autocheck_top_tb.__greset__))");
    if ((((0x0000040000000000ULL & vlSelfRef.__VactTriggered[2U])) != 0ULL)) {
        vlSelfRef.__Vnontrivs.__VdlySched.resume();
    }
}

void Vcounter_autocheck_top_tb___024root___trigger_orInto__act_vec_vec(::VlUnpacked<::QData/*63:0*/, 3> &out, const ::VlUnpacked<::QData/*63:0*/, 3> &in) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vcounter_autocheck_top_tb___024root___trigger_orInto__act_vec_vec\n"); );
    // Locals
    ::IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        out[n] = (out[n] | in[n]);
        n = ((::IData)(1U) + n);
    } while ((2U >= n));
}

void Vcounter_autocheck_top_tb___024root___trigger_clear__act(::VlUnpacked<::QData/*63:0*/, 3> &out) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vcounter_autocheck_top_tb___024root___trigger_clear__act\n"); );
    // Locals
    ::IData/*31:0*/ n;
    // Body
    n = 0U;
    do {
        out[n] = 0ULL;
        n = ((::IData)(1U) + n);
    } while ((3U > n));
}

void Vcounter_autocheck_top_tb___024root____VbeforeTrig_h8c5fa586__0(Vcounter_autocheck_top_tb___024root* vlSelf, const char* __VeventDescription) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vcounter_autocheck_top_tb___024root____VbeforeTrig_h8c5fa586__0\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::VlUnpacked<::QData/*63:0*/, 3> __VTmp;
    // Body
    __VTmp[0U] = 0ULL;
    __VTmp[1U] = 0ULL;
    __VTmp[2U] = ((::QData)((::IData)((((::IData)((
                                                   ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT_____05Fconfig_done___05F) 
                                                    != (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__counter_autocheck_top_tb__DOT_____05Fconfig_done___05F__0)) 
                                                   << 3U)) 
                                        << 8U) | ((::IData)(
                                                            ((::IData)(vlSelfRef.counter_autocheck_top_tb__DOT_____05Fconfig_done___05F) 
                                                             & (~ (::IData)(vlSelfRef.__Vtrigprevexpr___TOP__counter_autocheck_top_tb__DOT_____05Fconfig_done___05F__0)))) 
                                                  << 6U)))) 
                  << 0x00000020U);
    vlSelfRef.__Vtrigprevexpr___TOP__counter_autocheck_top_tb__DOT_____05Fconfig_done___05F__0 
        = vlSelfRef.counter_autocheck_top_tb__DOT_____05Fconfig_done___05F;
    if ((0x0000080000000000ULL & __VTmp[2U])) {
        vlSelfRef.__Vnontrivs.__VtrigSched_h8c5fa586__0.ready(__VeventDescription);
    }
    vlSelfRef.__VactTriggeredAcc[2U] = (vlSelfRef.__VactTriggeredAcc[2U] 
                                        | __VTmp[2U]);
}

void Vcounter_autocheck_top_tb___024root____VbeforeTrig_h242b2bc0__0(Vcounter_autocheck_top_tb___024root* vlSelf, const char* __VeventDescription) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vcounter_autocheck_top_tb___024root____VbeforeTrig_h242b2bc0__0\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Locals
    ::VlUnpacked<::QData/*63:0*/, 3> __VTmp;
    ::CData/*0:0*/ __Vtrigprevexpr_h6007ad0f__0;
    // Body
    __Vtrigprevexpr_h6007ad0f__0 = 0;
    __Vtrigprevexpr_h6007ad0f__0 = (1U & (~ (::IData)(vlSelfRef.counter_autocheck_top_tb__DOT_____05Fgreset___05F)));
    __VTmp[0U] = 0ULL;
    __VTmp[1U] = 0ULL;
    __VTmp[2U] = ((::QData)((::IData)(((::IData)(((::IData)(__Vtrigprevexpr_h6007ad0f__0) 
                                                  != (::IData)(vlSelfRef.__Vtrigprevexpr_h6007ad0f__1))) 
                                       << 0x0000000cU))) 
                  << 0x00000020U);
    vlSelfRef.__Vtrigprevexpr_h6007ad0f__1 = __Vtrigprevexpr_h6007ad0f__0;
    if ((0x0000100000000000ULL & __VTmp[2U])) {
        vlSelfRef.__Vnontrivs.__VtrigSched_h242b2bc0__0.ready(__VeventDescription);
    }
    vlSelfRef.__VactTriggeredAcc[2U] = (vlSelfRef.__VactTriggeredAcc[2U] 
                                        | __VTmp[2U]);
}

#ifdef VL_DEBUG
void Vcounter_autocheck_top_tb___024root___eval_debug_assertions(Vcounter_autocheck_top_tb___024root* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+    Vcounter_autocheck_top_tb___024root___eval_debug_assertions\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
}
#endif  // VL_DEBUG
