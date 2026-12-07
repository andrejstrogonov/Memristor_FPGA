// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Design implementation internals
// See Vcounter_autocheck_top_tb.h for the primary calling header

#include "Vcounter_autocheck_top_tb__pch.h"

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___eval_initial__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___eval_initial__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.p_set = 0U;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___act_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__0(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___act_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__0\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.p_reset = vlSymsp->vlInst.TOP.counter_autocheck_top_tb__DOT_____05Fgreset___05F;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___act_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__1(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___act_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__1\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.prog_clk = vlSymsp->vlInst.TOP.counter_autocheck_top_tb__DOT_____05Fprog_clock___05F;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_sequent__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__0(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_sequent__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__0\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_rram_13___DOT__mem_out = ((1U & 
                                              (~ (::IData)(vlSelfRef.p_reset))) 
                                             && ((::IData)(vlSelfRef.p_set) 
                                                 || (::IData)(vlSelfRef.__PVT__ccff_rram_12___DOT__mem_out)));
    vlSelfRef.__PVT__ccff_rram_12___DOT__mem_out = 
        ((1U & (~ (::IData)(vlSelfRef.p_reset))) && 
         ((::IData)(vlSelfRef.p_set) || (::IData)(vlSelfRef.__PVT__ccff_rram_11___DOT__mem_out)));
    vlSelfRef.__PVT__ccff_rram_11___DOT__mem_out = 
        ((1U & (~ (::IData)(vlSelfRef.p_reset))) && 
         ((::IData)(vlSelfRef.p_set) || (::IData)(vlSelfRef.__PVT__ccff_rram_10___DOT__mem_out)));
    vlSelfRef.__PVT__ccff_rram_10___DOT__mem_out = 
        ((1U & (~ (::IData)(vlSelfRef.p_reset))) && 
         ((::IData)(vlSelfRef.p_set) || (::IData)(vlSelfRef.__PVT__ccff_rram_9___DOT__mem_out)));
    vlSelfRef.__PVT__ccff_rram_9___DOT__mem_out = (
                                                   (1U 
                                                    & (~ (::IData)(vlSelfRef.p_reset))) 
                                                   && ((::IData)(vlSelfRef.p_set) 
                                                       || (::IData)(vlSelfRef.__PVT__ccff_rram_8___DOT__mem_out)));
    vlSelfRef.__PVT__ccff_rram_8___DOT__mem_out = (
                                                   (1U 
                                                    & (~ (::IData)(vlSelfRef.p_reset))) 
                                                   && ((::IData)(vlSelfRef.p_set) 
                                                       || (::IData)(vlSelfRef.__PVT__ccff_rram_7___DOT__mem_out)));
    vlSelfRef.__PVT__ccff_rram_7___DOT__mem_out = (
                                                   (1U 
                                                    & (~ (::IData)(vlSelfRef.p_reset))) 
                                                   && ((::IData)(vlSelfRef.p_set) 
                                                       || (::IData)(vlSelfRef.__PVT__ccff_rram_6___DOT__mem_out)));
    vlSelfRef.__PVT__ccff_rram_6___DOT__mem_out = (
                                                   (1U 
                                                    & (~ (::IData)(vlSelfRef.p_reset))) 
                                                   && ((::IData)(vlSelfRef.p_set) 
                                                       || (::IData)(vlSelfRef.__PVT__ccff_rram_5___DOT__mem_out)));
    vlSelfRef.__PVT__ccff_rram_5___DOT__mem_out = (
                                                   (1U 
                                                    & (~ (::IData)(vlSelfRef.p_reset))) 
                                                   && ((::IData)(vlSelfRef.p_set) 
                                                       || (::IData)(vlSelfRef.__PVT__ccff_rram_4___DOT__mem_out)));
    vlSelfRef.__PVT__ccff_rram_4___DOT__mem_out = (
                                                   (1U 
                                                    & (~ (::IData)(vlSelfRef.p_reset))) 
                                                   && ((::IData)(vlSelfRef.p_set) 
                                                       || (::IData)(vlSelfRef.__PVT__ccff_rram_3___DOT__mem_out)));
    vlSelfRef.__PVT__ccff_rram_3___DOT__mem_out = (
                                                   (1U 
                                                    & (~ (::IData)(vlSelfRef.p_reset))) 
                                                   && ((::IData)(vlSelfRef.p_set) 
                                                       || (::IData)(vlSelfRef.__PVT__ccff_rram_2___DOT__mem_out)));
    vlSelfRef.__PVT__ccff_rram_2___DOT__mem_out = (
                                                   (1U 
                                                    & (~ (::IData)(vlSelfRef.p_reset))) 
                                                   && ((::IData)(vlSelfRef.p_set) 
                                                       || (::IData)(vlSelfRef.__PVT__ccff_rram_1___DOT__mem_out)));
    vlSelfRef.__PVT__ccff_rram_1___DOT__mem_out = (
                                                   (1U 
                                                    & (~ (::IData)(vlSelfRef.p_reset))) 
                                                   && ((::IData)(vlSelfRef.p_set) 
                                                       || (::IData)(vlSelfRef.__PVT__ccff_rram_0___DOT__mem_out)));
    vlSelfRef.__PVT__ccff_rram_0___DOT__mem_out = (
                                                   (1U 
                                                    & (~ (::IData)(vlSelfRef.p_reset))) 
                                                   && ((::IData)(vlSelfRef.p_set) 
                                                       || (::IData)(vlSelfRef.ccff_head)));
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__0(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__0\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__logical_tile_clb_mode_default___05Ffle_3__DOT__logical_tile_clb_mode_default___05Ffle_mode_n1_lut4___05Fble4_0__DOT__mem_ble4_out_0__DOT__ccff_rram_0___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__0(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__0\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__logical_tile_clb_mode_default___05Ffle_3__DOT__logical_tile_clb_mode_default___05Ffle_mode_n1_lut4___05Fble4_0__DOT__mem_ble4_out_0__DOT__ccff_rram_0___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_3__0(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_3__0\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__0(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__0\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__logical_tile_clb_mode_default___05Ffle_3__DOT__logical_tile_clb_mode_default___05Ffle_mode_n1_lut4___05Fble4_0__DOT__mem_ble4_out_0__DOT__ccff_rram_0___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_3__1(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_3__1\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__0(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0__0\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP.counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__logical_tile_clb_mode_default___05Ffle_3__DOT__logical_tile_clb_mode_default___05Ffle_mode_n1_lut4___05Fble4_0__DOT__mem_ble4_out_0__DOT__ccff_rram_0___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1.ccff_rram_13___DOT__mem_out;
}

void Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_3__2(Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* vlSelf) {
    VL_DEBUG_IF(VL_DBG_MSGF("+                  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem___nba_comb__TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_3__2\n"); );
    Vcounter_autocheck_top_tb__Syms* const __restrict vlSymsp VL_ATTR_UNUSED = vlSelf->vlSymsp;
    auto& vlSelfRef = std::ref(*vlSelf).get();
    // Body
    vlSelfRef.ccff_head = vlSymsp->vlInst.TOP__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2.ccff_rram_13___DOT__mem_out;
}
