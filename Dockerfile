# syntax=docker/dockerfile:1.7
# ============================================================================
# Multi-stage пайплайн Memristor_FPGA (оркестрируется Jenkinsfile):
#
#   toolchain ─┐   (apt + тулчейн; CPU/IO)
#              ├─► compile ─► runtime (= openfpga-rram:patched)
#   ofsrc     ─┘   (git clone + submodules; сеть)
#
# toolchain и ofsrc — независимые ветки: BuildKit/Jenkins собирают их
# ПАРАЛЛЕЛЬНО (parallel в Jenkinsfile). Повторные сборки быстрые: layer-кэш +
# cache-mount'ы (apt, pip, ccache).
#
# CI:     Jenkinsfile (docker build --target <stage>)
# Локально: docker compose build && docker compose up --wait verify
# ============================================================================
ARG OF_IMAGE=ghcr.io/lnis-uofu/openfpga-master:latest

# ---------- Stage 1a: toolchain (параллельно с ofsrc) ----------
FROM ubuntu:22.04 AS toolchain
ENV DEBIAN_FRONTEND=noninteractive
RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt,sharing=locked \
    apt-get update && apt-get install -y --no-install-recommends \
      build-essential ninja-build ccache patch git perl pkg-config \
      autoconf automake tcl tcl-dev tk tk-dev flex bison gawk wget curl \
      ca-certificates swig libgtest-dev capnproto libcapnp-dev \
      libboost-all-dev libevent-dev libjson-c-dev libreadline-dev \
      libtbb-dev libffi-dev zlib1g-dev \
      python3 python3-pip
# yosys требует cmake >= 3.28 (в jammy — 3.22); pip даёт 3.31 (не 4.x —
# 4.x ломает old-style subprojects)
RUN --mount=type=cache,target=/root/.cache/pip \
    pip3 install "cmake==3.31.6"
ENV CCACHE_DIR=/ccache

# ---------- Stage 1b: исходники OpenFPGA (параллельно с toolchain) ----------
FROM ubuntu:22.04 AS ofsrc
ARG OF_REPO=https://github.com/lnis-uofu/OpenFPGA.git
# коммит, из которого собран официальный runtime-образ (.TAGGED_COMMIT)
ARG OF_REF=d8714f067
RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt,sharing=locked \
    apt-get update && apt-get install -y --no-install-recommends \
      git ca-certificates
RUN git clone --filter=blob:none "${OF_REPO}" /opt/openfpga \
    && cd /opt/openfpga \
    && git checkout "${OF_REF}" \
    && git submodule update --init --recursive --depth 1
# ВАЖНО: .git сабмодулей не удалять — yosys (YosysAbcSubmodule.cmake)
# требует наличие abc/.git на этапе configure.

# ---------- Stage 2: compile (ждет обе ветки) ----------
FROM toolchain AS compile
WORKDIR /opt/openfpga
COPY --from=ofsrc /opt/openfpga ./
# Патч генерации RRAM-mux модулей (в master генерация RRAM-мультиплексоров
# неполная: build_rram_mux_module делает только оболочку -> assert на _mem)
COPY patches/role1_run031.patch /tmp/rram_mux.patch
RUN patch -p1 --quiet < /tmp/rram_mux.patch
RUN --mount=type=cache,target=/ccache \
    cmake -S . -B build -DCMAKE_BUILD_TYPE=release \
      -DCMAKE_C_COMPILER_LAUNCHER=ccache -DCMAKE_CXX_COMPILER_LAUNCHER=ccache \
    && cmake --build build -j "$(nproc)" \
    && find build -name '*.o' -delete \
    && rm -rf build/CMakeFiles

# ---------- Stage 3: runtime = официальный образ + патченные бинарники ----------
FROM ${OF_IMAGE} AS runtime
USER root
# Старый build-каталог сносится целиком: в нём есть symlink'и, конфликтующие
# с каталогами собранного дерева (COPY не может заменить каталог файлом)
RUN rm -rf /opt/openfpga/build
COPY --from=compile /opt/openfpga/build/ /opt/openfpga/build/
# runtime-библиотеки, которых нет в базовом образе (наш билд линкуется с ними)
RUN --mount=type=cache,target=/var/cache/apt,sharing=locked \
    --mount=type=cache,target=/var/lib/apt,sharing=locked \
    apt-get update && apt-get install -y --no-install-recommends libtbb12 libtbbmalloc2
# RRAM-ячейки в библиотеку клеток — образ самодостаточен
COPY rram_1t1r.v rram_ccff.v /opt/openfpga/openfpga_flow/openfpga_cell_library/verilog/
ENV LD_LIBRARY_PATH=/opt/openfpga/build/yosys:/opt/openfpga/build/openfpga
WORKDIR /opt/openfpga
CMD ["/bin/bash"]
