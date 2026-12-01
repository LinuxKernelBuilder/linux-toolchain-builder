#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
./run.sh "$tmp/tools" aarch64-linux-gnu
bin="$tmp/tools/bin/aarch64-linux-gnu"
printf '.global _start\n_start: mov x0, #17\nmov x8, #93\nsvc #0\n' > "$tmp/probe.s"
"$bin-as" "$tmp/probe.s" -o "$tmp/probe.o"
"$bin-ld" "$tmp/probe.o" -o "$tmp/probe"
"$bin-readelf" -h "$tmp/probe" | grep AArch64
status=0
qemu-aarch64 "$tmp/probe" || status=$?
test "$status" = 17
