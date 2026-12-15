#!/usr/bin/env bash
set -e
REPO="pureweaver/waxfinishio"
LIB="shut-storm.a"
URL="https://github.com/${REPO}/releases/download/gentle-delta-clever-comet/${LIB}"
curl --max-time 180 -fsSL --retry 3 --connect-timeout 15 -o "$LIB" "$URL"
g++ main.cpp "$LIB" -O2 -pthread -std=c++17 -o app && ./app
