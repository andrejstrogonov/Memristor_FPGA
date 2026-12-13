# syntax=docker/dockerfile:1.7
# AlmaLinux 10 Minimal (el10, glibc 2.39): UBI 10.2 вычистил из appstream часть
# devel-пакетов (flex, ccache), которые нужны сборке OpenFPGA. Alma даёт полный
# el10 AppStream/CRB, а EPEL — iverilog и ccache.
ARG BASE_IMAGE=almalinux:10-minimal

# Independent build dependency branch.
# CRB включён (gtest-devel, eigen3-devel и др.); ccache — из EPEL.
FROM ${BASE_IMAGE} AS build-deps
RUN sed -i '0,/^enabled=0/s/^enabled=0/enabled=1/' /etc/yum.repos.d/almalinux-crb.repo \
    && rpm -Uvh https://dl.fedoraproject.org/pub/epel/epel-release-latest-10.noarch.rpm \
    && microdnf install -y --setopt=install_weak_deps=0 \
      gcc gcc-c++ make cmake ninja-build ccache patch git perl pkgconf-pkg-config \
      autoconf automake tcl-devel tk-devel flex bison gawk wget curl ca-certificates \
      swig gtest-devel boost-devel libevent-devel json-c-devel \
      readline-devel tbb-devel libffi-devel zlib-devel eigen3-devel libxml2-devel \
      python3 python3-pip \
    && microdnf clean all
ENV CCACHE_DIR=/ccache CCACHE_MAXSIZE=5G CCACHE_COMPILERCHECK=content

# capnproto is shipped in RHEL 10 CRB, which is not enabled in UBI Minimal;
# build its pinned upstream release locally instead of mixing system repos.
FROM build-deps AS capnproto
ARG CAPNPROTO_VERSION=0.9.2
RUN git clone --depth 1 --branch "v${CAPNPROTO_VERSION}" \
      https://github.com/capnproto/capnproto.git /tmp/capnproto \
    && cmake -S /tmp/capnproto/c++ -B /tmp/capnproto-build \
      -DBUILD_TESTING=OFF -DWITH_OPENSSL=OFF \
    && cmake --build /tmp/capnproto-build -j "$(nproc)" \
    && cmake --install /tmp/capnproto-build

# Source checkout runs independently of compiler setup.
FROM ${BASE_IMAGE} AS ofsrc
ARG OF_REPO=https://github.com/lnis-uofu/OpenFPGA.git
ARG OF_REF=d8714f067
RUN microdnf install -y --setopt=install_weak_deps=0 git ca-certificates \
    && microdnf clean all
RUN git clone --filter=blob:none "${OF_REPO}" /opt/openfpga \
    && cd /opt/openfpga \
    && git checkout "${OF_REF}" \
    && git submodule update --init --recursive --depth 1

# Rust-раннер и web-форма задач (ofrunner + conductor) — независимая стадия,
# BuildKit собирает её параллельно build-deps/ofsrc. Заменяют python-скрипты
# run_fpga_task.py и run_fpga_flow.py: единые нативные бинарники, без Python.
FROM rust:1.85-slim AS runner-build
RUN apt-get update && apt-get install -y --no-install-recommends gcc && rm -rf /var/lib/apt/lists/*
WORKDIR /src/runner
COPY runner/ ./
RUN cargo build --release

# Independent minimal glibc runtime branch.
# Двухэтапная верификация требует ОБА симулятора:
#  - iverilog (Icarus): малые сетки, строгие X/Z-проверки (4-state логика);
#  - verilator 5: крупные сетки, высокая скорость, длинные последовательности.
# Оба — из EPEL.
FROM ${BASE_IMAGE} AS runtime-base
RUN rpm -Uvh https://dl.fedoraproject.org/pub/epel/epel-release-latest-10.noarch.rpm \
    && microdnf install -y --setopt=install_weak_deps=0 \
      bash ca-certificates git perl python3 python3-pip tcl tk tbb iverilog verilator \
    && microdnf clean all
WORKDIR /opt/openfpga

FROM capnproto AS patched-source
WORKDIR /opt/openfpga
COPY --from=ofsrc /opt/openfpga ./
COPY patches/role1_run031.patch /tmp/rram_mux.patch
COPY patches/role2_verilator_embed.patch /tmp/verilator_embed.patch
COPY patches/role3_dump_rram_mux_memories.patch /tmp/dump_rram_mem.patch
COPY patches/role4_fix_rram_prog_ports.patch /tmp/fix_rram_prog_ports.patch
RUN patch -p1 --quiet < /tmp/rram_mux.patch \
    && patch -p1 --quiet < /tmp/verilator_embed.patch \
    && patch -p1 --quiet < /tmp/dump_rram_mem.patch \
    && patch -p1 --quiet < /tmp/fix_rram_prog_ports.patch

FROM patched-source AS compile
RUN --mount=type=cache,target=/ccache,sharing=locked \
    cmake -G Ninja -S . -B build -DCMAKE_BUILD_TYPE=release \
      -DCMAKE_C_COMPILER_LAUNCHER=ccache -DCMAKE_CXX_COMPILER_LAUNCHER=ccache \
    && cmake --build build --parallel "$(nproc)" \
    && find build -name '*.o' -delete \
    && rm -rf build/CMakeFiles

# Extract only the glibc shared-library closure used by built executables.
# /lib64 и /lib — симлинки на /usr/lib64 и /usr/lib (el10); нормализуем пути,
# иначе COPY дерева в / упирается в симлинк-каталог.
FROM compile AS glibc-runtime-libs
RUN set -eu; mkdir -p /glibc-libs; \
    find build -type f -executable -print | while IFS= read -r bin; do \
      ldd "$bin" 2>/dev/null || true; \
    done | awk '$2 == "=>" && $3 ~ /^\// {print $3} $1 ~ /^\// {print $1}' \
    | sed 's|^/lib64/|/usr/lib64/|; s|^/lib/|/usr/lib/|' | sort -u \
    | while read -r lib; do \
        [ -f "$lib" ] || continue; \
        mkdir -p "/glibc-libs$(dirname "$lib")"; \
        cp -L "$lib" "/glibc-libs$lib"; \
      done

# BuildKit compiles OpenFPGA while preparing the minimal runtime base.
FROM runtime-base AS runtime
COPY --from=compile /opt/openfpga/ ./
COPY --from=glibc-runtime-libs /glibc-libs/ /
COPY --from=runner-build /src/runner/target/release/ofrunner /usr/local/bin/ofrunner
COPY --from=runner-build /src/runner/target/release/conductor /usr/local/bin/conductor
COPY rram_1t1r.v rram_ccff.v rram_prog_cells.v /opt/openfpga/openfpga_flow/openfpga_cell_library/verilog/
ENV LD_LIBRARY_PATH=/opt/openfpga/build/yosys:/opt/openfpga/build/openfpga:/lib64:/usr/lib64
RUN --mount=type=cache,target=/root/.cache/pip \
    python3 -m pip install --no-cache-dir -r requirements.txt \
    && find build -type f -executable -exec sh -c \
         'ldd "$1" > /tmp/ldd.out 2>&1 || true; if grep -q "not found" /tmp/ldd.out; then cat /tmp/ldd.out; exit 1; fi' \
         sh {} \;
CMD ["/bin/bash"]
