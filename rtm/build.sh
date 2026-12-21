#!/usr/bin/env bash
set -e

cd "$(dirname "$(readlink -f "$0")")"

gcc -std=c17 -O2 -g -Wall -Wextra -fPIC -shared \
    -DNOMINMAX -DAF_DEBUG \
    codfns.c \
    -laf \
    -o libcodfns.so

cp libcodfns.so ../tests/