#!/bin/bash
export llvm_path=$(dirname "$(pwd)")
export install_path=`pwd`/release/llvm_cross
export cc_path=/home/linguoxiong/leinao/hard-emu
sysroot_path="${cc_path}/release/xuantie-gnu-toolchain/sysroot"
# clean
rm -rf release/llvm_cross ../temp_build
mkdir -p release/llvm_cross  ../temp_build
rm -rf ../build_host
mkdir ../build_host

pushd ../build_host
    cmake -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DLLVM_ENABLE_PROJECTS='clang;compiler-rt;lld;clang-tools-extra' \
    ../llvm
    ninja llvm-tblgen clang-tblgen
popd


# build llvm
pushd ../temp_build
    cmake -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CROSSCOMPILING=True \
    -DLLVM_NATIVE_TOOL_DIR=${llvm_path}/build_host/bin \
    -DCMAKE_C_COMPILER=${cc_path}/release/xuantie-gnu-toolchain/bin/riscv64-unknown-linux-gnu-gcc \
    -DCMAKE_CXX_COMPILER=${cc_path}/release/xuantie-gnu-toolchain/bin/riscv64-unknown-linux-gnu-g++ \
    -DCMAKE_CXX_FLAGS="-march=rv64imafdcxtheadc -mtune=c910 -mabi=lp64d --sysroot=${sysroot_path}" \
    -DCMAKE_INSTALL_PREFIX=${install_path} \
    -DLLVM_TARGETS_TO_BUILD="RISCV" \
    -DLLVM_ENABLE_PROJECTS="clang;lld" \
    -DLLVM_DEFAULT_TARGET_TRIPLE="riscv64-unknown-linux-gnu" \
    ../llvm
    ninja -j33
    ninja install
popd
