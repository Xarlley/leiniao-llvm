#!/bin/bash
# clean
rm -rf release/llvm ../temp_build
mkdir -p release/llvm  ../temp_build

# build llvm
export install_path=`pwd`/release/llvm
pushd ../temp_build
    cmake -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_CROSSCOMPILING=True \
    -DLLVM_NATIVE_TOOL_DIR=/home/linguoxiong/leinao/llvm-pure/llvm-17.0.1-pure/build-host/bin \
    -DCMAKE_C_COMPILER=/home/linguoxiong/leinao/XuanTie/sourcecodes/xuantie-gnu-toolchain-v2.6.1-xtheadlp64/kmpl/host/bin/riscv64-unknown-linux-gnu-gcc \
    -DCMAKE_CXX_COMPILER=/home/linguoxiong/leinao/XuanTie/sourcecodes/xuantie-gnu-toolchain-v2.6.1-xtheadlp64/kmpl/host/bin/riscv64-unknown-linux-gnu-g++ \
    -DCMAKE_CXX_FLAGS="-march=rv64imafdcxtheadc -mtune=c910 -mabi=lp64d --sysroot=/home/linguoxiong/leinao/XuanTie/sourcecodes/xuantie-gnu-toolchain-v2.6.1-xtheadlp64/kmpl/host/sysroot" \
    -DCMAKE_INSTALL_PREFIX=${install_path} \
    -DLLVM_TARGETS_TO_BUILD="RISCV" \
    -DLLVM_ENABLE_PROJECTS="clang;lld" \
    -DLLVM_DEFAULT_TARGET_TRIPLE="riscv64-unknown-linux-gnu" \
    ../llvm
    ninja -j16
    ninja install
popd
