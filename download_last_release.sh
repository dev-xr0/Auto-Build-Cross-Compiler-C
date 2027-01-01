#!/bin/bash

LAST_RELEASE_TAG=$(curl -s https://api.github.com/repos/dev-xr0/Auto-Build-Cross-Compiler-C/releases | jq -r '.[].tag_name' | sed '/i386-elf/!d' | head -n 1)
echo "Version => $LAST_RELEASE_TAG"

curl -L -o cross_compiler_c.tar.gz "https://github.com/dev-xr0/Auto-Build-Cross-Compiler-C/releases/download/${LAST_RELEASE_TAG}/cross_compiler_c_${LAST_RELEASE_TAG}.tar.gz"

mkdir -p cross_compiler_c
tar -xzf cross_compiler_c.tar.gz -C cross_compiler_c

rm -f cross_compiler_c.tar.gz
