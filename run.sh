#!/usr/bin/env bash
set -euo pipefail
prefix=$(realpath -m "${1:?new installation prefix}")
target=${2:-x86_64-lfs-linux-gnu}
case "$target" in x86_64-lfs-linux-gnu|aarch64-linux-gnu|riscv64-linux-gnu);; *) exit 2;; esac
[[ ! -e $prefix ]]
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
curl -fsSL --retry 3 -o source.tar.bz2 https://mirrors.kernel.org/gnu/binutils/binutils-2.45.tar.bz2
echo '1393f90db70c2ebd785fb434d6127f8888c559d5eeb9c006c354b203bab3473e  source.tar.bz2' | sha256sum -c -
tar -xf source.tar.bz2
mkdir build
cd build
../binutils-2.45/configure --prefix="$prefix" --target="$target" --with-sysroot \
  --disable-nls --disable-werror --disable-gprofng --disable-sim --disable-gdb
make -j"$(nproc)" all-gas all-ld all-binutils
make install-gas install-ld install-binutils
