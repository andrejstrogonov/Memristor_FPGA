# syntax=docker/dockerfile:1
# ============================================================
# Multi-stage образ Memristor_FPGA:
#   stage "build"   — собирает OpenFPGA из исходников с патчем
#                     генерации RRAM-мультиплексоров (patches/role1_run031.patch)
#   stage "runtime" — берёт официальный runtime-образ и заменяет
#                     бинарники на патченные; добавляет RRAM-ячейки
#                     в библиотеку клеток
#
# Сборка:   docker build -t openfpga-rram:patched .
# Прогон:   docker compose run --rm openfpga bash -c "
#             python3 openfpga_flow/scripts/run_fpga_task.py \
#               /opt/openfpga/openfpga_flow/tasks/memristor_fir --show_thread_logs"
# ============================================================

ARG OF_IMAGE=ghcr.io/lnis-uofu/openfpga-master:latest
# Коммит, из которого собран базовый образ (.TAGGED_COMMIT)
ARG OF_REF=d8714f067

# ---------- Stage 1: сборка патченного OpenFPGA ----------
FROM ubuntu:22.04 AS build
ARG OF_REPO=https://github.com/lnis-uofu/OpenFPGA.git
ARG OF_REF
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
      build-essential cmake ninja-build autoconf automake ccache \
      g++ gcc git perl pkg-config python3 python3-pip \
      libboost-all-dev libevent-dev libjson-c-dev libreadline-dev \
      libtbb-dev libffi-dev zlib1g-dev \
      tcl tcl-dev tk tk-dev \
      flex bison gawk ca-certificates \
      && pip3 install --no-cache-dir "cmake==3.31.6" \
      && rm -rf /var/lib/apt/lists/*

WORKDIR /opt/openfpga
# yosys требует cmake >= 3.28 (pip ставит 3.31), vtr/abc — совместимы с 3.31
RUN git clone --filter=blob:none "${OF_REPO}" . \
      && git checkout "${OF_REF}" \
      && git submodule update --init --recursive --depth 1

# Патч: генерация RRAM-mux модулей (build_memory_modules и др.)
COPY patches/role1_run031.patch /tmp/rram_mux.patch
RUN git apply /tmp/rram_mux.patch

# SWIG (yosys python bindings) и GTest нужны на этапе конфигурирования;
# ставим отдельным слоем, чтобы не инвалидовать кэш клона/сабмодулей
RUN apt-get update && apt-get install -y --no-install-recommends swig libgtest-dev \
      && rm -rf /var/lib/apt/lists/*

RUN cmake -S . -B build -DCMAKE_BUILD_TYPE=release \
      && cmake --build build -j "$(nproc)" \
      && find build -name '*.o' -delete

# ---------- Stage 2: runtime на базе официального образа ----------
FROM ${OF_IMAGE}
# Патченные бинарники (пути внутри build совпадают с базовым образом)
COPY --from=build /opt/openfpga/build/ /opt/openfpga/build/
# RRAM-ячейки в библиотеку клеток, чтобы образ был самодостаточным
COPY rram_1t1r.v rram_ccff.v /opt/openfpga/openfpga_flow/openfpga_cell_library/verilog/
CMD ["/bin/bash"]
