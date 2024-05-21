#!/bin/bash

# clean
rm -rf  release/llvm_host ../build 
mkdir -p  release/llvm_host ../build

# build llvm
export install_path=`pwd`/release/llvm_host
pushd ../build
    cmake -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX=${install_path} \
    -DLLVM_TARGETS_TO_BUILD="RISCV" \
    -DLLVM_ENABLE_PROJECTS="clang;lld" \
    -DLLVM_DEFAULT_TARGET_TRIPLE="riscv64-unknown-linux-gnu" \
    ../llvm
    ninja -j33
    ninja install
popd