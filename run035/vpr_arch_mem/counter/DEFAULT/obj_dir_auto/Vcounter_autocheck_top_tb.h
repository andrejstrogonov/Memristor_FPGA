// Verilated -*- C++ -*-
// DESCRIPTION: Verilator output: Primary model header
//
// This header should be included by all source files instantiating the design.
// The class here is then constructed to instantiate the design.
// See the Verilator manual for examples.

#ifndef VERILATED_VCOUNTER_AUTOCHECK_TOP_TB_H_
#define VERILATED_VCOUNTER_AUTOCHECK_TOP_TB_H_  // guard

#include "verilated.h"

class Vcounter_autocheck_top_tb__Syms;
class Vcounter_autocheck_top_tb___024root;
class Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem;


// This class is the main interface to the Verilated model
class alignas(VL_CACHE_LINE_BYTES) Vcounter_autocheck_top_tb VL_NOT_FINAL : public VerilatedModel {
    friend class Vcounter_autocheck_top_tb__Syms;
  private:
    // Symbol table holding complete model state (owned by this class)
    Vcounter_autocheck_top_tb__Syms* const vlSymsp;
    // Evaluation loop
    VerilatedEvalLoop m_evalLoop;

  public:

    // CONSTEXPR CAPABILITIES
    // Verilated with --trace?
    static constexpr bool traceCapable = false;

    // PORTS
    // The application code writes and reads these signals to
    // propagate new values into/out from the Verilated model.

    // CELLS
    // Public to allow access to /* verilator public */ items.
    // Otherwise the application code can consider these internals.
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_2___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F2___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_0_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_1_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_2_in_3;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_0;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_1;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_2;
    Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem* const __PVT__counter_autocheck_top_tb__DOT__FPGA_DUT__DOT__grid_clb_1___05F1___DOT__logical_tile_clb_mode_clb___05F0__DOT__mem_fle_3_in_3;

    // Root instance pointer to allow access to model internals,
    // including inlined /* verilator public_flat_* */ items.
    Vcounter_autocheck_top_tb___024root* const rootp;

    // CONSTRUCTORS
    /// Construct the model; called by application code
    /// If contextp is null, then the model will use the default global context
    /// If name is "", then makes a wrapper with a
    /// single model invisible with respect to DPI scope names.
    explicit Vcounter_autocheck_top_tb(VerilatedContext* contextp, const char* name = "TOP");
    explicit Vcounter_autocheck_top_tb(const char* name = "TOP");
    /// Destroy the model; called (often implicitly) by application code
    virtual ~Vcounter_autocheck_top_tb();
  private:
    VL_UNCOPYABLE(Vcounter_autocheck_top_tb);  ///< Copying not allowed

  protected:
    Vcounter_autocheck_top_tb(VerilatedContext* contextp, const char* name, bool isRoot);

  public:
    // API METHODS
    /// Evaluate the model.  Application must call when inputs change.
    void eval() { eval_step(); }
    /// Evaluate when calling multiple units/models per time step.
    void eval_step();
    /// Evaluate at end of a timestep for tracing, when using eval_step().
    /// Application must call after all eval() and before time changes.
    void eval_end_step() {}
    /// Simulation complete, run final blocks.  Application must call on completion.
    void final();
    /// Are there scheduled events to handle?
    bool eventsPending();
    /// Returns time at next time slot. Aborts if !eventsPending()
    uint64_t nextTimeSlot();
    /// Trace signals in the model; called by application code
    void trace(VerilatedTraceBaseC* tfp, int levels, int options = 0) { contextp()->trace(tfp, levels, options); }
    /// Retrieve name of this model instance (as passed to constructor).
    const char* name() const;

    // Abstract methods from VerilatedModel
    const char* hierName() const override final;
    const char* modelName() const override final;
    unsigned threads() const override final;
    /// Prepare for cloning the model at the process level (e.g. fork in Linux)
    /// Release necessary resources. Called before cloning.
    void prepareClone() const;
    /// Re-init after cloning the model at the process level (e.g. fork in Linux)
    /// Re-allocate necessary resources. Called after cloning.
    void atClone() const;
  private:

    // Internal functions - the model's evaluation entry points
    void evalBegin() override final;
    void evalEnd() override final;
    void evalStatic() override final;
    void evalInitial() override final;
    bool evalStl(bool firstIteration) override final;
    void evalSample() override final;
    bool evalIco(bool firstIteration) override final;
    bool evalAct() override final;
    bool evalInact() override final;
    bool evalNba() override final;
    bool evalObs() override final;
    bool evalReact() override final;
    void evalPostponed() override final;
    void evalFinal() override final;
    void dumpTriggersStl() override final;
    void dumpTriggersIco() override final;
    void dumpTriggersAct() override final;
    void dumpTriggersNba() override final;
    void dumpTriggersObs() override final;
    void dumpTriggersReact() override final;
};

#endif  // guard
