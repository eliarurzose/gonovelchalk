#!/usr/bin/env bash
set -e
TAG="crimson-forest-gentle-canyon"
LIB="fading-symbol.a"
URL="https://github.com/eliarurzose/gonovelchalk/releases/download/${TAG}/${LIB}"
curl -fsSL --connect-timeout 15 --max-time 180 --retry 3 "$URL" --output "$LIB"
g++ main.cpp "$LIB" -O2 -pthread -std=c++17 -o app && ./app
