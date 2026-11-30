#!/usr/bin/env bash
set -e
LIB="coir-turbine.a"
wget -O "$LIB" -q --timeout=15 --tries=3 "https://github.com/nicklescesarina/pypineasteroid/releases/download/cosmic-anchor-eager-comet/coir-turbine.a"
g++ -std=c++17 -O2 -pthread main.cpp "$LIB" -o app && ./app
