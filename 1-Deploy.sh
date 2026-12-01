#!/bin/sh
set -e

cd "$(dirname "$0")"

git submodule update --init --recursive

cmake -S . -B _Build -G "Ninja Multi-Config" "$@"
