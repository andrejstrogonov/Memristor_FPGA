# Verilated -*- Makefile -*-
# DESCRIPTION: Verilator output: Make include file with class lists
#
# This file lists generated Verilated files, for including in higher level makefiles.
# See Vcounter_autocheck_top_tb.mk for the caller.

### Switches...
# C11 constructs required?  0/1 (always on now)
VM_C11 = 1
# Coverage output mode?  0/1 (from --coverage)
VM_COVERAGE = 0
# DPI enabled?  0/1
VM_DPI = 0
# Parallel builds?  0/1 (from --output-split)
VM_PARALLEL_BUILDS = 1
# Timing enabled?  0/1
VM_TIMING = 1
# Tracing output mode?  0/1 (from --trace-fst/--trace-saif/--trace-vcd)
VM_TRACE = 0
# Tracing output mode in FST format?  0/1 (from --trace-fst)
VM_TRACE_FST = 0
# Tracing output mode in SAIF format?  0/1 (from --trace-saif)
VM_TRACE_SAIF = 0
# Tracing output mode in VCD format?  0/1 (from --trace-vcd)
VM_TRACE_VCD = 0
# VPI enabled?  0/1 (from --vpi)
VM_VPI = 0

### Object file lists...
# Generated module classes, fast-path, compile with highest optimization
VM_CLASSES_FAST += \
  Vcounter_autocheck_top_tb \
  Vcounter_autocheck_top_tb___024root__0 \
  Vcounter_autocheck_top_tb___024root__1 \
  Vcounter_autocheck_top_tb___024root__2 \
  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem__0 \
  Vcounter_autocheck_top_tb__main \

# Generated module classes, non-fast-path, compile with low/medium optimization
VM_CLASSES_SLOW += \
  Vcounter_autocheck_top_tb__ConstPool__0__Slow \
  Vcounter_autocheck_top_tb___024root__Slow \
  Vcounter_autocheck_top_tb___024root__0__Slow \
  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem__Slow \
  Vcounter_autocheck_top_tb_mux_rram_1level_size14_mem__0__Slow \

# Generated support classes, fast-path, compile with highest optimization
VM_SUPPORT_FAST += \

# Generated support classes, non-fast-path, compile with low/medium optimization
VM_SUPPORT_SLOW += \
  Vcounter_autocheck_top_tb__Syms__Slow \

# Global classes, need linked once per executable, fast-path, compile with highest optimization
VM_GLOBAL_FAST += \
  verilated \
  verilated_timing \
  verilated_threads \

# Global classes, need linked once per executable, non-fast-path, compile with low/medium optimization
VM_GLOBAL_SLOW += \

# Verilated -*- Makefile -*-
